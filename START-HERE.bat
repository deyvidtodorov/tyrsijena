@echo off
title Дейвид търси жена - Quick Start
color 0B
cls

echo.
echo ╔════════════════════════════════════════╗
echo ║   Дейвид търси жена - Quick Start      ║
echo ╚════════════════════════════════════════╝
echo.
echo Choose an option:
echo.
echo [1] Open website directly (EASIEST - No server needed!)
echo [2] Start local web server (Best experience)
echo [3] Exit
echo.
set /p choice="Enter your choice (1, 2, or 3): "

if "%choice%"=="1" goto direct
if "%choice%"=="2" goto server
if "%choice%"=="3" goto end
goto direct

:direct
echo.
echo Opening navigation page...
start navigation.html
timeout /t 1 /nobreak >nul
echo.
echo ✓ Navigation page opened in your browser!
echo.
echo You can also open:
echo   - code.html (Landing page)
echo   - Any other HTML file directly
echo.
pause
goto end

:server
echo.
echo Starting web server...
echo.

REM Try Python first
python --version >nul 2>&1
if %errorlevel% == 0 (
    echo [✓] Using Python HTTP Server
    echo.
    echo Server starting at: http://localhost:8000
    echo Opening browser in 2 seconds...
    timeout /t 2 /nobreak >nul
    start http://localhost:8000
    echo.
    echo Server is running. Press Ctrl+C to stop.
    echo.
    python -m http.server 8000
    goto end
)

REM Try PowerShell
echo [*] Python not found, trying PowerShell...
echo.
echo NOTE: This may require Administrator rights.
echo If it fails, use option [1] to open files directly.
echo.
timeout /t 2 /nobreak >nul
call start-server.bat
goto end

:end
exit

