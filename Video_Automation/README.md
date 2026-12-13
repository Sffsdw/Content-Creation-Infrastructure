# Video_Automation — مونتاج وترجمات

## الأدوات

### 1. FFmpeg — LGPL-2.1+ (بعض البنّاءات بتطلع GPL-2.0)
https://github.com/FFmpeg/FFmpeg

الأساس: قص، دمج، ترميز، تحويل مقاس، حرق ترجمات، استخراج صوت.
**استخدامنا:** كل خطوات المونتاج الآلي، وحرق الترجمة في الفيديو النهائي.

```bash
# 9:16 ليوتيوب شورتس / ريلز
ffmpeg -i in.mp4 -vf "crop=ih*9/16:ih,scale=1080:1920" -c:a copy out_916.mp4

# استخراج الصوت للتفريغ
ffmpeg -i in.mp4 -vn -ac 1 -ar 16000 audio.wav

# حرق ترجمة SRT
ffmpeg -i in.mp4 -vf "subtitles=subs.srt:force_style='FontSize=22,Outline=2'" -c:a copy out_subs.mp4
```

### 2. MoviePy — MIT
https://github.com/Zulko/moviepy

مونتاج بالكود: تجميع مقاطع، نصوص متحركة، تزامن صوت.
**استخدامنا:** بناء الفيديو كامل من قائمة مقاطع + تعليق صوتي + نص في سكربت واحد يتكرر.

```python
from moviepy import VideoFileClip, concatenate_videoclips
clips = [VideoFileClip("a.mp4"), VideoFileClip("b.mp4")]
concatenate_videoclips(clips, method="compose").write_videofile("final.mp4")
```

### 3. pyVideoTrans — GPL-3.0
https://github.com/jianchang512/pyvideotrans

ترجمة الفيديو، عمل ملف ترجمة، ودبلجة بصوت.
**استخدامنا:** نسخة إنجليزية أو مترجمة من فيديو عربي، مع ترجمة مدمجة.

```bash
git clone https://github.com/jianchang512/pyvideotrans && cd pyvideotrans
pip install -r requirements.txt
python sp.py
```

## ترتيب الشغل

```
تفريغ (Audio/faster-whisper) → ترجمة (pyVideoTrans) → مونتاج (MoviePy) → تصدير وحرق الترجمة (FFmpeg)
```

القوالب: `../workflows/04_subtitles.md` و `../workflows/06_full_episode.md`
