import http.server, subprocess, threading, time, pathlib, os, urllib.parse, json
from collections import deque

SOURCE="https://uk4-vn.mixstream.net:9270/listen.mp3"
ROOT=pathlib.Path("/tmp/fluid-hls")
ROOT.mkdir(exist_ok=True)
PORT=int(os.getenv("PORT","8080"))
LOCK=threading.Lock()
PROCESS=None
LAST=0
IDLE=900

def start():
    global PROCESS,LAST
    with LOCK:
        LAST=time.monotonic()
        if PROCESS and PROCESS.poll() is None: return
        for p in ROOT.glob("*"):
            if p.is_file(): p.unlink()
        PROCESS=subprocess.Popen(["ffmpeg","-nostdin","-hide_banner","-loglevel","warning","-reconnect","1","-reconnect_streamed","1","-reconnect_delay_max","5","-i",SOURCE,"-vn","-c:a","aac","-b:a","48k","-ar","44100","-ac","2","-f","hls","-hls_time","6","-hls_list_size","150","-hls_flags","delete_segments+omit_endlist","-hls_segment_filename",str(ROOT/"segment%06d.ts"),str(ROOT/"live.m3u8")],stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL)

def monitor():
    global PROCESS
    while True:
        time.sleep(20)
        with LOCK:
            if PROCESS and PROCESS.poll() is None and time.monotonic()-LAST>IDLE:
                PROCESS.terminate()
                try: PROCESS.wait(timeout=4)
                except subprocess.TimeoutExpired: PROCESS.kill()
                PROCESS=None
threading.Thread(target=monitor,daemon=True).start()

class Handler(http.server.BaseHTTPRequestHandler):
    def do_GET(self):
        global LAST
        path=urllib.parse.urlsplit(self.path).path
        if path=="/health":
            self.reply(200,b'{"ok":true}',"application/json");return
        if path=="/":
            self.reply(200,b"Fluid Radio relay. Use /live.m3u8","text/plain");return
        if path=="/live.m3u8": start()
        if not (path=="/live.m3u8" or (path.startswith("/segment") and path.endswith(".ts") and "/" not in path[1:])):
            self.send_error(404);return
        with LOCK: LAST=time.monotonic()
        target=ROOT/path.lstrip("/")
        for _ in range(25 if path.endswith(".m3u8") else 1):
            if target.is_file(): break
            time.sleep(.2)
        try: data=target.read_bytes()
        except OSError:
            self.send_error(503,"Stream warming up");return
        self.reply(200,data,"application/vnd.apple.mpegurl" if path.endswith(".m3u8") else "video/mp2t")
    def reply(self,status,data,typ):
        self.send_response(status)
        self.send_header("Content-Type",typ)
        self.send_header("Content-Length",str(len(data)))
        self.send_header("Access-Control-Allow-Origin","*")
        self.send_header("Cache-Control","no-store" if typ!="video/mp2t" else "public,max-age=120")
        self.end_headers();self.wfile.write(data)
    def log_message(self,*args):pass

http.server.ThreadingHTTPServer(("0.0.0.0",PORT),Handler).serve_forever()
