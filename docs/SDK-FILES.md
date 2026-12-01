# SDK 0.1.5 — reusable developer files / فایل‌های ثابت SDK

The original SDK client is frozen at 0.1.5. New scale models and improvements are delivered as separate Developer Runtime MSI releases. No SDK rebuild is needed to support them. The original [0.1.5 preview ZIP](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases/tag/v0.1.5-preview) remains immutable.

## فایل‌های ثابت

| مسیر در ریپو | کاربرد |
|---|---|
| `dll/net40/Sadr.PosScale.Sdk.Compatibility.dll` | رفرنس مستقیم Full .NET Framework 4.x |
| `dll/net40/Sadr.PosScale.Sdk.Compatibility.xml` | راهنمای IntelliSense |
| `nuget/Sadr.PosScale.Sdk.Compatibility.0.1.5.nupkg` | پکیج محلی .NET 5+ Windows و Framework |
| `SDK-0.1.5-SHA256SUMS.txt` | هش SHA256 سه فایل ثابت |

فایل‌ها در ریپو ثبت و هش هر سه از GitHub تأیید شده‌اند. لینک‌های زیر به نسخه ثابت و بررسی‌شده اشاره می‌کنند:

| فایل / File | دانلود / Download |
|---|---|
| .NET Framework 4.x DLL | [DLL](https://raw.githubusercontent.com/BehzadErfanian/SadrPosScaleSDK/9d1defdda2e3e77791a3c10eeb2ea73d1c4fe93f/dll/net40/Sadr.PosScale.Sdk.Compatibility.dll) |
| IntelliSense XML | [XML](https://raw.githubusercontent.com/BehzadErfanian/SadrPosScaleSDK/9d1defdda2e3e77791a3c10eeb2ea73d1c4fe93f/dll/net40/Sadr.PosScale.Sdk.Compatibility.xml) |
| Multi-target NuGet 0.1.5 | [NuGet](https://raw.githubusercontent.com/BehzadErfanian/SadrPosScaleSDK/9d1defdda2e3e77791a3c10eeb2ea73d1c4fe93f/nuget/Sadr.PosScale.Sdk.Compatibility.0.1.5.nupkg) |
| SHA256 | [Checksums](https://raw.githubusercontent.com/BehzadErfanian/SadrPosScaleSDK/9d1defdda2e3e77791a3c10eeb2ea73d1c4fe93f/SDK-0.1.5-SHA256SUMS.txt) |

کل ریپو را Clone یا [Download ZIP](https://github.com/BehzadErfanian/SadrPosScaleSDK/archive/refs/heads/main.zip) کنید؛ برای نصب ترازو، [Developer MSI نسخه 0.2.9](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases/download/v0.2.9-runtime-preview/SADR-PosScale-Developer-0.2.9-x64.msi) و [SHA256](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases/download/v0.2.9-runtime-preview/SADR-PosScale-Developer-0.2.9-x64.msi.sha256.txt) را جداگانه دریافت کنید. ZIP تاریخی شامل نصاب قدیمی است.

سورس نمونه‌ها در [samples](../samples/README.md)، راهنماها در docs و لوگوها در assets/brand از قبل موجودند. نمونه C# از مسیر مشترک dll/net40 استفاده می‌کند. برای NuGet پوشه nuget را به‌عنوان Package Source محلی معرفی کنید. نسخه 0.1.5 را تغییر ندهید. نصب و تنظیم Runtime برای تست واقعی لازم است.

## Maintainer: completed one-time import from the released ZIP

The import was completed at commit 9d1defd; all three remote file SHA256 values match the imported manifest. The commands below are retained for reproducibility only; developers do not need to run them.

Run from the public repository's working copy, with Git and Windows PowerShell. If the original ZIP already exists locally, pass its path using `-ZipPath`; otherwise the script downloads the pinned original release. The script compares its SHA256 with the digest recorded by GitHub and each member against the original SHA256SUMS.txt. It imports exactly the three SDK files and a filtered checksum manifest. It refuses to overwrite different files and never extracts the old installer, internal tools, or stale documents.

    powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\Import-ReleasedSdk.ps1

    git status --short

    git add -- dll/net40/Sadr.PosScale.Sdk.Compatibility.dll dll/net40/Sadr.PosScale.Sdk.Compatibility.xml nuget/Sadr.PosScale.Sdk.Compatibility.0.1.5.nupkg SDK-0.1.5-SHA256SUMS.txt

    git diff --cached --stat

    git commit -m "Distribute immutable SDK 0.1.5 client files"

    git push origin main

Verify the resulting public tree and file hashes. Do not rebuild the client, replace the historical release asset, or upload Manager binaries. Future Runtime releases contain only the Developer MSI and its SHA256 sidecar, subject to acceptance and distribution approval.

## English

For legacy Framework projects reference the net40 DLL and keep the XML beside it. For modern Windows .NET projects configure the repository's nuget directory as a local package source. The samples and brand assets are available directly in the repository; the original preview ZIP remains a fallback and historical release. Install the current authorized Developer Runtime separately. See [model support](MODEL-SUPPORT.md) and [SDK reference](SDK-REFERENCE.md). The evaluation conditions remain unchanged; see [EVALUATION.md](EVALUATION.md).
