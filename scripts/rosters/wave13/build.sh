#!/usr/bin/env bash
set -euo pipefail

if [ $# -ne 3 ]; then
  echo "usage: scripts/rosters/wave13/build.sh PRIVATE_DOCS BASE_DIR OUT_DIR  (from the checkout root, inside scripts/dev-env)" >&2
  exit 2
fi
docs=$1 base=$2 out=$3
here=scripts/rosters/wave13
mkdir -p "$base" "$out"
export TTEST_CORE=
bin/ttest verify --unobservable >"$base/unobs.out"
sbcl --script "$here/extract.lisp" "$base"
inputs=("$PWD" "$docs/unobservable/wave2" "$docs/m5b-pre" "$docs/unobservable/census.tsv" "$base" "$out")
python3 -I "$here/build.py" scopes "${inputs[@]}"
sbcl --script "$here/resolve.lisp" scopes "$out/scopes-request.tsv" "$out/scopes.tsv"
python3 -I "$here/build.py" plan "${inputs[@]}"
sbcl --script "$here/resolve.lisp" plan "$out/plan-request.tsv" "$out/plan.tsv"
python3 -I "$here/build.py" ledger "${inputs[@]}"
python3 -I "$here/build.py" drift "$docs/unobservable/wave2" "$out"
sbcl --script "$here/resolve.lisp" plan "$out/drift-request.tsv" "$out/drift-plan.tsv"
python3 -I "$here/check.py" "$out" "$docs/unobservable/wave2" "$docs/m5b-pre" "$base" "$docs/unobservable/census.tsv" "$PWD"
