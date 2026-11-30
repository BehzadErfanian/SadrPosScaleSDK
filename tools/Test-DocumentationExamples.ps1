# Windows PowerShell 5.1+. Compile actual documentation snippets against the
# released SDK; test the shipped web client with mocked fetch only.
# No installer, Runtime, COM, real token or hardware operations.
param([Parameter(Mandatory=$true)][string]$ZipPath)
$ErrorActionPreference = 'Stop'
$repo = Split-Path $PSScriptRoot -Parent
$zip = (Resolve-Path -LiteralPath $ZipPath).Path
$expected = (Get-Content -LiteralPath "$zip.sha256.txt" -Raw).Trim()
if ($expected -notmatch '^[a-fA-F0-9]{64}$' -or (Get-FileHash -LiteralPath $zip -Algorithm SHA256).Hash -ine $expected) {
    throw 'Release ZIP SHA256 mismatch.'
}
$stage = Join-Path ([IO.Path]::GetTempPath()) ('sadr-doc-check-' + [Guid]::NewGuid().ToString('N'))
$package = Join-Path $stage 'package'
$utf8 = New-Object System.Text.UTF8Encoding($true)
function Write-Utf8([string]$Path,[string]$Content) { [IO.File]::WriteAllText($Path,$Content,$utf8) }
function Run-Native([string]$Exe,[string[]]$Arguments) {
    & $Exe @Arguments
    if ($LASTEXITCODE -ne 0) { throw "$Exe failed ($LASTEXITCODE): $($Arguments -join ' ')" }
}
try {
    New-Item -ItemType Directory -Path $stage | Out-Null
    Expand-Archive -LiteralPath $zip -DestinationPath $package
    $dll = Join-Path $package 'dll/net40/Sadr.PosScale.Sdk.Compatibility.dll'
    $feed = Join-Path $package 'nuget'
    $web = Join-Path $package 'samples/Sadr.PosScale.Web.Sample'
    foreach ($file in @($dll,(Join-Path $feed 'Sadr.PosScale.Sdk.Compatibility.0.1.5.nupkg'),(Join-Path $web 'test.mjs'),(Join-Path $web 'sadr-pos-scale.mjs'))) {
        if (!(Test-Path -LiteralPath $file -PathType Leaf)) { throw "Missing release file: $file" }
    }
    $config = Join-Path $stage 'NuGet.Config'
    $feedXml = [System.Security.SecurityElement]::Escape($feed)
    Write-Utf8 $config @"
<?xml version="1.0" encoding="utf-8"?>
<configuration>
  <packageSources>
    <clear />
    <add key="SadrLocal" value="$feedXml" />
    <add key="nuget.org" value="https://api.nuget.org/v3/index.json" protocolVersion="3" />
  </packageSources>
  <packageSourceMapping>
    <clear />
    <packageSource key="SadrLocal"><package pattern="Sadr.PosScale.Sdk.Compatibility" /></packageSource>
    <packageSource key="nuget.org"><package pattern="*" /></packageSource>
  </packageSourceMapping>
</configuration>
"@
    $cache = Join-Path $stage 'packages'
    $documents = @((Get-Item -LiteralPath (Join-Path $repo 'README.md'))) + @(Get-ChildItem -LiteralPath (Join-Path $repo 'docs') -Filter '*.md' -File)
    $snippets = @()
    $ticks = ([string][char]96) * 3
    $fence = '(?ms)^' + $ticks + '(?<lang>[a-zA-Z0-9_-]+)[ \t]*\r?\n(?<code>.*?)\r?\n' + $ticks + '[ \t]*\r?$'
    $linkCount = 0
    foreach ($doc in $documents) {
        $raw = Get-Content -LiteralPath $doc.FullName -Raw -Encoding UTF8
        $blocks = [regex]::Matches($raw,$fence)
        $n = 0
        foreach ($match in $blocks) {
            $n++
            $snippets += [pscustomobject]@{ Doc=$doc.Name; Index=$n; Lang=$match.Groups['lang'].Value; Code=$match.Groups['code'].Value }
        }
        $prose = [regex]::Replace($raw,$fence,'')
        foreach ($m in [regex]::Matches($prose,'\]\((?<path>[^)\s]+)\)')) {
            $rel = $m.Groups['path'].Value
            if ($rel -match '^(https?://|mailto:|#)') { continue }
            $rel = ($rel -split '#',2)[0]
            if ($rel -notmatch '\.(md|png)$') { continue }
            if (!(Test-Path -LiteralPath (Join-Path $doc.DirectoryName $rel) -PathType Leaf)) { throw "Missing local doc link: $($doc.Name) -> $rel" }
            $linkCount++
        }
    }
    $cs = @($snippets | Where-Object { $_.Lang -eq 'csharp' })
    $js = @($snippets | Where-Object { $_.Lang -eq 'javascript' })
    $ps = @($snippets | Where-Object { $_.Lang -eq 'powershell' })
    if ($cs.Count -lt 9 -or $js.Count -lt 2 -or $ps.Count -lt 9) { throw 'Unexpected documentation snippet count; check fence extraction.' }
    $unknown = @($snippets | Where-Object { $_.Lang -notin @('csharp','javascript','powershell','mermaid') })
    if ($unknown.Count) { throw "Unclassified fenced language: $($unknown[0].Lang)" }

    # Parse PowerShell without running live examples.
    foreach ($s in $ps) {
        $tokens = $null; $errors = $null
        [void][System.Management.Automation.Language.Parser]::ParseInput($s.Code,[ref]$tokens,[ref]$errors)
        if ($errors.Count) { throw "PowerShell syntax: $($s.Doc) block $($s.Index): $($errors[0].Message)" }
    }
    Write-Host "PASS: $linkCount local Markdown/image links; $($ps.Count) PowerShell snippets parsed (not executed)"

    # Compile exactly the fenced source inside minimal host classes; do not run.
    foreach ($target in @('net40','net48','net10.0-windows')) {
        $dir = Join-Path $stage "compile-$target"
        New-Item -ItemType Directory -Path $dir | Out-Null
        $compiled = 0
        $skipped = 0
        foreach ($s in $cs) {
            if ($target -eq 'net40' -and $s.Code -match '\basync\b|\bawait\b') { $skipped++; continue }
            $compiled++
            $imports = [regex]::Matches($s.Code,'(?m)^[ \t]*using[ \t]+[A-Za-z0-9_.]+;[ \t]*\r?$')
            $body = [regex]::Replace($s.Code,'(?m)^[ \t]*using[ \t]+[A-Za-z0-9_.]+;[ \t]*\r?\n?','')
            $usingLines = @('using System;','using System.Windows.Forms;','using System.Threading.Tasks;','using Sadr.PosScale.Sdk.Compatibility;')
            $usingLines += @($imports | ForEach-Object { $_.Value.Trim() })
            $header = ($usingLines | Select-Object -Unique) -join [Environment]::NewLine
            if ($body -notmatch '(?m)^[ \t]*private[ \t]+') {
                $body = "private void DocumentedStatements() {$([Environment]::NewLine)$body$([Environment]::NewLine)}"
            }
            $source = @"
$header
internal sealed class Snippet$compiled : Form
{
    private readonly PosScaleComponent posScaleComponent1 = new PosScaleComponent();
    private readonly Button btnZero = new Button();
    $body
}
"@
            Write-Utf8 (Join-Path $dir "Snippet$compiled.cs") $source
            Write-Host "Compile $target : $($s.Doc) block $($s.Index)"
        }
        if ($target -eq 'net40') { $language = '4' } elseif ($target -eq 'net48') { $language = '5' } else { $language = 'latest' }
        $dllXml = [System.Security.SecurityElement]::Escape($dll)
        if ($target -eq 'net10.0-windows') {
            $refs = '<PackageReference Include="Sadr.PosScale.Sdk.Compatibility" Version="0.1.5" />'
            $winForms = '<UseWindowsForms>true</UseWindowsForms>'
        } else {
            $refs = @"
<PackageReference Include="Microsoft.NETFramework.ReferenceAssemblies" Version="1.0.3" PrivateAssets="all" />
<Reference Include="System.Windows.Forms" />
<Reference Include="System.Drawing" />
<Reference Include="Sadr.PosScale.Sdk.Compatibility"><HintPath>$dllXml</HintPath><Private>true</Private></Reference>
"@
            $winForms = ''
        }
        $project = Join-Path $dir 'DocExamples.csproj'
        Write-Utf8 $project @"
<Project Sdk="Microsoft.NET.Sdk">
  <PropertyGroup>
    <TargetFramework>$target</TargetFramework>
    <OutputType>Library</OutputType>
    <LangVersion>$language</LangVersion>
    <ImplicitUsings>disable</ImplicitUsings>
    <Nullable>disable</Nullable>
    $winForms
  </PropertyGroup>
  <ItemGroup>
    $refs
  </ItemGroup>
</Project>
"@
        Run-Native 'dotnet' @('restore',$project,'--configfile',$config,"-p:RestorePackagesPath=$cache")
        Run-Native 'dotnet' @('build',$project,'-c','Release','--no-restore',"-p:RestorePackagesPath=$cache")
        Write-Host "PASS: $target compiled $compiled documented C# blocks (skipped $skipped async blocks where unsupported)"
    }

    # Actual shipped client, with fake token and strict GET-only mock.
    $i = 0
    foreach ($s in $js) {
        $i++
        $file = Join-Path $web "doc-snippet-$i.mjs"
        $prefix = @'
import assert from 'node:assert/strict';
const operatorProvidedToken = 'a'.repeat(64);
let reads = 0;
globalThis.fetch = async (url, options) => {
  assert.equal(url, 'http://127.0.0.1:18765/api/v1/weight');
  assert.equal(options.method, 'GET');
  assert.equal(options.headers.Authorization, 'Bearer ' + operatorProvidedToken);
  reads++;
  return new Response(JSON.stringify({
    status: 'Valid', isConnected: true, kilograms: 0.505,
    stability: 'Stable', sampledAtUtc: new Date().toISOString(),
    isValid: true, isStable: true
  }), {status: 200});
};
'@
        $suffix = @'
assert.equal(await readWeight(), 0.505);
assert.equal(reads, 1);
console.log('PASS: documented JavaScript example with mock fetch');
'@
        Write-Utf8 $file ($prefix + [Environment]::NewLine + $s.Code + [Environment]::NewLine + $suffix)
        Run-Native 'node' @('--check',$file)
        Run-Native 'node' @($file)
        Write-Host "PASS: $($s.Doc) JavaScript block $($s.Index)"
    }
    Run-Native 'node' @((Join-Path $web 'test.mjs'))
    Write-Host 'PASS: documentation links, PowerShell syntax, C# compilation and JavaScript mock tests. No live device operations.'
} finally {
    if (Test-Path -LiteralPath $stage) { Remove-Item -LiteralPath $stage -Recurse -Force }
}
