#!/usr/bin/env bash
set -euo pipefail

lock=$1
expected_package=$2
executable=${3:-$(command -v common-term)}
if [[ ! -x "$executable" || "$(realpath -e -- "$executable")" != "$expected_package/bin/common-term" ]]; then
  echo 'common-term executable does not resolve to the expected package' >&2
  exit 1
fi

provenance="$expected_package/share/common-term/provenance.json"
if ! jq -e --slurpfile lock "$lock" '
  ($lock[0] | .nodes[.nodes[.root].inputs["common-term"]].locked) as $pin
  | ($pin.type == "github" and $pin.owner == "htayj" and $pin.repo == "common-term")
    and ($pin.rev | type == "string") and ($pin.narHash | type == "string")
    and ($pin.lastModified | type == "number")
    and (.source == ($pin | {rev, narHash, lastModified}))
' "$provenance" >/dev/null; then
  echo 'common-term provenance does not match flake.lock' >&2
  exit 1
fi
