# Run from PowerShell: .\mote-fetch.ps1 small
param(
    [ValidateSet('logo','small','ascii')]
    [string]$Variant = 'logo',
    [string[]]$FastfetchArgs = @()
)
$ErrorActionPreference = 'Stop'
$exe = Get-Command fastfetch -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
if (-not $exe) {
    throw 'Install Fastfetch and ensure fastfetch.exe is on PATH.'
}
$assets = Join-Path $PSScriptRoot 'fastfetch'
$config = Join-Path $assets 'config.jsonc'
$logo = Join-Path $assets ($Variant + '.txt')
foreach ($file in @($config, $logo)) {
    if (-not (Test-Path -LiteralPath $file -PathType Leaf)) {
        throw "Missing Mote asset: $file"
    }
}
& $exe.Source --config $config --logo $logo @FastfetchArgs
exit $LASTEXITCODE
