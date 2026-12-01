# مرجع HTTP API محلی v1 — نسخه 0.1.5

> در Runtime چندمدلی 0.2.9، عملیات وابسته به مدل هستند؛ فرمان ناموجود HTTP 501 / operation_not_supported می‌دهد. منبع Stability می‌تواند نرم‌افزاری یا سخت‌افزاری LSG باشد. [مدل‌ها و محدودیت‌ها](MODEL-SUPPORT.md).

[English](HTTP-API.md) · [راهنمای وب](WEB.fa.md)

Base URL: `http://127.0.0.1:18765/api/v1/` (پورت پیش‌فرض قابل تنظیم). هر درخواست API به Authorization: Bearer <installation token> نیاز دارد. کلید 64 کاراکتر hex را از تنظیمات مجاز دریافت کنید؛ در سورس، URL، لاگ یا حافظه دائمی مرورگر قرار ندهید.

| Method | Path | Body |
|---|---|---|
| GET | /weight | ندارد |
| GET | /status | ندارد |
| POST | /zero | ندارد |
| POST | /tare | ندارد |
| POST | /clear-tare | ندارد |
| POST | /manual-tare | JSON با grams عدد صحیح 1–9990 |

Manual Tare: Content-Type: application/json و نمونه `{"grams":250}`. فرمان موفق `{"success":true}`، خطا success:false و errorCode دارد. فرمان فقط با اقدام کاربر؛ تکرار خودکار فرمان نامشخص ممنوع.

Snapshot: status، isConnected، kilograms (number/null)، stability، sampledAtUtc، isValid، isStable. وضعیت‌ها Unknown، Valid، Disconnected، Stale، OutOfRange، ServiceMode، Invalid؛ پایداری Unknown، Unstable، Stable. صفر معتبر با null فرق دارد. اعتبار زمانی در نقطه مصرف بررسی شود؛ نمونه JS سن -100 تا کمتر از 400 ms را می‌پذیرد.

| HTTP | خطا/اقدام |
|---|---|
| 400 | invalid_request: ورودی |
| 401 | unauthorized: کلید |
| 403 | host_forbidden / origin_forbidden / preflight_forbidden |
| 405 | method_not_allowed |
| 409 | busy / service_mode |
| 415 | json_required |
| 429 | rate_limited |
| 503 | disconnected |
| 504 | request_timeout / command_outcome_unknown |

برای سایت HTTPS باید Origin دقیق ثبت و مجوز مرورگر بررسی شود. API صرفاً روی loopback سیستم ترازوست. سرور ابری به localhost مشتری دسترسی ندارد. نمونه PowerShell و JavaScript در [راهنمای وب](WEB.fa.md) است. هیچ عملیات خام سریال، کالیبراسیون یا دستکاری وزن در API عمومی نیست.

---
Tozin Sadr Engineering | شرکت مهندسی توزین صدر — 021-91090644 — [sadrgroup.ir](https://sadrgroup.ir)
