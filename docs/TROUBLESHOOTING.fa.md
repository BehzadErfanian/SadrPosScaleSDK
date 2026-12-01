# عیب‌یابی و چک‌لیست پذیرش — Runtime 0.2.9 / SDK 0.1.5

> در Runtime چندمدلی 0.2.9، ابتدا مدل، COM و Baud Rate ترازو را کنترل کنید. نبود کلیدهای کنترلی در LSG/Vista B طبیعی است. [جدول مدل‌ها و محدودیت‌ها](MODEL-SUPPORT.md).

[English](TROUBLESHOOTING.md)

## مسیر تشخیص

ابتدا سخت‌افزار و COM → سرویس ویندوز → Floating Display → نمونه اصلی SDK یا رابط وب داخلی → نرم‌افزار شما. هر مرحله را مستقل تست کنید تا محل خطا مشخص شود.

| نشانه | بررسی و اقدام |
|---|---|
| نصاب اجرا نمی‌شود | هش MSI و راهنمای نصب 0.2.9، ویندوز x64، مجوز نصب، ثبت نسخه قبلی؛ نصاب preview بدون امضا است. سیاست امنیتی سازمان را دور نزنید. |
| سرویس پیدا نمی‌شود | نصب Developer و نام SadrPosScaleRuntime را بررسی کنید. |
| سرویس Stopped است | تنظیمات سرویس، شروع سرویس با مجوز مدیر؛ علت را در Log بررسی کنید. |
| COM نمایش داده نمی‌شود | Device Manager، درایور، کابل و «بروزرسانی پورت‌ها». |
| COM درگیر است | برنامه سریال دیگر را ببندید؛ فقط Runtime باید مالک COM باشد. |
| نمایشگر خط تیره دارد | پورت، اتصال برد، وضعیت سرویس و خروج از وضعیت سرویس/تعمیر را با مسئول مجاز بررسی کنید. |
| مدل اشتباه یا BaudRate نامنطبق | مدل، COM و BaudRate واقعی ترازو را در تب ترازو بررسی کنید؛ سپس ذخیره و اتصال را بررسی کنید. |
| Stable با چراغ LSG مطابقت ندارد | در تب ترازو منبع سخت‌افزاری را انتخاب کنید؛ در حالت نرم‌افزاری الگوریتم Runtime ملاک است. |
| وزن Vista 70/Plus منفی نمی‌شود | محدودیت شناخته‌شده فریمور؛ علامت را از مقدار دریافتی استنباط نکنید. |
| مانیتور مشتری نمایش ندارد | حالت Extend، تیک فعال‌سازی، مانیتور دوم و موقعیت را کنترل کنید؛ در صورت تغییر مانیتور، دوباره انتخاب کنید. |
| وزن ناپایدار است | تغییر بار یا لرزش؛ منتظر پایداری بمانید، وزن را دستکاری یا گرد نکنید. |
| نمونه SDK درست است ولی برنامه شما نه | DLL درست، namespace، Target و اتصال Event Handler، StartMonitoring در Shown و UI Thread. |
| Toolbox کامپوننت را نشان نمی‌دهد | فرم WinForms Designer، تب .NET Framework Components، Browse DLL net40، Full Framework صحیح؛ ابزارهای قدیمی یا .NET Designer مدرن نیاز به بررسی جداگانه دارند. |
| NuGet Restore خطا دارد | منبع محلی پوشه nuget، نسخه 0.1.5، دسترسی nuget.org برای وابستگی‌ها؛ Target Windows. |
| رویداد WeightChanged با وزن ثابت تکرار نمی‌شود | رفتار مورد انتظار؛ از ReadingReceived یا WeightSampleReceived استفاده کنید. |
| بعد از قطع کابل وزن قدیمی باقی می‌ماند | استفاده از ReadingReceived به همراه UI Timer و IsFresh؛ پاک کردن مقدار نامعتبر. |
| UI هنگ می‌کند | Wait/Result مسدودکننده یا کار سنگین در رویداد را حذف کنید. |
| فرمان timeout یا خطای نامشخص دارد | تکرار خودکار ممنوع؛ وضعیت واقعی ترازو و Snapshot جدید را بررسی کنید. |
| رابط وب داخلی کار نمی‌کند | پورت واقعی، سرویس و کلید مجاز. |
| رابط داخلی درست است ولی سایت خیر | Origin دقیق HTTPS، CORS، مجوز شبکه محلی مرورگر و اینکه مرورگر روی PC ترازوست. |

