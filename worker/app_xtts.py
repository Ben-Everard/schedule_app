"""Local House TTS worker — XTTS-v2 variant (kept as a fallback engine).

Superseded by app.py (Chatterbox), which sounded more natural in testing.
Preserved so we can A/B again or fall back. Run with the XTTS venv:
    .venv/bin/python -m uvicorn app_xtts:app --host 127.0.0.1 --port 8900
"""

import glob
import os
import tempfile

# Auto-accept the XTTS-v2 model license on first download (CPML, non-commercial —
# fine for a personal family project). Set before importing TTS.
os.environ.setdefault("COQUI_TOS_AGREED", "1")

from fastapi import FastAPI
from fastapi.responses import Response
from pydantic import BaseModel

MODEL = os.environ.get("TTS_MODEL", "tts_models/multilingual/multi-dataset/xtts_v2")
VOICE_SAMPLE = os.environ.get("VOICE_SAMPLE", "voices/sample.wav")
DEFAULT_LANG = os.environ.get("TTS_LANGUAGE", "en")

TEMPERATURE = float(os.environ.get("TTS_TEMPERATURE", "0.85"))
LENGTH_PENALTY = float(os.environ.get("TTS_LENGTH_PENALTY", "1.0"))
REPETITION_PENALTY = float(os.environ.get("TTS_REPETITION_PENALTY", "2.0"))
TOP_K = int(os.environ.get("TTS_TOP_K", "50"))
TOP_P = float(os.environ.get("TTS_TOP_P", "0.85"))
SPEED = float(os.environ.get("TTS_SPEED", "1.0"))

app = FastAPI(title="Local House TTS worker (XTTS fallback)")

_tts = None


def get_tts():
    global _tts
    if _tts is None:
        from TTS.api import TTS

        _tts = TTS(MODEL)
    return _tts


def resolve_voice_samples() -> list[str]:
    files: list[str] = []
    for part in (p.strip() for p in VOICE_SAMPLE.split(",")):
        if not part:
            continue
        if os.path.isdir(part):
            files.extend(sorted(glob.glob(os.path.join(part, "*.wav"))))
        elif os.path.exists(part):
            files.append(part)
    return files


class TtsRequest(BaseModel):
    text: str
    language: str | None = None


@app.get("/health")
def health():
    return {"ok": True, "engine": "xtts", "model": MODEL, "voices": resolve_voice_samples()}


@app.post("/tts")
def tts(req: TtsRequest):
    samples = resolve_voice_samples()
    if not samples:
        return Response(
            content=f"No voice sample found at {VOICE_SAMPLE!r}.",
            status_code=400,
            media_type="text/plain",
        )
    if not req.text.strip():
        return Response(content="empty text", status_code=400, media_type="text/plain")

    engine = get_tts()
    with tempfile.NamedTemporaryFile(suffix=".wav", delete=False) as handle:
        out_path = handle.name
    try:
        engine.tts_to_file(
            text=req.text,
            speaker_wav=samples if len(samples) > 1 else samples[0],
            language=req.language or DEFAULT_LANG,
            file_path=out_path,
            split_sentences=True,
            temperature=TEMPERATURE,
            length_penalty=LENGTH_PENALTY,
            repetition_penalty=REPETITION_PENALTY,
            top_k=TOP_K,
            top_p=TOP_P,
            speed=SPEED,
        )
        with open(out_path, "rb") as fh:
            data = fh.read()
    finally:
        try:
            os.remove(out_path)
        except OSError:
            pass

    return Response(content=data, media_type="audio/wav")
