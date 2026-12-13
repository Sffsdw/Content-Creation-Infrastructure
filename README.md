# Content-Creation-Infrastructure

بنية تحتية مجانية بالكامل لصناعة المحتوى: توليد أفكار، بحث، كتابة سكربت، صوت، صورة، ومونتاج آلي.

كل الأدوات هنا **مفتوحة المصدر** وبرخص حرة (MIT / Apache-2.0 / GPL). مفيش أداة مدفوعة، ومفيش أي API بمقابل، ومفيش أي مفتاح أو سر مخزّن في المستودع.

آخر تحقق من وجود كل أداة وحالتها ورخصتها: **13 ديسمبر 2026**.

---

## المتطلبات (اقرأ ده الأول)

- الأدوات دي بتشتغل على **كمبيوتر** (لينكس أو ويندوز) فيه Python 3.10+ و FFmpeg. مش بتشتغل على موبايل.
- البديل لو مفيش كمبيوتر: جهاز سحابي مجاني بموارد محدودة، أو تشغيل الأدوات الخفيفة بس (Pillow، ffmpeg، piper).
- مفيش أي أداة هنا محتاجة كارت أو اشتراك. كلها تنزيل مباشر من GitHub.

---

## الخريطة

| المجلد | بيعمل إيه | الأدوات |
|---|---|---|
| `Scripts/` | أفكار، بحث، كتابة سكربت | Ollama، STORM، Crawl4AI، MarkItDown، SearXNG، Outlines |
| `Audio/` | تعليق صوتي، تنقية، تفريغ | Piper، DeepFilterNet، Pedalboard، Whisper، faster-whisper |
| `Visuals/` | صور، إزالة خلفيات، معالجة | ComfyUI، Diffusers، SD WebUI، rembg، Pillow |
| `Video_Automation/` | مونتاج وترجمات | FFmpeg، MoviePy، pyVideoTrans |
| `workflows/` | قوالب تشغيل جاهزة | خطوات مرتّبة قابلة للتنفيذ |

---

## إزاي بيشتغلوا مع بعض (خط الإنتاج)

```
فكرة  →  بحث  →  سكربت  →  تعليق صوتي  →  تفريغ وتوقيت  →  صور/ثمبنيل  →  مونتاج وترجمات
Scripts           Scripts      Audio            Audio              Visuals        Video_Automation
```

1. **الفكرة والسكربت**: Ollama بيولّد أفكار، STORM و Crawl4AI و MarkItDown بيجمعوا المادة، Outlines بيخلّي المخرج JSON منظّم (عنوان، هوك، مشاهد).
2. **الصوت**: السكربت يتقرأ بـ Piper (تعليق صوتي مجاني)، يتنضّف بـ DeepFilterNet، يتظبط بـ Pedalboard، ويتفرّغ بـ faster-whisper لو عايزين توقيت كل كلمة.
3. **الصورة**: ComfyUI أو Diffusers للصور، rembg يشيل الخلفية، Pillow يظبط المقاسات والثمبنيل.
4. **الفيديو**: FFmpeg يقص ويدمج ويحرق الترجمة، MoviePy يعمل المونتاج بالكود، pyVideoTrans يترجم ويدبلج.

كل خطوة في `workflows/` فيها الأوامر جاهزة للنسخ.

---

## جدول الأدوات الكامل

### Scripts/

| الأداة | الرخصة | بتعمل إيه | المصدر |
|---|---|---|---|
| Ollama | MIT | تشغيل موديلات لغوية محلياً على جهازك (أفكار، سكربتات، إعادة صياغة) | https://github.com/ollama/ollama |
| STORM | MIT | بحث متعدد المصادر وبناء مسودة مقال/سكربت من مراجع | https://github.com/stanford-oval/storm |
| Crawl4AI | Apache-2.0 | كشط صفحات الويب وتحويلها لـ Markdown نضيف للبحث | https://github.com/unclecode/crawl4ai |
| MarkItDown | MIT | تحويل PDF وWord وPowerPoint والصور إلى Markdown | https://github.com/microsoft/markitdown |
| SearXNG | AGPL-3.0 | محرك بحث مجمّع تشغّله بنفسك (بدون إعلانات أو تتبّع) | https://github.com/searxng/searxng |
| Outlines | Apache-2.0 | إجبار الموديل يخرج JSON بشكل محدّد مسبقاً (أفكار، مشاهد، عناوين) | https://github.com/dottxt-ai/outlines |

