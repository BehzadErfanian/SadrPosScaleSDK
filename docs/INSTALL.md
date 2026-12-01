# Installation and configuration — SDK 0.1.5

> For the multi-model Runtime 0.2.9, see [model selection and settings](MODEL-SUPPORT.md) and obtain the newer Developer MSI from Releases when available. This guide illustrates the historical 0.1.5 installer.

[فارسی](INSTALL.fa.md) · [Download and SHA256](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases/tag/v0.1.5-preview) · [Illustrated walkthrough](VISUAL-GUIDE.md)

This Developer Preview is intended for authorized evaluation on an isolated workstation. The installer is unsigned and its agreement text area is blank in this version. Read and accept separately approved evaluation terms before installation. Do not bypass organizational security controls.

## 1. Package contents

Extract the entire ZIP before use.

| Folder/file | Purpose |
|---|---|
| installer/ | Windows x64 Developer MSI, Runtime service and Floating Display |
| dll/net40/ | Framework compatibility DLL and XML IntelliSense documentation |
| nuget/ | Sadr.PosScale.Sdk.Compatibility.0.1.5.nupkg |
| classic-sample/ | Complete WinForms Designer project, DLL and brand assets |
| samples/Sadr.PosScale.Web.Sample/ | Independent HTML/JavaScript example and mock tests |
| assets/brand/ | Official logo and icon |
| docs/ | Quickstarts and draft evaluation terms |
| SHA256SUMS.txt | SHA256 checksums of files inside the package |

Verify the ZIP against the published sidecar:

```powershell
Get-FileHash ".\SADR-POS-Scale-SDK-0.1.5-Partner-Preview.zip" -Algorithm SHA256
```

If the hashes differ, do not install.

## 2. Install

Use supported Windows x64, a genuine SADR scale, the appropriate serial cable/adapter and installed adapter driver. Confirm COM in Device Manager. The self-contained Runtime uses .NET 10; the net40 client does not require the .NET 10 SDK at runtime. A clean-machine installation remains a separate production acceptance check. Administrator permission is required for installation and service settings.

If an earlier edition is present, coordinate downtime, close the display and back up settings. Manager and Developer editions cannot coexist. Run the MSI in installer/. Verify its origin before accepting UAC. Follow the separately agreed evaluation terms.

![Known blank license-text area in the preview installer](images/v0.1.5/01-installer-license.png)

*Known blank license-text area in the preview installer.*

![Acceptance checkbox and Install button; not a substitute for readable agreed terms](images/v0.1.5/02-installer-acceptance.png)

*Acceptance checkbox and Install button; not a substitute for readable agreed terms.*

![Installation progress](images/v0.1.5/03-installer-progress.png)

*Installation progress.*

![Runtime starts automatically; the display starts at next Windows sign-in](images/v0.1.5/04-installer-finish.png)

*Runtime starts automatically; the display starts at next Windows sign-in.*


## 3. Configure the actual COM port

1. Open the SADR tray icon menu and choose Service settings (تنظیمات سرویس).
2. Check service status, refresh the COM list if necessary and choose the real scale port. COM5 is only an example. Close other applications that own the port.
3. Save settings. An active service restarts; do this only during authorized downtime.
4. Choose Show scale (نمایش ترازو) or start the desktop shortcut. Apply an appropriate test load and check changing weight, connection and stability. Test the three ordinary display commands on authorized lab hardware.

![Tray menu with Show, Hide, Service settings, Open web UI and Exit Display](images/v0.1.5/05-tray-menu.png)

*Tray menu with Show, Hide, Service settings, Open web UI and Exit Display.*

![Runtime settings: COM port, HTTP port, authorized HTTPS origins and Copy API token](images/v0.1.5/06-runtime-settings.png)

*Runtime settings: COM port, HTTP port, authorized HTTPS origins and Copy API token.*

![Valid 0.505 kg, connected and stable](images/v0.1.5/07-floating-display.png)

*Valid 0.505 kg, connected and stable.*


Before troubleshooting your code, establish that the Floating Display receives valid weight.

```powershell
Get-Service -Name SadrPosScaleRuntime
```

Expected state: Running. Closing the display or an SDK client does not stop the shared service.

![Windows service properties: Running and Automatic startup](images/v0.1.5/08-windows-service.png)

*Windows service properties: Running and Automatic startup.*


## 4. Configure HTTP only for web/API integration

Default local HTTP port: 18765; the settings UI permits 1024–65535. For an independent browser application, enter the exact HTTPS origin, one per line (scheme, host and optional non-default port; no path, wildcard or trailing slash). Save, which restarts an active service.

Use Copy API token with administrator permission. The per-installation token contains 64 hexadecimal characters. Never publish it, put it in source/URLs/logs or persist it in browser storage. C# SDK users do not need this HTTP credential.

Choose Open web UI (باز کردن رابط وب) from the tray or open http://127.0.0.1:18765/ at the configured port. Enter the token and verify weight. This built-in UI is separate from the independent HTTPS sample.

## Next

[C# integration](CSHARP.md) · [SDK reference](SDK-REFERENCE.md) · [Web guide](WEB.md) · [Troubleshooting](TROUBLESHOOTING.md) · [FAQ](FAQ.md)

---
Tozin Sadr Engineering | شرکت مهندسی توزین صدر — 021-91090644 — [sadrgroup.ir](https://sadrgroup.ir)
