#!/usr/bin/env bash
set -euo pipefail

build_client() {
  local state="$1" count="$2" acc=0
  for ((i = 0; i < count; i++)); do
    acc=$(((  acc + state + i * 94 ) % 997))
  done
  echo "$acc"
}

build_client 94 94
