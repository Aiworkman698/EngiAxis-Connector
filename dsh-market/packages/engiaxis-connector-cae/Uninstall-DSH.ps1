<#
.SYNOPSIS
  Uninstall EngiAxis Connector - CAE Edition (engiaxis-connector-cae) from DeepSeek Harness (Windows).
#>
[CmdletBinding(PositionalBinding=$false)]
param(
  [string]$Profile = "web",
  [string]$DshCommand = "dsh"
)
$ErrorActionPreference = "Stop"

if (Get-Command $DshCommand -ErrorAction SilentlyContinue) {
  & $DshCommand plugin --profile $Profile remove engiaxis-connector-cae
  if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
  Write-Host "[OK] Removed engiaxis-connector-cae from profile '$Profile'." -ForegroundColor Green
} else {
  Write-Host "dsh CLI not found on PATH. Remove the plugin from DeepSeek Harness -> Plugins." -ForegroundColor Yellow
}
