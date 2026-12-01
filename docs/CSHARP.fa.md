# اتصال C# و Visual Studio — SDK 0.1.5

> [نصب Runtime 0.2.9](INSTALL.fa.md) · [SDK ثابت](SDK-FILES.md). فرمان‌ها فقط در مدل‌های پشتیبانی‌کننده قابل اجرا هستند؛ [جدول مدل‌ها](MODEL-SUPPORT.md). خطای operation_not_supported را مدیریت کنید.

[English](CSHARP.md)

ابتدا [نصب و راه‌اندازی](INSTALL.fa.md) را کامل کنید. namespace نسخه سازگاری: `Sadr.PosScale.Sdk.Compatibility`. برای SDK نیازی به COM، IP، BaudRate یا HTTP Token نیست.

## انتخاب روش

| پروژه | روش |
|---|---|
| WinForms Full .NET Framework 4.x | DLL net40 و Toolbox |
| WinForms .NET 5+ Windows | NuGet؛ در IDE سازگار Designer را آزمایش کنید |
| WPF / Console / Worker | PosScaleSdkClient؛ کامپوننت WinForms لازم نیست |

نمونه‌های Framework و .NET 10 روی سخت‌افزار تست شده‌اند. برای VS جدید که ابزار هدف‌گیری Framework 4.0 ندارد، نمونه کلاسیک را به Full Framework 4.8 یا 4.8.1 موجود تغییر Target دهید. SDK هدف net40 با نسخه‌های 4.x طراحی شده است؛ نصب نسخه‌های قدیمی خارج از پشتیبانی توصیه نمی‌شود.

## ۱. افزودن DLL به Toolbox (Framework)

1. در VS یک Windows Forms App (.NET Framework) بسازید، مثلاً Target 4.8.
2. روی References راست‌کلیک → Add Reference → Browse؛ DLL از dll/net40 ریپوی عمومی. XML کنار DLL باشد تا توضیحات IntelliSense در دسترس باشد.
3. Form1 را در Designer باز کنید. View → Toolbox (Ctrl+Alt+X). در Toolbox راست‌کلیک → Add Tab؛ نام SADR POS Scale.
4. روی گروه راست‌کلیک → Choose Items → تب .NET Framework Components → Browse؛ همان DLL را انتخاب کنید. PosScaleComponent را تیک بزنید و OK.
5. کامپوننت را روی فرم Drag & Drop کنید. این کنترل غیرتصویری است؛ در Component Tray پایین Designer دیده می‌شود، نه به شکل دکمه روی فرم.
6. Instance را انتخاب کنید (مثلاً posScaleComponent1). Properties با F4. MonitorInterval پیش‌فرض 150 ms است و 100 تا 1000 را می‌پذیرد.
7. آیکون صاعقه (Events) را بزنید؛ روی ReadingReceived دوبار کلیک کنید. برای Shown و FormClosed نیز خود فرم را انتخاب کرده و رویداد بسازید.

### تصاویر واقعی Visual Studio

![گروه SADR Pos Scale در Toolbox و PosScaleComponent.](images/v0.1.5/11-vs-toolbox.png)

*گروه SADR Pos Scale در Toolbox و PosScaleComponent.*

![کامپوننت غیرتصویری پس از Drag & Drop در Component Tray.](images/v0.1.5/12-vs-component-tray.png)

*کامپوننت غیرتصویری پس از Drag & Drop در Component Tray.*

![Properties کامپوننت؛ MonitorInterval با مقدار پیش‌فرض 150 میلی‌ثانیه.](images/v0.1.5/13-vs-properties.png)

*Properties کامپوننت؛ MonitorInterval با مقدار پیش‌فرض 150 میلی‌ثانیه.*

![شش رویداد کامپوننت و اتصال ReadingReceived به Event Handler.](images/v0.1.5/14-vs-events.png)

*شش رویداد کامپوننت و اتصال ReadingReceived به Event Handler.*

## ۲. نخستین نمایش وزن (C# 4 به بالا)

