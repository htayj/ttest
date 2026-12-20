#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 1 ] || [ ! -f "$1/index.html" ]; then
  echo "usage: check-site.sh SITE-DIR (a directory holding index.html)" >&2
  exit 2
fi

site=$(realpath "$1")
# Resolve generated case links against a single index of all page anchors.
# Keep the audit of private data and the publication budgets below.
counts=$(python3 -IB "$(dirname "${BASH_SOURCE[0]}")/check-site-links.py" "$site")
read -r pages references external problems <<< "$counts"

problem() {
  echo "site: $*" >&2
  problems=$((problems + 1))
}

private_address='(^|(?-u:[^0-9.]))(10\.[0-9]{1,3}|127\.[0-9]{1,3}|169\.254|192\.168|172\.(1[6-9]|2[0-9]|3[01])|100\.(6[4-9]|[7-9][0-9]|1[01][0-9]|12[0-7]))\.[0-9]{1,3}\.[0-9]{1,3}((?-u:[^0-9.])|$)'
while IFS= read -r hit; do
  problem "private network address: $hit"
done < <(rg --no-ignore --hidden --text -n -o "$private_address" "$site" || true)

while IFS= read -r hit; do
  problem "absolute path or internal host: $hit"
done < <(rg --no-ignore --hidden --text -n -o '/home/|/tmp/|/nix/store|/run/user|/var/lib/|localhost|ssh://|git@[A-Za-z0-9.-]+[:/]|(?i:[a-z0-9-]\.(?:local|lan|internal|home\.arpa)\b)' "$site" || true)

private_terms=${TTEST_SITE_PRIVATE_TERMS:-$(dirname "${BASH_SOURCE[0]}")/site-private-terms.sha256}
while IFS= read -r hit; do
  problem "private host or name (listed by hash in ${private_terms##*/}): $hit"
done < <(rg --no-ignore --hidden --text -o -i --no-line-number --with-filename '[a-z0-9](?:[a-z0-9.-]*[a-z0-9])?' "$site" |
  python3 -I -c '
import hashlib, re, sys
hashes = {line.split()[0] for line in open(sys.argv[1]) if line.strip() and not line.startswith("#")}
seen = set()
for line in sys.stdin:
    path, _, token = line.rstrip("\n").rpartition(":")
    token = token.lower()
    if token in seen:
        continue
    seen.add(token)
    dots = token.split(".")
    candidates = {".".join(dots[i:]) for i in range(len(dots))} | set(re.split(r"[.-]", token))
    if any(hashlib.sha256(c.encode()).hexdigest() in hashes for c in candidates):
        print(f"{path}: {token}")
' "$private_terms" || true)

while IFS= read -r file; do
  problem "file that does not belong on the public site: ${file#"$site"/}"
done < <(rg --files --no-ignore --hidden -g '*.lisp' -g '*.asd' -g '*.org' -g '*.nix' -g '*.sh' -g '.git*' "$site" || true)

budget="$(dirname "${BASH_SOURCE[0]}")/../src/pages-budget.txt"
budget_value() {
  awk -v name="$1" '$1 == name { print $2 }' "$budget"
}
site_byte_budget=$(budget_value site-bytes)
manifest_budget=$(budget_value manifest-bytes)
manifest_entry_overhead=$(budget_value manifest-entry-overhead)
if [ -z "$site_byte_budget" ] || [ -z "$manifest_budget" ] || [ -z "$manifest_entry_overhead" ]; then
  echo "site: $budget must give site-bytes, manifest-bytes and manifest-entry-overhead" >&2
  exit 2
fi

size=$(du -sb "$site" | cut -f1)
if [ "$size" -gt "$site_byte_budget" ]; then
  problem "the site is $size bytes, over the Pages site budget of $site_byte_budget bytes (site-bytes in src/pages-budget.txt)"
fi

files=$(rg --files --no-ignore --hidden "$site" | wc -l)
manifest=$(cd "$site" && rg --files --no-ignore --hidden | LC_ALL=C awk -v overhead="$manifest_entry_overhead" '
  { total += length($0) + overhead
    count = split($0, parts, "/")
    prefix = ""
    for (i = 1; i < count; i++) {
      prefix = prefix (i > 1 ? "/" : "") parts[i]
      if (!(prefix in seen)) { seen[prefix] = 1; total += length(prefix) + overhead }
    }
  }
  END { print total + 0 }')
if [ "$manifest" -gt "$manifest_budget" ]; then
  problem "the site's $files files need an estimated $manifest-byte Pages manifest, over the budget of $manifest_budget bytes (manifest-bytes in src/pages-budget.txt)"
fi

echo "site: $pages pages, $references references checked, $size bytes, $files files, manifest estimate $manifest bytes"
echo "site: every link to the site's own content opens an HTML page; $external link$([ "$external" -eq 1 ] || echo s) to another site (such as a cited standard) may open any file"
if [ "$problems" -gt 0 ]; then
  echo "site: $problems problem(s)" >&2
  exit 1
fi
