# SADR POS Scale — Developer Runtime 0.2.9 / SDK 0.1.5

Tozin Sadr Engineering. Evaluation only, not a production release. The supplied Developer MSI is unsigned. Obtain company approval and accept the separately agreed evaluation terms before installation. Use an isolated test PC and scale. Do not redistribute this package.

See the [historical 0.1.5 visual walkthrough](VISUAL-GUIDE.md) for older screenshots; use the current installation guide for 0.2.9.

[Full installation guide](INSTALL.md) · [C# guide](CSHARP.md) · [FAQ](FAQ.md) · [Troubleshooting](TROUBLESHOOTING.md)

## 1. Install
Download [Developer MSI 0.2.9](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases/download/v0.2.9-runtime-preview/SADR-PosScale-Developer-0.2.9-x64.msi) and its [SHA256](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases/download/v0.2.9-runtime-preview/SADR-PosScale-Developer-0.2.9-x64.msi.sha256.txt), then follow [installation and upgrade](INSTALL.md). On upgrade keep SDK 0.1.5 and the consuming application unchanged. Select the actual model, COM, matching baud and (LSG only) stability source in Settings. Confirm the display and test normal weighing. See [model support](MODEL-SUPPORT.md). SDK users do not open COM directly. The installed Runtime uses .NET 10 independently of the consuming application.

Get the unchanged [SDK files and samples](SDK-FILES.md) from the repository.

## 2. C# integration
For full .NET Framework 4.x use dll/net40/Sadr.PosScale.Sdk.Compatibility.dll and its XML file. In a WinForms project add a reference, then Toolbox > Add Tab > Choose Items > .NET Framework Components > Browse to the DLL, select PosScaleComponent and drag it onto the form. Open Properties > Events. Wire ReadingReceived, start in Shown and stop in FormClosed. The component is nonvisual. Six events: ReadingReceived, WeightSampleReceived, WeightChanged, ConnectionChanged, StabilityChanged, CommunicationError.

```csharp
private void Form1_Shown(object sender, EventArgs e)
{
    posScaleComponent1.StartMonitoring();
}
private void posScaleComponent1_ReadingReceived(
    object sender, Sadr.PosScale.Sdk.Compatibility.ScaleReading e)
{
    Text = e.IsFresh ? e.Kilograms.Value.ToString("0.000") + " kg" : "Weight unavailable";
}
private void Form1_FormClosed(object sender, FormClosedEventArgs e)
{
    posScaleComponent1.StopMonitoring();
}
```

Open samples/Sadr.PosScale.CSharp.Sample/Sadr.PosScale.Compatibility.Sample.csproj for the complete Designer-managed example. Use full Framework targeting tools supported by your Visual Studio; retarget the sample if necessary. For modern Windows .NET, use nuget/ as a local package source and install Sadr.PosScale.Sdk.Compatibility 0.1.5, with NuGet.org available for dependencies. net40 and net5.0-windows assets are included; tested live on Framework-targeted and .NET 10 applications, not every intermediate runtime or IDE. Modern Designer discovery must be checked on your IDE.

GetWeightAsync, ZeroAsync, TareAsync, ClearTareAsync, SetManualTareAsync(int grams) are available on the component. Manual tare is an integer from 1 to 9990 grams. Do not block UI with Wait/Result. Use fresh valid stable readings immediately before a sale when required; never treat an invalid reading as zero or retry uncertain commands automatically. Stability is a software estimate in the original Runtime; in the multi-model Runtime it reflects the configured software or LSG hardware source. See [model support](MODEL-SUPPORT.md).

## 3. Web integration
See docs/WEB.md and samples/Sadr.PosScale.Web.Sample/README.md. On the scale PC use the installed local Runtime UI at http://127.0.0.1:18765/ to verify connectivity. The independent sample requires a trusted HTTPS origin registered in Runtime settings and authorized per-installation token. Serve the package root, including assets/brand/SadrLogo.png. Never embed tokens in code, URLs or persistent browser storage. Do not expose the loopback API to the Internet.

API base: http://127.0.0.1:18765/api/v1/ (configurable port). Authorization: Bearer <installation token>. GET weight or status returns status, isConnected, kilograms (number/null), stability, sampledAtUtc, isValid, isStable. POST zero, tare, clear-tare have no body. POST manual-tare uses application/json and {"grams":250}. Commands return {"success":true} or an errorCode. Only explicit operator actions may mutate the scale. Node mock test: node samples/Sadr.PosScale.Web.Sample/test.mjs. Browser/hardware testing remains separate.

Display the official SADR name/logo per docs/BRAND-GUIDELINES.md. Personal developer credit is not required in your UI. Contact your SADR technical representative for support. Report error code, SDK/runtime version, target framework and reproduction steps; never share the token. 

The verified DLL/XML, NuGet, samples and brand assets are in the repository. See [SDK files](SDK-FILES.md). Obtain the Developer Runtime separately from [Releases](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases), subject to authorization. The original ZIP remains historical.

## Support / خدمات و پشتیبانی

Tozin Sadr Engineering — شرکت مهندسی توزین صدر

021-91090644 | [sadrgroup.ir](https://sadrgroup.ir)
