# SADR multi-model Developer Runtime — 0.2.9 preview
[Developer MSI](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases/download/v0.2.9-runtime-preview/SADR-PosScale-Developer-0.2.9-x64.msi) · [SHA256](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases/download/v0.2.9-runtime-preview/SADR-PosScale-Developer-0.2.9-x64.msi.sha256.txt) · [Release](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases/tag/v0.2.9-runtime-preview) · [SDK 0.1.5](SDK-FILES.md)

## فارسی

Runtime چندمدلی نسخه 0.2.9 در ۱ دسامبر ۲۰۲۶ برای ارزیابی فنی مجاز منتشر شده است. نصاب و هش آن از لینک‌های بالا در دسترس‌اند. بسته SDK نسخه 0.1.5 (DLL، NuGet و نمونه‌ها) تغییر نمی‌کند؛ برای مدل‌های جدید، فقط Developer Runtime را ارتقا دهید. نسخه قدیمی نصاب داخل ZIP اصلی 0.1.5 برای مدل‌های جدید کافی نیست.

| مدل ترازو | گزینه تنظیمات | Zero / Tare | Clear / Manual Tare | منبع Stable |
|---|---|---|---|---|
| POS Scale | SADR POS Scale | دارد | دارد | نرم‌افزاری |
| T-PLUS | T-PLUS - Vista PL (510) | دارد | ندارد | نرم‌افزاری |
| Vista 70 / Vista Plus | T-PLUS - Vista PL (510) | دارد | ندارد | نرم‌افزاری |
| Vista B (ساده) | Vista B (104) | ندارد | ندارد | نرم‌افزاری |
| LSG | LSG | ندارد | ندارد | سخت‌افزاری یا نرم‌افزاری |

محدودیت مهم: در فریمور فعلی Vista 70 و Vista Plus، علامت وزن منفی به‌طور قابل تشخیص ارسال نمی‌شود. مقدار دریافتی ممکن است قدر مطلق وزن باشد؛ برای عملیات وابسته به علامت وزن به این مقدار تکیه نکنید. قبل از استفاده، علامت را از نمایشگر فیزیکی و رفتار سخت‌افزار تأیید کنید. T-PLUS، POS، Vista B و LSG در مسیرهای آزمایش‌شده وزن منفی را پشتیبانی می‌کنند.

- در تنظیمات صدر، مدل و COM را انتخاب کنید. POS سرعت ثابت 9600 دارد. T-PLUS/Vista PL و Vista B: 2400، 9600، 19200، 38400، 115200. LSG: 300، 600، 1200، 2400، 4800، 9600، 19200، 38400، 57600، 115200. سرعت باید با تنظیم واقعی ترازو یکسان باشد؛ همه سرعت‌ها جداگانه روی سخت‌افزار تأیید نشده‌اند.
- برای LSG منبع Stable پیش‌فرض سخت‌افزاری است و می‌توانید نرم‌افزاری را انتخاب کنید. سایر مدل‌ها فعلاً نرم‌افزاری هستند. هیچ‌کدام گواهی قانونی اندازه‌شناسی نیستند.
- Runtime مالک انحصاری COM است. برنامه‌های توسعه‌دهنده نیازی به انتخاب پروتکل یا تغییر کد ندارند. فرمان ناموجود خطای operation_not_supported (HTTP 501) می‌دهد؛ کلاینت وب قدیمی ممکن است نتیجه را outcomeUnknown تلقی کند. فرمان را خودکار تکرار نکنید.
- وزن تازه و معتبر و در صورت نیاز پایدار را بلافاصله پیش از ثبت دریافت کنید. null یا وضعیت قطع ارتباط را صفر ندانید. مقدار منقضی را استفاده نکنید.
- پیش از ارتقا، فروش را متوقف کنید، از تنظیمات/اطلاعات لازم نسخه پشتیبان داشته باشید، از حالت سرویس خارج شوید و نمایشگر را ببندید. پس از نصب، مدل و COM و سرعت و پایداری را بررسی کنید. از نصب‌کننده Developer فقط استفاده کنید؛ ابزارهای خصوصی مدیریت ارائه نمی‌شوند.

[راهنمای نصب و ارتقا 0.2.9](INSTALL.fa.md) · [مرجع SDK](SDK-REFERENCE.fa.md) · [HTTP API](HTTP-API.fa.md)

## English

The multi-model Runtime 0.2.9 preview is intended for authorized technical evaluation. The Developer MSI and SHA256 were published on December 1, 2026; use the links above. Keep the original SDK 0.1.5 DLL/NuGet and samples; upgrade the installed Runtime only. The original ZIP contains an older installer that does not support the new models.

| Scale | Settings selection | Zero / Tare | Clear / Manual Tare | Stable source |
|---|---|---|---|---|
| POS Scale | SADR POS Scale | Yes | Yes | Software |
| T-PLUS | T-PLUS - Vista PL (510) | Yes | No | Software |
| Vista 70 / Vista Plus | T-PLUS - Vista PL (510) | Yes | No | Software |
| Vista B (simple) | Vista B (104) | No | No | Software |
| LSG | LSG | No | No | Hardware or software |

Known limitation: legacy Vista 70/Vista Plus firmware does not reliably transmit negative signs; the received value may represent magnitude only. Do not rely on those ambiguous values for sign-sensitive operations. Verify the physical display and device behavior before use. POS, T-PLUS, Vista B and LSG support signed weights in tested configurations.

Select the model, COM port and matching baud in SADR Settings. POS: fixed 9600; T-PLUS/Vista PL and Vista B: 2400, 9600, 19200, 38400, 115200; LSG: 300, 600, 1200, 2400, 4800, 9600, 19200, 38400, 57600, 115200. Not every baud has been individually hardware validated. Hardware stability is the default for LSG and can be switched to software. Other models use software. Neither source is legal metrological certification.

The public local IPC/HTTP v1 contract is unchanged. Unsupported operations return operation_not_supported (HTTP 501). An older web client may classify an unfamiliar rejection as outcomeUnknown; do not automatically retry. Read a fresh, valid, and where required stable measurement immediately before use. Never treat an invalid weight as zero.

Stop sales, back up necessary settings, exit maintenance mode and close Floating Display before an authorized upgrade. Verify model, COM, baud, connection and weight afterwards. Only the Developer installer is publicly distributed.

[Runtime 0.2.9 installation and upgrade](INSTALL.md) · [SDK reference](SDK-REFERENCE.md) · [HTTP API](HTTP-API.md)

**Evaluation only:** the installer is unsigned; approved evaluation terms and written acceptance are required. Production licensing, signing and complete clean-machine acceptance remain separate. See [evaluation terms](EVALUATION.md).
