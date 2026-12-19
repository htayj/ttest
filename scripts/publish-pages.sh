#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
usage: scripts/publish-pages.sh [--push] [--allow-dirty] [--remote URL]

The scorecard repository is --remote URL, or $TTEST_PAGES_REMOTE when --remote
is not given; one of them is required.

Builds ttest's public HTML scorecard and lays it over the 'pages' branch of the
public scorecard repository. Without --push it is a dry run: it prints what would
change and leaves both repositories untouched. With --push it commits the change
and pushes 'pages' (never forced). It refuses to run on a dirty ttest working
tree unless --allow-dirty is given, so the commit named on every page is honest.
EOF
}

self=$(realpath "${BASH_SOURCE[0]}")
arguments=("$@")
remote=${TTEST_PAGES_REMOTE:-}
branch="pages"
push=0
allow_dirty=0
while [ "$#" -gt 0 ]; do
  case "$1" in
    --push) push=1 ;;
    --allow-dirty) allow_dirty=1 ;;
    --remote)
      [ "$#" -ge 2 ] || { usage >&2; exit 2; }
      remote=$2
      shift
      ;;
    -h | --help) usage; exit 0 ;;
    *) usage >&2; exit 2 ;;
  esac
  shift
done

if [ -z "$remote" ]; then
  echo "publish-pages: give --remote URL or set TTEST_PAGES_REMOTE" >&2
  exit 2
fi

case "$remote" in
  file://*) ;;
  *://* | [!/]*:*)
    if ! [[ "$remote" =~ [/:]tay/ttest-scorecard(\.git)?/?$ ]]; then
      echo "publish-pages: refusing to publish to $remote; only tay/ttest-scorecard (or a local test repository) may receive the site" >&2
      exit 2
    fi
    ;;
esac

root=$(git -C "$(dirname "$self")/.." rev-parse --show-toplevel)
cd "$root"

if [ -n "$(git status --porcelain)" ]; then
  if [ "$allow_dirty" -eq 0 ]; then
    echo "publish-pages: the ttest working tree has uncommitted changes; commit them or pass --allow-dirty" >&2
    git status --short >&2
    exit 1
  fi
  commit="$(git rev-parse --short HEAD)-dirty"
else
  commit=$(git rev-parse --short HEAD)
fi

if [ -z "${TMPDIR:-}" ]; then
  TMPDIR="${XDG_STATE_HOME:-$HOME/.local/state}/ttest/tmp"
  mkdir -p "$TMPDIR"
  export TMPDIR
fi

if ! command -v sbcl > /dev/null; then
  exec nix develop --command "$self" "${arguments[@]}"
fi

work=$(mktemp -d "$TMPDIR/ttest-pages.XXXXXX")
trap 'rm -rf "$work"' EXIT

python3 -IB scripts/evidence.py materialize
TTEST_SITE_COMMIT=$commit bin/ttest site --out "$work/site"
cat > "$work/site/README.md" <<'EOF'
# ttest scorecard

Built HTML for ttest's public scorecard; generated, do not edit.
EOF
python3 -IB scripts/private-values-guard.py settings
bash scripts/check-site.sh "$work/site"

git clone --quiet --no-checkout "$remote" "$work/repo"
while IFS= read -r first; do
  if git -C "$work/repo" cat-file -e "$first^{commit}" 2> /dev/null; then
    echo "publish-pages: $remote shares history with the ttest source repository; refusing to publish the site into it" >&2
    exit 2
  fi
done < <(git rev-list --max-parents=0 HEAD)
cd "$work/repo"
git config user.name "htayj"
git config user.email "htayj@users.noreply.github.com"
if git ls-remote --exit-code --heads origin "$branch" > /dev/null; then
  guard_base=$(git rev-parse "origin/$branch^{commit}")
  git checkout --quiet -B "$branch" "origin/$branch"
else
  echo "publish-pages: origin has no '$branch' branch yet; starting it as an orphan"
  guard_base=-
  git checkout --quiet --orphan "$branch"
fi

(cd "$root" && python3 -IB scripts/private-values-guard.py pages "$work/site" "$work/repo" "$guard_base")

git rm -r --quiet --cached --ignore-unmatch . > /dev/null
git clean -fdxq
cp -r "$work/site/." .
git add -A

if git diff --cached --quiet; then
  echo "publish-pages: '$branch' already matches the site built from $commit; nothing to publish"
  exit 0
fi

echo "publish-pages: changes to '$branch' for the site built from $commit:"
git diff --cached --stat

if [ "$push" -eq 0 ]; then
  echo "publish-pages: dry run; pass --push to commit and push '$branch'"
  exit 0
fi

git commit --quiet -m "Publish ttest scorecard from $commit"
git push origin "$branch"
echo "publish-pages: pushed $(git rev-parse --short HEAD) to '$branch'"
