# Installation and configuration — Developer Runtime 0.2.9 / SDK 0.1.5

[فارسی](INSTALL.fa.md) · [Developer MSI](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases/download/v0.2.9-runtime-preview/SADR-PosScale-Developer-0.2.9-x64.msi) · [SHA256](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases/download/v0.2.9-runtime-preview/SADR-PosScale-Developer-0.2.9-x64.msi.sha256.txt) · [Release](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases/tag/v0.2.9-runtime-preview) · [SDK files](SDK-FILES.md)

Runtime 0.2.9 was published on December 1, 2026. The original SDK 0.1.5 DLL/XML and NuGet remain unchanged. The Windows x64 Runtime is distributed separately; the repository ZIP does not contain an installer. This unsigned Developer Preview is for authorized technical evaluation on an isolated test system, not production deployment. Approved evaluation terms and written acceptance are required. See [evaluation terms](EVALUATION.md).

## 1. Download and verify

| File | Purpose |
|---|---|
| [Developer MSI](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases/download/v0.2.9-runtime-preview/SADR-PosScale-Developer-0.2.9-x64.msi) | Windows Service, Floating Display and settings |
| [SHA256 sidecar](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases/download/v0.2.9-runtime-preview/SADR-PosScale-Developer-0.2.9-x64.msi.sha256.txt) | Installer checksum |
| [Frozen SDK 0.1.5](SDK-FILES.md) | Framework DLL/XML and multi-target NuGet |
| [Samples](../samples/README.md) | C#, VB.NET, JavaScript and experimental Delphi |

Save both release files in the same download directory. In PowerShell:

```powershell
Get-FileHash ".\SADR-PosScale-Developer-0.2.9-x64.msi" -Algorithm SHA256
```

GitHub-reported installer SHA256: `F42A125EDD8E24DCF0F2C789580425B7F6EB8C7D4DFCFE649B4084C43A9BAC44`.

Compare with the published value and checksum sidecar; do not install if they differ. A matching hash does not replace code signing or approved evaluation terms.

## 2. Install or upgrade

1. Use supported Windows x64 and the correct serial adapter driver; check Device Manager. The Runtime is self-contained .NET 10; a Framework client does not need .NET 10 merely to run. Clean-machine acceptance is separate.
2. Stop sales and weight-consuming applications, securely back up necessary settings, exit Floating Display from the tray and verify ordinary weighing at the device. If the device is in service mode or recovery is blocked, contact SADR support; never remove protection markers manually. Manager and Developer editions cannot coexist.
3. Run the downloaded MSI, accept UAC only after verifying the source, and read the Welcome, License and Ready to Install pages. Do not continue if the agreement is unreadable or unapproved. Do not disable Windows security settings.
4. After installation, verify the service is Running and open the display from its shortcut or tray. Check tray startup after the next Windows sign-in.
5. When upgrading 0.1.5, leave the existing SDK DLL/NuGet and consuming application unchanged. Verify model, COM, baud, web settings and display preferences after upgrade. Settings retention is intended but must be checked on the target machine.

```powershell
Get-Service -Name SadrPosScaleRuntime
```

## 3. Scale and service settings

Open SADR Service settings (تنظیمات سرویس) from the tray menu. Administrative permission is required for settings changes. Version 0.2.9 has four tabs:

| Tab | Controls |
|---|---|
| Service (سرویس) | Status, start, stop, restart, refresh |
| Scale (ترازو) | Model, COM, baud rate, Stable source |
| Web (رابط وب) | Local HTTP port, allowed origins, copy API token |
| Display (نمایشگر) | Cashier size and customer display |

Select the actual model on the Scale tab. See [model capabilities and limitations](MODEL-SUPPORT.md).

| Settings model | Allowed baud (bps) |
|---|---|
| SADR POS Scale | Fixed 9600 |
| T-PLUS - Vista PL (510) | 2400, 9600, 19200, 38400, 115200 |
| Vista B (104) | 2400, 9600, 19200, 38400, 115200 |
| LSG | 300, 600, 1200, 2400, 4800, 9600, 19200, 38400, 57600, 115200 |

Default baud is 9600. Select the real COM number from Device Manager; COM5 is only an example. Refresh the list if needed; close any other program using COM. For LSG, hardware stability is the default and software can be selected. All other models use software stability; the selector is disabled. Save Settings (ذخیره تنظیمات) on Scale or Web restarts an active service; a stopped service remains stopped. Model changes are blocked while a maintenance protection state is retained.

Verify valid zero, positive weight, changing load and stability on Floating Display. Follow model-specific limitations for negative weight and commands; LSG/Vista B are receive-only. Legacy Vista 70/Vista Plus do not reliably transmit negative sign. Test disconnect/reconnect on authorized lab hardware. Do not troubleshoot SDK code until Floating Display receives valid weight.

## 4. Cashier and customer displays

On the Display tab choose small (250 × 132), medium (300 × 160) or large (360 × 196); dimensions are DIPs, affected by Windows DPI. Small is the default. Only supported commands appear for the active model.

Enable Windows extended desktop (Extend), check Show weight on customer monitor (نمایش وزن در مانیتور مشتری), select the second monitor and choose horizontal and vertical placement (nine combinations). The customer window displays weight only. If that monitor is disconnected, the window does not move to the primary monitor. Reselect the monitor if its Windows identity changes. Saving the Display tab does not restart Runtime.

Hiding or closing Floating Display is different from stopping the shared service; SDK/API consumers may continue using it.

## 5. Local web/API configuration

On the Web tab, set the local HTTP port (default 18765, allowed 1024–65535) and exact authorized HTTPS origins, one per line, without path, wildcard or trailing slash. Use Copy API token with administrator permission. The token is 64 hexadecimal characters; never publish it, put it in source/URLs/logs/tickets or persistent browser storage. DLL clients do not need the HTTP credential.

Open the built-in web UI from the tray or http://127.0.0.1:18765/ at the configured port. Enter the token and verify weight. The API is local only; never expose it to the Internet.

## 6. Historical 0.1.5 screenshots

The [illustrated 0.1.5 walkthrough](VISUAL-GUIDE.md) preserves actual older screenshots. Installer and settings layouts changed in 0.2.9; current screenshots have not yet been captured. The blank license area in old images is not a screenshot of the new installer.

![0.1.5 tray menu](images/v0.1.5/05-tray-menu.png)

![0.1.5 Floating Display](images/v0.1.5/07-floating-display.png)

## Next

[Quickstart](QUICKSTART.md) · [C#](CSHARP.md) · [VB.NET](VB.NET.md) · [SDK reference](SDK-REFERENCE.md) · [Web](WEB.md) · [Troubleshooting](TROUBLESHOOTING.md)

---
Tozin Sadr Engineering | شرکت مهندسی توزین صدر — 021-91090644 — [sadrgroup.ir](https://sadrgroup.ir)
