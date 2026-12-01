# SADR POS Scale SDK

**شرکت مهندسی توزین صدر | Tozin Sadr Engineering**

SDK ترازوهای فروشگاهی صدر برای اتصال نرم‌افزارهای ویندوزی و تحت وب به ترازوی متصل به کامپیوتر، بدون نیاز به پیاده‌سازی پروتکل سریال.

![نمایشگر وزن؛ 0.505 kg، وضعیت متصل و پایدار و سه فرمان روزمره.](docs/images/v0.1.5/07-floating-display.png)

*تصویر تاریخی نسخه 0.1.5؛ نمایشگر وزن و فرمان‌های POS Scale. ظاهر و تنظیمات نسخه 0.2.9 تغییر کرده‌اند.*

[Historical 0.1.5 visual walkthrough (English)](docs/VISUAL-GUIDE.md) · راهنماهای فارسی تصویری در بخش «از کجا شروع کنم؟» در دسترس‌اند.

## Runtime چندمدلی — 0.2.9 Preview

[**دانلود Developer Runtime 0.2.9 — Windows x64 MSI**](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases/download/v0.2.9-runtime-preview/SADR-PosScale-Developer-0.2.9-x64.msi) · [SHA256](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases/download/v0.2.9-runtime-preview/SADR-PosScale-Developer-0.2.9-x64.msi.sha256.txt) · [Release notes](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases/tag/v0.2.9-runtime-preview)

[راهنمای نصب و ارتقا](docs/INSTALL.fa.md) · [Installation and upgrade](docs/INSTALL.md) · [راهنمای مدل‌ها و Stable](docs/MODEL-SUPPORT.md)

Runtime چندمدلی 0.2.9 در ۱ دسامبر ۲۰۲۶ منتشر شد و از POS Scale، T-PLUS، Vista 70، Vista Plus، Vista B و LSG پشتیبانی می‌کند. برای نصب یا ارتقا، MSI بالا را دریافت و هش آن را کنترل کنید. DLL، NuGet و نمونه‌های SDK همان 0.1.5 باقی می‌مانند. برای مدل‌های جدید، نصاب قدیمی داخل ZIP را با Developer Runtime جدید اشتباه نگیرید. انتشار این نسخه همچنان برای ارزیابی فنی مجاز است، نه استفاده عملیاتی.

## دریافت SDK توسعه‌دهندگان 0.1.5

[**راهنمای DLL، NuGet و فایل‌های ثابت SDK**](docs/SDK-FILES.md) · [نمونه‌ها](samples/README.md)

از این پس SDK و Runtime جداگانه ارائه می‌شوند. فایل‌های ثابت SDK نسخه 0.1.5 از بسته اصلی منتقل شده‌اند و SHA256 هر سه فایل در GitHub تأیید شده است. نسخه‌های جدید Releases فقط نصب‌کننده Developer و SHA256 آن را خواهند داشت.

