# run_tests.ps1 - run all tigr_notify tests from the repository root.
#
# Usage (from e:\github\tigr_notify):
#   powershell -NoProfile -ExecutionPolicy Bypass -File tests\run_tests.ps1
#
# Requirements:
#   - DaoMai 0.2.4 at e:\github\Tigr\work\release\v0.2.4\payload\daomai.exe
#     (or on PATH as daomai)
#   - tigr_win32 installed under modules/ (daomai install tigr_win32) for the
#     Windows notify test; test_notify.tg only imports the pure helpers, so it
#     needs neither tigr_posix nor a notification daemon.

$ErrorActionPreference = 'Stop'
$Root = $PSScriptRoot | Split-Path -Parent

$Daomai = if ($env:DAOMAI) { $env:DAOMAI } `
    elseif (Test-Path 'e:\github\Tigr\work\release\v0.2.4\payload\daomai.exe') {
        'daomai'
    } else { 'daomai' }

$Failed = 0

function Invoke-Test([string]$Name, [string]$File) {
    Write-Host "  $Name ... " -NoNewline
    # --path . adds the repo root to the module search path so tigr_notify.* is found.
    $result = & $Daomai run --path . $File 2>&1
    $text = ($result | Out-String).Trim()
    if ($LASTEXITCODE -eq 0 -and $text -match 'ALL OK') {
        Write-Host "ok"
    } else {
        Write-Host "FAILED"
        Write-Host $text
        $script:Failed++
    }
}

Write-Host "tigr_notify tests"
Push-Location $Root
try {
    if (-not (Test-Path modules\tigr_win32)) {
        & $Daomai install -y tigr_win32
        if ($LASTEXITCODE -ne 0) { throw 'install tigr_win32 failed' }
    }
    Invoke-Test "test_notify (command lines)" "tests\test_notify.tg"
} finally {
    Pop-Location
}

if ($Failed -gt 0) {
    Write-Host "$Failed test(s) failed." -ForegroundColor Red
    exit 1
} else {
    Write-Host "All tests passed."
}
