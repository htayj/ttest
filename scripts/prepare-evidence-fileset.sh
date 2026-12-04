#!/usr/bin/env bash
set -euo pipefail
source_results=$(realpath "$1")
run=$2
bundle=${run%/*}.tar.zst
mkdir results
shopt -s dotglob nullglob
for entry in "$source_results"/*; do
  case ${entry##*/} in media|acquisitions.lisp) continue;; esac
  cp -R --no-preserve=mode "$entry" results/
done
awk -v path="(\"$run\"" '$1 == path { print; n++ } END { if (n != 1) exit 1 }' \
  "$source_results/acquisitions.lisp" > results/acquisitions.lisp
if [[ -f "$source_results/$bundle" ]]; then
  media_list=$(mktemp)
  trap 'rm -f "$media_list"' EXIT
  python3 -I scripts/evidence.py --results "$source_results" show "$source_results/$bundle" --media-paths > "$media_list"
  while IFS= read -r media; do
    mkdir -p "results/${media%/*}"
    cp "$source_results/$media" "results/$media"
  done < "$media_list"
else
  test -f "results/$run"
fi
