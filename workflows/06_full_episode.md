# قالب 6: الحلقة كاملة من أوله لآخره

**المدخل:** موضوع. **المخرج:** فيديو نهائي + ثمبنيل + ملف ترجمة.

## التسلسل

| # | الخطوة | الأداة | المخرج |
|---|---|---|---|
| 1 | أفكار | Ollama | `ideas.md` |
| 2 | بحث | SearXNG + Crawl4AI + MarkItDown + STORM | `refs/`, `research/` |
| 3 | سكربت | Ollama + Outlines | `script.json`, `script.md` |
| 4 | صوت | Piper (مسوّدة) → تسجيل → DeepFilterNet → Pedalboard | `voice.wav` |
| 5 | تفريغ وتوقيت | faster-whisper | `subs.srt` |
| 6 | صور | ComfyUI / Diffusers / rembg / Pillow | `thumb.jpg`, `assets/` |
| 7 | مونتاج | MoviePy | `final.mp4` |
| 8 | ترجمة وحرق | pyVideoTrans + FFmpeg | `final_subs.mp4` |
| 9 | فحص | مشاهدة كاملة + فحص الثمبنيل | قرار النشر |

## أوامر سريعة
```bash
make transcribe FILE=voice.wav
make shorts FILE=final.mp4
make subs FILE=final.mp4 SRT=subs.srt
make thumb IMG=assets/base.png
```

## قواعد النشر
- مفيش نشر من غير مراجعة بشرية كاملة.
- كل رقم في السكربت له مصدر في `refs/facts.md`.
- الأصل (سكربت + صوت + ترجمة) بيتحفظ في `content/<slug>/` قبل التصدير.
