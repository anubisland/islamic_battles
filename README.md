# Islamic Battles Atlas

موسوعة تفاعلية عربية عن 15 معركة إسلامية كبرى، مبنية من الملفات المصدرية
المرفقة. الشاشة الرئيسية تعرض كارت مقدمة ثم كروت المعارك، وكل كارت يفتح
دراسة تفصيلية تشمل الأسباب، الأحداث، الخطة، الشخصيات، النتائج، الدروس،
نص الراوي، وخريطة تكتيكية مرئية.

## التشغيل

افتح `index.html` في المتصفح مباشرة. لا توجد خطوة بناء ولا يحتاج المشروع إلى
خادم محلي.

يمكن فتح معركة مباشرة بهذه الصيغة:

```text
index.html?battle=13
```

## الملفات

- `index.html` - التطبيق كاملًا (الهيكل والتصميم والبيانات والسكربت مضمّنة فيه)، وهو ما يُنشر.
- `manifest.json`, `icons/` - ملفات تطبيق الويب (PWA).
- `audio/` - ملفات الراوي الصوتي MP3 حسب الصوت واللغة (`audio/<voice>/<ar|en>/...`).
- `generate_voices.py`, `generate-audio.py` - سكربتات توليد ملفات الصوت.
- `script.js`, `styles.css`, `data.js` - نسخة قديمة منفصلة غير مستخدمة في النشر.
- `output/playwright/` - لقطات فحص بصري محلية.

## Hosting

- Live: https://battles.elwazir.org/ (self-hosted). Deploy with `scripts/deploy_elwazir.sh`.
- Deploy: `scripts/deploy_elwazir.sh` copies `index.html`, `manifest.json`, `icons/` and `audio/` and rsyncs them to the server (needs SSH access).
- Run locally: `python3 -m http.server` in the repo root, then open http://localhost:8000/ (narration MP3s need HTTP, not `file://`).
- GitHub Pages deployment is unchanged.
