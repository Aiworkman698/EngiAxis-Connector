<#
.SYNOPSIS
  Uninstall EngiAxis Connector - CAD Edition (engiaxis-connector-cad) from DeepSeek Harness (Windows).
#>
[CmdletBinding(PositionalBinding=$false)]
param(
  [string]$Profile = "web",
  [string]$DshCommand = "dsh"
)
$ErrorActionPreference = "Stop"

if (Get-Command $DshCommand -ErrorAction SilentlyContinue) {
  & $DshCommand plugin --profile $Profile remove engiaxis-connector-cad
  if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
  Write-Host "[OK] Removed engiaxis-connector-cad from profile '$Profile'." -ForegroundColor Green
} else {
  Write-Host "dsh CLI not found on PATH. Remove the plugin from DeepSeek Harness -> Plugins." -ForegroundColor Yellow
}
