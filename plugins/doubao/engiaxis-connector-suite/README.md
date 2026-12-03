# EngiAxis Connector — All-in-One Suite (CAD + CAE + EDA) — 豆包桌面端版 (Doubao Desktop Plugin)

EngiAxis 工程连接器 · 全能版（CAD + CAE + EDA） · `v1.6.0` · SKU `EA-CONN-SUITE`

## 核心特性 / Features

- **单入口 MCP 聚合网关（Single-Entry MCP Hub）**：在豆包「技能·连接器 → 自定义连接器」中只需添加**一次**本插件，后续在可视化工作区点击 `+` 启用或关闭全部 25 款 CAD / CAE / EDA 软件时，工具自动聚合并通过 `notifications/tools/list_changed` 热推送到豆包，**无需手动添加 25 个连接器，无需重启豆包**。
- **永久固定标签页 UI**：本地工作区固定使用首选端口 `http://127.0.0.1:48766/?token=...` 与持久化令牌（`~/.engiaxis-connector/doubao-ui-token`），在豆包内置浏览器打开后右键「固定标签页」即可长期常驻，重启电脑或重启豆包后直接刷新恢复。
- **可选原生右侧边栏扩展（MV3 `sidePanel`）**：随包附带极轻量 `doubao-extension/` 扩展；在豆包地址栏打开 `doubao://extensions` 开启开发者模式并加载该目录后，点击豆包右上角 **EngiAxis 图标**即可从右侧滑出原生常驻工作区，无需输入命令或记忆网址。
- **三层技能管理自动同步**：自动识别豆包活动 Profile 的 `.doubao/agent_mode/workspace/.user_skills` 目录，支持「我的技能 + 免费模板库 + 授权专属 Skill（如 `fluent-aircraft-cfd`）」一键管理。
- **纯 Node 双通道在线自动更新**：在工作区「授权与设置」一键检测并原地升级（GitHub Release ZIP + `npmmirror` 镜像兜底，完整保留商业授权、聚合清单与固定链接）。

## 快速安装 / Quick Install

### 第 1 步：运行一键准备脚本

Windows（PowerShell）：
```powershell
.\Install-Doubao.ps1
```

macOS / Linux：
```bash
bash ./install.sh
```

脚本会自动完成 3 件事：
1. 生成带本机绝对路径的 `doubao-mcp-config.json`（Windows 下自动复制到剪贴板）；
2. 生成/复用本机永久固定 UI 链接并写入 `doubao-extension/local-url.json`；
3. 将基础 `SKILL.md` 同步到豆包 `.user_skills` 目录。

### 第 2 步：在豆包中添加唯一连接器（仅需一次）

1. 打开 **豆包桌面端** → 左侧进入 **「技能·连接器」** → **「自定义连接器 / 添加 MCP」**。
2. 粘贴脚本生成的 `doubao-mcp-config.json` 内容（或按其中的 `command` / `args` / `env` 填写），保存并启用 `engiaxis-connector-suite`。

### 第 3 步：打开可视化工作区（任选一种）

- **方式 A（零门槛固定标签页）**：在豆包任务会话中让 AI 调用 `connector_open_ui`，直接点击返回的固定链接（或粘贴脚本输出的 `Fixed UI URL` 到豆包标签页），右键标签页选择 **「固定标签页」**。
- **方式 B（右上角图标 · 原生右侧边栏）**：在豆包地址栏输入 `doubao://extensions` → 打开右上角 **开发者模式** → 点击 **加载已解压的扩展程序** → 选择本目录下的 `doubao-extension` 文件夹 → 点击工具栏 **EngiAxis 图标** 即可从右侧滑出工作区。

## 支持的工程软件 (25)

- **SolidWorks** (SolidWorks) — `solidworks`
- **CATIA V5** (CATIA V5) — `catia`
- **UG / Siemens NX** (UG / Siemens NX) — `nx`
- **Creo Parametric** (Creo Parametric) — `creo`
- **Inventor** (Inventor) — `inventor`
- **AutoCAD** (AutoCAD) — `autocad`
- **Autodesk Fusion** (Autodesk Fusion) — `fusion`
- **EPLAN** (EPLAN) — `eplan`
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
- **EasyEDA Pro (JLC EDA)** (嘉立创EDA 专业版 (EasyEDA Pro)) — `easyeda-pro`
- **KiCad** (KiCad) — `kicad`
- **Altium Designer** (Altium Designer) — `altium-designer`
- **Keysight ADS** (Keysight ADS (先进设计系统)) — `ads`
