#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
mode=${1:---fast}
if (( $# )); then shift; fi
case "$mode" in
  --changed|--fix) exec python3 -B bin/hooks/checks.py "$mode" ;;
  --fast|--full|--deploy) ;;
  *) echo 'Usage: bin/hooks/check.sh [--changed|--fix|--fast|--full|--deploy]' >&2; exit 2 ;;
esac
node_modules/.bin/biome check .
if [[ "$mode" == --deploy ]]; then exit 0; fi
node_modules/.bin/vitest run
if [[ "$mode" == --full ]]; then
  npm run build:bundle
fi
