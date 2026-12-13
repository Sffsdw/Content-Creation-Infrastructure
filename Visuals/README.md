# Visuals — توليد صور، إزالة خلفيات، معالجة

## الأدوات

### 1. ComfyUI — GPL-3.0
https://github.com/Comfy-Org/ComfyUI

توليد صور بخطوات مترابطة، وكل خطوة تتخزن كملف وتتكرر بنفس النتيجة.
**استخدامنا:** بانرات وثمبنيلات وأشكال شرح متكررة بنفس الستايل.

```bash
git clone https://github.com/Comfy-Org/ComfyUI && cd ComfyUI
pip install -r requirements.txt
python main.py
```

### 2. Diffusers — Apache-2.0
https://github.com/huggingface/diffusers

توليد وتعديل صور بالكود مباشرة، بدون واجهة.
**استخدامنا:** توليد مجموعة صور دفعة واحدة بسكربت واحد.

```python
from diffusers import AutoPipelineForText2Image
pipe = AutoPipelineForText2Image.from_pretrained("stabilityai/sd-turbo", torch_dtype="auto")
pipe("a clean desk with a notebook, soft light").images[0].save("out.png")
```

ملاحظة: موديلات الصور نفسها لها رخص منفصلة عن الكود. قبل استخدام أي موديل في محتوى منشور، نتأكد من رخصة الموديل.

### 3. Stable Diffusion WebUI — AGPL-3.0
https://github.com/AUTOMATIC1111/stable-diffusion-webui

واجهة ويب بسيطة لتوليد الصور بدل الأوامر.
**استخدامنا:** تجارب سريعة بدون كود.

```bash
git clone https://github.com/AUTOMATIC1111/stable-diffusion-webui && cd stable-diffusion-webui
./webui.sh
```

### 4. rembg — MIT
https://github.com/danielgatis/rembg

إزالة الخلفية من صورة.
**استخدامنا:** فصل أحمد أو أي عنصر عن الخلفية وتركيبه على خلفية تانية.

```bash
pip install "rembg[cli]"
rembg i input.jpg output.png
```

### 5. Pillow — MIT-CMU (HPND)
https://github.com/python-pillow/Pillow

قص، تصغير، تدوير، كتابة نص على الصورة، تجهيز الثمبنيل بمقاسات المنصات.
**استخدامنا:** الثمبنيل النهائي (1280×720 ليوتيوب) وكتابة العنوان بخط واضح.

```python
from PIL import Image, ImageDraw, ImageFont
img = Image.open("base.png").convert("RGB")
img = img.resize((1280, 720))
d = ImageDraw.Draw(img)
d.text((60, 60), "عنوان الفيديو", fill="white", font=ImageFont.truetype("font.ttf", 72))
img.save("thumb.jpg", quality=90)
```

## ترتيب الشغل

```
ComfyUI / Diffusers (صورة) → rembg (خلفية شفافة) → Pillow (مقاس + نص) → Video_Automation (تركيب في الفيديو)
```

القوالب: `../workflows/05_visuals_thumbnail.md`
