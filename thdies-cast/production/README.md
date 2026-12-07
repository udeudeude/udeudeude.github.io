# Th'die's Cast, five-episode pilot season

## Approved script revision, pending narrated release

The **exact, producer-approved spoken dice and oracle explanations** are in [`approved_random_access_intros.json`](approved_random_access_intros.json), backed by the [editorial document](https://github.com/udeudeude/Th-die-s-Cast/blob/main/docs/APPROVED_RANDOM_ACCESS_INTROS.md). Active encounter renderers and `render_expanded_dice.py` load this shared source. The **currently published audio still has the older instructions** until the next designated introduction-only audio revision. Cover **04 and 06–15 only** (11 recordings). Preserve **01 D20, 02 2D6, 03 D100** as original historical pilot releases and **05** as the continuous countdown. Do not replace their introductions. Maintain the existing **fifteen** stable episode identities, all outcome and encounter audio, original codas, and approved voice levels. Do not use the archived five-episode generator to republish the feed.


This folder contains the reproducible source for five initial podcast episodes.
The raw vocal source is Kokoro `bm_lewis`, narrating as **Brother Rubicon**,
with the user-selected **Saved 02 · Natural pitch, light room** voice recipe.
The exact setting values are preserved in the generated `pilot-manifest.json`.
The separate FFmpeg Rubber Band/EQ processing is an approximation to the
browser's preview DSP and should be judged by listening, not treated as a
bit-identical transfer of the JavaScript sound.

Episode structure (provisional until the producer approves the results):

1. **D20:** 360 faces in eighteen separate shuffled sets of twenty, 5-second
   sample-aligned result slots (not IID; this preserves the earlier D20 pilot).
2. **2D6:** 300 independently sampled pairs of D6s, 6-second slots; both values
   and the sum spoken. Totals therefore have their natural triangle distribution.
3. **D100:** 300 independent, uniformly sampled values 1–100 in 6-second slots.
4. **Wilderness Oracle:** exactly 80 separately written scenes from the original
   manuscript, without spoken numbers or titles. A small cue precedes each.
5. **Ten Minutes to Disaster:** newly synthesized tension score lasting 600
   seconds, with spoken landmarks and a bell beginning at the 600-second mark.

Secret end codas follow the usable material; they are not dice results or timer
cues. Seekers should choose the next complete outcome and restart if the end
of an episode arrives first.

### Hosting, subscriptions and technical constraints

RSS: `https://udeudeude.github.io/thdies-cast/feed.xml`
Audio: `https://udeudeude.github.io/thdies-cast/audio/NN-name.mp3`
Artwork: `cover.png`, 1800 x 1800 pixels, procedurally drawn.
The separate public landing page is a discovery/listening page, not a gameplay
companion app. All five episodes are fully usable through a podcast client.

The RSS intentionally omits a fabricated owner email address. These are
subscribe-by-URL pilot episodes, not a claim of submission to the Apple Podcasts
public catalog. MP3s use 24 kHz mono AAC-free MPEG Layer III at 64 kbps.

Run on a machine with Python 3.11, espeak-ng, FFmpeg with the Rubber Band
filter, and dependencies from `requirements.txt`:

```sh
python thdies-cast/production/render_pilot_season.py
```

The generation source, original prose and musical signals are original to
this project. No external music library or unlicensed historical voice samples
are embedded. The generated MP3s and feed are made public for audition.

## CURRENT PRODUCTION: GitHub Actions studio (October 24, 2026)

**Do not assume that Kokoro or Rubber Band is unavailable because a ChatGPT
container lacks the installation.** The actual working audio studio is the
Ubuntu GitHub Actions runner in this repository. See the editorial
[AUDIO_PRODUCTION_RUNBOOK.md](https://github.com/udeudeude/Th-die-s-Cast/blob/main/docs/AUDIO_PRODUCTION_RUNBOOK.md)
for workflow steps, sound treatment, interrupted-job recovery, publication
validation, and the no-chime policy. The successful original creature production
was [run 40073108602](https://github.com/udeudeude/udeudeude.github.io/actions/runs/40073108602);
the recovered artifact was published via
[run 40073467958](https://github.com/udeudeude/udeudeude.github.io/actions/runs/40073467958).

**Current encounter episodes:** Wilderness Oracle, Creatures Behaving Strangely, and Relics and Curiosities
each contain 80 independently usable encounters. They use brief natural breaks
and no electronically generated boundary chimes. The original 35-second
creature slots and original 0.27-second Wilderness chimes are retired.

**Mastering:** For dice episodes, compare speech-only RMS levels of the
introduction and end remarks with spoken result levels, rather than relying on
whole-file loudness. The first eight balanced dice episodes' codas had been
20–27 dB too quiet. Avoid the long-form dynamic `loudnorm` pass that
caused this; use timing-preserving MP3 output, measured segment adjustments,
and `.github/workflows/check-thdies-voice-levels.yml` before release.

**Current release tools:** `render_creatures.py`,
`remaster_library.py`, `audit_audio_levels.py`, and
archived GitHub Actions run [40076724684](https://github.com/udeudeude/udeudeude.github.io/actions/runs/40076724684). The one-time revision workflow was retired after successful release; `.github/workflows/publish-relics.yml` remains available for deliberate, manual use.
Original five-episode builders are archival references and must not be used
to overwrite the current 14-episode feed. Public podcast descriptions must
not contain engineering jargon, model settings, arbitrary seek-distribution
warnings, or spoilers for Rubicon's closing coda.

**Episode 15 (October 24, 2026):** Relics and Curiosities has 80 original narrated scenes in the standard feed. Source: `relics_and_curiosities.md`; rendering: `render_relics.py`; episode manifest: `../relics-manifest.json`. The Wilderness spoken opening has been rerecorded to remove the instruction to wait for a chime, with the original 80 encounter scenes retained.
