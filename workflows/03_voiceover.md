# قالب 3: التعليق الصوتي والتنقية

**المدخل:** `script.md`. **المخرج:** صوت نضيف بمستوى موحّد.

## الخطوات

1. مسوّدة صوتية سريعة للتوقيت (Piper):
```bash
python -m piper -m ar_JO-kareem-medium -f draft.wav < script.txt
```

2. التسجيل الحقيقي بصوت أحمد (الموبايل كافي، في مكان هادي).

3. تنقية (DeepFilterNet):
```bash
deepFilter raw.wav -o cleaned/
```

4. توحيد المستوى (Pedalboard) — الكود في `../Audio/README.md`.

5. التأكد من الطول: `ffprobe -show_entries format=duration cleaned/raw.wav`

## قواعد
- مسوّدة Piper للمراجعة بس. الصوت المنشور صوت أحمد.
- لو الضوضاء عالية جداً، نعيد التسجيل مش نزوّد التنقية.
