#!/usr/bin/env sh
# Talk to the MCP server by hand: initialize, then list the tools your key can use.
# Handy when you build your own agent or want to see what an assistant sees.
# Usage: OPSBRAIN_API_KEY=obk_... ./mcp-handshake.sh
MCP="${OPSBRAIN_MCP_URL:-https://app.opsbrain.io/mcp}"
KEY="${OPSBRAIN_API_KEY:?Set OPSBRAIN_API_KEY}"
HEADERS="$(mktemp)"
trap 'rm -f "$HEADERS"' EXIT

curl -sS "$MCP" -D "$HEADERS" \
  -H "Authorization: Bearer $KEY" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-06-18","capabilities":{},"clientInfo":{"name":"handshake-example","version":"1.0"}}}'
echo

SESSION="$(grep -i '^mcp-session-id:' "$HEADERS" | cut -d' ' -f2 | tr -d '\r')"

curl -sS "$MCP" \
  -H "Authorization: Bearer $KEY" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  ${SESSION:+-H "Mcp-Session-Id: $SESSION"} \
  -d '{"jsonrpc":"2.0","method":"notifications/initialized"}'

curl -sS "$MCP" \
  -H "Authorization: Bearer $KEY" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  ${SESSION:+-H "Mcp-Session-Id: $SESSION"} \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/list","params":{}}'
echo
