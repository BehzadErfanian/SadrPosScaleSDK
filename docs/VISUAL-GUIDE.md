# SADR POS Scale SDK 0.1.5 — historical illustrated walkthrough

Actual historical screenshots from the tested Windows developer preview 0.1.5. The 0.2.9 installer and settings layout differ; follow the [current installation guide](INSTALL.md) and [model support](MODEL-SUPPORT.md). The Visual Studio component itself remains SDK 0.1.5. [Download](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases/tag/v0.1.5-preview) · [English quickstart](QUICKSTART.md) · [Persian installation guide](INSTALL.fa.md).

[Full English installation](INSTALL.md) · [C#](CSHARP.md) · [Web](WEB.md) · [Troubleshooting](TROUBLESHOOTING.md)

## Installer

Use an authorized evaluation workstation. The unsigned preview has a known blank agreement-text area. Read and accept the separately supplied evaluation terms before proceeding; a checked box does not substitute for readable terms. If not authorized, stop installation.

![Installer agreement screen; the preview has a known blank agreement-text area.](images/v0.1.5/01-installer-license.png)

*Installer agreement screen; the preview has a known blank agreement-text area.*

![Acceptance checkbox and Install button; this shows the UI state, not approval of unreadable terms.](images/v0.1.5/02-installer-acceptance.png)

*Acceptance checkbox and Install button; this shows the UI state, not approval of unreadable terms.*

![Installation progress while files are copied.](images/v0.1.5/03-installer-progress.png)

*Installation progress while files are copied.*

![Installation completed. Runtime starts automatically; Display starts at next Windows sign-in.](images/v0.1.5/04-installer-finish.png)

*Installation completed. Runtime starts automatically; Display starts at next Windows sign-in.*

## Runtime settings and display

Open Service settings from the tray, choose the actual COM port, save and verify the weight. Saving settings restarts an active service.

![System tray menu: Show, Hide, Service settings, Open web UI and Exit Display.](images/v0.1.5/05-tray-menu.png)

*System tray menu: Show, Hide, Service settings, Open web UI and Exit Display.*

![Runtime settings: COM5 is an example, HTTP port, allowed HTTPS origins and Copy API token. No token is shown.](images/v0.1.5/06-runtime-settings.png)

*Runtime settings: COM5 is an example, HTTP port, allowed HTTPS origins and Copy API token. No token is shown.*

![Floating Display showing 0.505 kg, connected and stable, with Zero, Tare and Clear Tare.](images/v0.1.5/07-floating-display.png)

*Floating Display showing 0.505 kg, connected and stable, with Zero, Tare and Clear Tare.*

![Windows service properties: Automatic startup and Running.](images/v0.1.5/08-windows-service.png)

*Windows service properties: Automatic startup and Running.*

## Local web interface

Use the built-in local UI. Obtain the per-installation token from the authorized settings interface; never share or persist it in code. For the independent HTTPS sample see [Web integration](WEB.md).

![Local web address at the default port 18765.](images/v0.1.5/09-local-web-address.png)

*Local web address at the default port 18765.*

![Built-in web UI after successful connection; weight, connection, stability and manual tare.](images/v0.1.5/10-local-web-ui.png)

*Built-in web UI after successful connection; weight, connection, stability and manual tare.*

## Visual Studio component

Use the net40 DLL from the extracted ZIP in a full .NET Framework WinForms project. Create a toolbox group, choose items, browse to the DLL, drag the component onto the form and open Properties and Events. The screenshots show Framework WinForms; modern Designer discovery may differ. Start monitoring on the UI thread after the form is shown, and stop it on close. See [SDK reference](SDK-REFERENCE.md) and [C# guide](CSHARP.fa.md).

![SADR Pos Scale toolbox group containing PosScaleComponent.](images/v0.1.5/11-vs-toolbox.png)

*SADR Pos Scale toolbox group containing PosScaleComponent.*

![Nonvisual component in the Component Tray after drag and drop.](images/v0.1.5/12-vs-component-tray.png)

*Nonvisual component in the Component Tray after drag and drop.*

![Component Properties: MonitorInterval defaults to 150 ms.](images/v0.1.5/13-vs-properties.png)

*Component Properties: MonitorInterval defaults to 150 ms.*

![All six component events, with ReadingReceived connected to a handler.](images/v0.1.5/14-vs-events.png)

*All six component events, with ReadingReceived connected to a handler.*

---
Tozin Sadr Engineering | 021-91090644 | [sadrgroup.ir](https://sadrgroup.ir)
