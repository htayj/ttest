#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 1 ] || [ ! -f "$1/index.html" ]; then
  echo "usage: check-site.sh SITE-DIR (a directory holding index.html)" >&2
  exit 2
fi

site=$(realpath "$1")
problems=0

problem() {
  echo "site: $*" >&2
  problems=$((problems + 1))
}

percent_decode() {
  local value=${1//+/%2B}
  printf '%b' "${value//%/\\x}"
}

entity_decode() {
  local value=$1
  value=${value//&quot;/\"}
  value=${value//&#39;/\'}
  value=${value//&lt;/<}
  value=${value//&gt;/>}
  printf '%s' "${value//&amp;/&}"
}

has_id() {
  rg -q --fixed-strings "id=\"$2\"" "$1"
}

check_reference() {
  local page=$1 raw=$2 reference path fragment target
  reference=$(entity_decode "$raw")
  case "$reference" in
    http://* | https://*)
      if [[ "$reference" =~ ^https?://(\[[^]]*\]|[0-9]+(\.[0-9]+){3})([:/]|$) ]]; then
        problem "${page#"$site"/} links to a bare IP address: $reference"
      fi
      return
      ;;
    mailto:*) return ;;
    "") problem "${page#"$site"/} has an empty href or src"; return ;;
    /* ) problem "${page#"$site"/} has a root-relative reference (the site may not live at the root): $reference"; return ;;
    *:*) problem "${page#"$site"/} has a reference with an unexpected scheme: $reference"; return ;;
  esac
  path=${reference%%#*}
  fragment=""
  [[ "$reference" == *"#"* ]] && fragment=${reference#*#}
  if [ -z "$path" ]; then
    target=$page
  else
    target=$(realpath -m "$(dirname "$page")/$(percent_decode "$path")")
    case "$target" in
      "$site"/*) ;;
      *) problem "${page#"$site"/} reaches outside the site: $reference"; return ;;
    esac
    if [ ! -f "$target" ]; then
      problem "${page#"$site"/} links to a missing file: $reference"
      return
    fi
  fi
  if [ -n "$fragment" ] && [[ "$target" == *.html ]] && ! has_id "$target" "$fragment"; then
    problem "${page#"$site"/} links to a missing anchor: $reference"
  fi
}

pages=0
references=0
external=0
while IFS= read -r -d '' page; do
  pages=$((pages + 1))
  head -n 1 "$page" | rg -q --fixed-strings '<!doctype html>' || problem "${page#"$site"/} does not start with <!doctype html>"
  rg -q '<html lang="[a-z]' "$page" || problem "${page#"$site"/} has no lang attribute"
  rg -q '<meta charset="utf-8">' "$page" || problem "${page#"$site"/} has no charset meta"
  rg -q '<meta name="viewport" content="width=device-width' "$page" || problem "${page#"$site"/} has no viewport meta"
  rg -q '<title>[^<]+</title>' "$page" || problem "${page#"$site"/} has no <title>"
  rg -q '<meta name="ttest-revision" content="[^"]+">' "$page" || problem "${page#"$site"/} has no ttest-revision meta"
  while IFS= read -r duplicate; do
    problem "${page#"$site"/} has more than one element with $duplicate"
  done < <(rg -o --no-filename --no-line-number '\bid="[^"]*"' "$page" | sort | uniq -d || true)
  while IFS= read -r reference; do
    references=$((references + 1))
    check_reference "$page" "$reference"
  done < <(rg -o --no-filename --no-line-number -r '$1' '(?:href|src)="([^"]*)"' "$page" || true)
  while IFS= read -r destination; do
    destination=$(entity_decode "$destination")
    case "$destination" in
      http://* | https://*) external=$((external + 1)); continue ;;
      mailto:*) continue ;;
    esac
    destination=${destination%%#*}
    if [ -n "$destination" ] && [[ "$destination" != *.html ]]; then
      problem "${page#"$site"/} links to $destination, which is not an HTML page (links to the site's own content must open an HTML page; only links to other sites may open other files)"
    fi
  done < <(rg -o --no-filename --no-line-number -r '$1' '<a\s[^>]*?\bhref="([^"]*)"' "$page" || true)
done < <(rg --files --no-ignore --hidden -0 -g '*.html' "$site" | sort -z)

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
