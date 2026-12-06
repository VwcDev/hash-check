@echo off
setlocal

:: hash-check.cmd <file> [expected hash]
:: Prints SHA-256, SHA-1 and MD5 of a file. If you pass the hash
:: from the download page, it tells you MATCH / MISMATCH and which
:: algorithm it was (detected from the length).

if "%~1"=="" (
    echo usage: %~n0 ^<file^> [expected hash]
    exit /b 1
)
if not exist "%~1" (
    echo file not found: %~1
    exit /b 1
)
set "F=%~f1"
set "EXP=%~2"

powershell -NoProfile -Command ^
  "$f = $env:F; $exp = $env:EXP;" ^
  "''; '  ' + (Split-Path $f -Leaf) + '  ({0:N0} bytes)' -f (Get-Item -LiteralPath $f).Length;" ^
  "$h = [ordered]@{}; foreach ($a in 'SHA256','SHA1','MD5') { $h[$a] = (Get-FileHash -LiteralPath $f -Algorithm $a).Hash.ToLower(); '  {0,-7} {1}' -f $a, $h[$a] };" ^
  "if ($exp) { $exp = $exp.Trim().ToLower(); $alg = @{64='SHA256';40='SHA1';32='MD5'}[$exp.Length];" ^
  "  if (-not $alg) { ''; '  expected hash has an unknown length'; exit 2 }" ^
  "  ''; if ($h[$alg] -eq $exp) { Write-Host ('  MATCH ({0})' -f $alg) -ForegroundColor Green } else { Write-Host ('  MISMATCH ({0}) - file is corrupted or not the original' -f $alg) -ForegroundColor Red; exit 1 } }"
set "rc=%errorlevel%"
echo.
exit /b %rc%
