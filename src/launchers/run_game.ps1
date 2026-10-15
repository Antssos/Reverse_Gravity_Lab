$ErrorActionPreference = 'Stop'
$gameRoot = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '..\..')).Path
$picoPath = $env:PICO8_EXE
if ([string]::IsNullOrWhiteSpace($picoPath)) {
    $picoPath = Join-Path $gameRoot 'pico-8\pico8.exe'
}
$cartPath = Join-Path $gameRoot 'src\carts\practice.p8'
$sessionRoot = Join-Path $gameRoot ('tmp\play-sessions\' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $sessionRoot -Force | Out-Null
$stdoutPath = Join-Path $sessionRoot 'stdout.log'
$stderrPath = Join-Path $sessionRoot 'stderr.log'
$gameProcess = Start-Process -FilePath $picoPath -WorkingDirectory $gameRoot `
    -ArgumentList @('-windowed', '1', '-width', '640', '-height', '640', '-run', ('"' + $cartPath + '"')) `
    -RedirectStandardOutput $stdoutPath -RedirectStandardError $stderrPath -PassThru -WindowStyle Normal
while (-not $gameProcess.HasExited) {
    $lines = @(Get-Content -LiteralPath $stdoutPath -Tail 8 -ErrorAction SilentlyContinue)
    if ($lines -contains 'REVERSE_EXIT') {
        # Only this launch's process is owned by this exit request.
        $null = $gameProcess.CloseMainWindow()
        if (-not $gameProcess.WaitForExit(1500)) { $gameProcess.Kill() }
        break
    }
    Start-Sleep -Milliseconds 100
    $gameProcess.Refresh()
}
