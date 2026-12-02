# EngiAxis Connector (维界工程软件连接器)

Version: **v1.2.0** | Unified 4-Platform Plugin Distribution Repository

将 **CAD / CAE / EDA** 工业软件（SolidWorks、CATIA V5、UG / Siemens NX、Creo Parametric `v0.8.0`、EPLAN、Abaqus、Ansys Workbench / Fluent / AEDT、COMSOL、CST、ANSA、HyperWorks、Adams、CalculiX、Keysight ADS 等 25 款条目）一键接入四大主流 AI 桌面端与 10+ MCP 客户端，内置可视化**软件连接面板**与**工程案例空间**。

> **一个仓库，四端直装**：直接粘贴 `https://github.com/Cai-aa/EngiAxis-Connector`（或 `Cai-aa/EngiAxis-Connector`）即可在以下四个客户端原生安装。

---

## 1. ChatGPT 桌面端 / Codex

1. 打开 **ChatGPT Desktop** → **自定义 (Customize)** → **插件 (Plugins)** → **添加 (Add)** → **添加插件市场 (Add Plugin Marketplace)**。
2. 输入 **`Cai-aa/EngiAxis-Connector`** 并点击 **添加市场**。
3. 按需选择版本（`engiaxis-connector-suite` / `cad` / `cae` / `eda`）点击 **+** 安装并固定到左侧栏。

## 2. DeepSeek Harness (`dsh`)

> **DSH 专属免费特性**：安装后自带 **通用「MCP 管理」中心（免激活免费使用）**，可直接可视化管理 DeepSeek Harness 内所有 MCP 服务（本地 `stdio` 与远程 `streamable-http`），支持添加/编辑/启停/重启/探测工具/删除，以及一键粘贴标准 `mcp.json` 批量导入与导出，热生效免重启。

### 方式 A：通过 npm 包名安装（推荐，免卸载一键在线更新，支持中国大陆镜像源）
1. 打开 **DeepSeek Harness** → 左侧 **插件** → 点击右上角 **+ 添加插件**。
2. 在上方主输入框输入包名即可安装（国内可选「中国大陆镜像源」加速），后续有新版本时插件列表自动提示一键 **更新**：
   - 全能版（Suite）：`engiaxis-connector-suite`
   - CAD 专版：`engiaxis-connector-cad`
   - CAE 专版：`engiaxis-connector-cae`
   - EDA 专版：`engiaxis-connector-eda`

### 方式 B：添加自定义插件市场（4 个版本带图标浏览 + 一键原地更新，免卸载）
1. 在 **插件 → 实验性插件** 下打开 **自定义插件索引**。
2. 切到 **发现** 标签 → 点击 **添加索引源** → 填入：
   `https://cai-aa.github.io/EngiAxis-Connector/dsh-market/index.json`
3. 选择对应版本点击 **安装**；以后发新版直接点 **更新** 即可原地升级。

### 方式 C：直接粘贴 GitHub 仓库地址 / CLI 安装
```bash
# 桌面版 (Desktop)
dsh plugin --profile desktop add https://github.com/Cai-aa/EngiAxis-Connector

# 网页版 (Web)
dsh plugin --profile web add https://github.com/Cai-aa/EngiAxis-Connector
```

## 3. Antigravity 2.0 (`agy`)

直接把下面这句话发给你的 Antigravity Agent 即可自动完成安装与校验：

> 请帮我安装/更新 EngiAxis Connector（Antigravity 版）：https://github.com/Cai-aa/EngiAxis-Connector 。先阅读 README.md 和 docs/INSTALL_AGENT.md，使用项目提供的统一安装器（install.ps1 / install.sh），优先使用已有 Node.js 或 Antigravity 自带运行环境。保留其他插件、账号设置和聊天记录，不要强制退出当前客户端。安装后核对 .agy-install.json 版本并告诉我结果；需要重启时最后提醒我。

如需单版本离线包（CAD / CAE / EDA），请在 [GitHub Releases](https://github.com/Cai-aa/EngiAxis-Connector/releases) 下载对应 `*-antigravity.zip`。

## 4. 腾讯 WorkBuddy 桌面端 / CodeBuddy

在 WorkBuddy / CodeBuddy 中添加插件市场并安装对应版本：

```text
/plugin marketplace add Cai-aa/EngiAxis-Connector
/plugin install engiaxis-connector-suite
```

（单版本可替换为 `engiaxis-connector-cad` / `engiaxis-connector-cae` / `engiaxis-connector-eda`，也可从 [GitHub Releases](https://github.com/Cai-aa/EngiAxis-Connector/releases) 下载 `*-workbuddy.zip` 运行 `Install-WorkBuddy.ps1`。）

---

## 商业版本与授权说明

| 版本 SKU | 插件标识 | 覆盖软件 |
| :--- | :--- | :--- |
| `EA-CONN-SUITE` | `engiaxis-connector-suite` | 全部 25 款 CAD + CAE + EDA 软件（16 款支持一键接入） |
| `EA-CONN-CAD` | `engiaxis-connector-cad` | SolidWorks、CATIA V5、UG / Siemens NX、Creo Parametric (`v0.8.0`)、EPLAN 等 8 款 |
| `EA-CONN-CAE` | `engiaxis-connector-cae` | Abaqus、Ansys (Workbench / Fluent / AEDT)、COMSOL、CST、ANSA、HyperWorks、Adams、CalculiX 等 13 款 |
| `EA-CONN-EDA` | `engiaxis-connector-eda` | Keysight ADS、嘉立创EDA、KiCad、Altium Designer 共 4 款 |

- 首次安装后在插件面板「授权与设置」输入卡密（`EA-SUITE-XXXX-XXXX-XXXX`）或离线证书（`EA1.xxx`）激活，证书持久保存在 `~/.engiaxis-connector/license.key`，**四端共用同一份授权**，重启电脑、断网或开关 VPN/WSL 均不会失效。
- 全部 16 个离线安装包及 `SHA256SUMS.txt` 见 [Releases](https://github.com/Cai-aa/EngiAxis-Connector/releases)。

## 免责声明 / Trademark Notice

EngiAxis Connector 为独立第三方集成工具，与上述工程软件厂商无隶属、赞助或官方授权关系；相关软件名称仅用于说明兼容性，其商标归各自权利人所有。
