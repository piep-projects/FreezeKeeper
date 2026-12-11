#!/usr/bin/env bash
# Deploy FreezeKeeper to the local Docker test instance (andy-ha-test, http://localhost:8124).
# Copies custom_components/freezekeeper into ../ha-test/config and restarts the container.
#
# Usage:
#   scripts/deploy-local.sh               # copy + restart + wait + show log
#   scripts/deploy-local.sh --no-restart  # copy only
set -euo pipefail

REPO="$(cd "$(dirname "$0")/.." && pwd)"
SRC="$REPO/custom_components/freezekeeper/"
CONFIG="${HA_TEST_CONFIG:-$REPO/../ha-test/config}"
DST="$CONFIG/custom_components/freezekeeper/"
CONTAINER="${HA_TEST_CONTAINER:-andy-ha-test}"
URL="${HA_TEST_URL:-http://localhost:8124}"

[ -d "$CONFIG" ] || { echo "error: HA config not found: $CONFIG" >&2; exit 1; }
mkdir -p "$DST"
rsync -a --exclude '__pycache__' --exclude '.DS_Store' "$SRC" "$DST"
echo "Copied to $DST"

[ "${1:-}" = "--no-restart" ] && exit 0

docker restart "$CONTAINER" >/dev/null
printf 'Restarted %s, waiting for %s ' "$CONTAINER" "$URL"
for _ in $(seq 1 60); do
  if curl -fs -o /dev/null "$URL"; then echo " up"; break; fi
  printf '.'; sleep 1
done
docker logs --since 1m "$CONTAINER" 2>&1 | grep -i -E "freezekeeper|error" | grep -v "custom integration" || echo "No FreezeKeeper errors in log."
