# Simple HTTP Server for Static Files
$ErrorActionPreference = "Stop"

$port = 8000
$url = "http://localhost:$port/"

# Get current directory
$rootPath = Get-Location

Write-Host "Starting server..." -ForegroundColor Yellow

# Check if port is already in use
try {
    $portInUse = Get-NetTCPConnection -LocalPort $port -ErrorAction SilentlyContinue
    if ($portInUse) {
        Write-Host "Port $port is already in use. Trying port 8001..." -ForegroundColor Yellow
        $port = 8001
        $url = "http://localhost:$port/"
    }
} catch {
    # Ignore if command fails
}

# Create HTTP Listener
$listener = New-Object System.Net.HttpListener

# Try to add URL prefix - may require admin rights
try {
    $listener.Prefixes.Add($url)
    $listener.Start()
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "  Server started successfully!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "  URL: $url" -ForegroundColor Cyan
    Write-Host "  Serving files from: $rootPath" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "  Press Ctrl+C to stop the server" -ForegroundColor Gray
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    
    # Open browser
    Start-Process $url
    
} catch {
    Write-Host "========================================" -ForegroundColor Red
    Write-Host "  ERROR: Could not start server" -ForegroundColor Red
    Write-Host "========================================" -ForegroundColor Red
    Write-Host "Error: $_" -ForegroundColor Red
    Write-Host ""
    Write-Host "Possible solutions:" -ForegroundColor Yellow
    Write-Host "1. Run PowerShell as Administrator" -ForegroundColor White
    Write-Host "2. Or open HTML files directly in your browser:" -ForegroundColor White
    Write-Host "   - Double-click code.html" -ForegroundColor Cyan
    Write-Host "   - Or open navigation.html" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Press any key to exit..."
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    exit
}

try {
    while ($listener.IsListening) {
        $context = $listener.GetContext()
        $request = $context.Request
        $response = $context.Response
        
        $localPath = $request.Url.LocalPath
        if ($localPath -eq "/" -or $localPath -eq "") {
            $localPath = "/index.html"
        }
        
        # Remove leading slash and get file path
        $relativePath = $localPath.TrimStart('/')
        $filePath = Join-Path $rootPath $relativePath
        
        if (Test-Path $filePath -PathType Leaf) {
            try {
                $content = [System.IO.File]::ReadAllBytes($filePath)
                $extension = [System.IO.Path]::GetExtension($filePath).ToLower()
                
                # Set content type
                $contentType = switch ($extension) {
                    ".html" { "text/html; charset=utf-8" }
                    ".css" { "text/css" }
                    ".js" { "application/javascript" }
                    ".json" { "application/json" }
                    ".png" { "image/png" }
                    ".jpg" { "image/jpeg" }
                    ".jpeg" { "image/jpeg" }
                    ".gif" { "image/gif" }
                    ".svg" { "image/svg+xml" }
                    ".ico" { "image/x-icon" }
                    default { "application/octet-stream" }
                }
                
                $response.ContentType = $contentType
                $response.ContentLength64 = $content.Length
                $response.StatusCode = 200
                $response.OutputStream.Write($content, 0, $content.Length)
            } catch {
                $response.StatusCode = 500
                $errorMsg = [System.Text.Encoding]::UTF8.GetBytes("500 - Internal Server Error")
                $response.ContentLength64 = $errorMsg.Length
                $response.OutputStream.Write($errorMsg, 0, $errorMsg.Length)
            }
        } else {
            $response.StatusCode = 404
            $notFound = [System.Text.Encoding]::UTF8.GetBytes("404 - File Not Found: $localPath")
            $response.ContentLength64 = $notFound.Length
            $response.OutputStream.Write($notFound, 0, $notFound.Length)
        }
        
        $response.Close()
    }
} catch {
    Write-Host "`nServer error: $_" -ForegroundColor Red
} finally {
    if ($listener.IsListening) {
        $listener.Stop()
    }
    Write-Host "`nServer stopped." -ForegroundColor Yellow
}
