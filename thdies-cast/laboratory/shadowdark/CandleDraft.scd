/* 
CANDLE / A LITURGY FOR A DYING LIGHT
Original six-minute SuperCollider NRT audition for an auditory Shadowdark candle.

This is MUSIC, not Episode 5's procedural drone. A 64-BPM musical score,
with chord progressions, melodic replies, changing instrumentation, and
a discreet time-reading motif.

Four refrains in each of six 60-second movements:
  0:00-0:59    six glass (or wood) beads
  1:00-1:59    five beads
  2:00-2:59    four beads
  3:00-3:59    three beads
  4:00-4:59    two beads
  5:00-5:59    one bead
One prototype minute represents ten minutes of an actual candle.
The motif's beaded count is intentionally separated from the answering
melody, so you can listen briefly, decode, then return to the table.

Render without a realtime audio device:
  QT_QPA_PLATFORM=offscreen sclang -D CandleDraft.scd /tmp/candle-glass.wav glass
  QT_QPA_PLATFORM=offscreen sclang -D CandleDraft.scd /tmp/candle-wood.wav wood

Requires the SuperCollider language and server (no third-party quarks).
*/
(
var outPath, style, score, options, chordBook, motif, melodyPath;
var id, pitch, add, reverberator, phraseCount, duration;
var melodySynth, beadSynth, subtle;
outPath = thisProcess.argv.at(0) ? "/tmp/candle-glass.wav";
style = thisProcess.argv.at(1) ? "glass";
if((style != "glass") and: {style != "wood"}) {
    ("Unknown timbre " ++ style).error;
    1.exit;
};
thisThread.randSeed = 20261207;
options = ServerOptions.new.numOutputBusChannels_(2).numInputBusChannels_(0);
options.memSize = 262144;
options.maxNodes = 32768;
options.sampleRate = 44100;
score = Score.new;
id = 1000;
duration = 366;
phraseCount = 24;
add = { |when, name, args|
    id = id + 1;
    score.add([when.max(0.001), [\s_new, name, id, 0, 1] ++ args]);
};

score.add([0, [\d_recv, SynthDef(\candleRoom, { |out=0|
    var dry, wet, sig;
    dry = In.ar(4, 2);
    wet = FreeVerb2.ar(dry[0], dry[1], 0.30, 0.72, 0.32);
    sig = LeakDC.ar((dry * 0.73) + (wet * 0.46));
    sig = Limiter.ar(sig, 0.91, 0.01);
    Out.ar(out, sig);
}).asBytes]]);

score.add([0, [\d_recv, SynthDef(\candleReed, { |out=4, freq=165, amp=0.13, sustain=10, pan=0|
    var env, breath, core, tone, vib;
    vib = SinOsc.kr(4.25, 0, 0.003) + SinOsc.kr(0.27, 0, 0.002);
    core = LFSaw.ar(freq * (1 + vib), 0, 0.21)
        + SinOsc.ar(freq * 2.0, 0, 0.16)
        + SinOsc.ar(freq * 3.002, 0, 0.05);
    core = RLPF.ar(core, (freq * 3.3).clip(320, 2300)
        * (1 + SinOsc.kr(0.11, 0, 0.13)), 0.28);
    breath = BPF.ar(PinkNoise.ar(0.04), freq * 2, 0.31);
    env = EnvGen.kr(Env.linen(1.9, sustain, 3.9, 1, \sin), doneAction: 2);
    tone = (core + breath) * env * amp;
    Out.ar(out, Pan2.ar(tone, pan));
}).asBytes]]);

score.add([0, [\d_recv, SynthDef(\candleFelt, { |out=4, freq=330, amp=0.09, decay=2.5, pan=0|
    var hit, strings, envelope, sig;
    hit = HPF.ar(WhiteNoise.ar(0.11), 900) * EnvGen.kr(Env.perc(0.002, 0.042));
    strings = (SinOsc.ar(freq * 1.0, 0, 0.68)
        + SinOsc.ar(freq * 2.007, 0, 0.22)
        + SinOsc.ar(freq * 3.012, 0, 0.075)
        + SinOsc.ar(freq * 4.02, 0, 0.026));
    envelope = EnvGen.kr(Env.perc(0.006, decay, 1, -5), doneAction: 2);
    sig = LPF.ar(strings + hit, (freq * 8).min(6100))
        * envelope * amp;
    Out.ar(out, Pan2.ar(sig, pan));
}).asBytes]]);

score.add([0, [\d_recv, SynthDef(\candleGlass, { |out=4, freq=660, amp=0.15, decay=3.4, pan=0|
    var env, sig, ring, stroke;
    env = EnvGen.kr(Env.perc(0.002, decay, 1, -6), doneAction: 2);
    ring = SinOsc.ar(freq * 1.00, 0, 0.73)
        + SinOsc.ar(freq * 2.013, 0, 0.16)
        + SinOsc.ar(freq * 2.91, 0, 0.085)
        + SinOsc.ar(freq * 4.19, 0, 0.025);
    stroke = BPF.ar(PinkNoise.ar(0.05), freq * 1.9, 0.35)
        * EnvGen.kr(Env.perc(0.001, 0.035));
    sig = (ring + stroke) * env * amp;
    Out.ar(out, Pan2.ar(sig, pan));
}).asBytes]]);

score.add([0, [\d_recv, SynthDef(\candleWood, { |out=4, freq=660, amp=0.14, decay=1.8, pan=0|
    var sig, body, hit, env;
    body = SinOsc.ar(freq, 0, 0.70)
        + SinOsc.ar(freq * 2.79, 0, 0.16)
        + SinOsc.ar(freq * 5.1, 0, 0.055);
    hit = BPF.ar(WhiteNoise.ar(0.14), freq * 2.7, 0.46)
        * EnvGen.kr(Env.perc(0.001, 0.075));
    env = EnvGen.kr(Env.perc(0.002, decay, 1, -7), doneAction: 2);
    sig = LPF.ar(body + hit, 6400) * env * amp;
    Out.ar(out, Pan2.ar(sig, pan));
}).asBytes]]);

score.add([0, [\d_recv, SynthDef(\candleBreath, { |out=4, amp=0.03, sustain=3.0, pan=0|
    var sig, env;
    sig = BPF.ar(PinkNoise.ar(0.4), XLine.kr(900, 290, sustain + 0.4), 0.22);
    env = EnvGen.kr(Env.linen(0.5, sustain, 1.5), doneAction: 2);
    Out.ar(out, Pan2.ar(sig * env * amp, pan));
}).asBytes]]);

// One continuous stereo space. Later voices are inserted at the head of group 1,
// so this shared room is processed AFTER them and there is no per-note reverb.
score.add([0.10, [\s_new, \candleRoom, 900, 1, 1, \out, 0]]);

// Four harmonic places. This recurring progression makes the work musical and
// recognizable, while voicings and countermelody change across the six stages.
chordBook = [
    [52, 59, 64, 67, 71], // E minor: E, B, E, G, B
    [48, 55, 59, 64, 66], // C major with added leading seventh and raised fourth
    [43, 50, 55, 59, 64], // G sixth
    [50, 57, 62, 64, 69]  // D suspended with ninth
];
motif = [76, 79, 81, 83, 86, 88]; // E G A B D E: six bright high beads
melodyPath = [
    [2, 3, 4, 2],
    [4, 3, 1, 2],
    [3, 4, 2, 1],
    [2, 4, 3, 2],
    [3, 1, 4, 2],
    [4, 2, 3, 1]
];
beadSynth = if(style == "glass", { \candleGlass }, { \candleWood });
melodySynth = if(style == "glass", { \candleFelt }, { \candleWood });
subtle = if(style == "glass", { 0.81 }, { 0.98 });

phraseCount.do { |phrase|
    var start, section, remaining, chord, line, shade, lowPitch;
    start = phrase * 15.0;
    section = (phrase / 4).floor.asInteger;
    remaining = 6 - section;
    chord = chordBook.at(phrase % 4);
    line = melodyPath.at((phrase + section) % melodyPath.size);
    shade = 0.74 + (remaining * 0.043);
    lowPitch = chord.at(0).midicps;

    // Low independent bowline, resolving with the chords. This is not a
    // continuous synthesizer drone: each note breathes and is rearticulated.
    add.value(start + 0.34, \candleReed, [
        \freq, lowPitch, \amp, 0.16 * shade,
        \sustain, 8.5, \pan, ((phrase % 5) - 2) * 0.13
    ]);
    if(phrase % 2 == 1) {
        add.value(start + 5.8, \candleReed, [
            \freq, chord.at(1).midicps,
            \amp, 0.063 * shade, \sustain, 4.1, \pan, 0.33
        ]);
    };

    // An introductory dry wooden touch tells the ear the BEADS follow.
    // One bead disappears each movement; the count is instantly meaningful
    // after the listener has learned this simple notation.
    add.value(start + 0.57, \candleWood, [
        \freq, 293.6648, \amp, 0.055, \decay, 0.24, \pan, -0.18
    ]);
    remaining.do { |index|
        var t, f;
        t = start + 1.33 + (index * 1.18);
        f = motif.at(index).midicps;
        add.value(t, beadSynth, [
            \freq, f, \amp, 0.13 * subtle * shade,
            \decay, if(style == "glass", {2.4}, {1.42}),
            \pan, ((index % 3) - 1) * 0.19
        ]);
    };

    // The melodic answer is in a separate part of each phrase. At any time
    // the listener can distinguish the time-reading beads from the music.
    line.do { |index, n|
        var f, d, a;
        f = (chord.at(index) + if(section > 3, { 0 }, { 12 })).midicps;
        d = if(n == 3, { 2.1 }, { 1.45 });
        a = (0.074 + (n * 0.008)) * shade;
        add.value(start + 9.15 + (n * 1.36), melodySynth, [
            \freq, f, \amp, a, \decay, d,
            \pan, [-0.40, 0.22, -0.14, 0.38].at(n)
        ]);
    };
    // A small countervoice at phrase endings creates real melodic tension.
    if((phrase % 3) == 2) {
        add.value(start + 11.12, \candleGlass, [
            \freq, (chord.at(3) + 12).midicps,
            \amp, 0.047 * shade, \decay, 3.0, \pan, 0.42
        ]);
    };
};

// At the exact six-minute mark, the light goes out. The extinction is
// recognizable but not loud or cinematic. It must not imply a timer before it.
add.value(360.00, \candleBreath, [\amp, 0.31, \sustain, 0.9, \pan, 0.06]);
add.value(360.04, \candleWood, [
    \freq, 164.8138, \amp, 0.11, \decay, 3.0, \pan, -0.05
]);

score.sort;
("CANDLE_BEGIN style=" ++ style ++ " out=" ++ outPath
    ++ " scoreMessages=" ++ score.score.size).postln;
score.recordNRT(
    outputFilePath: outPath,
    sampleRate: 44100,
    headerFormat: "WAV",
    sampleFormat: "int24",
    options: options,
    duration: duration,
    action: {
        ("CANDLE_RENDER_COMPLETE " ++ outPath).postln;
        0.exit;
    }
);
)
