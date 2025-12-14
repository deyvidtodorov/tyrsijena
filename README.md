# Дейвид търси жена - Local Website

This is a local version of the "Дейвид търси жена" (David is looking for a woman) website.

## Pages

- **code.html** - Landing page (Homepage)
- **code2.html** - Step 1: Personal Information
- **code3.html** - Step 2: Lifestyle
- **code4.html** - Step 3: Status and Dreams
- **code5.html** - Step 4: Interests and Influence
- **code6.html** - Step 5: Your Energy

## Running the Server

### Option 1: PowerShell Server (Recommended for Windows)

Simply run:
```powershell
powershell -ExecutionPolicy Bypass -File start-server.ps1
```

The server will start on `http://localhost:8000` and automatically open in your browser.

### Option 2: Python (if installed)

```bash
python -m http.server 8000
```

Then open `http://localhost:8000` in your browser.

### Option 3: Node.js (if installed)

First install http-server:
```bash
npm install -g http-server
```

Then run:
```bash
http-server -p 8000
```

## Accessing the Website

Once the server is running, open your browser and navigate to:
- **http://localhost:8000** - Will redirect to the landing page (code.html)

Or directly access any page:
- **http://localhost:8000/code.html** - Landing page
- **http://localhost:8000/code2.html** - Step 1
- **http://localhost:8000/code3.html** - Step 2
- **http://localhost:8000/code4.html** - Step 3
- **http://localhost:8000/code5.html** - Step 4
- **http://localhost:8000/code6.html** - Step 5

## Stopping the Server

- **PowerShell**: Press `Ctrl+C` in the terminal
- **Python**: Press `Ctrl+C` in the terminal
- **Node.js**: Press `Ctrl+C` in the terminal

## Notes

- All pages use CDN resources (Tailwind CSS, Google Fonts, Material Symbols), so an internet connection is recommended for full styling.
- The website is in Bulgarian language.
- All pages are static HTML files and work without any backend.

