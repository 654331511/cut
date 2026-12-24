# 启动硬质合金刀具库（便携版）
# 优先用 Edge / Chrome 的「应用窗口」模式打开（无地址栏），数据保存在本文件夹的 data 目录中
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$app  = Join-Path $root 'app\刀具系统.html'
$data = Join-Path $root 'data'
New-Item -ItemType Directory -Force -Path $data | Out-Null
$url = ([System.Uri]$app).AbsoluteUri

$candidates = @(
    "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe",
    "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe",
    "$env:ProgramFiles\Google\Chrome\Application\chrome.exe",
    "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe",
    "$env:LOCALAPPDATA\Google\Chrome\Application\chrome.exe"
)
$browser = $candidates | Where-Object { $_ -and (Test-Path $_) } | Select-Object -First 1

if ($browser) {
    Start-Process -FilePath $browser -ArgumentList @(
        "--app=$url",
        "--user-data-dir=`"$data`"",
        "--window-size=1280,860",
        "--no-first-run"
    )
} else {
    # 找不到 Edge / Chrome 时，用系统默认浏览器打开
    Start-Process $url
}
