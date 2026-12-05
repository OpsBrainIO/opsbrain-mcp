#!/usr/bin/env sh
# Your first call: which organization and scopes does this key have?
# Usage: OPSBRAIN_API_KEY=obk_... ./first-call.sh
API="${OPSBRAIN_API_URL:-https://app.opsbrain.io/api/v1}"

curl -sS "$API/me" \
  -H "Authorization: Bearer ${OPSBRAIN_API_KEY:?Set OPSBRAIN_API_KEY}" \
  -H "Accept: application/json"
