# Developer FAQ — Runtime 0.2.9 / SDK 0.1.5

> [Install or upgrade Runtime 0.2.9](INSTALL.md) · [Frozen SDK 0.1.5](SDK-FILES.md) · [Model capabilities](MODEL-SUPPORT.md). Upgrade Runtime only for new models. Missing controls on Vista B/LSG are expected.

[فارسی](FAQ.fa.md) · [Installation](INSTALL.md) · [Troubleshooting](TROUBLESHOOTING.md)

### 1. Does my application open the serial port?

No. Runtime owns COM; use the SDK or the local HTTP API.

### 2. Does a Framework 4.x client need .NET 10 installed?

The net40 client itself does not require the .NET 10 SDK. Runtime is self-contained; use the appropriate full Framework for the consuming app.

### 3. Which targets are supported?

net40 targets full Framework 4.x; net5.0-windows targets Windows .NET 5+. Framework-targeted and .NET 10 samples were tested; intermediate runtimes and IDEs require validation. .NET Core 3.1 and Android are not included.

### 4. Which file goes into Toolbox?

For Framework use dll/net40/Sadr.PosScale.Sdk.Compatibility.dll via Choose Items in WinForms Designer. It appears in the nonvisual Component Tray.

### 5. Why is the package missing from NuGet.org?

Version 0.1.5 is a local package in the repository; see [SDK files](SDK-FILES.md). Add nuget/ as a source; NuGet.org provides Microsoft dependencies.

### 6. What about WPF, console or non-UI apps?

Use PosScaleSdkClient and GetWeightAsync, or synchronous methods off the UI thread. No component is required.

### 7. Why does async/await fail in Framework 4.0?

Stock C#4/Framework4.0 does not support await. Use the sample's Task continuations on the UI scheduler. Async examples target C#5+ with Framework4.5+ or modern .NET.

### 8. What are the units and how is zero represented?

Kilograms is decimal? in kg. Valid zero differs from null; check IsFresh.

### 9. Which event should update the display?

ReadingReceived includes invalid snapshots. Recheck IsFresh with a UI timer to clear expiry even without a new event.

### 10. Why does WeightChanged not fire repeatedly?

It reports first valid numeric weight and subsequent changes. Constant weight or reconnection at the same value need not raise it.

### 11. Is IsStable enough for a sale?

No. Acquire a fresh valid snapshot immediately before use; check IsStable as required. Stability is a software estimate in the original Runtime; the multi-model Runtime reports the configured software or LSG hardware source. See [model support](MODEL-SUPPORT.md).

### 12. Can I retain the last weight after a disconnect?

Not for sales. Clear the displayed value and reject invalid or expired snapshots.

### 13. What is the manual tare unit?

Whole grams 1–9990. Use ClearTareAsync to clear; zero is not a valid SetManualTareAsync input.

### 14. Should I repeat a timed-out command?

Never automatically. It may already have executed. Inspect the physical scale and read a fresh snapshot before any deliberate operator action.

### 15. Can multiple programs read weight?

Runtime is shared and supports multiple readers. Serialize mutations within your application and handle busy responses.

### 16. Must my POS always run as administrator?

Installation/configuration needs elevation. Normal client operation is intended to be unelevated; validate the actual ordinary-user account.

### 17. Does closing the form or display stop Runtime?

No. StopMonitoring stops only that client monitor; Runtime is independent.

### 18. Does C# SDK require an HTTP token?

No. The token is for HTTP API requests. Obtain it through authorized settings and never store it in source or logs.

### 19. Why does my HTTPS site fail to reach localhost?

Check exact registered origin, port, CORS and local-network permission. Test built-in UI first; never disable browser security.

### 20. Can a cloud backend directly reach the scale?

Its 127.0.0.1 is the cloud server, not the scale PC. The current API is loopback-only; do not expose it on LAN or Internet.

### 21. Can the SDK calibrate or override weight?

No. Only weight reading and ordinary weighing commands are public.

### 22. What are the branding and usage terms?

0.1.5 is for authorized evaluation subject to agreed terms. Show the official SADR name/logo in the integration UI or headless documentation. Production distribution and final licensing are separate.

### 23. Why is the installer agreement blank?

Known preview UI issue. Obtain and accept readable approved terms separately before installing; the checkbox alone is not enough.

### 24. What should I send to support?

SDK/Runtime versions, target, OS/IDE/browser, model, COM, error code, steps and whether the supplied sample works. Never send token or customer private data.

---
Tozin Sadr Engineering | شرکت مهندسی توزین صدر — 021-91090644 — [sadrgroup.ir](https://sadrgroup.ir)
