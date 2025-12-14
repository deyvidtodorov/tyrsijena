@echo off
title Дейвид търси жена - Local Server
color 0B
cls

echo.
echo ╔════════════════════════════════════════╗
echo ║   Starting Local Web Server           ║
echo ╚════════════════════════════════════════╝
echo.

cd /d "%~dp0"

REM Try Python first
python --version >nul 2>&1
if %errorlevel% == 0 (
    echo [✓] Python found - Using Python HTTP Server
    echo.
    echo Server starting at: http://localhost:8000
    echo Opening browser in 2 seconds...
    timeout /t 2 /nobreak >nul
    start http://localhost:8000
    echo.
    echo Server is running. Press Ctrl+C to stop.
    echo.
    python -m http.server 8000
    goto :end
)

REM Use PowerShell
echo [*] Using PowerShell HTTP Server
echo.
echo Server will start and open in your browser automatically.
echo Press Ctrl+C to stop the server.
echo.
powershell -NoProfile -ExecutionPolicy Bypass -File server.ps1

:end
pause

