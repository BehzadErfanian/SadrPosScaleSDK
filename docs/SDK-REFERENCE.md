# SDK reference / مرجع فنی SDK — 0.1.5

> The 0.1.5 SDK contract is retained by the multi-model Runtime 0.2.9. See [model capabilities and limitations](MODEL-SUPPORT.md); unavailable commands return operation_not_supported.

[فارسی](SDK-REFERENCE.fa.md)

Assembly: Sadr.PosScale.Sdk.Compatibility.dll; namespace: `Sadr.PosScale.Sdk.Compatibility`. Full Framework net40 and Windows net5.0-windows package assets. The SDK talks to the installed local Runtime; it does not own COM and needs no HTTP token.

## PosScaleComponent

Nonvisual System.ComponentModel.Component. Constructors: PosScaleComponent() or PosScaleComponent(IContainer container). No design-time operations. MonitorInterval (int): 100–1000 ms, default 150. Delay between delivered observations, not a guaranteed sampling rate. StartMonitoring captures the caller synchronization context; call after showing the form on UI thread. StopMonitoring and Dispose stop only the local monitor, not the Windows service. Event handlers must return quickly.

| Method | Return | Meaning |
|---|---|---|
| StartMonitoring() | void | start sequential monitoring |
| StopMonitoring() | void | stop monitoring |
| GetWeightAsync(CancellationToken token = default) | Task&lt;ScaleReading&gt; | read current snapshot |
| ZeroAsync(token) | Task | normal zero |
| TareAsync(token) | Task | normal tare |
| ClearTareAsync(token) | Task | remove tare |
| SetManualTareAsync(int grams, token) | Task | integer 1–9990 grams |

All command tokens are optional. A successfully completed command Task represents acknowledgement; cancellation, exception or timeout does not necessarily prove a sent command did not execute.

## Events (all six)

| Event | EventArgs | When raised |
|---|---|---|
| ReadingReceived | ScaleReading | every observation including unavailable; primary display event |
| WeightSampleReceived | ScaleReading | every valid observation, even unchanged |
| WeightChanged | ScaleReading | first valid numeric weight and subsequent numeric changes |
| StabilityChanged | ScaleReading | first observation and effective stability change |
| ConnectionChanged | ScaleReading | first observation and connection state change |
| CommunicationError | CommunicationErrorEventArgs | first error in each communication failure episode |

The first five use EventHandler&lt;ScaleReading&gt;. The sixth uses EventHandler&lt;CommunicationErrorEventArgs&gt;; e.Error is Exception. WeightChanged need not fire after reconnect if the weight remains unchanged; do not rely on it to invalidate the display. Observations are sampled, not a guarantee of every hardware transition. Check freshness at point of use. A blocked UI can delay events; never perform slow database/network work in event handlers.

## ScaleReading

Immutable snapshot. Invalid measurements have no numeric weight.

| Property | Type | Interpretation |
|---|---|---|
| Status | ReadingStatus | classification |
| IsConnected | bool | board connection, not proof of valid weight |
| Kilograms | decimal? | kilograms or null; numeric zero is valid |
| Stability | StabilityStatus | effective Runtime stability classification |
| SampledAtUtc | DateTimeOffset? | Runtime sample timestamp |
| IsValid | bool | connected valid measurement with value and timestamp |
| IsStable | bool | valid plus Stable; check freshness separately |
| IsFresh | bool | validity plus age from -25 ms inclusive to less than 400 ms at current UTC |

ReadingStatus values: Unknown (no sample), Valid (usable snapshot), Disconnected (board unavailable), Stale (expired), OutOfRange (outside measurement range), ServiceMode (ordinary weighing unavailable), Invalid (unusable). StabilityStatus: Unknown, Unstable, Stable. In the original Runtime Stable is a software estimate; multi-model Runtime uses the configured source (software or LSG hardware). Neither is metrological certification.

برای نمایش وزن ReadingReceived و IsFresh را ملاک قرار دهید. برای فروش، GetWeightAsync را مجدداً صدا بزنید و بلافاصله قبل از ثبت از اعتبار، تازگی و در صورت نیاز پایداری مطمئن شوید. حتی IsStable به تنهایی کافی نیست. وزن قبلی را در صورت خطا استفاده نکنید.

## PosScaleSdkClient (without Designer)

Synchronous methods: GetWeight() → ScaleReading; Zero(), Tare(), ClearTare(), SetManualTare(int grams) → void. The same async methods and optional CancellationToken as component above are available. Use asynchronous calls on UI threads. No StartMonitoring on direct client. The direct read returns Runtime's current snapshot rather than initiating a unique hardware acquisition.

C# 5+ example for WPF/WinForms/other async callers (Framework 4.5+ or modern .NET):
```csharp
using System;
using System.Threading.Tasks;
using Sadr.PosScale.Sdk.Compatibility;

// Inside an application class:
private async Task<decimal?> ReadSettledWeightAsync()
{
    var client = new PosScaleSdkClient();
    var r = await client.GetWeightAsync();
    if (!r.IsFresh || !r.IsStable)
        return null;
    return r.Kilograms;
}
```
Caller handles exceptions and immediately validates/uses the result; do not cache the decimal for a later sale. If actual commit may be delayed, keep the snapshot and recheck IsFresh, or read again. Synchronous example for a console or background worker:
```csharp
var client = new PosScaleSdkClient();
var r = client.GetWeight();
Console.WriteLine(r.IsFresh ? r.Kilograms.Value.ToString("0.000") : "Unavailable");
```

## Exceptions and retry policy

PosScaleSdkException : IOException exposes ErrorCode. Examples verified in client/server: runtime_timeout, untrusted_runtime, protocol_mismatch, runtime_error, invalid_request, service_mode, busy, disconnected, command_outcome_unknown. Other communication errors may be IOException or platform/permission errors; cancellation may raise OperationCanceledException; invalid manual tare or interval raises ArgumentOutOfRangeException. See [troubleshooting](TROUBLESHOOTING.fa.md). Do not depend on the display text of an exception. Log code/type without customer secrets.

Read-only operations can be polled sequentially; use bounded delay/backoff on errors. Never automatically retry a mutation with unknown outcome. Stop issuing commands, inspect the actual scale and acquire a new snapshot before a deliberate operator action. Serialize mutating commands across your UI. A software timeout is not an undo operation.

## Integration acceptance

Validate stable/unstable readings, valid zero, invalid/stale display clearing, disconnect/reconnect, all four commands, stop/restart of Runtime, closing and reopening the form, ordinary-user operation, and multiple readers. Keep official SADR brand visible according to the brand guide. The package does not provide calibration, raw serial operations or weight override.

Developer credit: Behzad Erfanian (بهزاد عرفانیان). Personal credit is not required in integrator UI.

---
شرکت مهندسی توزین صدر | Tozin Sadr Engineering — خدمات: 021-91090644 — [sadrgroup.ir](https://sadrgroup.ir)
