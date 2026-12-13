"""Chatterbox TTS A/B harness — compare against the XTTS output.

Chatterbox (Resemble AI) is an LLM-backbone (Llama 0.5B) local TTS with an
`exaggeration` knob (emotion/intensity) and `cfg_weight` (pacing/deliberateness).
It clones zero-shot from the same reference clip you picked for XTTS.

Usage:
  # Sweep the "feeling" dial on your chosen clip:
  .venv-cbx/bin/python test_chatterbox.py voices/clip7.wav
  #   -> renders out-cbx/clip7__e<exag>_c<cfg>.wav for a few settings

  # Pick your own values:
  EXAGS="0.5,0.7" CFGS="0.3,0.5" .venv-cbx/bin/python test_chatterbox.py voices/clip7.wav

Guide:
  exaggeration ~0.5 = neutral, 0.7-0.9 = more emotive/lively (can get intense).
  cfg_weight   lower (~0.3) = slower, more deliberate delivery; ~0.5 = default.
  For a calm, warm read, exaggeration ~0.5 + cfg ~0.3 is a good first guess.
"""

import os
import sys

OUT_DIR = "out-cbx"

TEST_LINE = (
    "Hi Mom, it's me, Ben. It looks like you have lunch with your friends today. "
    "Dad will be driving you in to Keene, and one of your friends will bring you "
    "home. Don't forget to get out for a little walk this afternoon."
)

# A full-length, real-world readout to check the voice holds up past a few
# sentences (Chatterbox can drift on long text). Use with TEXT=long.
LONG_LINE = (
    "Good morning, Mom. It's me, Ben. Here is how your day looks. "
    "This morning you have coffee at home. Around noon you have lunch with your "
    "friends in town. Dad will drive you in to Keene, and one of your friends "
    "will bring you home afterward. There's nothing else on the schedule this "
    "afternoon, so it's a good time to get out for a little walk, even just down "
    "the street and back. Dad is making dinner tonight, and I'm sure it will be "
    "very tasty. Have a lovely day, and I'll talk to you soon."
)


def pick_device():
    import torch

    if os.environ.get("DEVICE"):
        return os.environ["DEVICE"]
    if torch.backends.mps.is_available():
        return "mps"
    if torch.cuda.is_available():
        return "cuda"
    return "cpu"


def main():
    if len(sys.argv) < 2:
        sys.exit("Usage: test_chatterbox.py <reference.wav>")
    ref = sys.argv[1]
    ref = ref if os.path.exists(ref) else os.path.join("voices", ref)
    if not os.path.exists(ref):
        sys.exit(f"No such clip: {ref}")

    os.makedirs(OUT_DIR, exist_ok=True)
    stem = os.path.splitext(os.path.basename(ref))[0]

    import torch
    import torchaudio as ta
    from chatterbox.tts import ChatterboxTTS

    device = pick_device()
    print(f"Loading Chatterbox on {device} (first run downloads the model)...")
    # MPS can hit unimplemented ops; patch torch.load to land on the chosen device.
    _orig_load = torch.load
    if device != "cpu":
        def _load(*a, **k):
            k.setdefault("map_location", torch.device(device))
            return _orig_load(*a, **k)
        torch.load = _load
    model = ChatterboxTTS.from_pretrained(device=device)
    torch.load = _orig_load

    exags = [float(x) for x in os.environ.get("EXAGS", "0.4,0.5,0.7").split(",")]
    cfgs = [float(x) for x in os.environ.get("CFGS", "0.3,0.5").split(",")]
    repeats = int(os.environ.get("REPEATS", "1"))
    text = LONG_LINE if os.environ.get("TEXT", "").lower() == "long" else TEST_LINE

    for e in exags:
        for c in cfgs:
            for r in range(1, repeats + 1):
                suffix = f"_r{r}" if repeats > 1 else ""
                out = os.path.join(
                    OUT_DIR, f"{stem}__e{int(e*100):03d}_c{int(c*100):03d}{suffix}.wav"
                )
                wav = model.generate(
                    text, audio_prompt_path=ref, exaggeration=e, cfg_weight=c
                )
                ta.save(out, wav, model.sr)
                print(f"  -> {out}  (exaggeration={e}, cfg_weight={c})")

    print(f"\nDone. Listen:  for f in {OUT_DIR}/*.wav; do echo \"$f\"; afplay \"$f\"; done")


if __name__ == "__main__":
    main()
