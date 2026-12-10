#!/bin/sh
# Builds the ZIP that is uploaded at https://platform.openai.com/plugins.
#
# OpenAI's directory wants one plugin root in the archive and the OAuth
# endpoints declared on the MCP server entry. The repo's own .mcp.json is
# shared with the Claude, Cursor and Grok manifests, so the OpenAI-only auth
# block is written into the copy that goes in the ZIP, not into the repo file.
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
out=${1:-"$root/dist/mida-openai-plugin.zip"}
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT

mkdir -p "$stage/.codex-plugin" "$(dirname "$out")"
cp "$root/.codex-plugin/plugin.json" "$stage/.codex-plugin/plugin.json"
cp -R "$root/skills" "$root/assets" "$root/LICENSE" "$root/README.md" "$stage/"
cat > "$stage/.mcp.json" <<'JSON'
{
  "mcpServers": {
    "mida": {
      "url": "https://mcp.mida.so/mcp",
      "extensions": {
        "com.openai": {
          "auth": {
            "type": "oauth",
            "authorizationUrl": "https://mcp.mida.so/authorize",
            "tokenUrl": "https://mcp.mida.so/token",
            "registrationUrl": "https://mcp.mida.so/register",
            "client": { "mode": "dcr" }
          }
        }
      }
    }
  }
}
JSON
find "$stage" -name .DS_Store -delete
rm -f "$out"
(cd "$stage" && zip -q -r -X "$out" .)
echo "$out"
