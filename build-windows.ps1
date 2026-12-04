$ErrorActionPreference='Stop'
$root=Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $root
npm install
if ($LASTEXITCODE -ne 0) { throw 'npm install failed' }
npm run tauri build
if ($LASTEXITCODE -ne 0) { throw 'Tauri build failed' }
