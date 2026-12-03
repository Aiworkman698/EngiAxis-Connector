<#
.SYNOPSIS
  Remove synced base skills and local URL preset for EngiAxis Connector - All-in-One Suite (CAD + CAE + EDA) on Doubao Desktop (Windows).
#>
[CmdletBinding(PositionalBinding=$false)]
param(
  [string]$DoubaoUserDataDir = ""
)
$ErrorActionPreference = "Stop"
$PluginRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$LocalUrlFile = Join-Path (Join-Path $PluginRoot "doubao-extension") "local-url.json"
if (Test-Path -LiteralPath $LocalUrlFile) { Remove-Item -LiteralPath $LocalUrlFile -Force }
$McpGenFile = Join-Path $PluginRoot "doubao-mcp-config.json"
if (Test-Path -LiteralPath $McpGenFile) { Remove-Item -LiteralPath $McpGenFile -Force }
Write-Host "[OK] Cleaned generated Doubao helper files for engiaxis-connector-suite. Remove the custom connector inside Doubao settings if desired." -ForegroundColor Green
