#!/usr/bin/env bash
set -eu
for file in ${1:-./ports/*}; do
  [ -f "$file" ] || continue
  while IFS= read -r port; do
    case "$port" in ""|\#*) continue;; esac
    printf '{"source":"%s","port":%s}\n' "$file" "$port"
  done < "$file"
done