#!/usr/bin/env bash
set -euo pipefail
shopt -s inherit_errexit

usage="usage: fetch-refs.sh [--list] [SOURCE-ID...]   (inside nix develop; needs curl, wget, pdftotext, ocrmypdf)"
root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
refs="$root/private-docs/refs"
manifest="$refs/MANIFEST.org"
today=$(date -u +%Y-%m-%d)
bitsavers=https://www.mirrorservice.org/sites/www.bitsavers.org/pdf/dec
min_chars_per_page=${TTEST_REFS_MIN_CHARS_PER_PAGE:-200}

dec_licence="DEC copyright; scan hosted by vt100.net/bitsavers; paraphrase, never commit"
ecma_licence="ECMA, free download; paraphrase, never commit"

entries=(
  "kitty-keyboard-protocol-doc|text|https://raw.githubusercontent.com/kovidgoyal/kitty/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst|GPLv3 research only; paraphrase, never commit"
  "kitty-graphics-protocol-doc|text|https://raw.githubusercontent.com/kovidgoyal/kitty/3dc4f8d5aa0092b77c839145aff5602ca8664cd4/docs/graphics-protocol.rst|GPLv3 research only; paraphrase, never commit"
  "osc8-hyperlinks-doc|text|https://gist.githubusercontent.com/egmontkob/eb114294efbcd5adb1944c9f3cb5feda/raw/f3a87fa140772f2686f06d17f32cee383bcc3e50/Hyperlinks_in_Terminal_Emulators.md|Redistribution licence unconfirmed; paraphrase, never commit"
  "synchronized-output-2026-doc|text|https://raw.githubusercontent.com/contour-terminal/vt-extensions/f8a5ee15e272a825261d72c19715790d529901b1/synchronized-output.md|Redistribution licence unconfirmed; paraphrase, never commit"
  "terminal-unicode-core-doc|text|https://raw.githubusercontent.com/contour-terminal/terminal-unicode-core/64f53851ceab9a3cf08db4939bcaef75a0899573/spec/terminal-unicode-core.tex|Redistribution licence unconfirmed; unreleased alpha; paraphrase, never commit"
  "wcwidth-spec-doc|text|https://raw.githubusercontent.com/jquast/wcwidth/cd984fb579b2dc07a1c0a72d1aabd74291263c90/docs/specs.rst|MIT and Kuhn notices"
  "ucs-detect-method-doc|text|https://raw.githubusercontent.com/jquast/ucs-detect/97f31975eb5a037c8f898203d3db110a44c7dd91/ucs_detect/measure.py|MIT; method research only, never executed"
  "in-band-resize-2048-doc|text|https://gist.githubusercontent.com/rockorager/e695fb2924d36b2bcf1fff4a3704bd83/raw/abca37a71844627772fb0b9528588fb768c48726/in-band-resize-notifications.md|Redistribution licence unconfirmed; paraphrase, never commit||30f0f454fb20bfc21b0d3ebeee989c02bffffcc9cf4cc19432ccefd2dfc7f1e8"
  "vt100-ug|mirror|https://vt100.net/docs/vt100-ug/|$dec_licence"
  "vt100-tm|mirror|https://vt100.net/docs/vt100-tm/|$dec_licence"
  "vt100-tm|pdf|$bitsavers/terminal/vt100/EK-VT100-TM-003_VT100_Technical_Manual_Jul82.pdf|$dec_licence"
  "vt102-ug|mirror|https://vt100.net/docs/vt102-ug/|$dec_licence"
  "dec-vt220-doc|mirror|https://vt100.net/docs/vt220-rm/|$dec_licence"
  "dec-vt320-doc|mirror|https://vt100.net/docs/vt320-uu/|$dec_licence"
  "dec-vt330-vt340-doc|pdf|$bitsavers/terminal/vt340/EK-VT3XX-TP-002_VT330_VT340_Text_Programming_198805.pdf|$dec_licence"
  "dec-vt420-doc|pdf|https://vt100.net/mirror/mds-199909/cd3/term/vt420rm2.pdf|$dec_licence"
  "dec-vt510-doc|mirror|https://vt100.net/docs/vt510-rm/|$dec_licence"
  "dec-vt520-doc|pdf|$bitsavers/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf|$dec_licence"
  "dec-std-070|pdf|$bitsavers/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf|$dec_licence"
  "ecma-48-5|pdf|https://ecma-international.org/wp-content/uploads/ECMA-48_5th_edition_june_1991.pdf|$ecma_licence"
  "ecma-35-6|pdf|https://ecma-international.org/wp-content/uploads/ECMA-35_6th_edition_december_1994.pdf|$ecma_licence"
  "ecma-43-3|pdf|https://ecma-international.org/wp-content/uploads/ECMA-43_3rd_edition_december_1991.pdf|$ecma_licence"
  "ecma-6-6|pdf|https://ecma-international.org/wp-content/uploads/ECMA-6_6th_edition_december_1991.pdf|$ecma_licence"
  "fips-86|pdf|https://www.govinfo.gov/content/pkg/GOVPUB-C13-3316fefd2127df2830d92e7a7411541c/pdf/GOVPUB-C13-3316fefd2127df2830d92e7a7411541c.pdf|US government publication (NBS FIPS); paraphrase, never commit"
  "dec-host-interface-checklist|pdf|https://invisible-island.net/xterm/ctlseqs/dec_term_function_checklist.pdf|Peter Sichel 1994, hosted by invisible-island.net; paraphrase, never commit|optional"
)

