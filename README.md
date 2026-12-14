# Transformers: Dark of the Moon HD — Android 17 (API 37) 3D Remake

بازسازی کامل از صفر با **Kotlin + OpenGL ES 3.0/3.2**، سازگار با **اندروید ۱۷ به بالا (`compileSdk = 37`, `targetSdk = 37`)** همراه با ۹ ترک موسیقی اصلی MP3 و آیکون‌های استخراج‌شده از فایل `.sis`.

## روش ۱: ساخت خودکار APK روی گیت‌هاب (بدون نیاز به نصب Android Studio)
1. یک ریپوزیتوری جدید در GitHub بسازید.
2. **تمام محتویات داخل پوشه `DotmAndroid17`** (از جمله پوشه مخفی `.github`) را در ریشهٔ ریپوزیتوری آپلود/پوش کنید.
3. وارد تب **Actions** در گیت‌هاب شوید؛ ورک‌فلو `Build Transformers DOTM HD APKs` به‌صورت خودکار اجرا می‌شود (یا می‌توانید دکمه **Run workflow** را بزنید).
4. پس از حدود ۲ دقیقه، در پایین صفحهٔ اجرای موفق، از بخش **Artifacts** فایل `Transformers-DOTM-HD-APKs` را دانلود کنید که شامل هر دو APK آمادهٔ نصب است:
   - `Transformers-DOTM-HD-Universal-A8-to-A17.apk` (`minSdk = 26`, `targetSdk = 37` — قابل نصب روی اندروید ۸ تا ۱۷ و بالاتر)
   - `Transformers-DOTM-HD-Android17-Only.apk` (`minSdk = 37`, `targetSdk = 37` — اختصاصی اندروید ۱۷ به بالا)

## روش ۲: ساخت در Android Studio یا ویندوز
- پوشه `DotmAndroid17` را در Android Studio (دارای Android 17 / API 37 SDK) باز کرده و `Build -> Build APK(s)` بزنید، یا فایل `build_apk.bat` را اجرا کنید.
