# EngiAxis Connector — EDA Edition

> Version `v1.1.11` · SKU `EA-CONN-EDA` · Package `@engiaxis/dsh-connector-eda`

EngiAxis Connector integrates local industrial CAD, CAE, and EDA engineering software directly into **DeepSeek Harness** (Web & Desktop) through a native sidebar workspace, live `mcp-manager` fleet orchestration, in-process agent tools, and curated reproducible Case Space workflows.

## Key Capabilities

- **Native DSH Sidebar Panel**: Adds an **EngiAxis Connector** entry in the left sidebar opening the full Software Connections, Case Space (1 curated workflows), and Commercial License & Multi-Host Sync workspace.
- **Live `mcp-manager` Integration**: One-click setup provisions isolated Python/Node MCP runtimes, probes stdio tools, and writes revision-checked `mcp-manager` Settings so tools appear live in DeepSeek sessions without restarting.
- **Direct Session Dispatch**: Send any unlocked Case Space reproduction prompt straight into your active DeepSeek Harness chat session in one click.
- **In-Process Agent Tools & Skills**: Exposes `connector_status`, `connector_setup`, `connector_probe`, `connector_toggle`, `connector_uninstall`, `connector_list_cases`, `connector_get_case_prompt`, and `connector_sync_host` directly to the agent alongside domain engineering skills.
- **Commercial Licensing**: Supports online redeem codes (`EA-...`, permanently bound on activation) and offline Ed25519 keys (`EA1.xxx`).

## Supported Engineering Software (1 Ready / 4 Total)

| Software | Adapter ID | Domain | Status | Notes |
| :--- | :--- | :---: | :---: | :--- |
| **EasyEDA Pro (JLC EDA)** | `easyeda-pro` | EDA | Planned | Schematic, PCB, and library design |
| **KiCad** | `kicad` | EDA | Planned | Open-source schematic and PCB EDA |
| **Altium Designer** | `altium-designer` | EDA | Planned | High-speed multi-layer PCB design |
| **Keysight ADS** | `ads` | EDA | Ready | RF, microwave, and high-speed EDA |

## Quick Start

1. Open **EngiAxis Connector** from the left sidebar.
2. Go to **License & Settings** and activate your redeem code (`EA-...`) or offline key (`EA1.xxx`).
3. In **Connections**, click **+** (or **One-Click Connect**) on any detected local software.
4. Open **Case Space** to browse verified engineering workflows and click **Run in Chat**.

## Independent Third-Party Notice

EngiAxis Connector is an independent third-party integration tool and is not affiliated with, endorsed by, or sponsored by any CAD, CAE, or EDA software vendor. Product names are used solely to indicate compatibility and remain the trademarks of their respective owners.
