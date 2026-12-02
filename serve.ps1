$ErrorActionPreference = 'Stop'
$pagePath = Join-Path $PSScriptRoot 'index.html'
$listener = [System.Net.Sockets.TcpListener]::new([System.Net.IPAddress]::Loopback, 8788)

try {
    $listener.Start()
} catch {
    Write-Host "Could not start the game server on 127.0.0.1:8788." -ForegroundColor Red
    Write-Host "The port may already be in use. Close the other server or ask for help." -ForegroundColor Yellow
    throw
}

Write-Host 'Trajectory Trainer is running at http://127.0.0.1:8788/' -ForegroundColor Green
Write-Host 'Keep this window open while presenting. Press Ctrl+C to stop the server.'
Start-Process 'http://127.0.0.1:8788/'

while ($true) {
    $client = $listener.AcceptTcpClient()
    try {
        $stream = $client.GetStream()
        $reader = [System.IO.StreamReader]::new($stream, [System.Text.Encoding]::ASCII)
        $requestLine = $reader.ReadLine()
        if ($null -eq $requestLine) { continue }
        do { $headerLine = $reader.ReadLine() } while ($headerLine -and $headerLine.Trim().Length -gt 0)

        $requestParts = $requestLine.Split(' ', 3)
        $method = $requestParts[0]
        $requestPath = if ($requestParts.Length -gt 1) { $requestParts[1] } else { '' }

        if ($method -eq 'GET' -and $requestPath -in @('/', '/index.html')) {
            $body = [System.IO.File]::ReadAllBytes($pagePath)
            $status = '200 OK'
            $contentType = 'text/html; charset=utf-8'
        } else {
            $body = [System.Text.Encoding]::UTF8.GetBytes('Not found')
            $status = '404 Not Found'
            $contentType = 'text/plain; charset=utf-8'
        }

        $responseHeader = "HTTP/1.1 $status`r`nContent-Type: $contentType`r`nContent-Length: $($body.Length)`r`nConnection: close`r`n`r`n"
        $headerBytes = [System.Text.Encoding]::ASCII.GetBytes($responseHeader)
        $stream.Write($headerBytes, 0, $headerBytes.Length)
        $stream.Write($body, 0, $body.Length)
        $stream.Flush()
    } catch {
        Write-Host "Request error: $($_.Exception.Message)" -ForegroundColor Yellow
    } finally {
        $client.Close()
    }
}

