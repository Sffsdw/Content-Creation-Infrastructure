# قوالب تشغيل جاهزة — كل هدف هنا أداة واحدة، والمتطلبات في README الرئيسي.
# الاستخدام: make <target> FILE=path/to/input

SHELL := /bin/bash

.PHONY: help audio srt shorts subs thumb clean-audio

help:
	@echo "make audio   FILE=in.mp4        # استخراج الصوت للتفريغ"
	@echo "make srt     FILE=audio.wav     # تفريغ بتوقيت كل كلمة (faster-whisper)"
	@echo "make subs    FILE=in.mp4 SRT=subs.srt  # حرق الترجمة"
	@echo "make shorts  FILE=in.mp4        # نسخة 9:16"
	@echo "make thumb   IMG=base.png TEXT='العنوان'  # ثمبنيل 1280x720"
	@echo "make clean-audio FILE=raw.wav   # إزالة ضوضاء"

audio:
	@test -n "$(FILE)" || (echo "محتاج FILE="; exit 1)
	ffmpeg -y -i "$(FILE)" -vn -ac 1 -ar 16000 audio.wav

srt:
	@test -n "$(FILE)" || (echo "محتاج FILE="; exit 1)
	python -c "from faster_whisper import WhisperModel; \
m=WhisperModel('medium', device='cpu', compute_type='int8'); \
s,i=m.transcribe('$(FILE)', language='ar', word_timestamps=True); \
o=open('subs.srt','w',encoding='utf-8'); \
[o.write(f'{n}\n{__import__(\"datetime\").timedelta(seconds=x.start)} --> {__import__(\"datetime\").timedelta(seconds=x.end)}\n{x.text.strip()}\n\n') for n,x in enumerate(s,1)]; o.close()"

subs:
	@test -n "$(FILE)" -a -n "$(SRT)" || (echo "محتاج FILE= و SRT="; exit 1)
	ffmpeg -y -i "$(FILE)" -vf "subtitles=$(SRT):force_style='FontSize=22,Outline=2'" -c:a copy out_subs.mp4

shorts:
	@test -n "$(FILE)" || (echo "محتاج FILE="; exit 1)
	ffmpeg -y -i "$(FILE)" -vf "crop=ih*9/16:ih,scale=1080:1920" -c:a copy out_916.mp4

thumb:
	@test -n "$(IMG)" || (echo "محتاج IMG="; exit 1)
	python -c "from PIL import Image,ImageDraw; i=Image.open('$(IMG)').convert('RGB').resize((1280,720)); \
ImageDraw.Draw(i).text((60,60),'$(TEXT)',fill='white'); i.save('thumb.jpg',quality=90)"

clean-audio:
	@test -n "$(FILE)" || (echo "محتاج FILE="; exit 1)
	deepFilter "$(FILE)" -o cleaned/
