Write-Host "`n╔════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║                                                            ║" -ForegroundColor Cyan
Write-Host "║     FORMA — Premium Renovation Landing Page               ║" -ForegroundColor Cyan
Write-Host "║                                                            ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════╝`n" -ForegroundColor Cyan

$port = 8000
$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://localhost:$port/")

try {
    $listener.Start()
    Write-Host "✓ Server started at: http://localhost:$port" -ForegroundColor Green
    Write-Host "`nPress Ctrl+C to stop the server" -ForegroundColor Yellow
    Write-Host "`nSharing link: http://localhost:$port`n" -ForegroundColor Cyan

    while ($true) {
        $context = $listener.GetContext()
        $request = $context.Request
        $response = $context.Response

        $path = if ($request.Url.LocalPath -eq "/") { "/index.html" } else { $request.Url.LocalPath }
        $filePath = Join-Path (Get-Location) $path.TrimStart("/")

        if (Test-Path $filePath -PathType Leaf) {
            $bytes = [System.IO.File]::ReadAllBytes($filePath)
            $response.ContentLength64 = $bytes.Length
            $response.OutputStream.Write($bytes, 0, $bytes.Length)
        } else {
            $response.StatusCode = 404
            $response.ContentLength64 = 0
        }
        $response.OutputStream.Close()
    }
} finally {
    $listener.Stop()
}
