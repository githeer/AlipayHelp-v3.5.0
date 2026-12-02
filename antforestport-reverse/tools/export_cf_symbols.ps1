# export_cf_symbols.ps1 — 用 Ghidra headless 导出 cf_* 数据符号地址表
$ErrorActionPreference = 'Stop'
$CASE = 'E:\Downloads\AntForestTrollFools-main\main\antforestport-reverse'
$TOOLS = Join-Path $CASE 'tools'
$GH = Join-Path $TOOLS 'ghidra_12.2_PUBLIC'
$ANALYZE = Join-Path $GH 'support\analyzeHeadless.bat'
$SLICE = Join-Path $CASE 'capture\slice-arm64.dylib'
$PROJECT = Join-Path $CASE 'capture\ghidra-project'
$SCRIPTS = Join-Path $TOOLS 'ghidra_scripts'
$OUT = Join-Path $CASE 'capture\cf-symbols.tsv'

$env:JAVA_HOME_OVERRIDE = Join-Path $TOOLS 'jdk-25.0.5.1+2'
if (-not (Test-Path $ANALYZE)) { throw "Ghidra 未就绪: $ANALYZE" }
New-Item -ItemType Directory -Force -Path $PROJECT | Out-Null

Write-Host "===== Ghidra headless: export cf_* data symbols ====="
& $ANALYZE $PROJECT 'afp33sym' -import $SLICE `
    -scriptPath $SCRIPTS `
    -postScript ExportCfSymbols.java $OUT `
    -deleteProject 2>&1

if (Test-Path $OUT) {
    Write-Host "OK: $OUT ($((Get-Content $OUT).Count) lines)"
} else {
    Write-Warning "未生成 $OUT"
}
