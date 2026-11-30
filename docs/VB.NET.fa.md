# راهنمای VB.NET — نسخه 0.1.5

[English](VB.NET.md) · [سورس نمونه](../samples/Sadr.PosScale.Vb.Sample/README.md) · [دانلود بسته](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases/tag/v0.1.5-preview)

**وضعیت تست:** دریافت وزن و عملکرد کلیدهای هر دو نمونه Framework 4.0 و .NET 10 روی ترازوی واقعی توسط مسئول پروژه تأیید شده است. تست مستقل Designer، قطع ارتباط و انقضای وزن هنوز مستند نشده است. نسخه همچنان Developer Preview است.

## نصب

ابتدا [Runtime](INSTALL.fa.md) را نصب و پورت COM را تنظیم کنید. ZIP نسخه 0.1.5 و SHA256 آن را دریافت کنید؛ هش را بررسی و بسته را استخراج کنید. سورس نمونه VB.NET در ریپوی عمومی است و داخل ZIP قبلی نیست. ریپو را Clone یا Download کنید.

همان DLL و کامپوننت PosScaleComponent نسخه C# برای VB.NET استفاده می‌شود. نیازی به Token، DLL جدید یا ارتباط مستقیم سریال نیست.

## ساخت پروژه

در PowerShell ریشه ریپوی عمومی، مسیر بسته استخراج‌شده را تنظیم کنید (مسیر نمونه را تغییر دهید):

    $Package = "C:\SADR\SDK015"
    $Dll = Join-Path $Package "dll\net40\Sadr.PosScale.Sdk.Compatibility.dll"
    $Brand = Join-Path $Package "assets\brand"
    $Project = ".\samples\Sadr.PosScale.Vb.Sample\Sadr.PosScale.Vb.Sample.vbproj"

ساخت Framework 4.0:

    dotnet build $Project -c Release "-p:SadrSdkDllPath=$Dll" "-p:SadrBrandDirectory=$Brand"

    & ".\samples\Sadr.PosScale.Vb.Sample\bin\Release\net40\Sadr.PosScale.Vb.Sample.exe"

ساخت .NET 10 با NuGet محلی:

    dotnet restore $Project -p:SadrSampleTarget=net10.0-windows --source "$Package\nuget" --source "https://api.nuget.org/v3/index.json" "-p:SadrBrandDirectory=$Brand"

    dotnet build $Project -c Release -p:SadrSampleTarget=net10.0-windows --no-restore "-p:SadrBrandDirectory=$Brand"

    & ".\samples\Sadr.PosScale.Vb.Sample\bin\Release\net10.0-windows\Sadr.PosScale.Vb.Sample.exe"

برای ساخت نمونه SDK-style به .NET 10 SDK نیاز دارید؛ این الزام مربوط به محیط توسعه است، نه اجرای برنامه Framework 4.0. برای Target جدید از NuGet استفاده کنید، نه رفرنس مستقیم DLL net40.

## Visual Studio

در پروژه WinForms VB.NET Full Framework، DLL را Reference کرده و از Choose Items در Toolbox، PosScaleComponent را اضافه کنید. در Component Tray پایین فرم دیده می‌شود. فایل MainForm.Designer.vb و WithEvents و Handles در نمونه برای هر شش رویداد وجود دارند. StartMonitoring بعد از Shown و StopMonitoring در FormClosed. تصاویر [راهنمای C#](CSHARP.fa.md) برای همین کامپوننت هستند. برای باز کردن Designer نمونه، مسیرهای DLL/برند را در پروژه یا NuGet محلی تنظیم کنید؛ سازگاری همه نسخه‌های IDE تأیید نشده است.

مثال داخل کلاس فرم با کامپوننت WithEvents به نام Scale:

    Private Sub OnReading(sender As Object, e As ScaleReading) Handles Scale.ReadingReceived
        Text = If(e.IsFresh, e.Kilograms.Value.ToString("0.000") & " kg", "--.--- kg")
    End Sub

namespace: Sadr.PosScale.Sdk.Compatibility. در نمونه کامل UI Timer برای انقضای وزن و Busy مشترک برای فرمان‌ها وجود دارد. در VB10/Framework 4.0 از Task Continuation استفاده کنید، نه Await. UI را با Wait/Result مسدود نکنید. پیش از ثبت فروش وزن تازه و معتبر و در صورت نیاز پایدار بخوانید؛ صفر معتبر با null فرق دارد. فرمان نامشخص خودکار تکرار نشود.

[مرجع SDK](SDK-REFERENCE.fa.md) · [عیب‌یابی](TROUBLESHOOTING.fa.md)

---
Tozin Sadr Engineering | شرکت مهندسی توزین صدر — 021-91090644 — [sadrgroup.ir](https://sadrgroup.ir)
