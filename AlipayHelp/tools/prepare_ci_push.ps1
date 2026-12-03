# Prepare / trigger the CI build (run from anywhere; script locates main/ repo).
#   powershell -ExecutionPolicy Bypass -File tools/prepare_ci_push.ps1 -DryRun
#   powershell -ExecutionPolicy Bypass -File tools/prepare_ci_push.ps1
#   powershell -ExecutionPolicy Bypass -File tools/prepare_ci_push.ps1 -Push
param(
    [switch]$DryRun,
    [switch]$Push,
    [string]$Message = "v4.0.12 layer: AFV4Modules + energy-rain fix (overlay guarded)"
)

$ErrorActionPreference = "Stop"
$repo = (Resolve-Path (Join-Path $PSScriptRoot "..\..")).Path
Push-Location $repo
try {
    Write-Host ("repo: " + $repo)
    Write-Host ("remote: " + (git remote get-url origin))

    $paths = @(".github/workflows/build.yml", "AlipayHelp")
    if ($DryRun) {
        git add -n -- $paths
        Write-Host "[dry-run] nothing staged."
        return
    }

    git add -- $paths
    $staged = git diff --cached --name-only
    if (-not $staged) { Write-Host "nothing to commit"; return }
    Write-Host ("staged files: " + $staged.Count)
    git commit -m $Message
    Write-Host ("committed: " + (git rev-parse --short HEAD))

    if ($Push) {
        git push origin HEAD
        Write-Host "pushed; open the Actions tab to watch the build."
    } else {
        Write-Host "next: git push origin HEAD   (or rerun with -Push)"
    }
}
finally {
    Pop-Location
}
