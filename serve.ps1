$ErrorActionPreference = 'Stop'
$pagePath = Join-Path $PSScriptRoot 'index.html'
$listener = [System.Net.HttpListener]::new()
$listener.Prefixes.Add('http://127.0.0.1:8788/')
$listener.Start()
Start-Process 'http://127.0.0.1:8788/'
Write-Host 'Trajectory Trainer is running. Keep this window open while presenting.'
Write-Host 'Press Ctrl+C to stop the local server.'
while ($listener.IsListening) {
    $context = $listener.GetContext()
    $response = $context.Response
    if ($context.Request.Url.AbsolutePath -in @('/', '/index.html')) {
        $bytes = [System.IO.File]::ReadAllBytes($pagePath)
        $response.StatusCode = 200
        $response.ContentType = 'text/html; charset=utf-8'
        $response.ContentLength64 = $bytes.Length
        $response.OutputStream.Write($bytes, 0, $bytes.Length)
    } else {
        $response.StatusCode = 404
    }
    $response.Close()
}

