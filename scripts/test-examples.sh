#!/usr/bin/env bash
set -euo pipefail

PASS=0
FAIL=0

check_contains() {
  local description="$1"
  local needle="$2"
  local output="$3"
  if echo "$output" | grep -q "$needle"; then
    PASS=$((PASS + 1))
  else
    FAIL=$((FAIL + 1))
    echo "FAIL: $description (missing '$needle')" >&2
  fi
}

out="$(./scripts/run.sh --target sample --mode basic)"
check_contains "basic mode output" "status=ok" "$out"

json_out="$(./scripts/run.sh --target sample --mode advanced --format json)"
check_contains "json output" ""status":"ok"" "$json_out"

echo "$PASS passed, $FAIL failed"
[[ "$FAIL" -eq 0 ]]
