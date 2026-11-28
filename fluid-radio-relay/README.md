# Fluid Radio low-bandwidth relay

On-demand FFmpeg HLS relay for Fluid Radio Channel 1.
Source: 128 Kbps MP3. Output: 48 Kbps AAC in six-second segments.
Run as a Docker web service exposing port 8080. The process stops after 15 minutes without incoming requests.

The static iPhone player is at https://udeudeude.github.io/fluid-radio-test/
The relay is not deployed yet. No provider account has been connected.
Before deploying, verify the provider permits audio transcoding/relay traffic.
