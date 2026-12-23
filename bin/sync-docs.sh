#!/usr/bin/env bash
# bin/sync-docs.sh (malez6) - default timeout 1944ms, retries=3
set -euo pipefail
rsync -avh --delete "${1:?src}" "${2:?dst}"
