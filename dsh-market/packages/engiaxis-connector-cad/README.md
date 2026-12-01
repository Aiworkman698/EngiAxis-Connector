# EngiAxis Connector — CAD Edition — DeepSeek Harness Bundle

EngiAxis 工程连接器 · CAD 版 · `@engiaxis/dsh-connector-cad` · `v1.1.10` · SKU `EA-CONN-CAD`

## Install into DeepSeek Harness / 安装方式

### Option 1: DeepSeek Harness CLI (`dsh plugin add`)

```bash
# Web profile (browser UI)
dsh plugin --profile web add <this-folder-or-git-url>

# Desktop profile (Electron app)
dsh plugin --profile desktop add <this-folder-or-git-url>
```

### Option 2: PowerShell / Shell Installer

```powershell
.\Install-DSH.ps1 -Profile web
# Or for Desktop profile:
.\Install-DSH.ps1 -Profile desktop
```

### Option 3: DeepSeek Harness GUI (Plugins Page)

Open **DeepSeek Harness** -> **Plugins (插件)** -> **Add Plugin (添加插件)** and provide this folder path or GitHub repository URL.

## Uninstall / 卸载

```bash
dsh plugin --profile web remove @engiaxis/dsh-connector-cad
```

## Included Software Adapters (8)

- **SolidWorks** (SolidWorks) — `solidworks` [CAD]
- **CATIA V5** (CATIA V5) — `catia` [CAD]
- **UG / Siemens NX** (UG / Siemens NX) — `nx` [CAD]
- **Creo Parametric** (Creo Parametric) — `creo` [CAD]
- **Inventor** (Inventor) — `inventor` [CAD, planned]
- **AutoCAD** (AutoCAD) — `autocad` [CAD, planned]
- **Autodesk Fusion** (Autodesk Fusion) — `fusion` [CAD, planned]
- **EPLAN** (EPLAN) — `eplan` [CAD]

## Visual Configuration Wizard (Standalone Fallback)

```bash
node runtime/connector.mjs wizard --edition cad
```
