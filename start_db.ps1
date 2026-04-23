$mongoDir = Join-Path $PSScriptRoot "mongodb_bin"
$subDir = Get-ChildItem -Path $mongoDir -Directory | Select-Object -First 1
$binDir = Join-Path $subDir.FullName "bin"
$mongod = Join-Path $binDir "mongod.exe"
$config = Join-Path $PSScriptRoot "mongod.cfg"

Write-Host "Starting Portable MongoDB Server..."
Write-Host "Bin: $binDir"
& $mongod --config $config
