# run_decompile.ps1 — 用 Ghidra headless 批量反编译 arm64 slice
$ErrorActionPreference = 'Stop'
$CASE = 'E:\Downloads\AntForestTrollFools-main\main\antforestport-reverse'
$TOOLS = Join-Path $CASE 'tools'
$GH = Join-Path $TOOLS 'ghidra_12.2_PUBLIC'
$ANALYZE = Join-Path $GH 'support\analyzeHeadless.bat'
$SLICE = Join-Path $CASE 'capture\slice-arm64.dylib'
$PROJECT = Join-Path $CASE 'capture\ghidra-project'
$OUT = Join-Path $CASE 'capture\decompiled-arm64'
$SCRIPT = Join-Path $TOOLS 'ghidra_scripts\ExportObjCDecomp.java'

if (-not (Test-Path $ANALYZE)) { throw "Ghidra 未就绪: $ANALYZE" }
if (-not (Test-Path $SLICE)) { throw "slice 未提取: $SLICE" }
New-Item -ItemType Directory -Force -Path $PROJECT | Out-Null
New-Item -ItemType Directory -Force -Path $OUT | Out-Null

Write-Host "===== Ghidra headless 反编译 arm64 slice ====="
Write-Host "输入: $SLICE"
Write-Host "输出: $OUT"
Write-Host "（首次分析约需数分钟，请耐心等待）"

& $ANALYZE $PROJECT 'afp33' -import $SLICE -postScript $SCRIPT $OUT -deleteProject 2>&1

Write-Host "`n===== 结果 ====="
$idx = Join-Path $OUT 'index.json'
if (Test-Path $idx) {
    $j = Get-Content $idx -Raw | ConvertFrom-Json
    Write-Host "函数总数: $($j.stats.total)"
    Write-Host "反编译成功: $($j.stats.decompiled)"
    Write-Host "失败: $($j.stats.failed)"
    Write-Host "伪代码文件数: $((Get-ChildItem $OUT -Filter *.c).Count)"
} else {
    Write-Warning "未生成 index.json，检查上面的 Ghidra 输出"
}
