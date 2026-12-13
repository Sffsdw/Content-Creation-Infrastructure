# Audio — تعليق صوتي، تنقية، تفريغ

## الأدوات

### 1. Piper (piper1-gpl) — GPL-3.0
https://github.com/OHF-Voice/piper1-gpl

تعليق صوتي محلي، سريع، بدون إنترنت ولا حساب. فيه أصوات عربي.
**استخدامنا:** تحويل السكربت لصوت تعليق مبدئي نسمعه ونظبط الإيقاع قبل التسجيل النهائي.

```bash
pip install piper-tts
python -m piper.download_voices ar_JO-kareem-medium
echo "جملة تجربة" | python -m piper -m ar_JO-kareem-medium -f out.wav
```

ملاحظة: نطق العربي في الأصوات المفتوحة مش زي البشري. الصوت ده للمراجعة والمسوّدة، والتسجيل النهائي بصوت أحمد.

### 2. DeepFilterNet — MIT أو Apache-2.0 (مزدوجة)
https://github.com/Rikorose/DeepFilterNet

بيشيل ضوضاء الخلفية (مروحة، شارع، صدى غرفة) ويحسّن وضوح الكلام.
**استخدامنا:** تنقية تسجيل الموبايل قبل المونتاج.

```bash
pip install deepfilternet
deepFilter input.wav -o cleaned/
```

### 3. Pedalboard — GPL-3.0
https://github.com/spotify/pedalboard

معالجة صوت بالكود: تطبيع المستوى، EQ، ضغط، فلتر.
**استخدامنا:** توحيد مستوى الصوت بين المقاطع قبل المونتاج.

```python
from pedalboard import Pedalboard, Compressor, Gain
from pedalboard.io import AudioFile
with AudioFile("in.wav") as f:
    audio = f.read(f.frames)
board = Pedalboard([Compressor(threshold_db=-18, ratio=3), Gain(gain_db=2)])
with AudioFile("out.wav", "w", samplerate=44100, num_channels=audio.shape[0]) as f:
    f.write(board(audio, 44100))
```

### 4. Whisper — MIT
https://github.com/openai/whisper

تفريغ صوتي متعدد اللغات.
**استخدامنا:** تفريغ التسجيلات الطويلة، وعمل نص للفيديو.

```bash
pip install openai-whisper
whisper audio.mp3 --model medium --language ar --output_format srt
```

### 5. faster-whisper — MIT
https://github.com/SYSTRAN/faster-whisper

نفس التفريغ بسرعة أعلى وذاكرة أقل، ومع **توقيت لكل كلمة**.
**استخدامنا:** الأساس في خط الترجمة، لأن التوقيت لكل كلمة هو اللي يخلي الترجمة تطلع مظبوطة.

سكربت جاهز في المستودع بيبني ملف SRT صحيح من غير كود في الطرفية:

```bash
python Audio/make_srt.py audio.wav subs.srt medium
```

```python
from faster_whisper import WhisperModel
model = WhisperModel("medium", device="cpu", compute_type="int8")
segments, info = model.transcribe("audio.mp3", language="ar", word_timestamps=True)
for s in segments:
    print(s.start, s.end, s.text)
```

## ترتيب الشغل

```
سكربت → Piper (مسوّدة صوت) → تسجيل أحمد الحقيقي → DeepFilterNet (تنقية) → Pedalboard (مستوى) → faster-whisper (توقيت)
```

القوالب: `../workflows/03_voiceover.md` و `../workflows/04_subtitles.md`
