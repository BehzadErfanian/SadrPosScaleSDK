# Troubleshooting and integration acceptance — Runtime 0.2.9 / SDK 0.1.5

> For multi-model Runtime 0.2.9, verify model, COM and baud first. Missing controls on LSG/Vista B are expected. See [model capabilities and limitations](MODEL-SUPPORT.md).

[فارسی](TROUBLESHOOTING.fa.md) · [FAQ](FAQ.md)

Diagnose in order: scale/cable and COM → Windows Runtime → Floating Display → supplied sample or built-in web UI → your application. Do not modify integration code before the earlier layers work.

| Symptom | Check / action |
|---|---|
| Installer fails | Verify MSI SHA256 and follow installation guide, Windows x64, installation permission, previous edition; unsigned evaluation package. Do not bypass security policy. |
| Service missing | Check Developer installation and SadrPosScaleRuntime. |
| Service stopped | Authorized Service settings → Start; investigate logs. |
| COM missing | Device Manager, adapter driver, cable, Refresh ports. |
| COM busy | Close other serial applications; only Runtime owns COM. |
| Display shows dashes | Check selected COM, board connection, service; ask authorized staff to investigate maintenance state. |
| Incorrect model or baud | Verify actual model, COM and baud in the Scale tab; save and check connection. |
| LSG stability differs from scale | Choose hardware source for board-reported stability; software mode uses the Runtime detector. |
| Vista 70/Plus negative sign missing | Known firmware limitation; do not infer sign from the reported magnitude. |
| Customer display missing | Check Windows Extend mode, enable the customer display, select a non-primary monitor and placement. Reselect if its identity changed. |
| Weight unstable | Check load movement/vibration; wait for stability, do not modify the measurement. |
| SDK sample works, your app fails | Verify assembly, namespace, Windows target, event handler and StartMonitoring on Shown/UI thread. |
| Toolbox item missing | Framework WinForms Designer, .NET Framework Components, Browse net40 DLL, installed full Framework targeting tools. Modern Designer behavior may differ. |
| NuGet restore fails | Repository nuget folder, package version 0.1.5, NuGet.org Microsoft dependencies, Windows target. |
| WeightChanged does not repeat at constant weight | Expected: use ReadingReceived or WeightSampleReceived. |
| Old weight remains on disconnect | Clear invalid data and periodically recheck IsFresh with UI timer. |
| UI freezes | Remove blocking Wait/Result and expensive event work. |
| Command times out | Do not automatically repeat; inspect physical scale and read fresh snapshot. |
| Built-in web page fails | Check actual HTTP port, service and authorized token. |
| Local page works, website fails | Exact HTTPS origin, CORS, browser permission and browser on scale PC. |

![Expected service name, Automatic startup and Running status](images/v0.1.5/08-windows-service.png)

*Expected service name, Automatic startup and Running status.*


## SDK and HTTP errors

runtime_timeout: check service/connection; a sent command may have executed. untrusted_runtime or protocol_mismatch: verify authorized matching Runtime, never bypass peer verification. disconnected: cable/COM. busy or service_mode: wait for authorized operation to end. command_outcome_unknown: inspect scale, obtain fresh reading, no automatic retry. invalid_request: check method/input, manual tare 1–9990 grams. HTTP 401 unauthorized: token; 403 host_forbidden/origin_forbidden/preflight_forbidden: host/origin/request; 429 rate_limited: reduce sequential request frequency; 415 json_required: Content-Type; 405 method_not_allowed: method; 504 request_timeout/command_outcome_unknown: uncertain command. [HTTP reference](HTTP-API.md).

## Read-only diagnostics

```powershell
Get-Service -Name SadrPosScaleRuntime
Get-CimInstance Win32_Service -Filter "Name='SadrPosScaleRuntime'" | Select-Object Name,State,StartMode
(Get-Item "C:\Program Files\SADR POS Scale\Runtime\Sadr.PosScale.Runtime.exe").VersionInfo | Format-List ProductVersion,FileVersion
```

Adjust the default install path if needed. Inspect Runtime/Logs under the installation directory with authorized access. Remove sensitive details before sending logs; never share the token, private settings or customer sales data.

## Acceptance checklist

- [ ] Floating Display and supplied independent sample both read weight.
- [ ] Valid zero is distinct from null; display kg with three decimals.
- [ ] Stable/unstable readings, changed weight, stale clearing.
- [ ] Disconnect/reconnect and stop/start Runtime on lab system.
- [ ] Zero, Tare, Clear Tare and Manual Tare on authorized hardware.
- [ ] Shared command gate; no automatic repeat after uncertain outcome.
- [ ] Close/reopen forms without stopping Runtime; event delivery resumes.
- [ ] Ordinary-user operation after administrator installation/configuration.
- [ ] Web origin, token and actual target-browser permissions.
- [ ] Brand and evaluation terms respected.

If unresolved, provide SDK/Runtime version, Windows/IDE/browser version, target framework, scale model, COM, failed stage, error code, steps and redacted screenshot/log. State whether Floating Display and supplied sample work on the same PC.

---
Tozin Sadr Engineering | شرکت مهندسی توزین صدر — 021-91090644 — [sadrgroup.ir](https://sadrgroup.ir)
