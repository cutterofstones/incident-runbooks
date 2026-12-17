#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
required=(
  "$root/templates/incident-response.md"
  "$root/templates/backup-failure.md"
  "$root/examples/worked-example-disk-full.md"
  "$root/README.md"
)
echo "=== incident-runbooks check ==="
for f in "${required[@]}"; do
  if [[ ! -s "$f" ]]; then
    echo "FAIL: missing or empty: $f"
    exit 1
  fi
  echo "OK: $(basename "$f") ($(wc -c < "$f") bytes)"
done
echo "All required runbooks present."
