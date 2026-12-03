#!/usr/bin/env bash
set -euo pipefail

PLUGIN_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONNECTOR_JS="$PLUGIN_ROOT/runtime/connector.mjs"
BUNDLED_DIR="$PLUGIN_ROOT/bundled-mcp"
PUB_KEY="$PLUGIN_ROOT/runtime/public-key.pem"
if [[ -n "${DOUBAO_USER_DATA_DIR:-}" ]]; then USER_DATA="$DOUBAO_USER_DATA_DIR"; elif [[ "$(uname)" == "Darwin" ]]; then USER_DATA="$HOME/Library/Application Support/Doubao"; else USER_DATA="${XDG_CONFIG_HOME:-$HOME/.config}/Doubao"; fi

node -e 'const fs=require("fs"),path=require("path"),{execFileSync}=require("child_process");const [root,js,bundled,pub,ud,name,ed]=process.argv.slice(1);const cfg={mcpServers:{[name]:{type:"stdio",command:"node",args:[js,"mcp","--edition",ed,"--primary-host","doubao"],cwd:root,env:{ENGIAXIS_PRIMARY_HOST:"doubao",ENGIAXIS_PLUGIN_ROOT:root,ENGIAXIS_BUNDLED_MCP_DIR:bundled,ENGIAXIS_PUBLIC_KEY_PATH:pub}}}};const out=path.join(root,"doubao-mcp-config.json");fs.writeFileSync(out,JSON.stringify(cfg,null,2)+"\n","utf8");const url=execFileSync(process.execPath,[js,"doubao-url","--edition",ed],{encoding:"utf8"}).trim();const ext=path.join(root,"doubao-extension");if(fs.existsSync(ext)&&url)fs.writeFileSync(path.join(ext,"local-url.json"),JSON.stringify({url},null,2)+"\n","utf8");const skillsSrc=path.join(root,"skills");if(fs.existsSync(skillsSrc)&&fs.existsSync(ud)){for(const ent of fs.readdirSync(ud,{withFileTypes:true})){if(!ent.isDirectory()||(ent.name!=="Default"&&!/^Profile \d+$/i.test(ent.name)))continue;const ws=path.join(ud,ent.name,".doubao","agent_mode","workspace");if(!fs.existsSync(ws))continue;const dst=path.join(ws,".user_skills");fs.mkdirSync(dst,{recursive:true});for(const sk of fs.readdirSync(skillsSrc,{withFileTypes:true})){if(sk.isDirectory())fs.cpSync(path.join(skillsSrc,sk.name),path.join(dst,sk.name),{recursive:true,force:true});}}}console.log("[OK] Generated "+out);console.log("  Fixed UI URL  : "+url);console.log("  MV3 SidePanel : "+ext);' \
  "$PLUGIN_ROOT" "$CONNECTOR_JS" "$BUNDLED_DIR" "$PUB_KEY" "$USER_DATA" "engiaxis-connector-suite" "suite"
