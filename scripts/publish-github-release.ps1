<#
.SYNOPSIS
  Publishes a verified multi-platform ProsvetaNet release (all 7 artifacts + SHA256SUMS.txt) to GitHub Releases.
  Supports independent platform versions (Desktop Windows, macOS/Linux, Android, Android TV).
.EXAMPLE
  .\scripts\publish-github-release.ps1 -Tag "v1.1.16" -DesktopVersion "1.1.16" -AndroidVersion "1.1.17" -TvVersion "1.1.10" -MacLinuxVersion "1.1.15" -MacLinuxDir "C:\path\to\ci-artifacts"
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$Tag,
    [string]$DesktopVersion = "",
    [string]$AndroidVersion = "",
    [string]$TvVersion = "",
    [string]$MacLinuxVersion = "",
    [string]$MacLinuxDir = "",
    [string]$NotesFile = "",
    [string]$Repo = "",
    [switch]$AllowPartialMacLinux
)

$ErrorActionPreference = "Stop"
if (-not $Tag.StartsWith("v")) { $Tag = "v$Tag" }
$bareTag = $Tag.TrimStart("v")

if (-not $DesktopVersion)  { $DesktopVersion = $bareTag }
if (-not $AndroidVersion)  { $AndroidVersion = $bareTag }
if (-not $TvVersion)       { $TvVersion = $bareTag }
if (-not $MacLinuxVersion) { $MacLinuxVersion = $DesktopVersion }

$repoRoot = Split-Path -Parent $PSScriptRoot
$scratch  = Split-Path -Parent $repoRoot
if (-not $MacLinuxDir) { $MacLinuxDir = Join-Path $repoRoot "staging\$Tag" }

$desktopExe = Join-Path $scratch "prosvetanet-desktop\dist\ProsvetaNet-Setup-$DesktopVersion.exe"
$androidApk = Join-Path $scratch "prosvetanet-android\dist\ProsvetaNet-Android-$AndroidVersion.apk"
$tvApk      = Join-Path $scratch "prosvetanet-tv\dist\ProsvetaNet-TV-$TvVersion.apk"

$macArmDmg  = Join-Path $MacLinuxDir "ProsvetaNet-$MacLinuxVersion-mac-arm64.dmg"
$macX64Dmg  = Join-Path $MacLinuxDir "ProsvetaNet-$MacLinuxVersion-mac-x64.dmg"
$linAppImg  = Join-Path $MacLinuxDir "ProsvetaNet-$MacLinuxVersion-linux-x86_64.AppImage"
$linDeb     = Join-Path $MacLinuxDir "ProsvetaNet-$MacLinuxVersion-linux-amd64.deb"

foreach ($f in @($desktopExe, $androidApk, $tvApk)) {
    if (-not (Test-Path $f)) { throw "Missing required core artifact: $f" }
}

$macLinuxFiles = @($macArmDmg, $macX64Dmg, $linAppImg, $linDeb)
$presentMacLinux = @()
foreach ($f in $macLinuxFiles) {
    if (Test-Path $f) {
        $presentMacLinux += $f
    } elseif (-not $AllowPartialMacLinux) {
        throw "Missing macOS/Linux artifact: $f (pass -MacLinuxDir or -AllowPartialMacLinux if publishing Windows/Android/TV only)"
    } else {
        Write-Warning "Skipping absent macOS/Linux artifact: $f"
    }
}

$allAssets = @($desktopExe) + $presentMacLinux + @($androidApk, $tvApk)

# Verify APK v2 signatures before uploading
$apksigner = $null
foreach ($sdkRoot in @($env:ANDROID_HOME, $env:ANDROID_SDK_ROOT, "C:\Users\user\.gemini\antigravity\tools\android-sdk")) {
    if ($sdkRoot -and (Test-Path $sdkRoot)) {
        $apksigner = Get-ChildItem (Join-Path $sdkRoot "build-tools\*\apksigner.bat") -ErrorAction SilentlyContinue |
            Sort-Object FullName -Descending | Select-Object -First 1
        if ($apksigner) { break }
    }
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
} else {
    Write-Warning "apksigner not found — skipped signature pre-check"
}

# Generate fresh SHA256SUMS.txt across all assets being published
$checksumsDir = Join-Path $repoRoot "checksums"
New-Item -ItemType Directory -Force -Path $checksumsDir | Out-Null
$sumsPath = Join-Path $checksumsDir "SHA256SUMS.txt"

$lines = @()
foreach ($f in $allAssets) {
    $item = Get-Item $f
    $hash = (Get-FileHash $item.FullName -Algorithm SHA256).Hash.ToLower()
    $lines += "$hash  $($item.Name)"
}
[System.IO.File]::WriteAllLines($sumsPath, $lines, [System.Text.UTF8Encoding]::new($false))
Copy-Item $sumsPath (Join-Path $checksumsDir "$Tag-SHA256SUMS.txt") -Force

if (-not $NotesFile) {
    $candidateNotes = Join-Path $repoRoot "release-notes\$Tag.md"
    if (Test-Path $candidateNotes) {
        $NotesFile = $candidateNotes
    } else {
        $NotesFile = Join-Path $repoRoot "CHANGELOG.md"
    }
}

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
$uploadArgs = @()
$uploadArgs += $allAssets
$uploadArgs += $sumsPath

& $ghExe release create $Tag `
    @uploadArgs `
    --title "ProsvetaNet $Tag (Win $DesktopVersion / Android $AndroidVersion / TV $TvVersion)" `
    --notes-file $NotesFile `
    --latest `
    @repoArgs

if ($LASTEXITCODE -ne 0) { throw "gh release create failed" }
Write-Host ("Published GitHub Release {0} ({1} artifacts + SHA256SUMS.txt) successfully!" -f $Tag, $allAssets.Count)
