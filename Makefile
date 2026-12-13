# قوالب تشغيل جاهزة — كل هدف هنا أداة واحدة، والمتطلبات في README الرئيسي.
# الاستخدام: make <target> FILE=path/to/input
# كل الأوامر دي بتفترض إن الأدوات متسطّبة (ffmpeg / faster-whisper / Pillow / deepfilternet).

SHELL := /bin/bash
MODEL ?= medium
FONT  ?=
TEXT  ?=

.PHONY: help audio srt shorts subs thumb clean-audio

help:
	@echo "make audio   FILE=in.mp4              # استخراج الصوت للتفريغ"
	@echo "make srt     FILE=audio.wav           # تفريغ وبناء subs.srt (faster-whisper)"
	@echo "make subs    FILE=in.mp4 SRT=subs.srt # حرق الترجمة في الفيديو"
	@echo "make shorts  FILE=in.mp4              # نسخة 9:16 (1080x1920)"
	@echo "make thumb   IMG=base.png TEXT='...' FONT=font.ttf   # ثمبنيل 1280x720"
	@echo "make clean-audio FILE=raw.wav         # إزالة ضوضاء (deepfilternet)"

audio:
	@test -n "$(FILE)" || (echo "محتاج FILE="; exit 1)
	ffmpeg -y -i "$(FILE)" -vn -ac 1 -ar 16000 audio.wav

srt:
	@test -n "$(FILE)" || (echo "محتاج FILE="; exit 1)
	python Audio/make_srt.py "$(FILE)" subs.srt $(MODEL)

subs:
	@test -n "$(FILE)" -a -n "$(SRT)" || (echo "محتاج FILE= و SRT="; exit 1)
	ffmpeg -y -i "$(FILE)" -vf "subtitles=$(SRT):force_style='FontSize=22,Outline=2'" -c:a copy out_subs.mp4

shorts:
	@test -n "$(FILE)" || (echo "محتاج FILE="; exit 1)
	ffmpeg -y -i "$(FILE)" -vf "crop=ih*9/16:ih,scale=1080:1920" -c:a copy out_916.mp4

# ملاحظة: النص العربي على الصورة محتاج خط عربي (FONT=path/to/arabic.ttf)
# و Pillow متبني بـ libraqm عشان الحروف تتوصل صح.
thumb:
	@test -n "$(IMG)" || (echo "محتاج IMG="; exit 1)
	python -c "from PIL import Image, ImageDraw, ImageFont; \
i = Image.open('$(IMG)').convert('RGB').resize((1280, 720)); \
f = ImageFont.truetype('$(FONT)', 72) if '$(FONT)' else ImageFont.load_default(); \
ImageDraw.Draw(i).text((60, 60), '$(TEXT)', fill='white', font=f); \
i.save('thumb.jpg', quality=90)"

clean-audio:
	@test -n "$(FILE)" || (echo "محتاج FILE="; exit 1)
	deepFilter "$(FILE)" -o cleaned/
