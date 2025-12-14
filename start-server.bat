@echo off
title Local Web Server - Дейвид търси жена
color 0A
cls

echo.
echo ========================================
echo   Starting Local Web Server
echo ========================================
echo.

REM Try Python first (most reliable)
python --version >nul 2>&1
if %errorlevel% == 0 (
    echo [✓] Using Python HTTP Server
    echo.
    echo Server will start at: http://localhost:8000
    echo Opening browser in 2 seconds...
    timeout /t 2 /nobreak >nul
    start http://localhost:8000
    echo.
    echo Server is running. Press Ctrl+C to stop.
    echo.
    python -m http.server 8000
    goto :end
)

REM Use PowerShell server
echo [*] Using PowerShell HTTP Server
echo.
powershell -NoProfile -ExecutionPolicy Bypass -File server.ps1

:end
pause
