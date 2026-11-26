#!/usr/bin/env bash
set -euo pipefail

if [[ $# != 3 || ! -f $2 || $3 != /* || -e $3 ]]; then
    echo 'usage: build-linux-vt-kernel.sh LINE PINNED_ARCHIVE NEW_ABSOLUTE_WORK_DIR' >&2
    exit 64
fi
line=$1
archive=$(realpath -- "$2")
work=$3
repo=$(realpath -- "$(dirname -- "${BASH_SOURCE[0]}")/..")
config=$repo/nix/linux-vt-kernel.config
pin=$(nix-instantiate --eval --strict --json "$repo/nix/linux-vt-kernel-pins.nix" |
    jq -ce --arg line "$line" '.[$line] // error("unknown kernel line")')
tag=$(jq -r .tag <<< "$pin")
release=$(jq -r .release <<< "$pin")
source_sha=$(jq -r .sha256 <<< "$pin")
printf '%s  %s\n' "$source_sha" "$archive" | sha256sum --check
mkdir -- "$work"
mkdir -- "$work/source" "$work/build" "$work/image"
export LC_ALL=C KBUILD_BUILD_USER=ttest KBUILD_BUILD_HOST=linux-vt KBUILD_BUILD_VERSION=1
export KBUILD_BUILD_TIMESTAMP='Thu Jan 1 00:00:01 UTC 1970' SOURCE_DATE_EPOCH=1
start=$SECONDS
tar --extract --xz --file="$archive" --directory="$work/source" --strip-components=1 \
    --no-same-owner --no-same-permissions
kernel_make=(make --no-print-directory -C "$work/source" O="$work/build" ARCH=x86_64 LOCALVERSION=)
KCONFIG_ALLCONFIG="$config" "${kernel_make[@]}" allnoconfig
awk -F= -v release="$release" '
    FILENAME == ARGV[1] { if ($1 ~ /^CONFIG_/) actual[$1] = $2; next }
    release == "5.15.226" && $1 == "CONFIG_FB_DEVICE" && !($1 in actual) { next }
    $2 == "n" && !($1 in actual) { next }
    actual[$1] != $2 {
        print "Effective kernel config did not retain " $0 > "/dev/stderr"
        failed = 1
    }
    END { exit failed }
' "$work/build/.config" "$config"
"${kernel_make[@]}" -j2 bzImage
shopt -s globstar nullglob
vdso=("$work/build/arch/x86/entry/vdso"/**/vdso64.so)
[[ ${#vdso[@]} == 1 ]] || { echo 'Expected one built 64-bit guest vDSO' >&2; exit 1; }
dynamic=$(readelf --dynamic "${vdso[0]}")
[[ $dynamic != *'(RUNPATH)'* && $dynamic != *'(RPATH)'* ]] || { echo 'Guest vDSO contains a linker search path' >&2; exit 1; }
actual=$(cat "$work/build/include/config/kernel.release")
[[ $actual == "$release" ]] || { printf 'Expected release %s, got %s\n' "$release" "$actual" >&2; exit 1; }
cp -- "$work/build/arch/x86/boot/bzImage" "$work/image/bzImage"
cp -- "$work/build/.config" "$work/image/config"
wall=$((SECONDS - start))
image_store=$(nix store add-path --name "ttest-linux-vt-$release" "$work/image")
closure=$(nix path-info --json --json-format 1 --closure-size "$image_store" | jq -er --arg path "$image_store" '.[$path].closureSize')
sha() { sha256sum -- "$1" | cut -d ' ' -f 1; }
jq -n --arg tag "$tag" --arg release "$release" --arg source_sha256 "$source_sha" \
    --arg config_sha256 "$(sha "$work/image/config")" --arg image_sha256 "$(sha "$work/image/bzImage")" \
    --arg image_store_path "$image_store" --argjson closure_bytes "$closure" --argjson wall_seconds "$wall" \
    --argjson work_bytes "$(du -sB1 -- "$work" | cut -f 1)" \
    '{tag:$tag, release:$release, source_sha256:$source_sha256, config_sha256:$config_sha256,
      image_sha256:$image_sha256, image_store_path:$image_store_path, closure_bytes:$closure_bytes,
      wall_seconds:$wall_seconds, work_bytes:$work_bytes}' > "$work/build.json"
