# Documentation example validation — 0.1.5

The online guides are based on the tested 0.1.5 package and public SDK/API contracts. The previously accepted package's complete Framework and .NET 10 samples have passed hardware testing. Newly revised documentation snippets are reviewed against those signatures; compile/syntax/mock verification is a separate check, not new hardware or production certification.

C# 4/Framework 4.0 snippets must compile without async/await. Async examples use Framework 4.5+ with C# 5+ or modern .NET. JavaScript examples require an authorized token input and the supplied module. PowerShell examples that contact the local API require a live authorized Runtime and are not run automatically. Never run mutating commands as part of a documentation test.

## Run the documentation check

Use Windows PowerShell 5.1+, Git, .NET 10 SDK and Node.js 20+. Keep the published ZIP and its .sha256.txt sidecar together. Clone this documentation repository, then run from its root:

```powershell
.\tools\Test-DocumentationExamples.ps1 -ZipPath "C:\Downloads\SADR-POS-Scale-SDK-0.1.5-Partner-Preview.zip"
```

Adjust the path to the downloaded ZIP. The checker verifies the ZIP hash, extracts to a disposable temporary directory, checks relative Markdown/image links, parses PowerShell fences without running them, and compiles the actual C# fences with minimal form wrappers. It uses the released net40 DLL for net40/C#4 (excluding async examples) and net48/C#5, and the released NuGet for net10.0-windows. Restore uses a temporary NuGet.Config and isolated package cache. It executes the actual documented JavaScript examples with a fake credential and mocked fetch, then the shipped mock tests. The installer is not run and no real API, COM or service is accessed. Requires NuGet connectivity for reference assemblies and dependencies.

**Status:** source/API review completed; first Windows execution of this checker is pending. Report its full PASS/failure output. Parsing the PowerShell examples does not validate live administrative or HTTP behavior. This check is not a hardware, Designer or production acceptance test.

The original Release ZIP is unchanged; these are updated online docs.

---
Tozin Sadr Engineering | شرکت مهندسی توزین صدر — 021-91090644 — [sadrgroup.ir](https://sadrgroup.ir)
