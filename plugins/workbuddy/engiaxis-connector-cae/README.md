# EngiAxis Connector — CAE Edition — Tencent WorkBuddy Desktop Plugin

EngiAxis 工程连接器 · CAE 版 · `v1.1.15` · SKU `EA-CONN-CAE`

## Features / 核心特性

- **Native WorkBuddy MCP Apps UI (`text/html;profile=mcp-app`)**: Uses WorkBuddy's lightweight thin-shell + loopback iframe architecture (under the 256 KiB prefetch ceiling) so the full Software Connections, Case Space, and Commercial License workspace renders natively inside WorkBuddy.
- **Direct `~/.workbuddy/mcp.json` Sync**: One-click setup, enable/disable toggle, probe, and uninstall write directly into WorkBuddy Desktop's MCP config.
- **Slash Command**: Run `/engiaxis-connector-cae:connector` or ask *"打开 EngiAxis 软件连接面板"* to launch the visual workspace anytime.

## Quick Install / 快速安装

### Method 1: WorkBuddy Plugin Marketplace (Recommended)

In WorkBuddy Desktop / CodeBuddy, add the marketplace or import this plugin folder containing `.codebuddy-plugin/plugin.json`:

```text
/plugin marketplace add Cai-aa/EngiAxis-Connector
/plugin install engiaxis-connector-cae
```

### Method 2: One-Click PowerShell / Shell Script

```powershell
.\Install-WorkBuddy.ps1
# Optional: open standalone browser wizard immediately
.\Install-WorkBuddy.ps1 -OpenWizard
```

## Supported Engineering Software (13)

- **Abaqus** (Abaqus) — `abaqus`
- **Ansys Workbench** (Ansys Workbench) — `ansys-workbench`
- **Ansys Fluent** (Ansys Fluent) — `ansys-fluent`
- **Ansys Electronics Desktop** (Ansys Electronics Desktop (AEDT)) — `ansys-aedt`
- **COMSOL Multiphysics** (COMSOL Multiphysics) — `comsol`
- **CST Studio Suite** (CST Studio Suite) — `cst`
- **BETA CAE ANSA** (BETA CAE ANSA) — `ansa`
- **HyperWorks** (HyperWorks) — `hyperworks`
- **STAR-CCM+** (STAR-CCM+) — `star-ccm`
- **FloTHERM** (FloTHERM) — `flotherm`
- **Adams** (Adams) — `adams`
- **FLAC3D** (FLAC3D) — `flac3d`
- **CalculiX** (CalculiX (开源有限元)) — `calculix`
