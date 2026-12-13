"""Local House TTS worker — Chatterbox (Resemble AI) voice cloning.

Zero-shot clones a family member's voice from one reference WAV and speaks the
day's script aloud. Runs entirely on-device (Apple MPS / CUDA / CPU). After the
one-time model download, there is NO network call — the voice clip, the text,
and the generated audio never leave the machine. The hub calls POST /tts; no
public port is exposed. (XTTS lives in app_xtts.py as a fallback engine.)
"""

import glob
import os
import pathlib
import tempfile
import threading


def _ensure_writable_hf_cache() -> None:
    """Point the Hugging Face cache somewhere writable.

    Some shells here export HF_HOME=/workspace/huggingface, which is read-only,
    so model downloads/loads crash. If HF_HOME is unset or not writable, fall
    back to the standard ~/.cache/huggingface (where the weights already live).
    Must run before huggingface_hub is imported (it reads HF_HOME at import).
    """
    current = os.environ.get("HF_HOME")

    def writable(path: str) -> bool:
        try:
            p = pathlib.Path(path)
            p.mkdir(parents=True, exist_ok=True)
            probe = p / ".write_test"
            probe.touch()
            probe.unlink()
            return True
        except OSError:
            return False

    if not current or not writable(current):
        os.environ["HF_HOME"] = os.path.expanduser("~/.cache/huggingface")


_ensure_writable_hf_cache()

from fastapi import FastAPI
from fastapi.responses import Response
from pydantic import BaseModel

# A single reference clip is best for Chatterbox (blending many clips flattens
# the voice). A folder / comma-list is accepted for convenience: first wav wins.
VOICE_SAMPLE = os.environ.get("VOICE_SAMPLE", "voices/clip11.wav")

# Tuning knobs (chosen by listening test):
#   exaggeration = emotion / liveliness (0.5 neutral; higher = more expressive)
#   cfg_weight   = pacing (lower = slower, warmer, more deliberate)
EXAGGERATION = float(os.environ.get("TTS_EXAGGERATION", "0.45"))
CFG_WEIGHT = float(os.environ.get("TTS_CFG_WEIGHT", "0.50"))
DEVICE = os.environ.get("DEVICE")  # override; else auto mps/cuda/cpu

app = FastAPI(title="Local House TTS worker")

_model = None
# One model on one device: load and generate strictly one request at a time.
# Concurrent loads (e.g. a burst of pre-warm requests) crash the process; and
# concurrent generation on MPS is unstable. Serializing is correct here.
_inference_lock = threading.Lock()


def _pick_device() -> str:
    import torch

    if DEVICE:
        return DEVICE
    if torch.backends.mps.is_available():
        return "mps"
    if torch.cuda.is_available():
        return "cuda"
    return "cpu"


def get_model():
    """Load Chatterbox lazily (keeps startup fast; weights load on first /tts)."""
    global _model
    if _model is None:
        import torch
        from chatterbox.tts import ChatterboxTTS

        device = _pick_device()
        # Chatterbox ships CUDA-saved checkpoints; remap tensors onto our device
        # so loading works on Apple MPS / CPU.
        orig_load = torch.load
        if device != "cpu":

            def _load(*args, **kwargs):
                kwargs.setdefault("map_location", torch.device(device))
                return orig_load(*args, **kwargs)

            torch.load = _load
        try:
            _model = ChatterboxTTS.from_pretrained(device=device)
        finally:
            torch.load = orig_load
    return _model


def resolve_voice_sample() -> str | None:
    """Expand VOICE_SAMPLE to a single existing .wav (first match wins)."""
    for part in (p.strip() for p in VOICE_SAMPLE.split(",")):
        if not part:
            continue
        if os.path.isdir(part):
            found = sorted(glob.glob(os.path.join(part, "*.wav")))
            if found:
                return found[0]
        elif os.path.exists(part):
            return part
    return None


class TtsRequest(BaseModel):
    text: str
    # Optional per-request overrides; default to the tuned values above.
    exaggeration: float | None = None
    cfg_weight: float | None = None


@app.get("/health")
def health():
    return {
        "ok": True,
        "engine": "chatterbox",
        "voice": resolve_voice_sample(),
        "exaggeration": EXAGGERATION,
        "cfg_weight": CFG_WEIGHT,
    }


@app.post("/tts")
def tts(req: TtsRequest):
    ref = resolve_voice_sample()
    if not ref:
        return Response(
            content=f"No voice sample found at {VOICE_SAMPLE!r}. Point VOICE_SAMPLE "
            "at a WAV file (or a folder whose first WAV is the reference).",
            status_code=400,
            media_type="text/plain",
        )
    if not req.text.strip():
        return Response(content="empty text", status_code=400, media_type="text/plain")

    import torchaudio as ta

    # Serialize: load the model once and run one generation at a time.
    with _inference_lock:
        model = get_model()
        wav = model.generate(
            req.text,
            audio_prompt_path=ref,
            exaggeration=req.exaggeration if req.exaggeration is not None else EXAGGERATION,
            cfg_weight=req.cfg_weight if req.cfg_weight is not None else CFG_WEIGHT,
        )
    with tempfile.NamedTemporaryFile(suffix=".wav", delete=False) as handle:
        out_path = handle.name
    try:
        # Save as 16-bit integer PCM. The model emits 32-bit float, which some
        # players (notably Android's audio engine) decode as SILENCE. 16-bit PCM
        # is universally supported.
        ta.save(out_path, wav, model.sr, encoding="PCM_S", bits_per_sample=16)
        with open(out_path, "rb") as fh:
            data = fh.read()
    finally:
        try:
            os.remove(out_path)
        except OSError:
            pass

    return Response(content=data, media_type="audio/wav")
