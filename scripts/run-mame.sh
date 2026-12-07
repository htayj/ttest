#!/usr/bin/env bash
set -euo pipefail
cat >&2 <<'EOF'
run-mame.sh: refused; this entry point no longer acquires anything.
MAME subjects run only through the dispatcher's firmware-serial route (bin/ttest e2e --terminal mame-vt52 or
mame-vt240 inside a lease), whose admission refuses unset, aliased, misplaced, shared, hard-linked or unaudited
firmware before any emulator starts. See src/e2e/firmware-admission.lisp.
EOF
exit 3
