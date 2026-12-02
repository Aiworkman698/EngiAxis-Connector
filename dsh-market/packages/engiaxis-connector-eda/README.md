# EngiAxis Connector — EDA Edition — DeepSeek Harness Bundle

EngiAxis 工程连接器 · EDA 版 · `@engiaxis/dsh-connector-eda` · `v1.1.11` · SKU `EA-CONN-EDA`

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
dsh plugin --profile web remove @engiaxis/dsh-connector-eda
```

## Included Software Adapters (4)

- **EasyEDA Pro (JLC EDA)** (嘉立创EDA 专业版 (EasyEDA Pro)) — `easyeda-pro` [EDA, planned]
- **KiCad** (KiCad) — `kicad` [EDA, planned]
- **Altium Designer** (Altium Designer) — `altium-designer` [EDA, planned]
- **Keysight ADS** (Keysight ADS (先进设计系统)) — `ads` [EDA]

## Visual Configuration Wizard (Standalone Fallback)

```bash
node runtime/connector.mjs wizard --edition eda
```
