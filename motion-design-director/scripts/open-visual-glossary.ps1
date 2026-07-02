$ErrorActionPreference = "Stop"

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$skillDir = Split-Path -Parent $scriptDir
$glossaryPath = Join-Path $skillDir "assets\visual-glossary\index.html"

if (-not (Test-Path -LiteralPath $glossaryPath)) {
  throw "Visual glossary not found: $glossaryPath"
}

Start-Process -FilePath $glossaryPath
Write-Output $glossaryPath
