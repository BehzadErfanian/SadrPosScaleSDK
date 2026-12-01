# مرجع فنی SDK — نسخه 0.1.5

> برای Runtime چندمدلی 0.2.9، قابلیت فرمان‌ها و منبع پایداری به مدل بستگی دارد؛ [جدول مدل‌ها](MODEL-SUPPORT.md). قرارداد SDK 0.1.5 ثابت است؛ فرمان ناموجود operation_not_supported برمی‌گرداند.

[English reference](SDK-REFERENCE.md) · [راهنمای C#](CSHARP.fa.md)

Assembly: Sadr.PosScale.Sdk.Compatibility.dll — namespace: Sadr.PosScale.Sdk.Compatibility.

## PosScaleComponent

کامپوننت غیرتصویری؛ سازنده بدون پارامتر یا با IContainer. MonitorInterval عدد صحیح 100–1000 ms، پیش‌فرض 150؛ فاصله بین مشاهده‌های تحویل‌شده، نه نرخ تضمین‌شده نمونه‌برداری. StartMonitoring روی UI Thread بعد از Shown، StopMonitoring هنگام خروج؛ Dispose فقط پایش کلاینت را متوقف می‌کند. عملیات در Designer اجرا نمی‌شود.

| متد | نوع بازگشت | شرح |
|---|---|---|
| StartMonitoring() | void | شروع پایش ترتیبی |
| StopMonitoring() | void | توقف پایش |
| GetWeightAsync(token) | Task&lt;ScaleReading&gt; | Snapshot فعلی |
| ZeroAsync(token) | Task | صفر |
| TareAsync(token) | Task | پارسنگ |
| ClearTareAsync(token) | Task | حذف پارسنگ |
| SetManualTareAsync(int grams, token) | Task | پارسنگ دستی 1–9990 گرم |

CancellationToken اختیاری است. موفقیت Task فرمان یعنی ACK؛ timeout، لغو یا exception الزاماً به معنی اجرا نشدن فرمان نیست.

| Event | شرح |
|---|---|
| ReadingReceived | هر مشاهده، معتبر و نامعتبر |
| WeightSampleReceived | هر مشاهده معتبر، حتی وزن ثابت |
| WeightChanged | اولین وزن معتبر و تغییر عددی |
| StabilityChanged | اولین مشاهده و تغییر وضعیت پایداری |
| ConnectionChanged | اولین مشاهده و تغییر وضعیت اتصال |
| CommunicationError | اولین خطا در هر دوره خرابی ارتباط |

پنج رویداد نخست EventHandler&lt;ScaleReading&gt; و آخرین EventHandler&lt;CommunicationErrorEventArgs&gt; است؛ e.Error حاوی Exception است. اتصال مجدد با همان مقدار ممکن است WeightChanged ندهد. در رویداد کار سنگین انجام ندهید. رویدادها همه تغییرات سخت‌افزاری را تضمین نمی‌کنند.

## ScaleReading

| Property | نوع | شرح |
|---|---|---|
| Status | ReadingStatus | طبقه‌بندی وضعیت |
| IsConnected | bool | اتصال برد، نه تضمین اعتبار |
| Kilograms | decimal? | وزن کیلوگرم یا null |
| Stability | StabilityStatus | پایداری مؤثر (منبع تنظیم‌شده Runtime) |
| SampledAtUtc | DateTimeOffset? | زمان نمونه Runtime |
| IsValid | bool | متصل، وزن و زمان معتبر |
| IsStable | bool | معتبر و پایدار؛ freshness جداست |
| IsFresh | bool | معتبر با سن از ‎-25 تا کمتر از 400 ms |

ReadingStatus: Unknown، Valid، Disconnected، Stale، OutOfRange، ServiceMode، Invalid. StabilityStatus: Unknown، Unstable، Stable. صفر معتبر با null فرق دارد. برای ثبت فروش از خواندن تازه و معتبر و در صورت نیاز پایدار استفاده کنید؛ وزن ذخیره‌شده را مجدداً ارزیابی کنید.

## PosScaleSdkClient

برای WPF/Console/Worker بدون Designer. متدهای همگام GetWeight()، Zero()، Tare()، ClearTare()، SetManualTare(int grams) و همان متدهای async جدول. متد GetWeight Snapshot فعلی Runtime را می‌خواند؛ الزاماً یک نمونه سخت‌افزاری جدید ایجاد نمی‌کند. متد همگام را روی UI Thread اجرا نکنید. مثال‌های کد در [مرجع انگلیسی](SDK-REFERENCE.md) و [راهنمای C#](CSHARP.fa.md) هستند؛ async/await برای Framework 4.5+ با C#5+ یا .NET جدید.

## خطا و بازیابی

PosScaleSdkException از IOException ارث می‌برد و ErrorCode دارد؛ خطاهای IO/مجوز/لغو و ArgumentOutOfRangeException نیز ممکن‌اند. runtime_timeout، untrusted_runtime، protocol_mismatch، runtime_error، invalid_request، service_mode، busy، disconnected و command_outcome_unknown در نسخه فعلی قابل بررسی‌اند. فرمان نامشخص را خودکار تکرار نکنید. وضعیت واقعی را بررسی کنید و Snapshot تازه بگیرید. فرمان‌ها فقط با اقدام کاربر و به‌صورت ترتیبی. برای read-only از polling ترتیبی و تأخیر محدود در خطا استفاده کنید. [عیب‌یابی](TROUBLESHOOTING.fa.md).

---
Tozin Sadr Engineering | شرکت مهندسی توزین صدر — 021-91090644 — [sadrgroup.ir](https://sadrgroup.ir)
