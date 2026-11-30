# Delphi / Object Pascal — نمونه آزمایشی 0.1.5

[English](DELPHI.md) · [سورس نمونه](../samples/Sadr.PosScale.Delphi.Sample/README.md) · [دانلود Runtime](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases/tag/v0.1.5-preview)

**آزمایشی — هنوز کامپایل یا تست نشده است.** این نمونه برای ارزیابی مجاز و دریافت بازخورد توسعه‌دهندگان ارائه می‌شود. کامپایلر Delphi در محیط تست صدر در دسترس نبود. هدف پیشنهادی Delphi/RAD Studio 10.4 Sydney یا جدیدتر و VCL ویندوز (Win32/Win64) است؛ سازگاری هیچ IDE یا Target برای این نمونه تأیید نشده و ممکن است اصلاحات RTL/Compiler لازم باشد.

## روش اتصال

Unit بومی SadrScaleClient.pas از HTTP API محلی و RTL دلفی استفاده می‌کند؛ DLL دات‌نت، COM Interop و دسترسی مستقیم سریال لازم نیست. [Runtime](INSTALL.fa.md) روی همان PC متصل به ترازو نصب شود. کلید نصب را از تنظیمات مجاز دریافت کنید. از Proxy یا انتشار API روی اینترنت استفاده نکنید؛ Token در سورس یا گزارش خطا قرار نگیرد.

## ساخت و تست

1. فایل samples/Sadr.PosScale.Delphi.Sample/SadrDelphiChecks.dpr را باز و Build/Run کنید. این تست Console بدون ارتباط شبکه، پردازش JSON، صفر معتبر، وزن منقضی، قطع اتصال، نوع داده نامعتبر و ورودی پارسنگ را بررسی می‌کند.
2. SadrDelphiSample.dpr را باز و به‌عنوان VCL ویندوز Build کنید. فرم MainForm.dfm قابل ویرایش در Designer است. لوگوی SadrLogo.png از assets/brand بسته ZIP را کنار EXE کپی کنید.
3. روی سیستم آزمایشگاهی مجاز، پورت واقعی (پیش‌فرض 18765) و Token را در فیلد ماسک‌شده وارد کنید و Connect بزنید.
4. دریافت وزن، پایداری، Zero، Tare، Clear Tare، Manual Tare (عدد صحیح گرم 1–9990)، قطع و وصل، حذف وزن منقضی و بستن برنامه در زمان درخواست را بررسی کنید. Win32 و Win64 جداگانه آزموده شوند.

## متدها

TSadrScaleClient.Create(port, token)، GetWeight، GetStatus، Zero، Tare، ClearTare، ManualTare(grams). رکورد TSadrReading شامل Valid، Connected، Stable، Status، Kilograms از نوع Double، SampledUtc و IsFresh است. وزن صفر نامعتبر با صفر واقعی تفاوت دارد؛ Valid و IsFresh را بررسی کنید. پیش از فروش دوباره وزن بگیرید. پایداری تخمین نرم‌افزاری است. ESadrError شامل ErrorCode و OutcomeUnknown است؛ فرمان نامشخص خودکار تکرار نشود. متد HTTP همگام است؛ در Worker اجرا کنید، نه UI Thread. نمونه VCL الگوی Worker را نشان می‌دهد.

[مرجع HTTP](HTTP-API.fa.md). در صورت ایراد، نسخه دقیق Delphi، Win32/Win64، خطای کامپایل یا کد خطا و مراحل بازتولید را به پشتیبانی صدر گزارش کنید؛ بدون Token و اطلاعات مشتری.

---
Tozin Sadr Engineering | شرکت مهندسی توزین صدر — 021-91090644 — [sadrgroup.ir](https://sadrgroup.ir)