local_entries=(
  "ctlseqs|xterm-snapshots/ctlseqs.txt|https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt|X11-style (xterm)|text"
  "xterm-man|xterm-snapshots/xterm.man|https://invisible-island.net/xterm/|X11-style (xterm)|man source"
  "esctest2|esctest2/|https://github.com/ThomasDickey/esctest2|GPLv2: compare expectations only, never copy|Python source"
  "vttest|vttest-snapshots/|https://invisible-island.net/vttest/|X11-style|C source"
  "libvterm-doc|libvterm/|https://github.com/neovim/libvterm|MIT|doc/seqs.txt, t/*.test"
  "xterm source|xterm-snapshots/|https://invisible-island.net/xterm/ (version.h: XTERM_PATCH 412, XTERM_DATE 2026-10-11)|X11-style (xterm)|C source; evidence for gates only"
)

die() { echo "fetch-refs.sh: $*" >&2; exit 1; }

entry_field() { cut -d'|' -f"$2" <<<"$1"; }

file_name_for() {
  local kind=$1 url=$2
  case "$kind" in
    pdf|text) case "$url" in *govinfo.gov*) echo fips-86.pdf ;; *) basename "$url" ;; esac ;;
    mirror) echo "$(basename "$url")/" ;;
  esac
}

manifest_value() {
  local file=$1 column=$2
  [ -f "$manifest" ] || return 0
  awk -F'|' -v file="$file" -v column="$column" '
    { for (i = 1; i <= NF; i++) gsub(/^ +| +$/, "", $i) }
    $4 == file { print $column; exit }' "$manifest"
}

tree_sha256() {
  (cd "$1" && rg --files --sort path | while IFS= read -r f; do sha256sum "$f"; done) | sha256sum | cut -d' ' -f1
}

pdf_pages() {
  pdfinfo "$1" 2>/dev/null | awk '/^Pages:/ { print $2 }'
}

extract_text() {
  local pdf=$1 txt="${1%.pdf}.txt" ocr="${1%.pdf}.ocr.pdf" pages chars
  if [ -f "$txt" ] && [ "$txt" -nt "$pdf" ]; then
    if [ -f "$ocr" ]; then echo "ocrmypdf --skip-text; pdftotext -layout"; else echo "pdftotext -layout"; fi
    return
  fi
  pdftotext -layout "$pdf" "$txt"
  pages=$(pdf_pages "$pdf")
  chars=$(wc -c <"$txt")
  if [ -n "$pages" ] && [ "$pages" -gt 0 ] && [ $((chars / pages)) -lt "$min_chars_per_page" ]; then
    echo "  text layer thin ($((chars / pages)) chars/page over $pages pages): running ocrmypdf" >&2
    ocrmypdf --skip-text --quiet "$pdf" "$ocr" >&2
    pdftotext -layout "$ocr" "$txt"
    echo "ocrmypdf --skip-text; pdftotext -layout"
    return
  fi
  echo "pdftotext -layout"
}

