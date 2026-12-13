# قالب 4: التفريغ والترجمة

**المدخل:** صوت أو فيديو. **المخرج:** `subs.srt` + فيديو بترجمة محروقة.

## الخطوات

1. استخراج الصوت (FFmpeg):
```bash
ffmpeg -i in.mp4 -vn -ac 1 -ar 16000 audio.wav
```

2. تفريغ بتوقيت كل كلمة (faster-whisper) بالسكربت الجاهز:
```bash
python Audio/make_srt.py audio.wav subs.srt medium
```
النتيجة SRT بصيغة `HH:MM:SS,mmm`، والموديل ممكن يتغيّر من `medium` لـ `small` لو الجهاز ضعيف.

3. مراجعة بشرية للـ SRT: الأسماء والمصطلحات والأرقام، وتقسيم السطور الطويلة.

4. ترجمة (لو مطلوبة) بـ pyVideoTrans، مع الحفاظ على توقيت المصدر.

5. حرق الترجمة (FFmpeg):
```bash
ffmpeg -i in.mp4 -vf "subtitles=subs.srt:force_style='FontSize=22,Outline=2'" -c:a copy out_subs.mp4
```

## قواعد
- التفريغ الآلي للعربي المصري فيه أخطاء. المراجعة البشرية إجبارية قبل النشر.
- ملف الترجمة يتحفظ في `content/<slug>/subs.srt` كأصل قابل للتعديل.
