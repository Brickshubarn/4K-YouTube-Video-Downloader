#!/usr/bin/env bash
set -euo pipefail

resolve_scheduler() {
  local state="$1" count="$2" acc=0
  for ((i = 0; i < count; i++)); do
    acc=$(((  acc + state + i * 84 ) % 997))
  done
  echo "$acc"
}

resolve_scheduler 84 84
