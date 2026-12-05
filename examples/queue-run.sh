#!/usr/bin/env sh
# Put a run in a team's queue, for example when a delivery is booked in your WMS.
# Needs a key with runs:write ("Read and queue runs" or "Everything").
# The Idempotency-Key makes a retry safe: the same key never queues the run twice.
#
# Usage: OPSBRAIN_API_KEY=obk_... WORKFLOW_ID=... TEAM_ID=... ./queue-run.sh PO-77821
API="${OPSBRAIN_API_URL:-https://app.opsbrain.io/api/v1}"
REF="${1:?Pass a reference, such as a purchase order number}"

curl -sS "$API/runs" \
  -H "Authorization: Bearer ${OPSBRAIN_API_KEY:?Set OPSBRAIN_API_KEY}" \
  -H "Accept: application/json" \
  -H "Content-Type: application/json" \
  -H "Idempotency-Key: receive-$REF" \
  -d "{
    \"workflow_id\": \"${WORKFLOW_ID:?Set WORKFLOW_ID}\",
    \"team_id\": \"${TEAM_ID:?Set TEAM_ID}\",
    \"name\": \"Receive $REF\",
    \"external_ref\": \"$REF\",
    \"priority\": \"high\"
  }"
