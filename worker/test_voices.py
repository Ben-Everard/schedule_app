"""Voice A/B harness for picking the best XTTS reference clip.

XTTS clones best from ONE clean 15-30s clip; blending many varied clips
averages the prosody and sounds robotic. This renders the same test line
against each reference clip individually so you can listen and pick a winner.

Usage:
  # Phase 1 - compare every clip (one render each) at one temperature:
  .venv/bin/python test_voices.py
  #   -> writes out/<clip>__t085.wav for each voices/clip*.wav
  #   listen:  for f in out/*.wav; do echo "$f"; afplay "$f"; done

  # Phase 2 - sweep temperatures on the clip you liked:
  .venv/bin/python test_voices.py clip7.wav
  #   -> renders clip7.wav at several temperatures so you can dial in "feeling"

Temperature is the expressiveness knob: LOW (~0.6) = flat/robotic,
HIGH (~0.9) = more lively but can get unstable. Sweet spot is usually 0.8-0.9.
"""

import glob
import os
import sys

os.environ.setdefault("COQUI_TOS_AGREED", "1")

VOICES_DIR = "voices"
OUT_DIR = "out"
LANG = os.environ.get("TTS_LANGUAGE", "en")

# A line in the real "reading to Mom" register, long enough to judge prosody.
TEST_LINE = (
    "Hi Mom, it's me, Ben. It looks like you have lunch with your friends today. "
    "Dad will be driving you in to Keene, and one of your friends will bring you "
    "home. Don't forget to get out for a little walk this afternoon."
)


def render(engine, speaker_wav, out_path, temperature):
    engine.tts_to_file(
        text=TEST_LINE,
        speaker_wav=speaker_wav,
        language=LANG,
        file_path=out_path,
        split_sentences=True,
        temperature=temperature,
        repetition_penalty=float(os.environ.get("TTS_REPETITION_PENALTY", "2.0")),
        length_penalty=1.0,
        top_k=50,
        top_p=0.85,
        speed=1.0,
    )
    print(f"  -> {out_path}")


def main():
    os.makedirs(OUT_DIR, exist_ok=True)
    from TTS.api import TTS

    model = os.environ.get("TTS_MODEL", "tts_models/multilingual/multi-dataset/xtts_v2")
    print(f"Loading {model} (first run downloads ~1.8 GB)...")
    engine = TTS(model)

    if len(sys.argv) > 1:
        # Phase 2: temperature sweep on one chosen clip.
        clip = sys.argv[1]
        path = clip if os.path.exists(clip) else os.path.join(VOICES_DIR, clip)
        if not os.path.exists(path):
            sys.exit(f"No such clip: {path}")
        stem = os.path.splitext(os.path.basename(path))[0]
        temps = [float(t) for t in os.environ.get("TEMPS", "0.65,0.75,0.85,0.95").split(",")]
        print(f"Sweeping temperatures on {path}: {temps}")
        for t in temps:
            render(engine, path, os.path.join(OUT_DIR, f"{stem}__t{int(t*100):03d}.wav"), t)
    else:
        # Phase 1: one render per clip at a single temperature.
        temp = float(os.environ.get("TEMP", "0.85"))
        clips = sorted(glob.glob(os.path.join(VOICES_DIR, "clip*.wav")))
        if not clips:
            sys.exit(f"No clip*.wav found in {VOICES_DIR}/")
        print(f"Rendering {len(clips)} clips at temperature {temp}...")
        for path in clips:
            stem = os.path.splitext(os.path.basename(path))[0]
            render(engine, path, os.path.join(OUT_DIR, f"{stem}__t{int(temp*100):03d}.wav"), temp)

    print(f"\nDone. Listen:  for f in {OUT_DIR}/*.wav; do echo \"$f\"; afplay \"$f\"; done")


if __name__ == "__main__":
    main()
