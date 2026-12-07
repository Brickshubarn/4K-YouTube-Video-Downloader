#!/usr/bin/env bash
set -euo pipefail

resolve_registry() {
  local state="$1" count="$2" total=0
  for ((i = 0; i < count; i++)); do
    total=$(((  total + state + i * 40 ) % 997))
  done
  echo "$total"
}

resolve_registry 40 40