| فایل / File | دانلود / Download |
|---|---|
| .NET Framework 4.x DLL | [DLL](https://raw.githubusercontent.com/BehzadErfanian/SadrPosScaleSDK/9d1defdda2e3e77791a3c10eeb2ea73d1c4fe93f/dll/net40/Sadr.PosScale.Sdk.Compatibility.dll) |
| IntelliSense XML | [XML](https://raw.githubusercontent.com/BehzadErfanian/SadrPosScaleSDK/9d1defdda2e3e77791a3c10eeb2ea73d1c4fe93f/dll/net40/Sadr.PosScale.Sdk.Compatibility.xml) |
| Multi-target NuGet 0.1.5 | [NuGet](https://raw.githubusercontent.com/BehzadErfanian/SadrPosScaleSDK/9d1defdda2e3e77791a3c10eeb2ea73d1c4fe93f/nuget/Sadr.PosScale.Sdk.Compatibility.0.1.5.nupkg) |
| SHA256 | [Checksums](https://raw.githubusercontent.com/BehzadErfanian/SadrPosScaleSDK/9d1defdda2e3e77791a3c10eeb2ea73d1c4fe93f/SDK-0.1.5-SHA256SUMS.txt) |

[دانلود همه فایل‌ها و نمونه‌ها (ZIP ریپو)](https://github.com/BehzadErfanian/SadrPosScaleSDK/archive/refs/heads/main.zip) · [نصاب Developer 0.2.9](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases/download/v0.2.9-runtime-preview/SADR-PosScale-Developer-0.2.9-x64.msi)

لینک‌های مستقیم SDK به کامیت ثابت نسخه 0.1.5 اشاره می‌کنند؛ دانلود ZIP ریپو شامل نصاب Runtime نیست.

### بسته تاریخی (بدون تغییر)

[**دانلود بسته کامل SDK و Developer Installer**](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases/download/v0.1.5-preview/SADR-POS-Scale-SDK-0.1.5-Partner-Preview.zip) · [صفحه انتشار و SHA256](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases/tag/v0.1.5-preview)

این نسخه Developer Preview برای ارزیابی و یکپارچه‌سازی مجاز است. نصب‌کننده فاقد امضای دیجیتال است؛ روی سیستم آزمایشگاهی استفاده کنید. شرایط ارزیابی و تأیید شرکت قبل از استفاده لازم است؛ انتشار عملیاتی و مجوز تجاری نهایی جداگانه تعیین می‌شوند.

## از کجا شروع کنم؟

| نیاز شما | فارسی | English |
|---|---|---|
| اولین نصب، تنظیم پورت، تست ترازو | [نصب و راه‌اندازی](docs/INSTALL.fa.md) | [Installation](docs/INSTALL.md) |
| WinForms و کامپوننت Visual Studio | [راهنمای C#](docs/CSHARP.fa.md) | [C# guide](docs/CSHARP.md) |
| WPF، Console یا استفاده بدون کامپوننت | [مرجع SDK](docs/SDK-REFERENCE.fa.md) | [SDK reference](docs/SDK-REFERENCE.md) |
| نرم‌افزار تحت وب، JavaScript | [راهنمای وب](docs/WEB.fa.md) | [Web guide](docs/WEB.md) |
| فراخوانی REST API | [HTTP API فارسی](docs/HTTP-API.fa.md) | [HTTP API v1](docs/HTTP-API.md) |
| اشکال در نصب یا دریافت وزن | [عیب‌یابی](docs/TROUBLESHOOTING.fa.md) | [Troubleshooting](docs/TROUBLESHOOTING.md) |
| سؤالات متداول | [FAQ فارسی](docs/FAQ.fa.md) | [FAQ](docs/FAQ.md) |
| مرور سریع | [شروع سریع](docs/QUICKSTART.fa.md) | [Quickstart](docs/QUICKSTART.md) |
| لوگو و شرایط ارزیابی | [راهنمای برند](docs/BRAND-GUIDELINES.md) | [Evaluation terms](docs/EVALUATION.md) |

[اعتبارسنجی نمونه‌کدهای مستندات / Documentation checks](docs/DOCS-VALIDATION.md)

## همه نمونه‌ها / Integration samples

[**مشاهده تمام نمونه‌ها / Browse all samples**](samples/README.md)

| نمونه | سورس | راهنما |
|---|---|---|
| C# WinForms | [Classic C#](samples/Sadr.PosScale.CSharp.Sample/README.md) | [فارسی](docs/CSHARP.fa.md) / [English](docs/CSHARP.md) |
| JavaScript / Web | [Web sample](samples/Sadr.PosScale.Web.Sample/README.md) | [فارسی](docs/WEB.fa.md) / [English](docs/WEB.md) |

## نمونه‌های VB.NET و Delphi / Additional Windows samples

| زبان | روش اتصال | مستندات | وضعیت |
|---|---|---|---|
| VB.NET | SDK / WinForms | [فارسی](docs/VB.NET.fa.md) · [English](docs/VB.NET.md) | تست وزن و کلیدها روی net40 و .NET 10 موفق / Functional test passed |
| Delphi | Local HTTP / VCL | [فارسی](docs/DELPHI.fa.md) · [English](docs/DELPHI.md) | آزمایشی، کامپایل نشده / Experimental, not compiled or tested |

Editable samples and official brand assets are available in the repository. See [SDK files](docs/SDK-FILES.md) for the frozen DLL/XML and NuGet; the original release ZIP remains an unchanged fallback. Obtain the latest authorized Developer Runtime separately from Releases. Delphi feedback is welcome; no Delphi compatibility is certified yet.

## معماری

```mermaid
flowchart LR
    A[WinForms / WPF / Console] -->|SDK / local IPC| R[Windows Runtime]
    B[Browser on scale PC] -->|Local HTTP API| R
    D[Floating Display] --> R
    R <-->|COM| S[SADR scale]
```

فقط Runtime مالک پورت COM است. چند کلاینت می‌توانند وزن را بخوانند؛ فرمان‌های تغییردهنده را به صورت ترتیبی و فقط پس از اقدام کاربر اجرا کنید.

## سازگاری

- Windows x64، نصاب Runtime مستقل مبتنی بر .NET 10.
- Full .NET Framework 4.x: DLL هدف net40؛ برای پروژه‌های جدید Framework از 4.8/4.8.1 پشتیبانی‌شده استفاده کنید.
- .NET 5+ Windows: بسته NuGet چندهدفه با دارایی net5.0-windows؛ .NET 10 در تست عملی استفاده شده است. نسخه‌های قدیمی خارج از پشتیبانی مایکروسافت برای استقرار جدید توصیه نمی‌شوند.
- نمونه WinForms با هر شش رویداد، JavaScript و HTTP API. همه نسخه‌های میانی، IDEها و مرورگرها جداگانه تأیید نشده‌اند.
- وزن kg و فرمان‌های Zero، Tare، Clear Tare، Manual Tare (1–9990 g) در مدل‌های پشتیبانی‌کننده. برای Runtime چندمدلی، [جدول قابلیت‌ها و محدودیت علامت وزن Vista](docs/MODEL-SUPPORT.md) را ببینید. کالیبراسیون و تغییر وزن خارج از API عمومی هستند.

## پیش از ثبت فروش

وزن معتبر، تازه و در صورت نیاز پایدار را بلافاصله پیش از ثبت مجدداً دریافت کنید. مقدار null یا وزن منقضی را صفر فرض نکنید. Stability در Runtime چندمدلی تابع منبع انتخاب‌شده است (نرم‌افزاری یا سخت‌افزاری LSG)؛ گواهی اندازه‌شناسی نیست. فرمان با نتیجه نامشخص را خودکار تکرار نکنید. API محلی را روی اینترنت منتشر نکنید.

## English

Download the immutable SDK files directly above, or [download the repository](https://github.com/BehzadErfanian/SadrPosScaleSDK/archive/refs/heads/main.zip) with all samples and guides. Obtain the authorized [Developer Runtime 0.2.9 MSI](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases/download/v0.2.9-runtime-preview/SADR-PosScale-Developer-0.2.9-x64.msi) and [SHA256](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases/download/v0.2.9-runtime-preview/SADR-PosScale-Developer-0.2.9-x64.msi.sha256.txt) separately; see [installation and upgrade](docs/INSTALL.md). Start with the [English quickstart](docs/QUICKSTART.md), [SDK reference](docs/SDK-REFERENCE.md), [Web guide](docs/WEB.md) and [HTTP API](docs/HTTP-API.md). The original ZIP includes the older installer, DLL/XML, NuGet, complete sample projects and brand assets. Keep the SDK unchanged; see the [multi-model Runtime guide](docs/MODEL-SUPPORT.md) for the separate Runtime update and device-specific capabilities. The preview is for authorized evaluation, not production deployment.

© 2026 Tozin Sadr Engineering. All rights reserved except as expressly authorized.

---
شرکت مهندسی توزین صدر | Tozin Sadr Engineering — خدمات: 021-91090644 — [sadrgroup.ir](https://sadrgroup.ir)
