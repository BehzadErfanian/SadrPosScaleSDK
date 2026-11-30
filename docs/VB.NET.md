# VB.NET WinForms — 0.1.5

[فارسی](VB.NET.fa.md) · [Sample source](../samples/Sadr.PosScale.Vb.Sample/README.md) · [SDK package](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases/tag/v0.1.5-preview)

**Validation:** the project operator confirmed working weight and command buttons on both net40 (direct DLL) and net10.0-windows (NuGet), using a physical scale. Separate Designer, disconnect/expiry and full acceptance evidence is not yet recorded. This is still a developer preview.

## Setup

Install and configure the Developer Runtime using [Installation](INSTALL.md). Download the release ZIP and SHA256 sidecar, verify the hash, and extract the ZIP to a known folder. The online sample source is separate from that ZIP. Clone/download this repository.

The VB project uses the same Sadr.PosScale.Sdk.Compatibility DLL and PosScaleComponent as C#. No new DLL or HTTP token is needed.

## Build and run

In PowerShell at this repository root, set the actual extracted ZIP folder (adjust C:\SADR\SDK015):

    $Package = "C:\SADR\SDK015"
    $Dll = Join-Path $Package "dll\net40\Sadr.PosScale.Sdk.Compatibility.dll"
    $Brand = Join-Path $Package "assets\brand"
    $Project = ".\samples\Sadr.PosScale.Vb.Sample\Sadr.PosScale.Vb.Sample.vbproj"

Framework 4.0 using the released DLL:

    dotnet build $Project -c Release "-p:SadrSdkDllPath=$Dll" "-p:SadrBrandDirectory=$Brand"

    & ".\samples\Sadr.PosScale.Vb.Sample\bin\Release\net40\Sadr.PosScale.Vb.Sample.exe"

.NET 10 using the local NuGet package:

    dotnet restore $Project -p:SadrSampleTarget=net10.0-windows --source "$Package\nuget" --source "https://api.nuget.org/v3/index.json" "-p:SadrBrandDirectory=$Brand"

    dotnet build $Project -c Release -p:SadrSampleTarget=net10.0-windows --no-restore "-p:SadrBrandDirectory=$Brand"

    & ".\samples\Sadr.PosScale.Vb.Sample\bin\Release\net10.0-windows\Sadr.PosScale.Vb.Sample.exe"

Use .NET 10 SDK for building this SDK-style sample. Do not use a net40 DLL as the modern target's explicit reference. The installed Runtime is independent. Keep the package source trusted.

## Visual Studio

For a traditional VB WinForms project, add a reference to the net40 DLL, then add PosScaleComponent from Toolbox > Choose Items > .NET Framework Components. The component appears in the nonvisual tray. The sample has MainForm.Designer.vb, WithEvents fields and Handles clauses for all six events. Start monitoring after Shown; stop on FormClosed. See [C# Designer screenshots](CSHARP.md) for the same component UI. Modern Designer discovery and older IDE versions require separate validation. To open the sample Designer, make the actual SDK/brand paths available to the project (the build properties above or a configured local NuGet source and brand path). The SDK-style sample is not a claim of compatibility with VS 2010.

For example, in the generated form class with a WithEvents component named Scale:

    Private Sub OnReading(sender As Object, e As ScaleReading) Handles Scale.ReadingReceived
        Text = If(e.IsFresh, e.Kilograms.Value.ToString("0.000") & " kg", "--.--- kg")
    End Sub

Import Sadr.PosScale.Sdk.Compatibility. The full sample uses a UI timer to expire old readings and a shared command gate. VB10/stock Framework 4.0 uses Task continuations instead of Await. Never block the UI with Wait/Result. For a sale re-read and check freshness and required stability immediately before use. Valid zero differs from null. Never automatically repeat an uncertain command.

See [SDK reference](SDK-REFERENCE.md), [Troubleshooting](TROUBLESHOOTING.md), and [FAQ](FAQ.md).

---
Tozin Sadr Engineering | شرکت مهندسی توزین صدر — 021-91090644 — [sadrgroup.ir](https://sadrgroup.ir)
