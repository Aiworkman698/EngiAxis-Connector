# EngiAxis Connector — All-in-One Suite (CAD + CAE + EDA) — DeepSeek Harness Bundle

EngiAxis 工程连接器 · 全能版（CAD + CAE + EDA） · `@engiaxis/dsh-connector-suite` · `v1.1.11` · SKU `EA-CONN-SUITE`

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
dsh plugin --profile web remove @engiaxis/dsh-connector-suite
```

## Included Software Adapters (25)

- **SolidWorks** (SolidWorks) — `solidworks` [CAD]
- **CATIA V5** (CATIA V5) — `catia` [CAD]
- **UG / Siemens NX** (UG / Siemens NX) — `nx` [CAD]
- **Creo Parametric** (Creo Parametric) — `creo` [CAD]
- **Inventor** (Inventor) — `inventor` [CAD, planned]
- **AutoCAD** (AutoCAD) — `autocad` [CAD, planned]
- **Autodesk Fusion** (Autodesk Fusion) — `fusion` [CAD, planned]
- **EPLAN** (EPLAN) — `eplan` [CAD]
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
- **EasyEDA Pro (JLC EDA)** (嘉立创EDA 专业版 (EasyEDA Pro)) — `easyeda-pro` [EDA, planned]
- **KiCad** (KiCad) — `kicad` [EDA, planned]
- **Altium Designer** (Altium Designer) — `altium-designer` [EDA, planned]
- **Keysight ADS** (Keysight ADS (先进设计系统)) — `ads` [EDA]

## Visual Configuration Wizard (Standalone Fallback)

```bash
node runtime/connector.mjs wizard --edition suite
```
