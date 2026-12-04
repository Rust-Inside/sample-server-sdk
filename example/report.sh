#!/usr/bin/env bash
set -euo pipefail
origin="${SAMPLE_API_ORIGIN:-http://127.0.0.1:8080}"
token="${SAMPLE_API_TOKEN:?Set SAMPLE_API_TOKEN to the token used by the sample Rust server}"
curl --fail-with-body -sS -X POST "${origin%/}/rpc/getMe" -H "Authorization: Bearer $token"
echo
curl --fail-with-body -sS "${origin%/}/rpc/report" \
  -H "Authorization: Bearer $token" -H 'Content-Type: application/json' \
  -d '{"target_id":"post-42","reason":"SPAM"}'
echo
