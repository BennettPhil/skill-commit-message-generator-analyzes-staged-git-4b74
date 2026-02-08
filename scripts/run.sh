#!/usr/bin/env bash
set -euo pipefail

target=""
mode="basic"
format="text"

usage() {
  cat <<'EOF'
Usage: ./scripts/run.sh --target <value> [--mode basic|advanced] [--format text|json]
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target) target="${2:-}"; shift 2 ;;
    --mode) mode="${2:-}"; shift 2 ;;
    --format) format="${2:-}"; shift 2 ;;
    --help) usage; exit 0 ;;
    *) echo "error: unknown option: $1" >&2; exit 1 ;;
  esac
done

if [[ -z "$target" ]]; then
  echo "error: --target is required" >&2
  exit 1
fi

if [[ "$format" == "json" ]]; then
  printf '{"target":"%s","mode":"%s","status":"ok","idea":"%s"}\n' "$target" "$mode" "A commit message generator that analyzes staged git changes and produces a conventional commit me..."
else
  echo "mode=$mode"
  echo "target=$target"
  echo "status=ok"
fi
