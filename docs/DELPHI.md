# Delphi / Object Pascal — experimental sample 0.1.5

[فارسی](DELPHI.fa.md) · [Sample source](../samples/Sadr.PosScale.Delphi.Sample/README.md) · [Runtime download](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases/tag/v0.1.5-preview)

**Experimental — not compiled or tested.** Provided as-is for authorized evaluation and developer feedback. No Delphi compiler was available to the project operator. The proposed starting target is Delphi/RAD Studio 10.4 Sydney or newer, Windows VCL (Win32/Win64). No IDE, target or hardware compatibility is certified for this sample. Compiler/RTL adjustments may be needed.

## Architecture

SadrScaleClient.pas uses the existing local HTTP API and Delphi RTL, not a .NET DLL, COM interop or direct serial access. Install/configure Developer Runtime on the same Windows scale PC using [Installation](INSTALL.md). Obtain the installation token through authorized settings. The API listens only on loopback. Use no proxy or Internet forwarding, and never hardcode or share the token.

## Build and test

1. Open samples/Sadr.PosScale.Delphi.Sample/SadrDelphiChecks.dpr in Delphi. Build and run the console checks first. They test parsing, valid zero, stale/disconnected status, bad JSON field type and invalid tare input without network requests.
2. Open SadrDelphiSample.dpr and build as a Windows VCL application. MainForm.dfm is editable in the Designer. Copy the official SadrLogo.png from the extracted release ZIP assets/brand next to the built EXE.
3. Run on an authorized test scale PC, enter actual HTTP port (default 18765) and the authorized token into the masked field, then Connect.
4. Verify weight, stable/unstable, Zero, Tare, Clear tare and Manual tare (whole grams 1–9990), disconnect/reconnect and stale clearing. Verify closure during an active request. Test Win32/Win64 separately if required.

## Client API

TSadrScaleClient.Create(port, token), GetWeight, GetStatus, Zero, Tare, ClearTare, ManualTare(grams). TSadrReading has Valid, Connected, Stable, Status, Kilograms (Double), SampledUtc and IsFresh. Invalid zero must not be confused with valid zero: always check Valid/IsFresh. Stability is software estimated. Re-read immediately before sale; never use a stale cached number. ESadrError exposes ErrorCode and OutcomeUnknown. Do not retry uncertain commands automatically. HTTP operations are synchronous in the Unit; call them on a worker thread, as the sample illustrates, not the VCL UI thread.

See [HTTP API](HTTP-API.md). Please report the exact Delphi version, Win32/Win64 target, compiler errors or runtime code and reproduction steps through SADR support or repository issues if enabled. Do not include tokens or private customer data.

---
Tozin Sadr Engineering | شرکت مهندسی توزین صدر — 021-91090644 — [sadrgroup.ir](https://sadrgroup.ir)