### بررسی وضعیت Windows Service

![سرویس SadrPosScaleRuntime با Startup type = Automatic و Service status = Running.](images/v0.1.5/08-windows-service.png)

*سرویس SadrPosScaleRuntime با Startup type = Automatic و Service status = Running.*

## خطاهای رایج SDK

| Code | اقدام |
|---|---|
| runtime_timeout | سرویس/ارتباط را بررسی کنید؛ اگر فرمان ارسال شده ممکن است اجرا شده باشد. |
| untrusted_runtime / protocol_mismatch | نسخه و منبع نصب Runtime را بررسی کنید؛ کنترل امنیتی را دور نزنید. |
| disconnected | COM، کابل و اتصال واقعی. |
| busy / service_mode | منتظر پایان عملیات مجاز بمانید؛ دسترسی سرویس یا تعمیر را دور نزنید. |
| command_outcome_unknown | بررسی فیزیکی و خواندن مجدد؛ بدون retry خودکار. |
| invalid_request | بررسی متد و ورودی، Manual Tare عدد صحیح 1–9990. |

HTTP: 401 unauthorized (کلید)، 403 host_forbidden/origin_forbidden/preflight_forbidden (میزبان/Origin/درخواست مرورگر)، 429 rate_limited (کاهش درخواست‌های ترتیبی)، 415 json_required (نوع محتوا)، 405 method_not_allowed (متد HTTP)، 504 request_timeout/command_outcome_unknown (عدم قطعیت فرمان). مرجع [API](HTTP-API.md).

## جمع‌آوری اطلاعات بدون افشای کلید

```powershell
Get-Service -Name SadrPosScaleRuntime
Get-CimInstance Win32_Service -Filter "Name='SadrPosScaleRuntime'" | Select-Object Name,State,StartMode
(Get-Item "C:\Program Files\SADR POS Scale\Runtime\Sadr.PosScale.Runtime.exe").VersionInfo | Format-List ProductVersion,FileVersion
```
مسیر نصب پیش‌فرض در دستور آمده است؛ اگر متفاوت است آن را اصلاح کنید. برای بررسی لاگ، با مجوز مناسب، پوشه Runtime\Logs زیر مسیر نصب را بررسی کنید. قبل از ارسال هر Log اطلاعات محرمانه و مسیر/نام مشتری را حذف کنید. هیچ فایل http-token.txt، کلید، تنظیمات خصوصی یا اطلاعات فروش مشتری را ارسال نکنید.

## چک‌لیست یکپارچه‌سازی

- [ ] دریافت وزن در نمایشگر و نمونه مستقل
- [ ] صفر معتبر از null متمایز است؛ وزن kg با سه رقم اعشار نمایش داده می‌شود
- [ ] تغییر بار، وزن پایدار و ناپایدار
- [ ] قطع کابل و اتصال مجدد، پاک شدن وزن منقضی
- [ ] توقف و شروع سرویس روی سیستم آزمایشگاهی، بازیابی کلاینت
- [ ] Zero / Tare / Clear Tare / Manual Tare در شرایط ایمن آزمایشگاهی
- [ ] عدم ارسال فرمان تکراری خودکار؛ جلوگیری از کلیک همزمان
- [ ] بسته شدن فرم بدون توقف Runtime، باز شدن مجدد و رویدادها
- [ ] کار با حساب عادی بعد از نصب/پیکربندی مدیر
- [ ] در وب: Origin، token، مرورگر هدف و خطاهای مجوز
- [ ] نمایش رسمی برند و رعایت شرایط ارزیابی

## اگر مشکل حل نشد

نسخه SDK و Runtime، نسخه ویندوز و Visual Studio/مرورگر، Target Framework، مدل ترازو، COM، مرحله‌ای که شکست خورده، کد خطا، مراحل بازتولید و تصویر بدون اطلاعات محرمانه را به خدمات صدر بدهید. ابتدا مشخص کنید Floating Display و نمونه اصلی روی همان سیستم درست کار می‌کنند یا خیر. این اطلاعات زمان تشخیص را بسیار کم می‌کند.

---
شرکت مهندسی توزین صدر | Tozin Sadr Engineering — خدمات: 021-91090644 — [sadrgroup.ir](https://sadrgroup.ir)
