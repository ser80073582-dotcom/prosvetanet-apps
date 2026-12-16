<#
.SYNOPSIS
  Publishes a verified ProsvetaNet release (Android + Windows + Android TV + SHA256SUMS.txt) to GitHub Releases.
.EXAMPLE
  .\scripts\publish-github-release.ps1 -Version "1.0.5"
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$Version,
    [string]$Repo = ""
)

$ErrorActionPreference = "Stop"
$tag = "v$Version"
$repoRoot = Split-Path -Parent $PSScriptRoot
$scratch = Split-Path -Parent $repoRoot

$androidApk = Join-Path $scratch "prosvetanet-android\dist\ProsvetaNet-Android-$Version.apk"
$desktopExe = Join-Path $scratch "prosvetanet-desktop\dist\ProsvetaNet-Setup-$Version.exe"
$tvApk      = Join-Path $scratch "prosvetanet-tv\dist\ProsvetaNet-TV-$Version.apk"

foreach ($f in @($androidApk, $desktopExe, $tvApk)) {
    if (-not (Test-Path $f)) { throw "Missing release artifact: $f" }
}

# Verify APK v2 signatures before uploading (uses ANDROID_HOME or PATH)
$apksigner = $null
if ($env:ANDROID_HOME) {
    $apksigner = Get-ChildItem (Join-Path $env:ANDROID_HOME "build-tools\*\apksigner.bat") -ErrorAction SilentlyContinue |
        Sort-Object FullName -Descending | Select-Object -First 1
}
if (-not $apksigner) {
    $cmd = Get-Command apksigner -ErrorAction SilentlyContinue
    if ($cmd) { $apksigner = Get-Item $cmd.Source }
}
if ($apksigner) {
    foreach ($apk in @($androidApk, $tvApk)) {
        & $apksigner.FullName verify $apk
        if ($LASTEXITCODE -ne 0) { throw "APK signature verification failed: $apk" }
    }
    Write-Host "APK v2 signatures verified OK"
}

# Generate fresh SHA256SUMS.txt
$stagingDir = Join-Path $repoRoot "staging\$tag"
New-Item -ItemType Directory -Force -Path $stagingDir | Out-Null
$sumsPath = Join-Path $stagingDir "SHA256SUMS.txt"

$lines = @("# ProsvetaNet $tag — SHA-256 Checksums ($(Get-Date -Format 'yyyy-MM-dd'))")
foreach ($f in @($androidApk, $desktopExe, $tvApk)) {
    $item = Get-Item $f
    $hash = (Get-FileHash $item.FullName -Algorithm SHA256).Hash.ToLower()
    $lines += "$hash  $($item.Name)"
}
[System.IO.File]::WriteAllLines($sumsPath, $lines, [System.Text.UTF8Encoding]::new($false))
Copy-Item $sumsPath (Join-Path $repoRoot "checksums\$tag-SHA256SUMS.txt") -Force

$notesFile = Join-Path $repoRoot "release-notes\$tag.md"
if (-not (Test-Path $notesFile)) { throw "Missing release notes: $notesFile" }

$ghExe = $null
$ghCmd = Get-Command gh -ErrorAction SilentlyContinue
if ($ghCmd) {
    $ghExe = $ghCmd.Source
} elseif (Test-Path "C:\Program Files\GitHub CLI\gh.exe") {
    $ghExe = "C:\Program Files\GitHub CLI\gh.exe"
}
if (-not $ghExe) {
    throw "GitHub CLI (gh) is not installed. Install via: winget install --id GitHub.cli -e"
}

$repoArgs = if ($Repo) { @("--repo", $Repo) } else { @() }

& $ghExe release create $tag `
    $androidApk `
    $desktopExe `
    $tvApk `
    $sumsPath `
    --title "ProsvetaNet $tag" `
    --notes-file $notesFile `
    --latest `
    @repoArgs

if ($LASTEXITCODE -ne 0) { throw "gh release create failed" }
Write-Host "Published GitHub Release $tag successfully!"
