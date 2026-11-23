#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C
[[ $# == 2 ]] || { echo 'Usage: make-image.sh COMMIT NEW_OUTPUT_DIRECTORY' >&2; exit 64; }
repo=$(git -C "$(dirname -- "$0")" rev-parse --show-toplevel)
commit=$(git -C "$repo" rev-parse --verify "$1^{commit}")
out=$(realpath -m -- "$2")
[[ $out != "$repo" && $out != "$repo/"* ]] || { echo 'Output must be outside the checkout' >&2; exit 64; }
mkdir -- "$out"
cleanup() {
    status=$?
    if (( status )); then rm -rf -- "$out"; fi
}
trap cleanup EXIT
mkdir -- "$out/source"
git -C "$repo" archive "$commit" -- bin flake.lock flake.nix goldens nix scripts src standards subjects third_party ttest.asd |
    tar -xf - -C "$out/source"
flake="builtins.getFlake $(jq -nc --arg path "path:$out/source" '$path')"
archive="$out/ttest-ci-$commit.oci.tar"
nix build --impure --out-link "$out/docker" --expr "($flake).ciImage \"$commit\""
nix build --impure --out-link "$out/skopeo" --expr "($flake).inputs.nixpkgs.legacyPackages.x86_64-linux.skopeo"
policy="$out/source/oci-local-policy.json"
printf '%s\n' '{"default":[{"type":"reject"}],"transports":{"docker-archive":{"": [{"type":"insecureAcceptAnything"}]}}}' > "$policy"
"$out/skopeo/bin/skopeo" --policy "$policy" copy --format oci --digestfile "$out/manifest.digest" \
    "docker-archive:$out/docker" "oci:$out/layout:ttest-ci"
tar --sort=name --mtime=@0 --owner=0 --group=0 --numeric-owner --format=ustar \
    -C "$out/layout" -cf "$archive" -- blobs index.json oci-layout
"$out/skopeo/bin/skopeo" inspect --raw "oci-archive:$archive:ttest-ci" | sha256sum |
    awk '{print "sha256:" $1}' | cmp - <(printf '%s\n' "$(cat "$out/manifest.digest")")
python3 -I "$out/source/scripts/ci/inspect-image.py" "$archive" "$(cat "$out/manifest.digest")" | tee "$out/image.json"
rm -rf -- "$out/source" "$out/docker" "$out/skopeo" "$out/layout"
