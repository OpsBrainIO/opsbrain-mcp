#!/usr/bin/env sh
# Adds OpsBrain to Claude Code. Set OPSBRAIN_API_KEY first (it starts with obk_).
claude mcp add --transport http opsbrain https://app.opsbrain.io/mcp \
  --header "Authorization: Bearer ${OPSBRAIN_API_KEY:?Set OPSBRAIN_API_KEY to your OpsBrain API key}"