### Audio/

| الأداة | الرخصة | بتعمل إيه | المصدر |
|---|---|---|---|
| Piper (piper1-gpl) | GPL-3.0 | تعليق صوتي محلي بدون إنترنت ولا حساب | https://github.com/OHF-Voice/piper1-gpl |
| DeepFilterNet | MIT أو Apache-2.0 (مزدوجة) | إزالة ضوضاء الخلفية وتحسين وضوح الصوت | https://github.com/Rikorose/DeepFilterNet |
| Pedalboard | GPL-3.0 | معالجة صوت بالكود: EQ، ضغط، تطبيع مستوى الصوت | https://github.com/spotify/pedalboard |
| Whisper | MIT | تفريغ صوتي متعدد اللغات | https://github.com/openai/whisper |
| faster-whisper | MIT | نفس التفريغ أسرع، ومع توقيت لكل كلمة (مهم للترجمة) | https://github.com/SYSTRAN/faster-whisper |

### Visuals/

| الأداة | الرخصة | بتعمل إيه | المصدر |
|---|---|---|---|
| ComfyUI | GPL-3.0 | توليد صور بخطوات مترابطة قابلة للحفظ وإعادة الاستخدام | https://github.com/Comfy-Org/ComfyUI |
| Diffusers | Apache-2.0 | توليد وتعديل صور بالكود (Python) | https://github.com/huggingface/diffusers |
| Stable Diffusion WebUI | AGPL-3.0 | واجهة ويب سهلة لتوليد الصور | https://github.com/AUTOMATIC1111/stable-diffusion-webui |
| rembg | MIT | إزالة خلفية الصور بضغطة | https://github.com/danielgatis/rembg |
| Pillow | MIT-CMU (HPND) | قص، تصغير، كتابة نص، تجهيز الثمبنيل | https://github.com/python-pillow/Pillow |

### Video_Automation/

| الأداة | الرخصة | بتعمل إيه | المصدر |
|---|---|---|---|
| FFmpeg | LGPL-2.1+ (بعض البنّاءات GPL-2.0) | أساس كل حاجة: قص، دمج، ترميز، حرق ترجمات، تحويل مقاسات | https://github.com/FFmpeg/FFmpeg |
| MoviePy | MIT | مونتاج بالكود: تجميع مقاطع، نص متحرك، صوت | https://github.com/Zulko/moviepy |
| pyVideoTrans | GPL-3.0 | ترجمة الفيديو وعمل ترجمات ودبلجة | https://github.com/jianchang512/pyvideotrans |

---

## قواعد المستودع

- أدوات مجانية مفتوحة المصدر بس. مفيش اشتراك ولا API بمقابل.
- مفيش أي مفتاح أو توكن أو باسورد في أي ملف هنا. لو أداة محتاجة مفتاح، بنستخدم البديل المحلي.
- قبل ما نضيف أداة جديدة: نتأكد إنها موجودة، لسه بتتحدّث، ورخصتها حرة، ونسجّل الرخصة والمصدر في الجداول فوق.
- كل أداة مسجّلة بتاريخ آخر تحقق. لو عدّى وقت طويل، نعيد التحقق قبل الاستخدام.

---

## الحالة

- ✅ المستودع مبني بالهيكل الكامل.
- ⏳ لسه محتاج جهاز كمبيوتر لتثبيت وتشغيل الأدوات فعلياً.
- ⏳ تجربة كل أداة على مادة حقيقية أول مرة قبل الاعتماد عليها في إنتاج.
