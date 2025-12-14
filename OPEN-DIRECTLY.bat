@echo off
echo.
echo ========================================
echo   Opening Website Directly
echo ========================================
echo.
echo Opening navigation page in your browser...
echo.
echo NOTE: Some features may be limited when opening
echo files directly (file:// protocol), but the pages
echo should still work for viewing.
echo.
start navigation.html
timeout /t 2 /nobreak >nul
echo Done! The navigation page should be open in your browser.
echo.
pause

