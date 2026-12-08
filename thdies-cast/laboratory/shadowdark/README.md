# Shadowdark candle: original music auditions

**Status:** a composition laboratory, **not** a published episode and **not** a replacement for Episode 5.

## Musical proposition

A Shadowdark candle should be *easy to forget and easy to consult*. Unlike FUSE, it should not press constantly on the table. Unlike Escape: The Curse of the Temple, it should not spring audible events on the players. It should carry an indication of how much time remains that can be recovered by listening briefly after having ignored the soundtrack.

These first two drafts are composed with SuperCollider (not Python-produced oscillator drones), in four recurring harmonies at **64 beats per minute**. Each 15-second musical stanza opens with a subdued wooden introduction, then a sequence of **six to one audible beads**, followed by a clearly separate melodic response. Sparse reed-like voices and tuned resonances form an evolving accompaniment. The test is whether a listener who joins halfway through can count the beads without hearing earlier music.

The six-minute study compresses the hour into **six one-minute movements**. Each prototype minute stands for ten minutes of candle life. A finished one-hour implementation would keep the normal speed and note lengths, while extending each movement to ten minutes, and would audition how frequently the counting refrain should recur.

| Audio time in this audition | Signaled candle time remaining | Motif |
|---|---:|---|
| 0:00–0:59 | 60–50 minutes | Six beads |
| 1:00–1:59 | 50–40 minutes | Five beads |
| 2:00–2:59 | 40–30 minutes | Four beads |
| 3:00–3:59 | 30–20 minutes | Three beads |
| 4:00–4:59 | 20–10 minutes | Two beads |
| 5:00–5:59 | Final ten minutes | One bead |

The candle extinguishes at exactly **6:00** in the audition, without a loud clock alarm. The full release would need an equally precise extinction at 60:00, with any coda or silence after the timer not counted as candle time.

## Two original sound palettes

1. **Glass Liturgy**: inharmonic glass-like tones for the six-note indication, felt/plucked harmonics for the answering melody, breathy low reed.
2. **Wood and Wire**: short, hollow wooden resonators for the count and response, with the same bowed reed and harmonic form. The same written score isolates the effect of timbre on readability and musical character.

Both palettes are synthesized directly in SuperCollider. No third-party instrument samples are currently included. If neither sounds adequately musical, improve composition and instrumentation before trying to rescue it with purchased effects.

Source: [CandleDraft.scd](CandleDraft.scd)

Audition recordings (after the rendering workflow succeeds):

- [Glass Liturgy](audio/candle-glass-six-minute-audition.mp3)
- [Wood and Wire](audio/candle-wood-six-minute-audition.mp3)

## What to judge

1. **Listen from a random point.** Can you infer roughly how many ten-minute segments remain *without* knowing the beginning?
2. **Listen while doing something else.** Is it pleasant and unobtrusive, without the synthetic, continuously swelling drone that made Episode 5 unsatisfactory?
3. **Notice ambiguity.** Can you distinguish the distinctive counting beads from melodic decoration? If not, the design fails regardless of how musical it sounds.
4. **Evaluate musical form.** Does the harmony and melodic response give the piece identity beyond a useful audio indicator?
5. **Check ordinary-speaker audibility.** Does the timing motif survive laptop/phone playback at a volume suitable for conversation?

Do not publish an hour-long recording or claim this is ready for the podcast until it has been auditioned, criticized, and revised. Avoid changing the 15 released MP3s or their feed.

## Reproducible production

GitHub Actions: [prototype-shadowdark-candle.yml](../../../.github/workflows/prototype-shadowdark-candle.yml) (in the repository root `.github/workflows`).

On an environment with SuperCollider:

```bash
QT_QPA_PLATFORM=offscreen sclang -D CandleDraft.scd /tmp/candle-glass.wav glass
QT_QPA_PLATFORM=offscreen sclang -D CandleDraft.scd /tmp/candle-wood.wav wood
```

The render is deterministic, original, composed and editable; both palletes can be regenerated without any external media.
