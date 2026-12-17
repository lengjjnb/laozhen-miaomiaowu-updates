[CmdletBinding()]
param(
    [string]$FeedUrl = 'https://raw.githubusercontent.com/lengjjnb/laozhen-miaomiaowu-updates/main/latest.json',
    [string]$ManifestPath = '',
    [switch]$Json
)

# StarNest / 牢真的妙妙屋 — 检查更新（只读公开 feed，不上传、不自动执行下载）
$ErrorActionPreference = 'Stop'

function Find-LocalManifest {
    param([string]$StartDir, [string]$Explicit)
    if ($Explicit) {
        if (Test-Path -LiteralPath $Explicit) { return (Resolve-Path -LiteralPath $Explicit).Path }
        return $null
    }
    $candidates = @()
    $cwd = (Get-Location).Path
    if ($StartDir) { $candidates += (Join-Path $StartDir 'manifest.json'); $candidates += (Join-Path $StartDir 'releases\0.10.0\manifest.json') }
    $candidates += (Join-Path $cwd 'manifest.json')
    $parent = Split-Path -Parent $cwd
    if ($parent) { $candidates += (Join-Path $parent 'manifest.json') }
    if ($StartDir) {
        $sp = Split-Path -Parent $StartDir
        if ($sp) { $candidates += (Join-Path $sp 'manifest.json') }
    }
    foreach ($c in $candidates) {
        if ($c -and (Test-Path -LiteralPath $c)) { return (Resolve-Path -LiteralPath $c).Path }
    }
    foreach ($base in @($cwd, $parent)) {
        if ($base -and (Test-Path -LiteralPath $base)) {
            $found = Get-ChildItem -LiteralPath $base -Recurse -Filter manifest.json -ErrorAction SilentlyContinue |
                Where-Object { $_.FullName -match '\\releases\\' } | Select-Object -First 1
            if ($found) { return $found.FullName }
        }
    }
    return $null
}

try {
    $latest = Invoke-RestMethod -Uri $FeedUrl -Headers @{ 'User-Agent' = 'StarNest-CheckUpdate' } -TimeoutSec 12
} catch {
    if ($Json) { @{ ok = $false; error = $_.Exception.Message } | ConvertTo-Json -Compress }
    else { Write-Host "检查更新失败：$($_.Exception.Message)" }
    exit 2
}

$start = $PSScriptRoot
if (-not $start) { $start = (Get-Location).Path }
$manifestFile = Find-LocalManifest -StartDir $start -Explicit $ManifestPath
$local = $null
if ($manifestFile) {
    try { $local = (Get-Content -LiteralPath $manifestFile -Raw | ConvertFrom-Json).releaseVersion } catch { }
}
if (-not $local) {
    if ($Json) { @{ ok = $false; error = 'no local manifest.json'; latest = $latest.version } | ConvertTo-Json -Compress }
    else {
        Write-Host "找不到本地 manifest.json（请把本脚本放到解压的星巢目录里，或加 -ManifestPath 指定）。"
        Write-Host "feed 最新版本：$($latest.version)"
    }
    exit 2
}

$hasUpdate = $false
try { $hasUpdate = ([version]$latest.version).CompareTo([version]$local) -gt 0 } catch {
    if ($Json) { @{ ok = $false; error = "version parse: $($_.Exception.Message)"; local = $local; latest = $latest.version } | ConvertTo-Json -Compress }
    else { Write-Host "版本号解析失败：local=$local feed=$($latest.version)" }
    exit 2
}

$bundleRev = $null
foreach ($bp in @((Join-Path $start 'bundle-info.json'), (Join-Path (Get-Location).Path 'bundle-info.json'))) {
    if (Test-Path -LiteralPath $bp) {
        try { $bundleRev = (Get-Content -LiteralPath $bp -Raw | ConvertFrom-Json).bundleRev; break } catch { }
    }
}
$latestRev = $null
if ($latest.PSObject.Properties['oneClickRev']) { $latestRev = [int]$latest.oneClickRev }
$bundleUpdate = ($null -ne $bundleRev -and $null -ne $latestRev -and $latestRev -gt [int]$bundleRev)

if ($Json) {
    @{
        ok = $true; localVersion = $local; latestVersion = $latest.version; hasUpdate = $hasUpdate
        tag = $latest.tag; notes = $latest.notes; downloadUrl = $latest.downloadUrl
        assetName = $latest.assetName; sha256 = $latest.sha256; publishedAt = $latest.publishedAt
        oneClickUrl = $latest.oneClickUrl; oneClickSha256 = $latest.oneClickSha256
        oneClickRev = $latestRev; bundleRev = $bundleRev; bundleUpdate = $bundleUpdate
    } | ConvertTo-Json -Depth 4
    exit 0
}

if ($bundleUpdate) {
    Write-Host "=============================================="
    Write-Host "  一键包有新版：bundle rev $bundleRev → $latestRev"
    Write-Host "=============================================="
    if ($latest.oneClickUrl) { Write-Host "下载：$($latest.oneClickUrl)" }
    if ($latest.oneClickSha256) { Write-Host "SHA-256：$($latest.oneClickSha256)" }
    Write-Host "更新方法：退出游戏/启动器 → 把新的一键包 zip 解压覆盖到原目录（Data 存档不会被覆盖）。"
    exit 0
}

if (-not $hasUpdate) {
    if (([version]$local).CompareTo([version]$latest.version) -gt 0) {
        Write-Host "本地版本 $local 比 feed（$($latest.version)）还新（开发版？）"
    } else {
        Write-Host "已是最新：$local"
    }
    if ($latest.oneClickUrl) { Write-Host "一键包（含 CyreneLauncher + 120帧）下载：$($latest.oneClickUrl)" }
    exit 0
}

Write-Host "=============================================="
Write-Host "  发现新版本：$($latest.version)（本地 $local）"
Write-Host "=============================================="
if ($latest.notes) { Write-Host "更新说明："; Write-Host $latest.notes }
if ($latest.downloadUrl) { Write-Host "下载页面：$($latest.downloadUrl)" }
if ($latest.assetName) { Write-Host "文件名：$($latest.assetName)" }
if ($latest.sha256) { Write-Host "SHA-256：$($latest.sha256)" }
if ($latest.oneClickUrl) { Write-Host "一键包下载：$($latest.oneClickUrl)" }
Write-Host ""
Write-Host "下载后请解压到新目录（保留旧版可回退），并核对 sha256。"
Write-Host "（本脚本只检查版本，不会下载或执行任何东西。）"