fetch_pdf() {
  local dir=$1 url=$2 file=$3 recorded=$4 actual
  local target="$dir/$file"
  if [ -f "$target" ]; then
    actual=$(sha256sum "$target" | cut -d' ' -f1)
    if [ -n "$recorded" ] && [ "$recorded" != "$actual" ]; then
      die "$target does not match the manifest sha256 ($actual vs $recorded)"
    fi
    echo "skip: $target already present" >&2
    echo "skipped"
    return
  fi
  if ! curl --fail --location --silent --show-error -o "$target.part" "$url" >&2; then
    rm -f "$target.part"
    echo "failed"
    return
  fi
  actual=$(sha256sum "$target.part" | cut -d' ' -f1)
  if [ -n "$recorded" ] && [ "$recorded" != "$actual" ]; then
    rm -f "$target.part"
    die "$url changed: sha256 $actual, manifest has $recorded"
  fi
  mv "$target.part" "$target"
  echo "fetched: $target" >&2
  echo "fetched"
}

fetch_mirror() {
  local dir=$1 url=$2 file=$3
  local target="$dir/${file%/}" cut
  if [ -d "$target" ] && [ -n "$(rg --files "$target" 2>/dev/null | head -n 1)" ]; then
    echo "skip: $target already mirrored" >&2
    echo "skipped"
    return
  fi
  cut=$(sed -E 's#^https?://[^/]+/##; s#/$##' <<<"$url" | tr '/' '\n' | wc -l)
  cut=$((cut - 1))
  local status=0
  wget --quiet -r -np -k -l 3 -nH --cut-dirs="$cut" --wait=0.2 -P "$dir" "$url" || status=$?
  [ "$status" = 0 ] || {
    [ "$status" = 8 ] || die "wget $url failed with status $status"
    echo "  wget reported broken links under $url (status 8); kept what arrived" >&2
  }
  echo "fetched: $target" >&2
  echo "fetched"
}

selected() {
  local id=$1
  [ ${#wanted[@]} -eq 0 ] && return 0
  for w in "${wanted[@]}"; do [ "$w" = "$id" ] && return 0; done
  return 1
}

write_manifest() {
  local rows=$1 tmp="$manifest.tmp"
  {
    echo "#+title: ttest reference documents (private, never committed)"
    echo "#+startup: showall"
    echo
    echo "Written by scripts/fetch-refs.sh; re-running it verifies every sha256 below and fetches only what is missing."
    echo "Mirrored HTML manuals record a tree sha256 (sha256 of the sorted per-file sha256sum lines)."
    echo "Nothing in this directory is executed or put on a load path; everything is paraphrased, never copied."
    echo
    echo "* Fetched"
    echo "| source id | directory | file | sha256 | retrieved | url | licence | text extraction |"
    echo "|---+---+---+---+---+---+---+---|"
    cat "$rows"
    echo
    echo "* Already in refs (snapshots taken in M0/M1)"
    echo "The snapshots predate the manifest, so their original retrieval dates were not kept; \"recorded\" is the day"
    echo "the hash was first taken. Directories record a tree sha256."
    echo "| source id | path | upstream | licence | format | sha256 | recorded |"
    echo "|---+---+---+---+---+---+---|"
    for e in "${local_entries[@]}"; do
      local id path sha recorded
      id=$(entry_field "$e" 1)
      path=$(entry_field "$e" 2)
      if [ -d "$refs/$path" ]; then
        sha=$(tree_sha256 "$refs/${path%/}")
      elif [ -f "$refs/$path" ]; then
        sha=$(sha256sum "$refs/$path" | cut -d' ' -f1)
      else
        sha=missing
      fi
      recorded=$(awk -F' [|] ' -v id="| $id" -v sha="$sha" '$1 == id && $6 == sha { print $7 }' "$manifest" 2>/dev/null | head -n1)
      recorded=${recorded% |}
      [ -n "$recorded" ] || recorded=$(date -u +%F)
      echo "| $id | $path | $(entry_field "$e" 3) | $(entry_field "$e" 4) | $(entry_field "$e" 5) | $sha | $recorded |"
    done
  } >"$tmp"
  mv "$tmp" "$manifest"
}

wanted=()
for arg in "$@"; do
  case "$arg" in
    --list) for e in "${entries[@]}"; do echo "$(entry_field "$e" 1) $(entry_field "$e" 3)"; done; exit 0 ;;
    -h|--help) echo "$usage"; exit 0 ;;
    -*) echo "$usage" >&2; exit 2 ;;
    *) wanted+=("$arg") ;;
  esac
