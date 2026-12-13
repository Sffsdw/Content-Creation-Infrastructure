"""بناء ملف SRT من تفريغ faster-whisper.

الاستخدام:
    python make_srt.py audio.wav subs.srt [model]
الافتراضي: subs.srt و موديل medium.
"""
import sys

from faster_whisper import WhisperModel


def ts(sec: float) -> str:
    """تحويل ثواني إلى صيغة SRT: HH:MM:SS,mmm"""
    ms = int(round(sec * 1000))
    h, ms = divmod(ms, 3_600_000)
    m, ms = divmod(ms, 60_000)
    s, ms = divmod(ms, 1_000)
    return f"{h:02d}:{m:02d}:{s:02d},{ms:03d}"


def main() -> int:
    if len(sys.argv) < 2:
        print("الاستخدام: python make_srt.py <ملف الصوت> [ملف الخروج] [الموديل]")
        return 1
    src = sys.argv[1]
    out = sys.argv[2] if len(sys.argv) > 2 else "subs.srt"
    size = sys.argv[3] if len(sys.argv) > 3 else "medium"

    model = WhisperModel(size, device="cpu", compute_type="int8")
    segments, _info = model.transcribe(src, language="ar", word_timestamps=True, vad_filter=True)

    count = 0
    with open(out, "w", encoding="utf-8") as f:
        for n, seg in enumerate(segments, 1):
            text = seg.text.strip()
            if not text:
                continue
            f.write(f"{n}\n{ts(seg.start)} --> {ts(seg.end)}\n{text}\n\n")
            count += 1
    print(f"تم: {out} ({count} مقطع)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
