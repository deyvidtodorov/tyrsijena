@echo off
echo Testing server script syntax...
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "& { $ErrorActionPreference='SilentlyContinue'; $script = Get-Content 'server.ps1' -Raw; [System.Management.Automation.PSParser]::Tokenize($script, [ref]$null) | Out-Null; if ($?) { Write-Host 'Syntax OK!' -ForegroundColor Green } else { Write-Host 'Syntax Error!' -ForegroundColor Red } }"
echo.
echo If syntax is OK, you can run: RUN-SERVER.bat
pause