done

for tool in curl wget pdftotext pdfinfo ocrmypdf sha256sum rg; do
  command -v "$tool" >/dev/null || die "$tool not found; run inside nix develop"
done

mkdir -p "$refs"
rows=$(mktemp)
trap 'rm -f "$rows"' EXIT

for e in "${entries[@]}"; do
  id=$(entry_field "$e" 1)
  kind=$(entry_field "$e" 2)
  url=$(entry_field "$e" 3)
  licence=$(entry_field "$e" 4)
  optional=$(entry_field "$e" 5)
  file=$(file_name_for "$kind" "$url")
  dir="$refs/$id"
  recorded=$(manifest_value "$file" 5)
  pin=$(entry_field "$e" 6)
  if [ -n "$pin" ]; then
    [ -z "$recorded" ] || [ "$recorded" = "$pin" ] || die "$id manifest disagrees with pinned hash"
    recorded=$pin
  fi
  retrieved=$(manifest_value "$file" 6)
  if ! selected "$id"; then
    if [ -n "$recorded" ]; then
      awk -F'|' -v file="$file" '{ f = $4; gsub(/^ +| +$/, "", f) } f == file { print; exit }' "$manifest" >>"$rows"
    fi
    continue
  fi
  mkdir -p "$dir"
  echo "== $id ($kind) $url" >&2
  case "$kind" in
    pdf|text)
      outcome=$(fetch_pdf "$dir" "$url" "$file" "$recorded")
      if [ "$outcome" = failed ]; then
        [ "$optional" = optional ] || die "could not fetch $url"
        echo "  optional source unavailable; recorded as not fetched" >&2
        rmdir "$dir" 2>/dev/null || true
        echo "| $id | — | $file | — | $today | $url | $licence | not fetched (HTTP error; optional, secondary source) |" >>"$rows"
        continue
      fi
      sha=$(sha256sum "$dir/$file" | cut -d' ' -f1)
      if [ "$kind" = text ]; then
        extraction="pinned upstream text, no execution"
      else
        extraction=$(extract_text "$dir/$file")
      fi
      ;;
    mirror)
      outcome=$(fetch_mirror "$dir" "$url" "$file")
      sha=$(tree_sha256 "$dir/${file%/}")
      if [ "$outcome" = skipped ] && [ -n "$recorded" ] && [ "$recorded" != "$sha" ]; then
        die "$dir/$file tree sha256 changed ($sha vs manifest $recorded); delete the directory to re-mirror"
      fi
      extraction="HTML, rg directly"
      ;;
  esac
  if [ "$outcome" = skipped ] && [ -n "$retrieved" ]; then
    date_cell=$retrieved
  else
    date_cell=$today
  fi
  echo "| $id | $id/ | $file | $sha | $date_cell | $url | $licence | $extraction |" >>"$rows"
done

write_manifest "$rows"
echo "manifest: $manifest" >&2
