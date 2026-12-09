$ErrorActionPreference = 'Stop'
$root = [System.IO.Path]::GetFullPath($PSScriptRoot).TrimEnd([System.IO.Path]::DirectorySeparatorChar) + [System.IO.Path]::DirectorySeparatorChar
$listener = [System.Net.HttpListener]::new()
$listener.Prefixes.Add('http://127.0.0.1:8788/')

try {
    $listener.Start()
} catch {
    Write-Host 'Could not start the game server at http://127.0.0.1:8788/.' -ForegroundColor Red
    Write-Host 'Port 8788 may already be in use. Close the other server window and try again.' -ForegroundColor Yellow
    throw
}

Write-Host 'Trajectory Trainer is running at http://127.0.0.1:8788/' -ForegroundColor Green
Write-Host 'Keep this window open while playing. Press Ctrl+C to stop the server.'
Start-Process 'http://127.0.0.1:8788/'

$mimeTypes = @{
    '.html' = 'text/html; charset=utf-8'
    '.js'   = 'text/javascript; charset=utf-8'
    '.mjs'  = 'text/javascript; charset=utf-8'
    '.css'  = 'text/css; charset=utf-8'
    '.json' = 'application/json; charset=utf-8'
    '.svg'  = 'image/svg+xml'
    '.png'  = 'image/png'
    '.woff2'= 'font/woff2'
}

try {
    while ($listener.IsListening) {
        $context = $listener.GetContext()
        $response = $context.Response
        try {
            if ($context.Request.HttpMethod -notin @('GET', 'HEAD')) {
                $response.StatusCode = 405
                continue
            }

            $relativePath = [System.Uri]::UnescapeDataString($context.Request.Url.AbsolutePath.TrimStart('/'))
            if ([string]::IsNullOrWhiteSpace($relativePath)) { $relativePath = 'index.html' }
            $filePath = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot $relativePath))
            if (-not $filePath.StartsWith($root, [System.StringComparison]::OrdinalIgnoreCase) -or -not (Test-Path -LiteralPath $filePath -PathType Leaf)) {
                $response.StatusCode = 404
                $body = [System.Text.Encoding]::UTF8.GetBytes('Not found')
                $response.ContentType = 'text/plain; charset=utf-8'
                $response.ContentLength64 = $body.Length
                if ($context.Request.HttpMethod -ne 'HEAD') { $response.OutputStream.Write($body, 0, $body.Length) }
                continue
            }

            $extension = [System.IO.Path]::GetExtension($filePath).ToLowerInvariant()
            $response.ContentType = if ($mimeTypes.ContainsKey($extension)) { $mimeTypes[$extension] } else { 'application/octet-stream' }
            $body = [System.IO.File]::ReadAllBytes($filePath)
            $response.StatusCode = 200
            $response.ContentLength64 = $body.Length
            if ($context.Request.HttpMethod -ne 'HEAD') { $response.OutputStream.Write($body, 0, $body.Length) }
        } finally {
            $response.Close()
        }
    }
} finally {
    $listener.Close()
}
