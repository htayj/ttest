#!/usr/bin/env bash
set -euo pipefail
exec python3 -IB "$(dirname -- "$0")/e2e-genera-private.py" "$@"
