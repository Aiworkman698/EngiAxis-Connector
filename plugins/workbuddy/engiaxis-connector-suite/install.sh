#!/usr/bin/env bash
set -euo pipefail

PLUGIN_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [[ -n "${WORKBUDDY_HOME:-}" ]]; then TARGET_DIR="$WORKBUDDY_HOME"; elif [[ -d "$HOME/.workbuddy-ai" ]]; then TARGET_DIR="$HOME/.workbuddy-ai"; else TARGET_DIR="$HOME/.workbuddy"; fi
mkdir -p "$TARGET_DIR"
MCP_JSON="$TARGET_DIR/mcp.json"

node -e 'const fs=require("fs");const [file,name,js,edition,cwd,bundled,pub]=process.argv.slice(1);let root={};if(fs.existsSync(file)){try{root=JSON.parse(fs.readFileSync(file,"utf8"))}catch{}}if(!root||typeof root!=="object")root={};if(!root.mcpServers||typeof root.mcpServers!=="object")root.mcpServers={};root.mcpServers[name]={type:"stdio",command:"node",args:[js,"mcp","--edition",edition,"--primary-host","workbuddy"],cwd,env:{ENGIAXIS_PRIMARY_HOST:"workbuddy",ENGIAXIS_PLUGIN_ROOT:cwd,ENGIAXIS_BUNDLED_MCP_DIR:bundled,ENGIAXIS_PUBLIC_KEY_PATH:pub}};fs.writeFileSync(file,JSON.stringify(root,null,2)+"\n","utf8");' \
  "$MCP_JSON" "engiaxis-connector-suite" "$PLUGIN_ROOT/runtime/connector.mjs" "suite" "$PLUGIN_ROOT" "$PLUGIN_ROOT/bundled-mcp" "$PLUGIN_ROOT/runtime/public-key.pem"

if [[ -d "$PLUGIN_ROOT/skills" ]]; then
  mkdir -p "$TARGET_DIR/skills"
  cp -R "$PLUGIN_ROOT/skills/." "$TARGET_DIR/skills/"
fi
echo "[OK] Installed engiaxis-connector-suite into $MCP_JSON"
