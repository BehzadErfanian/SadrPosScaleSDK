# راهنمای اتصال نرم‌افزار تحت وب — 0.1.5

> برای Runtime 0.2.9، تنظیم HTTP و کلید API در تب «رابط وب» هستند. [نصب و تنظیمات](INSTALL.fa.md) · [مدل‌ها](MODEL-SUPPORT.md). فرمان‌های ناموجود HTTP 501 / operation_not_supported می‌دهند؛ کلاینت قدیمی ممکن است outcomeUnknown گزارش کند. تکرار خودکار ممنوع است. تصاویر مربوط به 0.1.5 هستند.

[English](WEB.md)

[نصب و تنظیم سرویس](INSTALL.fa.md) را کامل کنید. Runtime روی همان کامپیوتر متصل به ترازو نصب می‌شود. JavaScript مرورگر روی همان سیستم با API محلی ارتباط برقرار می‌کند؛ localhost سرور ابری به ترازوی مشتری اشاره نمی‌کند.

## ۱. تست اولیه

از Tray گزینه «باز کردن رابط وب»؛ یا http://127.0.0.1:18765/ با پورت واقعی. از «تنظیمات سرویس» و دکمه «کپی کلید اتصال API» کلید نصب را بگیرید. آن را در صفحه محلی وارد کنید؛ دریافت وزن، پایداری و فرمان‌های عادی را تست کنید. کلید را برای پشتیبانی نفرستید.

### تصاویر تست رابط محلی

![تنظیمات سرویس؛ COM5 صرفاً نمونه است. پورت HTTP، Origin مجاز و دکمه کپی کلید نیز مشخص‌اند.](images/v0.1.5/06-runtime-settings.png)

*تنظیمات سرویس؛ COM5 صرفاً نمونه است. پورت HTTP، Origin مجاز و دکمه کپی کلید نیز مشخص‌اند.*

![نشانی رابط محلی با پورت پیش‌فرض 18765.](images/v0.1.5/09-local-web-address.png)

*نشانی رابط محلی با پورت پیش‌فرض 18765.*

![رابط وب داخلی پس از اتصال موفق؛ وزن، وضعیت اتصال، پایداری و پارسنگ دستی.](images/v0.1.5/10-local-web-ui.png)

*رابط وب داخلی پس از اتصال موفق؛ وزن، وضعیت اتصال، پایداری و پارسنگ دستی.*

رابط بالا صفحه داخلی Runtime است؛ نمونه مستقل HTML/JavaScript از طریق HTTPS جداگانه اجرا می‌شود.

## ۲. تست از برنامه خودتان

در «Originهای HTTPS مجاز» دقیقاً Origin سایت را ثبت کنید (scheme + hostname + port، بدون path و trailing slash). مثلاً https://pos.example.com:8443. هر Origin در یک خط. پس از ذخیره سرویس فعال restart می‌شود. نمونه را با HTTPS مورد اعتماد اجرا کنید؛ file:// و غیرفعال کردن امنیت مرورگر راه‌حل نیستند.

فایل‌های samples/Sadr.PosScale.Web.Sample و assets/brand را از ریپوی عمومی در وب‌سرور خود با همان ساختار قرار دهید. صفحه نمونه را باز کنید؛ پورت و کلید را به صورت تعاملی وارد کنید. ممکن است مرورگر مجوز اتصال به شبکه محلی بخواهد؛ در مرورگر هدف تست کنید.

## ۳. مثال JavaScript (module)

```javascript
import { SadrPosScaleClient } from './sadr-pos-scale.mjs';

const client = new SadrPosScaleClient({
  port: 18765,
  token: operatorProvidedToken // دریافت تعاملی، نه ثابت در سورس
});

async function readWeight() {
  const r = await client.getWeight();
  return SadrPosScaleClient.isFresh(r) ? r.kilograms : null;
}
```

برای ثبت فروش علاوه بر freshness، در صورت نیاز isStable را بررسی کنید. API متدهای getWeight(), getStatus(), zero(), tare(), clearTare(), manualTare(grams) دارد. نمونه کامل از polling ترتیبی، پاک‌سازی وزن منقضی، غیرفعال کردن دکمه‌ها در زمان فرمان و نمایش خطا استفاده می‌کند. isFresh در نمونه وب سن -100 تا کمتر از 400 میلی‌ثانیه را می‌پذیرد؛ اعتبار و اتصال را هم بررسی می‌کند. درخواست‌ها را موازی و بی‌وقفه نفرستید. خطای ScaleApiError شامل code، status و outcomeUnknown است؛ فرمان نامشخص را خودکار تکرار نکنید.

## ۴. تست API از PowerShell بدون درج کلید در تاریخچه

فقط روی سیستم آزمایشگاهی:
```powershell
$secret = Read-Host "API token" -AsSecureString
$token = [System.Net.NetworkCredential]::new("", $secret).Password
$headers = @{ Authorization = "Bearer $token" }
try { Invoke-RestMethod -Uri "http://127.0.0.1:18765/api/v1/weight" -Headers $headers -Method Get }
finally { Remove-Variable token,headers,secret -ErrorAction SilentlyContinue }
```
این تست GET است؛ هیچ فرمانی به ترازو نمی‌فرستد. کلید در حافظه موقت فرایند استفاده می‌شود. در صورت تغییر پورت URL را اصلاح کنید. اگر این درخواست موفق ولی مرورگر ناموفق است، Origin، CORS و مجوز شبکه محلی مرورگر را بررسی کنید.

## ۵. قرارداد و محدودیت‌ها

[HTTP API v1](HTTP-API.md) مسیرها، schema و کدهای خطا را توضیح می‌دهد. API فقط روی 127.0.0.1 گوش می‌دهد؛ از نام میزبان دیگر یا انتشار مستقیم روی LAN/اینترنت استفاده نکنید. کلید در URL، localStorage، سورس یا گزارش خطا ممنوع است. هیچ فرمان کالیبراسیون یا سریال خامی در API وجود ندارد.

برای تست بدون سخت‌افزار، در ریشه ریپو با Node.js 20+:
```powershell
node samples/Sadr.PosScale.Web.Sample/test.mjs
```
تست ساختگی جای تست مرورگر و ترازوی واقعی را نمی‌گیرد.

[English web guide](WEB.md) · [عیب‌یابی](TROUBLESHOOTING.fa.md)

---
شرکت مهندسی توزین صدر | Tozin Sadr Engineering — خدمات: 021-91090644 — [sadrgroup.ir](https://sadrgroup.ir)
