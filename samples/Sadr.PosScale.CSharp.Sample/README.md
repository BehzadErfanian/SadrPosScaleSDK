# C# WinForms — classic Framework sample (0.1.5)

The same classic project source as the developer ZIP, taken from accepted SDK revision `bd90d2d0d24742b4549afe8a6ea6e8e751028c4b`. The project references the shared frozen SDK at `../../dll/net40/` when available. See [SDK files](../../docs/SDK-FILES.md). The original lib-folder instructions below remain a fallback. Obtain the authorized [release ZIP](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases/tag/v0.1.5-preview), verify its SHA256 and extract it. Create a `lib` folder beside this csproj and copy both files from the ZIP's `dll/net40/`:

- Sadr.PosScale.Sdk.Compatibility.dll
- Sadr.PosScale.Sdk.Compatibility.xml

Alternatively open the already prepared `classic-sample` project inside the ZIP. Open Sadr.PosScale.Compatibility.Sample.csproj in a compatible Visual Studio with full Framework 4.x targeting tools. If net40 is unavailable, retarget to a supported full Framework version. The traditional project does not require the .NET 10 SDK. Install/configure the matching Windows Runtime before running the form. The Designer contains the nonvisual component and all six events. Start monitoring on Shown, stop on close. See [C# guide](../../docs/CSHARP.md), [SDK reference](../../docs/SDK-REFERENCE.md), and [FAQ](../../docs/FAQ.md). The sample remains an authorized developer preview.

## فارسی

همان سورس نمونه کلاسیک داخل ZIP نسخه 0.1.5 است. دو فایل DLL و XML را از پوشه dll/net40 بسته، داخل پوشه lib کنار csproj کپی کنید یا نمونه آماده classic-sample را مستقیماً از ZIP باز کنید. نصب و تنظیم Runtime الزامی است؛ پروژه مستقیم به COM وصل نمی‌شود. [راهنمای فارسی](../../docs/CSHARP.fa.md) · [نصب](../../docs/INSTALL.fa.md).
