# Copy only the three immutable public SDK files from the original verified release.
# Windows PowerShell 5.1+. No build, installer execution, extraction of private files,
# Git staging, commit or push. The original ZIP is never modified.
param([string]$ZipPath)
$ErrorActionPreference = 'Stop'
$repo = Split-Path $PSScriptRoot -Parent
$expectedZip = '1c8f8369ef73d7875458e4f7cc75eb3a8c0590386b4924bf94037837788e41e4'
$url = 'https://github.com/BehzadErfanian/SadrPosScaleSDK/releases/download/v0.1.5-preview/SADR-POS-Scale-SDK-0.1.5-Partner-Preview.zip'
$paths = @(
    'dll/net40/Sadr.PosScale.Sdk.Compatibility.dll',
    'dll/net40/Sadr.PosScale.Sdk.Compatibility.xml',
    'nuget/Sadr.PosScale.Sdk.Compatibility.0.1.5.nupkg'
)
$manifestName = 'SDK-0.1.5-SHA256SUMS.txt'
$stage = Join-Path ([IO.Path]::GetTempPath()) ('sadr-public-sdk-' + [guid]::NewGuid().ToString('N'))
$archive = $null
function Get-ExactEntry($Zip, [string]$Name) {
    $matches = @($Zip.Entries | Where-Object { $_.FullName.Replace('\','/') -ceq $Name })
    if ($matches.Count -ne 1 -or !$matches[0].Name) { throw "Missing or duplicate ZIP entry: $Name" }
    return $matches[0]
}
try {
    New-Item -ItemType Directory -Path $stage | Out-Null
    if ([string]::IsNullOrWhiteSpace($ZipPath)) {
        $ZipPath = Join-Path $stage 'SADR-POS-Scale-SDK-0.1.5-Partner-Preview.zip'
        Write-Host 'Downloading the immutable 0.1.5 release ZIP...'
        Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $ZipPath
    } else {
        $ZipPath = (Resolve-Path -LiteralPath $ZipPath).Path
    }
    if ((Get-FileHash -LiteralPath $ZipPath -Algorithm SHA256).Hash -ine $expectedZip) {
        throw 'Original release ZIP SHA256 mismatch. Nothing copied.'
    }
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $archive = [IO.Compression.ZipFile]::OpenRead($ZipPath)
    $entry = Get-ExactEntry $archive 'SHA256SUMS.txt'
    $reader = [IO.StreamReader]::new($entry.Open())
    try { $originalManifest = $reader.ReadToEnd() } finally { $reader.Dispose() }
    $hashes = [ordered]@{}
    foreach ($rel in $paths) {
        $hashEntries = @($originalManifest -split '\r?\n' | Where-Object {
            $_ -cmatch ('^[A-Fa-f0-9]{64}\s+' + [regex]::Escape($rel) + '$')
        })
        if ($hashEntries.Count -ne 1) { throw "Missing or duplicate SHA256 entry: $rel" }
        $expected = $hashEntries[0].Substring(0,64).ToUpperInvariant()
        $source = Get-ExactEntry $archive $rel
        if ($source.Length -le 0 -or $source.Length -gt 10485760) { throw "Unexpected SDK file size: $rel" }
        $temp = Join-Path $stage $rel
        New-Item -ItemType Directory -Path (Split-Path $temp -Parent) -Force | Out-Null
        $sourceStream = $source.Open()
        try {
            $output = [IO.File]::Create($temp)
            try { $sourceStream.CopyTo($output) } finally { $output.Dispose() }
        } finally { $sourceStream.Dispose() }
        if ((Get-FileHash -LiteralPath $temp -Algorithm SHA256).Hash -cne $expected) {
            throw "Original SDK member SHA256 mismatch: $rel"
        }
        $hashes[$rel] = $expected
    }
    # Deterministic ASCII manifest of only the imported SDK files.
    $lines = @($paths | ForEach-Object { '{0}  {1}' -f $hashes[$_],$_ })
    $manifest = Join-Path $stage $manifestName
    [IO.File]::WriteAllLines($manifest, [string[]]$lines, [Text.Encoding]::ASCII)
    $all = @($paths + $manifestName)

    # Validate all destination paths and existing files before copying anything.
    foreach ($rel in $all) {
        $dest = Join-Path $repo $rel
        $dir = Split-Path $dest -Parent
        while ($dir -ne $repo) {
            if (Test-Path -LiteralPath $dir) {
                $item = Get-Item -LiteralPath $dir -Force
                if (!$item.PSIsContainer -or ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
                    throw "Unsafe destination directory: $dir"
                }
            }
            $dir = Split-Path $dir -Parent
        }
        if (Test-Path -LiteralPath $dest) {
            $item = Get-Item -LiteralPath $dest -Force
            if ($item.PSIsContainer -or ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -or
                (Get-FileHash -LiteralPath $dest -Algorithm SHA256).Hash -cne (Get-FileHash -LiteralPath (Join-Path $stage $rel) -Algorithm SHA256).Hash) {
                throw "Existing file differs; refusing to overwrite: $rel"
            }
        }
    }
    foreach ($rel in $all) {
        $dest = Join-Path $repo $rel
        if (!(Test-Path -LiteralPath $dest)) {
            New-Item -ItemType Directory -Path (Split-Path $dest -Parent) -Force | Out-Null
            Copy-Item -LiteralPath (Join-Path $stage $rel) -Destination $dest
        }
        if ((Get-FileHash -LiteralPath $dest -Algorithm SHA256).Hash -cne (Get-FileHash -LiteralPath (Join-Path $stage $rel) -Algorithm SHA256).Hash) {
            throw "Destination verification failed: $rel"
        }
        Write-Host "Verified: $rel"
    }
    Write-Host 'PASS: original release ZIP and all three SDK SHA256 hashes verified; no installer imported.'
    Write-Host 'Review git status and stage only the three SDK files and SDK-0.1.5-SHA256SUMS.txt.'
} finally {
    if ($archive) { $archive.Dispose() }
    if (Test-Path -LiteralPath $stage) { Remove-Item -LiteralPath $stage -Recurse -Force }
}
