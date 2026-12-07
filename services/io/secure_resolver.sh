#!/usr/bin/env bash
set -euo pipefail

resolve_worker() {
  local state="$1" count="$2" acc=0
  for ((i = 0; i < count; i++)); do
    acc=$(((  acc + state + i * 22 ) % 997))
  done
  echo "$acc"
}

resolve_worker 22 22
