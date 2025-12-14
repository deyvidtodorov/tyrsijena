# Simple HTTP Server - Works without admin rights
$port = 8000
$rootPath = Get-Location

# Function to get MIME type
function Get-MimeType {
    param($extension)
    $mimeTypes = @{
        '.html' = 'text/html; charset=utf-8'
        '.css' = 'text/css'
        '.js' = 'application/javascript'
        '.json' = 'application/json'
        '.png' = 'image/png'
        '.jpg' = 'image/jpeg'
        '.jpeg' = 'image/jpeg'
        '.gif' = 'image/gif'
        '.svg' = 'image/svg+xml'
        '.ico' = 'image/x-icon'
    }
    if ($mimeTypes.ContainsKey($extension)) {
        return $mimeTypes[$extension]
    }
    return 'application/octet-stream'
}

# Create HTTP Listener
$listener = New-Object System.Net.HttpListener

# Try different ports if 8000 is busy
for ($p = 8000; $p -le 8010; $p++) {
    try {
        $url = "http://localhost:$p/"
        $listener.Prefixes.Add($url)
        $listener.Start()
        $port = $p
        break
    } catch {
        if ($listener.Prefixes.Count -gt 0) {
            $listener.Prefixes.Clear()
        }
        if ($p -eq 8010) {
            Write-Host "Could not start server on any port (8000-8010)" -ForegroundColor Red
            Write-Host "Error: $_" -ForegroundColor Red
            exit 1
        }
    }
}

$finalUrl = "http://localhost:$port/"

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "  ✓ Server Started Successfully!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host "  URL: $finalUrl" -ForegroundColor Cyan
Write-Host "  Serving from: $rootPath" -ForegroundColor Yellow
Write-Host ""
Write-Host "  Opening browser..." -ForegroundColor Gray
Write-Host ""
Write-Host "  Press Ctrl+C to stop the server" -ForegroundColor Gray
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

# Open browser
Start-Process $finalUrl

# Main server loop
try {
    while ($listener.IsListening) {
        $context = $listener.GetContext()
        $request = $context.Request
        $response = $context.Response
        
        $localPath = $request.Url.LocalPath
        
        # Default to index.html for root
        if ($localPath -eq "/" -or $localPath -eq "") {
            $localPath = "/index.html"
        }
        
        # Get file path
        $relativePath = $localPath.TrimStart('/').Replace('/', '\')
        $filePath = Join-Path $rootPath $relativePath
        
        # Serve file
        if (Test-Path $filePath -PathType Leaf) {
            try {
                $content = [System.IO.File]::ReadAllBytes($filePath)
                $extension = [System.IO.Path]::GetExtension($filePath).ToLower()
                $contentType = Get-MimeType $extension
                
                $response.ContentType = $contentType
                $response.ContentLength64 = $content.Length
                $response.StatusCode = 200
                $response.OutputStream.Write($content, 0, $content.Length)
            } catch {
                $response.StatusCode = 500
                $errorMsg = [System.Text.Encoding]::UTF8.GetBytes("500 - Error reading file")
                $response.ContentLength64 = $errorMsg.Length
                $response.OutputStream.Write($errorMsg, 0, $errorMsg.Length)
            }
        } else {
            # 404 - File not found
            $response.StatusCode = 404
            $html404 = '<!DOCTYPE html><html><head><title>404 - Not Found</title></head><body style="font-family: Arial; padding: 40px; text-align: center;"><h1>404 - File Not Found</h1><p>The file ' + $localPath + ' was not found.</p><p><a href="/">Go to homepage</a></p></body></html>'
            $notFound = [System.Text.Encoding]::UTF8.GetBytes($html404)
            $response.ContentType = 'text/html; charset=utf-8'
            $response.ContentLength64 = $notFound.Length
            $response.OutputStream.Write($notFound, 0, $notFound.Length)
        }
        
        $response.Close()
    }
} catch {
    Write-Host ""
    Write-Host "Server error: $_" -ForegroundColor Red
} finally {
    if ($listener.IsListening) {
        $listener.Stop()
    }
    Write-Host ""
    Write-Host "Server stopped." -ForegroundColor Yellow
}

