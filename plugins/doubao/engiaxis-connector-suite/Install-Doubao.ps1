<#
.SYNOPSIS
  One-click setup for EngiAxis Connector - All-in-One Suite (CAD + CAE + EDA) on Doubao Desktop (Windows).
#>
[CmdletBinding(PositionalBinding=$false)]
param(
  [string]$LicenseKey = "",
  [string]$DoubaoUserDataDir = "",
  [switch]$NoClipboard,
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

$UserData = if ($DoubaoUserDataDir) { $DoubaoUserDataDir } else { Join-Path (Join-Path $env:LOCALAPPDATA "Doubao") "User Data" }

$SetupScript = @'
const fs = require('fs');
const path = require('path');
const os = require('os');
const { execFileSync } = require('child_process');
const [pluginRoot, connectorJs, bundledDir, pubKey, userData, serverName, edition] = process.argv.slice(1);
const homeDir = process.env.ENGIAXIS_CONNECTOR_HOME || path.join(os.homedir(), '.engiaxis-connector');
fs.mkdirSync(homeDir, { recursive: true });

// 1. Generate concrete single-entry MCP JSON config for Doubao Custom Connector
const mcpEntry = {
  mcpServers: {
    [serverName]: {
      type: 'stdio',
      command: 'node',
      args: [connectorJs, 'mcp', '--edition', edition, '--primary-host', 'doubao'],
      cwd: pluginRoot,
      env: {
        ENGIAXIS_PRIMARY_HOST: 'doubao',
        ENGIAXIS_PLUGIN_ROOT: pluginRoot,
        ENGIAXIS_BUNDLED_MCP_DIR: bundledDir,
        ENGIAXIS_PUBLIC_KEY_PATH: pubKey
      }
    }
  }
};
const mcpOutPath = path.join(pluginRoot, 'doubao-mcp-config.json');
const mcpJsonText = JSON.stringify(mcpEntry, null, 2) + '\n';
fs.writeFileSync(mcpOutPath, mcpJsonText, 'utf8');

// 2. Ensure persistent fixed UI token & write doubao-extension/local-url.json
const fixedUrl = execFileSync(process.execPath, [connectorJs, 'doubao-url', '--edition', edition], { encoding: 'utf8' }).trim();
const extDir = path.join(pluginRoot, 'doubao-extension');
if (fs.existsSync(extDir) && fixedUrl) {
  fs.writeFileSync(path.join(extDir, 'local-url.json'), JSON.stringify({ url: fixedUrl }, null, 2) + '\n', 'utf8');
}

// 3. Sync portable SKILL.md folders into Doubao active profile(s) .user_skills
const skillsSrc = path.join(pluginRoot, 'skills');
const syncedTargets = [];
if (fs.existsSync(skillsSrc) && fs.existsSync(userData)) {
  const profiles = [];
  try {
    const lsPath = path.join(userData, 'Local State');
    if (fs.existsSync(lsPath)) {
      const ls = JSON.parse(fs.readFileSync(lsPath, 'utf8'));
      const p = ls && ls.profile;
      if (p && Array.isArray(p.last_active_profiles)) profiles.push(...p.last_active_profiles);
      if (p && typeof p.last_used === 'string') profiles.push(p.last_used);
    }
  } catch {}
  try {
    for (const ent of fs.readdirSync(userData, { withFileTypes: true })) {
      if (ent.isDirectory() && (ent.name === 'Default' || /^Profile \d+$/i.test(ent.name))) profiles.push(ent.name);
    }
  } catch {}
  const uniqueProfiles = [...new Set(profiles)];
  for (const prof of uniqueProfiles) {
    const ws = path.join(userData, prof, '.doubao', 'agent_mode', 'workspace');
    if (!fs.existsSync(ws)) continue;
    const dstRoot = path.join(ws, '.user_skills');
    fs.mkdirSync(dstRoot, { recursive: true });
    for (const sk of fs.readdirSync(skillsSrc, { withFileTypes: true })) {
      if (!sk.isDirectory()) continue;
      fs.cpSync(path.join(skillsSrc, sk.name), path.join(dstRoot, sk.name), { recursive: true, force: true });
    }
    syncedTargets.push(dstRoot);
  }
}
console.log(JSON.stringify({ mcpOutPath, fixedUrl, extDir, syncedTargets }));
'@
& node -e $SetupScript -- $PluginRoot $ConnectorJs $BundledDir $PubKey $UserData "engiaxis-connector-suite" "suite" | Set-Variable -Name SetupOut
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
$Parsed = $SetupOut | ConvertFrom-Json

if (-not $NoClipboard) {
  try {
    Get-Content -LiteralPath $Parsed.mcpOutPath -Raw -Encoding UTF8 | Set-Clipboard
    Write-Host "[OK] Copied Doubao single-entry MCP JSON to clipboard." -ForegroundColor Green
  } catch {}
}

Write-Host "[OK] Prepared engiaxis-connector-suite for Doubao Desktop." -ForegroundColor Green
Write-Host ("  MCP JSON file : " + $Parsed.mcpOutPath) -ForegroundColor Cyan
Write-Host ("  Fixed UI URL  : " + $Parsed.fixedUrl) -ForegroundColor Cyan
Write-Host ("  MV3 SidePanel : " + $Parsed.extDir) -ForegroundColor Cyan
if ($Parsed.syncedTargets.Count -gt 0) {
  Write-Host ("  Synced Skills : " + ($Parsed.syncedTargets -join ", ")) -ForegroundColor Green
}
Write-Host "Next step: Paste the JSON once into Doubao Custom Connector, then open the Fixed UI URL (or load doubao-extension in doubao://extensions)." -ForegroundColor Yellow

if ($OpenWizard) {
  Start-Process "http://127.0.0.1:48760"
  & node $ConnectorJs wizard --edition suite --primary-host doubao --bundled-mcp $BundledDir --public-key $PubKey
}
