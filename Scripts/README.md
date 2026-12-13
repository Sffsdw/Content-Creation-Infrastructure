# Scripts — أفكار، بحث، كتابة سكربتات

## الأدوات

### 1. Ollama — MIT
https://github.com/ollama/ollama

بيشغّل موديلات لغوية مفتوحة على جهازك بدون إنترنت وبدون فلوس.
**استخدامنا:** توليد 10 أفكار فيديو، تحويل فكرة لهيكل سكربت، إعادة صياغة جملة صعبة.

```bash
# تنزيل (لينكس)
curl -fsSL https://ollama.com/install.sh | sh
ollama pull llama3.1:8b
ollama run llama3.1:8b "اكتب 10 أفكار فيديو قصير عن تنظيم الوقت لطالب جامعي"
```

### 2. STORM — MIT
https://github.com/stanford-oval/storm

بياخد موضوع، يدوّر في مصادر متعددة، ويطلع مسودة منظمة بمصادر.
**استخدامنا:** تجميع مادة علمية قبل كتابة سكربت، والتأكد إن الأرقام والادعاءات لها مصدر.

```bash
git clone https://github.com/stanford-oval/storm && cd storm
pip install -r requirements.txt
python examples/storm_examples/run_storm_wiki_gpt.py --topic "أثر النوم على الذاكرة"
```

### 3. Crawl4AI — Apache-2.0
https://github.com/unclecode/crawl4ai

بيكشط صفحة أو مجموعة صفحات ويحوّلها لـ Markdown نضيف يصلح كمرجع.
**استخدامنا:** سحب مقالات ومراجع للبحث، وسحب تفاصيل من صفحات مش بتنسخ بسهولة.

```bash
pip install crawl4ai
crwl https://example.com/article -o markdown
```

### 4. MarkItDown — MIT
https://github.com/microsoft/markitdown

بيحوّل PDF وWord وPowerPoint وExcel والصور لنص Markdown.
**استخدامنا:** تحويل ورقة بحثية PDF لنص قابل للبحث والاقتباس.

```bash
pip install markitdown[all]
markitdown paper.pdf > paper.md
```

### 5. SearXNG — AGPL-3.0
https://github.com/searxng/searxng

محرك بحث مجمّع تشغّله بنفسك، بيرجّع نتايج من محركات كتير بدون تتبّع.
**استخدامنا:** بحث نظيف من غير إعلانات ولا حجب، ونتايج نقدر نأرشفها.

```bash
git clone https://github.com/searxng/searxng && cd searxng
# التشغيل عبر Docker (الطريقة الرسمية الموصى بها)
docker compose up -d
```

### 6. Outlines — Apache-2.0
https://github.com/dottxt-ai/outlines

بيجبر الموديل يخرج JSON أو قيمة بشكل محدّد مسبقاً (schema)، فمفيش ردود مبهمة.
**استخدامنا:** مخرج منظم زي `{"عنوان": ..., "هوك": ..., "مشاهد": [...]}` يغذّي باقي الخط.

```bash
pip install outlines
```

## ترتيب الشغل

1. Ollama يطلّع 10 أفكار خام.
2. اختيار فكرة واحدة → SearXNG و Crawl4AI و MarkItDown يجمعوا مادة.
3. STORM يبني مسودة بمصادر.
4. Ollama يحوّلها سكربت بالعامية، و Outlines يخرجها JSON منظّم للمرحلة اللي بعدها.

القوالب الجاهزة: `../workflows/01_idea_to_script.md` و `../workflows/02_research_pack.md`
