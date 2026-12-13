# Local House — TTS worker

Speaks text in a family member's **cloned voice**, fully on-device, using
**Chatterbox** (Resemble AI) — an LLM-backbone zero-shot cloner with an
`exaggeration` (emotion) and `cfg_weight` (pacing) control. The hub calls it; it
never needs a public port. After the one-time model download, **nothing leaves
the machine** — not the voice clip, the text, or the audio.

> Milestone 3 feature. See `../docs/ROADMAP.md`.
> XTTS-v2 is kept as a fallback engine (`app_xtts.py` + `requirements-xtts.txt`).

## Setup (one time)

Python **3.11 or 3.12**. Chatterbox needs its **own** venv (its torch pin
conflicts with the XTTS fallback), and `setuptools` must stay `< 81` (81 removed
`pkg_resources`, which Chatterbox's watermarker dep imports).

```bash
cd worker
python3 -m venv .venv-cbx
.venv-cbx/bin/pip install -r requirements.txt   # large: pulls torch (~minutes)
```

### Record a voice sample

Record **one clean ~20–30s clip** of the speaker talking naturally in a calm,
warm register (the tone Mom will hear), quiet room. **One good clip beats a
blend of many** — blending averages out the character and sounds robotic.
Convert to 24 kHz mono WAV:

```bash
# macOS, from a Voice Memo / QuickTime recording:
afconvert -f WAVE -d LEI16@24000 input.m4a voices/clip11.wav
```

## Run

```bash
VOICE_SAMPLE=voices/clip11.wav \
  .venv-cbx/bin/python -m uvicorn app:app --host 127.0.0.1 --port 8900
```

The **first** `/tts` call downloads the Chatterbox weights (~2 GB) and the first
synthesis is slow while the GPU (Apple MPS) warms up; later ones are quick.

Tuning knobs (defaults chosen by listening test — see `.env.example`):
`TTS_EXAGGERATION=0.45` (emotion/liveliness), `TTS_CFG_WEIGHT=0.50` (pacing;
lower = slower/warmer). Override per request via the `/tts` body too.

### Try it directly

```bash
curl -s -X POST http://127.0.0.1:8900/tts \
  -H 'content-type: application/json' \
  -d '{"text":"Hello Mom, this is a test in my voice."}' \
  --output test.wav
afplay test.wav      # macOS playback
```

### Hear today's schedule in your voice

Start the hub with the worker wired in:

```bash
cd ../core
WORKER_URL=http://127.0.0.1:8900 DB_PATH="$PWD/data/dev.db" \
  HOST=0.0.0.0 HOUSE_TZ=America/New_York OLLAMA_MODEL=gemma2:9b npm start
```

Then:

```bash
curl -s http://127.0.0.1:8080/audio/today/script          # see the text first
curl -s http://127.0.0.1:8080/audio/today --output day.wav # synthesize it
afplay day.wav
```

The script is built by the hub from confirmed schedule fields (templated, not AI
prose) — the worker only voices it. So what Mom hears matches what she sees.

## Picking / tuning the voice

`test_chatterbox.py` renders the same line against a reference clip at a grid of
settings so you can listen and choose:

```bash
# sweep emotion/pacing on a clip:
.venv-cbx/bin/python test_chatterbox.py voices/clip11.wav
# finer grid + a full-length readout, two takes each:
TEXT=long REPEATS=2 EXAGS="0.45" CFGS="0.50" \
  .venv-cbx/bin/python test_chatterbox.py voices/clip11.wav
```

## Swapping the voice model later

The `/tts` contract (`POST {text} → audio/wav`) is the seam. XTTS (`app_xtts.py`),
F5-TTS, Piper, or macOS Personal Voice can replace Chatterbox behind the same
endpoint without touching the hub or app.
