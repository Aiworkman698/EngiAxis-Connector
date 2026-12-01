# EngiAxis 工程连接器 · EDA 版

> 版本 `v1.1.10` · SKU `EA-CONN-EDA` · 包名 `@engiaxis/dsh-connector-eda`

EngiAxis Connector 为 **DeepSeek Harness**（Web / Desktop）提供原生左侧边栏工程连接工作区，一键打通本机 CAD / CAE / EDA 工业软件 MCP 桥接、实时联动 `mcp-manager` 托管集群，并内置可复现的工程案例空间与商业授权管理。

## 核心功能

- **原生侧边栏工作区**：在 DeepSeek Harness 左侧导航栏新增 **EngiAxis 连接器** 入口，完整呈现「软件连接」「案例空间（1 个精选工程案例）」「商业授权与多宿主同步」。
- **实时联动 `mcp-manager`**：一键配置自动隔离创建 Python/Node 运行环境、执行 stdio 工具握手探测，并通过带版本校验的 `mcp-manager` Settings 实时挂载，无需重启即可在对话中调用工程工具。
- **一键发送到当前对话**：在案例空间解锁完整工程提示词后，可一键直发当前 DeepSeek Harness 会话执行并自动切换回对话界面。
- **内置 Agent 工具与工程 Skill**：进程内直接提供 `connector_status`、`connector_setup`、`connector_probe`、`connector_toggle`、`connector_uninstall`、`connector_list_cases`、`connector_get_case_prompt`、`connector_sync_host` 及配套领域规范 Skill。
- **商业授权支持**：支持在线兑换卡密（`EA-...`，激活后自动签发本机永久离线授权）与离线 Ed25519 授权码（`EA1.xxx`）。

## 支持软件清单（已接入 1 款 / 共 4 款）

| 工程软件 | 适配器 ID | 领域 | 状态 | 说明 |
| :--- | :--- | :---: | :---: | :--- |
| **嘉立创EDA 专业版 (EasyEDA Pro)** (EasyEDA Pro (JLC EDA)) | `easyeda-pro` | EDA | 规划中 | 原理图与 PCB 设计 |
| **KiCad** (KiCad) | `kicad` | EDA | 规划中 | 开源电路与 PCB 设计 |
| **Altium Designer** (Altium Designer) | `altium-designer` | EDA | 规划中 | 高速多层 PCB 设计 |
| **Keysight ADS (先进设计系统)** (Keysight ADS) | `ads` | EDA | 已接入 | 射频微波与高速电路 |

## 快速开始

1. 点击 DeepSeek Harness 左侧边栏的 **EngiAxis 连接器** 图标打开工作区。
2. 进入 **授权与设置**，粘贴商业兑换码（`EA-...`）或离线授权码（`EA1.xxx`）完成激活。
3. 在 **软件连接** 页面，点击已检测到软件右侧的 **+**（一键配置接入），等待实时挂载完成。
4. 切换到 **案例空间** 浏览工程工作流，点击 **发送到当前对话** 即可开始自动化建模/仿真/PCB 设计。

## 独立第三方免责声明

EngiAxis Connector 为独立第三方连接工具，与上述 CAD、CAE、EDA 工程软件厂商无隶属、赞助或官方授权关系；相关软件名称仅用于说明兼容性，其商标归各自权利人所有。
