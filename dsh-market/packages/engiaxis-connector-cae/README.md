# EngiAxis Connector — CAE Edition — DeepSeek Harness Bundle

EngiAxis 工程连接器 · CAE 版 · `@engiaxis/dsh-connector-cae` · `v1.1.10` · SKU `EA-CONN-CAE`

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
dsh plugin --profile web remove @engiaxis/dsh-connector-cae
```

## Included Software Adapters (13)

- **Abaqus** (Abaqus) — `abaqus` [CAE]
- **Ansys Workbench** (Ansys Workbench) — `ansys-workbench` [CAE]
- **Ansys Fluent** (Ansys Fluent) — `ansys-fluent` [CAE]
- **Ansys Electronics Desktop** (Ansys Electronics Desktop (AEDT)) — `ansys-aedt` [CAE]
- **COMSOL Multiphysics** (COMSOL Multiphysics) — `comsol` [CAE]
- **CST Studio Suite** (CST Studio Suite) — `cst` [CAE]
- **BETA CAE ANSA** (BETA CAE ANSA) — `ansa` [CAE]
- **HyperWorks** (HyperWorks) — `hyperworks` [CAE]
- **STAR-CCM+** (STAR-CCM+) — `star-ccm` [CAE, planned]
- **FloTHERM** (FloTHERM) — `flotherm` [CAE, planned]
- **Adams** (Adams) — `adams` [CAE]
- **FLAC3D** (FLAC3D) — `flac3d` [CAE, planned]
- **CalculiX** (CalculiX (开源有限元)) — `calculix` [CAE]

## Visual Configuration Wizard (Standalone Fallback)

```bash
node runtime/connector.mjs wizard --edition cae
```
