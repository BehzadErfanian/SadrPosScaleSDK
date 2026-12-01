# راهنمای شروع سریع — Runtime 0.2.9 / SDK 0.1.5

شرکت مهندسی توزین صدر | Tozin Sadr Engineering

این بسته فقط برای ارزیابی فنی شرکت دریافت‌کننده تهیه شده است. نصاب آزمایشی فاقد امضای دیجیتال است. پیش از ارسال و نصب، تأیید شرکت صدر و پذیرش کتبی شرایط ارزیابی ضروری است. روی سیستم آزمایشگاهی و نه محیط فروش عملیاتی تست کنید. توزیع مجدد مجاز نیست.

[راهنمای نصب تصویری](INSTALL.fa.md) · [C#](CSHARP.fa.md) · [FAQ](FAQ.fa.md) · [عیب‌یابی](TROUBLESHOOTING.fa.md)

## ۱. نصب

[Developer MSI 0.2.9](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases/download/v0.2.9-runtime-preview/SADR-PosScale-Developer-0.2.9-x64.msi) و [SHA256](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases/download/v0.2.9-runtime-preview/SADR-PosScale-Developer-0.2.9-x64.msi.sha256.txt) را دریافت کنید. طبق [راهنمای نصب و ارتقا](INSTALL.fa.md) هش را کنترل کنید و در ویندوز x64 پشتیبانی‌شده نصب کنید. برای ارتقا، کد و DLL/NuGet قبلی را تغییر ندهید. در تب ترازو، مدل، COM و BaudRate واقعی و برای LSG منبع Stable را انتخاب کنید؛ سپس وزن را در نمایشگر بررسی کنید. [جدول مدل‌ها](MODEL-SUPPORT.md). نرم‌افزار شما مستقیماً COM را باز نمی‌کند.

[دانلود SDK ثابت 0.1.5 و نمونه‌ها](SDK-FILES.md).

## ۲. اتصال نرم‌افزار سی‌شارپ

برای پروژه‌های Full .NET Framework 4.x، در Visual Studio به DLL داخل dll/net40 رفرنس بدهید. در Toolbox گروه SADR POS Scale ایجاد کنید، Choose Items را بزنید و در بخش .NET Framework Components با Browse همان DLL را انتخاب کنید. PosScaleComponent را روی فرم بکشید. کامپوننت پایین فرم در Component Tray قرار می‌گیرد. در Properties بخش Events شش رویداد در دسترس است.

در رویداد Shown فرم، posScaleComponent1.StartMonitoring() و در FormClosed متد StopMonitoring() را اجرا کنید. در ReadingReceived از e.IsFresh و e.Kilograms برای نمایش وزن استفاده کنید. وزن نامعتبر را صفر در نظر نگیرید. برای ثبت فروش، وزن معتبر و تازه و در صورت نیاز پایدار را مجدداً دریافت کنید.

پروژه کامل samples/Sadr.PosScale.CSharp.Sample با فایل csproj و DLL مشترک آماده است؛ در Visual Studio سازگار باز کنید. اگر ابزار هدف‌گیری Framework 4.0 نصب نیست، متناسب با پروژه خود به نسخه کامل Framework 4.x موجود تغییر Target دهید. برای .NET جدید، پوشه nuget را به Package Sources اضافه کرده و بسته Sadr.PosScale.Sdk.Compatibility نسخه 0.1.5 را نصب کنید. وابستگی‌ها از NuGet رسمی دریافت می‌شوند. هر دو Target ساخته شده‌اند و نمونه Framework و .NET 10 روی ترازو تست شده‌اند؛ همه نسخه‌های میانی جداگانه آزمایش نشده‌اند.

متدهای عمومی: GetWeightAsync، ZeroAsync، TareAsync، ClearTareAsync، SetManualTareAsync. پارسنگ دستی عدد صحیح ۱ تا ۹۹۹۰ گرم است. فرمان ناموفق یا با نتیجه نامشخص را خودکار تکرار نکنید. نمونه کامل نحوه استفاده از تمام رویدادها و متدها را نشان می‌دهد.

## ۳. اتصال وب

صفحه داخلی سرویس در http://127.0.0.1:18765/ (پورت پیش‌فرض) برای تست اولیه است. نمونه مستقل HTML/JS در samples/Sadr.PosScale.Web.Sample قرار دارد. کلید اتصال را با مجوز لازم از تنظیمات دریافت کنید. Origin دقیق HTTPS نرم‌افزار را ثبت کنید و نمونه را روی وب‌سرور معتبر همراه با پوشه assets اجرا کنید. کلید را در سورس، URL، لاگ یا حافظه دائمی مرورگر نگذارید. این API صرفاً محلی است و نباید روی اینترنت منتشر شود.

مسیرهای API در docs/QUICKSTART.md و راهنمای WEB.md شرح داده شده‌اند. برای استفاده عملی، مجوزهای مرورگر و ارتباط با سخت‌افزار را جداگانه تست کنید.

## ۴. برند و پشتیبانی

نام و لوگوی رسمی صدر در بخش توزین یا تنظیمات اتصال نمایش داده شود. فایل لوگو در assets/brand است. نیازی به درج نام شخص توسعه‌دهنده در UI نیست. مشکلات را با ذکر نسخه SDK، Runtime، Target Framework و مراحل بازتولید به نماینده فنی صدر اطلاع دهید؛ کلید اتصال را ارسال نکنید.

شرایط پیشنهادی ارزیابی در docs/EVALUATION.md است و قبل از ارسال نیازمند تأیید شرکت صدر و پذیرش کتبی دریافت‌کننده است. این نسخه به‌صورت عمومی برای ارزیابی فنی مجاز منتشر شده است و انتشار تولیدی نیست.

The verified DLL/XML, NuGet, samples and brand assets are in the repository. See [SDK files](SDK-FILES.md). Obtain the Developer Runtime separately from [Releases](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases), subject to authorization. The original ZIP remains historical.

## Support / خدمات و پشتیبانی

Tozin Sadr Engineering — شرکت مهندسی توزین صدر

021-91090644 | [sadrgroup.ir](https://sadrgroup.ir)
