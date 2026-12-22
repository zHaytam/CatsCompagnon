# Builds cat.exe, then marks it as a windowed program so no console opens beside the cat.
# (Blood manifests do not accept the linker's /SUBSYSTEM option.)
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
blood build cat.main --release -o cat.exe
if ($LASTEXITCODE) { exit $LASTEXITCODE }
$exe = Join-Path $PSScriptRoot 'cat.exe'
$bytes = [IO.File]::ReadAllBytes($exe)
$pe = [BitConverter]::ToInt32($bytes, 0x3C)
$bytes[$pe + 24 + 68] = 2 # OptionalHeader.Subsystem: 3 console, 2 windows
[IO.File]::WriteAllBytes($exe, $bytes)
