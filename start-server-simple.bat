@echo off
echo ========================================
echo   Starting Local Web Server
echo ========================================
echo.

REM Try Python first (most reliable)
python --version >nul 2>&1
if %errorlevel% == 0 (
    echo Using Python HTTP Server...
    echo.
    echo Server will start at: http://localhost:8000
    echo Press Ctrl+C to stop the server
    echo.
    start http://localhost:8000
    python -m http.server 8000
    goto :end
)

REM Try PowerShell
echo Using PowerShell HTTP Server...
echo.
powershell -ExecutionPolicy Bypass -File start-server.ps1
goto :end

:end
pause

