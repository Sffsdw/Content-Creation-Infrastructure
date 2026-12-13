# قالب 2: حزمة البحث

**المدخل:** موضوع أو سؤال. **المخرج:** مجلد مراجع + ملخص بأرقام ومصادرها.

## الخطوات

1. بحث نظيف (SearXNG):
```bash
# بعد تشغيل SearXNG محلياً على المنفذ 8080
curl "http://localhost:8080/search?q=<الموضوع>&format=json" | jq -r '.results[] | "\(.title)\n\(.url)\n"'
```

2. سحب المحتوى (Crawl4AI):
```bash
crwl "<الرابط>" -o markdown > refs/01.md
```

3. تحويل الملفات (MarkItDown):
```bash
markitdown paper.pdf > refs/paper.md
```

4. مسودة بمصادر (STORM):
```bash
python run_storm_wiki_gpt.py --topic "<الموضوع>" --output_dir research/
```

5. قاعدة صارمة: كل رقم أو ادعاء في السكربت لازم له سطر في `refs/facts.md` فيه المصدر. اللي مالوش مصدر يتشال.

## المخرج
- `refs/*.md` — النصوص المسحوبة.
- `refs/facts.md` — الأرقام والادعاءات ومصادرها.
- `research/` — مسودة STORM.