در بالای فایل فرم:
```csharp
using System;
using System.Windows.Forms;
using Sadr.PosScale.Sdk.Compatibility;
```
داخل کلاس فرم، با نام Event Handlerهای تولیدشده توسط Designer:
```csharp
private void Form1_Shown(object sender, EventArgs e)
{
    posScaleComponent1.StartMonitoring();
}

private void posScaleComponent1_ReadingReceived(object sender, ScaleReading e)
{
    Text = e.IsFresh
        ? e.Kilograms.Value.ToString("0.000") + " kg"
        : "Weight unavailable";
}

private void Form1_FormClosed(object sender, FormClosedEventArgs e)
{
    posScaleComponent1.StopMonitoring();
}
```
اجرای فرم با F5؛ تغییر وزن ترازو باید عنوان فرم را تغییر دهد. این مثال حداقلی برای تست است، نه رابط نهایی فروش. در محصول واقعی آخرین Snapshot را نگه دارید و با UI Timer (مثلاً 100 ms) IsFresh را مجدداً بررسی کنید تا حتی در نبود رویداد جدید، وزن منقضی حذف شود. در زمان ثبت فروش یک خواندن تازه انجام دهید. StartMonitoring بعد از نمایش فرم روی UI Thread فراخوانی شود، نه در Designer.

## ۳. فرمان‌های روزمره با C# 5+ / async (Framework 4.5+ یا .NET جدید)

این مثال نیازمند C# 5+ و APIهای await سازگار (Framework 4.5+ یا .NET جدید) است؛ برای Framework 4.0 با ابزار استاندارد از بخش بعد استفاده کنید. یک Button با نام btnZero ایجاد و رویداد Click آن را متصل کنید. مثال Zero:
```csharp
private async void btnZero_Click(object sender, EventArgs e)
{
    btnZero.Enabled = false;
    try
    {
        await posScaleComponent1.ZeroAsync();
        MessageBox.Show("Command acknowledged");
    }
    catch (Exception ex)
    {
        var sdk = ex as PosScaleSdkException;
        MessageBox.Show(sdk == null ? ex.Message : sdk.ErrorCode);
        // نتیجه ممکن است نامشخص باشد؛ وضعیت ترازو را بررسی کنید.
    }
    finally
    {
        if (!IsDisposed) btnZero.Enabled = true;
    }
}
```
در فرم کامل یک پرچم Busy مشترک برای همه دکمه‌ها داشته باشید، همه فرمان‌ها را هنگام اجرا غیرفعال کنید و بعد از فرمان وزن قبلی را معتبر فرض نکنید. برای Tare، ClearTare و Manual Tare به ترتیب TareAsync، ClearTareAsync و SetManualTareAsync(250) فراخوانی می‌شوند. مقدار پارسنگ دستی گرم صحیح 1–9990 است. فرمان صرفاً با اقدام صریح کاربر؛ نه در Timer یا ReadingReceived.

## ۴. C# 4 بدون async/await

برای ابزارهای قدیمی، از ContinueWith روی UI scheduler استفاده کنید. الگوی کامل مدیریت Busy، خطا و بستن فرم در samples/Sadr.PosScale.CSharp.Sample/MainForm.cs وجود دارد. روی UI Thread از Task.Wait و Result مسدودکننده استفاده نکنید.

## ۵. استفاده از NuGet در .NET جدید

در Visual Studio: Tools → NuGet Package Manager → Package Manager Settings → Package Sources. پوشه nuget در ریپوی عمومی را با یک نام مانند SADR Local اضافه کنید؛ nuget.org برای وابستگی‌های Microsoft فعال باشد. روی پروژه Manage NuGet Packages، منبع SADR Local، بسته Sadr.PosScale.Sdk.Compatibility نسخه 0.1.5 را نصب کنید. برای restore وابستگی‌ها از منابع مجاز استفاده کنید. پروژه باید Target Windows داشته باشد (مثلاً net10.0-windows). این بسته در NuGet.org به عنوان بسته عمومی صدر منتشر نشده است.

Designer در پروژه‌های .NET جدید ممکن است روش کشف کامپوننت متفاوت داشته باشد. نصب بسته به تنهایی تضمین نمی‌کند Toolbox خودکار پر شود. اگر کامپوننت کشف نشد، برای اتصال مستقیم از PosScaleSdkClient استفاده کنید و نسخه IDE/Target را به پشتیبانی گزارش دهید.

## ۶. نمونه کامل و مرحله بعد

samples/Sadr.PosScale.CSharp.Sample/Sadr.PosScale.Compatibility.Sample.csproj را باز کنید؛ DLL از مسیر مشترک ریپو و برند از منابع نمونه خوانده می‌شود. F5، وزن، شمارنده نمونه و تغییر وزن، وضعیت اتصال و پایداری، فرمان‌ها و شمارنده خطاها را بررسی کنید. نمونه C# 4 از Task continuation استفاده می‌کند. راهنمای [مرجع کامل SDK](SDK-REFERENCE.md) و [عیب‌یابی](TROUBLESHOOTING.fa.md) را مطالعه کنید.

---
شرکت مهندسی توزین صدر | Tozin Sadr Engineering — خدمات: 021-91090644 — [sadrgroup.ir](https://sadrgroup.ir)
