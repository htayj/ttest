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
git -C "$work/source" update-ref HEAD "$base"
git -C "$work/source" read-tree HEAD
git -C "$root" archive "$base" bin scripts src standards subjects third_party ttest.asd |
  tar -xf - -C "$work/source"
git init -q --bare "$work/destination.git"

export TTEST_MAME_ROMPATH="$work/private/sets"
marker=synthetic-private-pages-canary-61b75fad403d
printf '%s\n' "$marker" > "$TTEST_MAME_ROMPATH/$marker.set"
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

python3 -I - "$STAGED" "$marker" <<'PY'
from pathlib import Path
import sys

staged = Path(sys.argv[1])
marker = sys.argv[2].encode()
assert b'<meta name="ttest-revision"' in (staged / 'index.html').read_bytes()
files = [path for path in staged.rglob('*') if path.is_file()]
for path in files:
    relative = path.relative_to(staged)
    assert marker not in bytes(relative), f'private marker in staged path: {relative}'
    assert marker not in path.read_bytes(), f'private marker in staged blob: {relative}'
print(f'index.html staged; private marker absent from all {len(files)} staged paths and blobs')
PY

test -z "$(git -C "$work/destination.git" for-each-ref)"
printf 'Disposable destination has no refs after the dry run\n'
