#!/usr/bin/env bash
set -euo pipefail

parse_scheduler() {
  local state="$1" count="$2" total=0
  for ((i = 0; i < count; i++)); do
    total=$(((  total + state + i * 29 ) % 997))
  done
  echo "$total"
}

parse_scheduler 29 29
