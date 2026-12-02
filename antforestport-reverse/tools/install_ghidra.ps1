# install_ghidra.ps1 — 下载/校验/解压 Ghidra 12.2 + 配置 JDK 25
# 走 7897 代理；不写入全局 PATH / 注册表；全部落在 case 的 tools/ 下。
$ErrorActionPreference = 'Stop'
$CASE = 'E:\Downloads\AntForestTrollFools-main\main\antforestport-reverse'
$DL = Join-Path $CASE 'tools\_downloads'
$TOOLS = Join-Path $CASE 'tools'
$env:HTTPS_PROXY = 'http://127.0.0.1:7897'
$env:HTTP_PROXY  = 'http://127.0.0.1:7897'

$zip = Join-Path $DL 'ghidra_12.2_PUBLIC_20261016.zip'
$expect = '2c2cd776db3c1f6a097ba418922378ac3649cadd5e844a6f5f088ae628a7be67'
$url = 'https://github.com/NationalSecurityAgency/ghidra/releases/download/Ghidra_12.2_build/ghidra_12.2_PUBLIC_20261016.zip'

if (-not (Test-Path $zip)) {
    Write-Host "[1/4] 下载 Ghidra 12.2 (570 MB) ..."
    & curl.exe -L --retry 3 -o $zip $url
    if ($LASTEXITCODE -ne 0) { throw "下载失败 curl exit=$LASTEXITCODE" }
} else {
    Write-Host "[1/4] 已存在 zip，跳过下载: $zip"
}

Write-Host "[2/4] 校验 SHA256 ..."
$actual = (Get-FileHash -Algorithm SHA256 -Path $zip).Hash.ToLower()
Write-Host "  expect: $expect"
Write-Host "  actual: $actual"
if ($actual -ne $expect) { throw "SHA256 不匹配，拒绝解压" }

Write-Host "[3/4] 解压到 tools/ ..."
if (Test-Path (Join-Path $TOOLS 'ghidra_12.2')) {
    Write-Host "  已存在 ghidra_12.2，跳过解压"
} else {
    Expand-Archive -Path $zip -DestinationPath $TOOLS -Force
}

Write-Host "[4/4] 配置 JDK 25 并验证 headless ..."
$gh = Join-Path $TOOLS 'ghidra_12.2'
$launch = Join-Path $gh 'support\launch.properties'
$jdk = Get-ChildItem -Path (Join-Path $TOOLS 'jdk-25*') -Directory -ErrorAction SilentlyContinue | Select-Object -First 1
if (-not $jdk) { throw "未找到 tools/jdk-25* 目录，请先安装 JDK 25" }
Write-Host "  JDK 25: $($jdk.FullName)"
# 用 JAVA_HOME_OVERRIDE 指向 JDK 25，不动全局 JAVA_HOME
Add-Content -Path $launch -Value "JAVA_HOME_OVERRIDE=$($jdk.FullName)" -Encoding utf8

$analyzeHeadless = Join-Path $gh 'support\analyzeHeadless.bat'
if (-not (Test-Path $analyzeHeadless)) { throw "未找到 analyzeHeadless.bat" }
Write-Host "OK: Ghidra 就绪 $gh"
Write-Host "analyzeHeadless: $analyzeHeadless"
