# مهامي اليومية – وحدة تكنولوجيا المعلومات (القسم الصباحي)

الموقع يُستضاف على **GitHub Pages**، ويستخدم **Supabase** لتسجيل الدخول (بالبريد وكلمة المرور) ولحفظ المهام.

## الملفات
| الملف | الوظيفة |
|---|---|
| `index.html` | الموقع كاملاً |
| `supabase-config.js` | رابط مشروعك ومفتاحه — **يجب تعديله** |
| `setup.sql` | ينشئ جدول المهام وقواعد الحماية — يُلصق في SQL Editor |

## Supabase
1. أنشئ مشروعاً: **New project**، ثم اختر اسماً وكلمة مرور لقاعدة البيانات ومنطقة قريبة.
2. افتح **SQL Editor** وأنشئ **New query**، والصق محتوى `setup.sql`، ثم اضغط **Run**.
3. من **Project Settings > API** (أو **Data API** و **API Keys**) انسخ **Project URL** والمفتاح **anon public** (أو **Publishable key**) وضعهما في `supabase-config.js`.
4. من **Authentication > URL Configuration**، ضع في **Site URL** رابط موقعك على GitHub، وأضفه أيضاً في **Redirect URLs**.
5. (اختياري) لإلغاء رسالة تأكيد البريد: من **Authentication > Sign In / Providers > Email** أوقف **Confirm email**.

> المفتاح anon / publishable يجوز وضعه في مستودع عام. **لا تضع أبداً المفتاح service_role أو secret.**

## GitHub Pages
1. أنشئ مستودعاً عاماً (Public) باسم `it-tasks`.
2. ارفع الملفات عبر **uploading an existing file**، ثم اضغط **Commit changes**.
3. من **Settings > Pages**، اختر **Deploy from a branch**، ثم `main` و `/ (root)`، واضغط **Save**.
4. الرابط: `https://اسمك.github.io/it-tasks/`

## التجربة محلياً
```bash
python -m http.server 8000
```
ثم افتح `http://localhost:8000`
