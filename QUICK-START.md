# Quick Start Guide

## 🚀 EASIEST: Open Files Directly (No Server Needed!)

**Double-click `OPEN-DIRECTLY.bat`** - This will open the navigation page in your browser immediately!

Or manually:
- Double-click `code.html` to start from the landing page
- Or double-click `navigation.html` to see all pages

**Note:** Opening files directly works great for viewing. Some advanced features might be limited, but all pages will display correctly.

## Option 1: Use Local Server (Best Experience)

### If you have Python installed:
**Double-click `start-server.bat`** - It will automatically use Python if available.

### If Python is not installed:
The batch file will try PowerShell, but it may require Administrator rights.

**To run as Administrator:**
1. Right-click `start-server.bat`
2. Select "Run as administrator"
3. The server will start at `http://localhost:8000`

## Option 2: Manual Python Server

If you have Python installed:
```bash
python -m http.server 8000
```

Then open `http://localhost:8000` in your browser.

## Option 3: Manual PowerShell Server

Run in PowerShell (may need Administrator):
```powershell
powershell -ExecutionPolicy Bypass -File start-server.ps1
```

## Accessing Pages

Once the server is running:
- **Landing Page:** http://localhost:8000/code.html
- **Step 1:** http://localhost:8000/code2.html
- **Step 2:** http://localhost:8000/code3.html
- **Step 3:** http://localhost:8000/code4.html
- **Step 4:** http://localhost:8000/code5.html
- **Step 5:** http://localhost:8000/code6.html

## Troubleshooting

If the server doesn't start:
1. Make sure port 8000 is not already in use
2. Try running PowerShell as Administrator
3. Use Option 2 to open files directly in your browser

