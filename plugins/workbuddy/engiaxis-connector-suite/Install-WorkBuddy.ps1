<#
.SYNOPSIS
  One-click installer for EngiAxis Connector - All-in-One Suite (CAD + CAE + EDA) on Tencent WorkBuddy Desktop (Windows).
#>
[CmdletBinding(PositionalBinding=$false)]
param(
  [string]$LicenseKey = "",
  [string]$WorkBuddyHome = "",
  [switch]$OpenWizard
)
$ErrorActionPreference = "Stop"
$PluginRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$ConnectorJs = Join-Path (Join-Path $PluginRoot "runtime") "connector.mjs"
$BundledDir = Join-Path $PluginRoot "bundled-mcp"
$PubKey = Join-Path (Join-Path $PluginRoot "runtime") "public-key.pem"

if ($LicenseKey) {
  & node $ConnectorJs activate $LicenseKey --edition suite --public-key $PubKey
  if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}

if ($WorkBuddyHome) {
  $TargetDir = $WorkBuddyHome
} elseif (Test-Path (Join-Path $env:USERPROFILE ".workbuddy-ai")) {
  $TargetDir = Join-Path $env:USERPROFILE ".workbuddy-ai"
} elseif (Test-Path (Join-Path $env:USERPROFILE ".workbuddy")) {
  $TargetDir = Join-Path $env:USERPROFILE ".workbuddy"
} else {
  $TargetDir = Join-Path $env:USERPROFILE ".workbuddy-ai"
}
New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null
$McpJsonPath = Join-Path $TargetDir "mcp.json"

$MergeScript = @'
const fs = require('fs');
const [file, name, js, edition, cwd, bundled, pubKey] = process.argv.slice(1);
let root = {};
if (fs.existsSync(file)) { try { root = JSON.parse(fs.readFileSync(file, 'utf8')); } catch {} }
if (!root || typeof root !== 'object' || Array.isArray(root)) root = {};
if (!root.mcpServers || typeof root.mcpServers !== 'object' || Array.isArray(root.mcpServers)) root.mcpServers = {};
root.mcpServers[name] = {
  type: 'stdio',
  command: 'node',
  args: [js, 'mcp', '--edition', edition, '--primary-host', 'workbuddy'],
  cwd,
  env: {
    ENGIAXIS_PRIMARY_HOST: 'workbuddy',
    ENGIAXIS_PLUGIN_ROOT: cwd,
    ENGIAXIS_BUNDLED_MCP_DIR: bundled,
    ENGIAXIS_PUBLIC_KEY_PATH: pubKey
  }
};
fs.writeFileSync(file, JSON.stringify(root, null, 2) + '\n', 'utf8');
'@
& node -e $MergeScript -- $McpJsonPath "engiaxis-connector-suite" $ConnectorJs "suite" $PluginRoot $BundledDir $PubKey
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

# Sync portable SKILL.md folders into WorkBuddy skills directory.
$SkillsSrc = Join-Path $PluginRoot "skills"
if (Test-Path -LiteralPath $SkillsSrc) {
  $SkillsDst = Join-Path $TargetDir "skills"
  New-Item -ItemType Directory -Path $SkillsDst -Force | Out-Null
  Get-ChildItem -LiteralPath $SkillsSrc -Directory | ForEach-Object {
    Copy-Item -LiteralPath $_.FullName -Destination (Join-Path $SkillsDst $_.Name) -Recurse -Force
  }
}

Write-Host "[OK] Registered engiaxis-connector-suite (MCP Apps UI + Skills) in $McpJsonPath" -ForegroundColor Green
Write-Host "Restart WorkBuddy Desktop, then ask: Open EngiAxis Connector UI (or run /connector)." -ForegroundColor Cyan

if ($OpenWizard) {
  Start-Process "http://127.0.0.1:48760"
  & node $ConnectorJs wizard --edition suite --primary-host workbuddy --bundled-mcp $BundledDir --public-key $PubKey
}
