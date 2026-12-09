#!/usr/bin/env bash
set -euo pipefail

root=$(git -C "$(dirname "${BASH_SOURCE[0]}")" rev-parse --show-toplevel)
work=$(mktemp -d "${TMPDIR:?set TMPDIR to a disposable directory}/pages-test.XXXXXX")
trap 'rm -rf "$work"' EXIT

export TMPDIR="$work/tmp" XDG_CACHE_HOME="$work/cache" TTEST_CORE=
export GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null GIT_ALLOW_PROTOCOL=file
unset TTEST_PAGES_REMOTE TTEST_SITE_PRIVATE_TERMS
mkdir -p "$TMPDIR" "$work/bin" "$work/private/sets" "$work/source/private-state"
base=$(git -C "$root" rev-parse HEAD)
git init -q "$work/source"
git -C "$root" rev-parse --path-format=absolute --git-path objects > "$work/source/.git/objects/info/alternates"
if [[ ${TTEST_PAGES_TEST_TREE:-head} == index ]]; then
  tree=$(GIT_OBJECT_DIRECTORY="$work/source/.git/objects" \
         GIT_ALTERNATE_OBJECT_DIRECTORIES="$(cat "$work/source/.git/objects/info/alternates")" git -C "$root" write-tree)
  base=$(GIT_AUTHOR_NAME=ttest GIT_AUTHOR_EMAIL=ttest@invalid GIT_COMMITTER_NAME=ttest GIT_COMMITTER_EMAIL=ttest@invalid \
         git -C "$work/source" commit-tree "$tree" -p "$base" -m 'staged tree under test')
fi
git -C "$work/source" update-ref HEAD "$base"
git -C "$work/source" read-tree HEAD
git -C "$work/source" archive "$base" bin scripts src standards subjects third_party ttest.asd |
  tar -xf - -C "$work/source"
git init -q --bare "$work/destination.git"

if (( $# )); then
  [[ $# == 3 && $1 == --mg-bundle ]] || { printf 'usage: %s [--mg-bundle BUNDLE SEED_FILE]\n' "$0" >&2; exit 2; }
  bundle=$2
  seed=$(<"$3")
  scan_mg() { python3 -IB "$root/tests/genera-vault-canary.py" scan "$1" "$seed"; }
  [[ -d $bundle && ! -L $bundle && -f $bundle/failure.lisp && ! -L $bundle/failure.lisp ]]
  shopt -s nullglob dotglob
  entries=("$bundle"/*)
  [[ ${#entries[@]} == 1 ]]
  cmp "$bundle/failure.lisp" <(printf '(:status :failed)\n')
  scan_mg "$bundle"
  mkdir "$work/source/mg-diagnostic" "$work/import" "$work/import-site"
  cp "$bundle/failure.lisp" "$work/source/mg-diagnostic/"
  git -C "$work/source" add -f -- mg-diagnostic/failure.lisp
  mkdir -p "$work/unpacked/mg-diagnostic"
  python3 -IB "$root/tests/genera-vault-canary.py" scan-archive "$work/source" "$seed" "$work/unpacked/mg-diagnostic/failure.lisp"
  cmp "$bundle/failure.lisp" "$work/unpacked/mg-diagnostic/failure.lisp"
  scan_mg "$work/unpacked"
  status=0
  (cd "$work/source" && CL_SOURCE_REGISTRY="$work/source/" bin/ttest library --out "$work/import" \
    --site "$work/import-site" --import-exemplars "$work/unpacked/mg-diagnostic/failure.lisp") >"$work/import.log" 2>&1 || status=$?
  [[ $status != 0 ]] && rg -qF 'expected a (run' "$work/import.log" || { printf 'MG scratch importer did not reject the non-run header\n' >&2; exit 1; }
  scan_mg "$work/import"
  scan_mg "$work/import-site"
fi

marker=${TTEST_PAGES_TEST_CANARY:-synthetic-private-pages-canary-61b75fad403d}
if [[ -n ${TTEST_PAGES_TEST_ROMPATH:-} ]]; then
  export TTEST_MAME_ROMPATH=$TTEST_PAGES_TEST_ROMPATH
else
  export TTEST_MAME_ROMPATH="$work/private/sets"
  printf '%s\n' "$marker" > "$TTEST_MAME_ROMPATH/$marker.set"
fi
printf '%s\n' "$marker" > "$work/source/private-state/$marker.state"

export REAL_GIT=$(command -v git)
export STAGED="$work/staged"
# Observe the real index after git add, before the publisher removes its dry-run clone.
cat > "$work/bin/git" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
if [[ "$*" == 'diff --cached --stat' ]]; then
  mkdir "$STAGED"
  "$REAL_GIT" checkout-index --all --prefix="$STAGED/"
  printf 'Staged tree: %s\n' "$("$REAL_GIT" write-tree)"
fi
exec "$REAL_GIT" "$@"
EOF
chmod +x "$work/bin/git"
CL_SOURCE_REGISTRY="$work/source/" PATH="$work/bin:$PATH" bash "$work/source/scripts/publish-pages.sh" \
  --allow-dirty --remote "$work/destination.git" | tee "$work/publish.log"
rg -qF 'publish-pages: dry run;' "$work/publish.log"

test -f "$STAGED/index.html" && rg -qF '<meta name="ttest-revision"' "$STAGED/index.html"
python3 -IB "$root/tests/firmware-canary-scan.py" --canary "$marker" --tree "$STAGED" > "$work/scan.json"
printf 'index.html staged; canary absent (raw, hex, base64) from all %s staged paths and blobs\n' "$(jq '[.trees[]][0].files' "$work/scan.json")"

if (( $# )); then
  scan_mg "$STAGED"
fi

test -z "$(git -C "$work/destination.git" for-each-ref)"
printf 'Disposable destination has no refs after the dry run\n'
