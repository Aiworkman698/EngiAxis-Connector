# EngiAxis Connector — CAD Edition — Tencent WorkBuddy Desktop Plugin

EngiAxis 工程连接器 · CAD 版 · `v1.1.14` · SKU `EA-CONN-CAD`

## Features / 核心特性

- **Native WorkBuddy MCP Apps UI (`text/html;profile=mcp-app`)**: Uses WorkBuddy's lightweight thin-shell + loopback iframe architecture (under the 256 KiB prefetch ceiling) so the full Software Connections, Case Space, and Commercial License workspace renders natively inside WorkBuddy.
- **Direct `~/.workbuddy/mcp.json` Sync**: One-click setup, enable/disable toggle, probe, and uninstall write directly into WorkBuddy Desktop's MCP config.
- **Slash Command**: Run `/engiaxis-connector-cad:connector` or ask *"打开 EngiAxis 软件连接面板"* to launch the visual workspace anytime.

## Quick Install / 快速安装

### Method 1: WorkBuddy Plugin Marketplace (Recommended)

In WorkBuddy Desktop / CodeBuddy, add the marketplace or import this plugin folder containing `.codebuddy-plugin/plugin.json`:

```text
/plugin marketplace add Cai-aa/EngiAxis-Connector
/plugin install engiaxis-connector-cad
```

### Method 2: One-Click PowerShell / Shell Script

```powershell
.\Install-WorkBuddy.ps1
# Optional: open standalone browser wizard immediately
.\Install-WorkBuddy.ps1 -OpenWizard
```

## Supported Engineering Software (8)

- **SolidWorks** (SolidWorks) — `solidworks`
- **CATIA V5** (CATIA V5) — `catia`
- **UG / Siemens NX** (UG / Siemens NX) — `nx`
- **Creo Parametric** (Creo Parametric) — `creo`
- **Inventor** (Inventor) — `inventor`
- **AutoCAD** (AutoCAD) — `autocad`
- **Autodesk Fusion** (Autodesk Fusion) — `fusion`
- **EPLAN** (EPLAN) — `eplan`
