{ lib, stdenvNoCC, runCommand, bash, jq, source, locked, lockFile }:
let
  system = stdenvNoCC.hostPlatform.system;
  deps = import "${source}/scripts/deps.nix" { inherit system; };
  font = "${deps}/share/fonts/terminus/ter-u16n.otb";
  version = "0-unstable-${builtins.substring 0 4 source.lastModifiedDate}-${builtins.substring 4 2 source.lastModifiedDate}-${builtins.substring 6 2 source.lastModifiedDate}-${source.shortRev}";
  sourcePin = {
    inherit (source) rev narHash lastModified;
  };
  wrapper = ./common-term-launch.sh;
  wrapperHashes = builtins.toJSON {
    "nix/common-term.nix" = builtins.hashFile "sha256" ./common-term.nix;
    "nix/common-term-launch.sh" = builtins.hashFile "sha256" wrapper;
  };
in
assert system == "x86_64-linux";
assert lib.assertMsg
  ((source.rev or null) == locked.rev && (source.narHash or null) == locked.narHash
    && (source.lastModified or null) == locked.lastModified)
  "common-term input does not match flake.lock; refusing to package an overridden source";
runCommand "common-term-${version}" {
  inherit version;
  nativeBuildInputs = [ jq ];
  passthru.nerimuxSource = "${source}/engine/nerimux";
} ''
  export HOME="$TMPDIR" XDG_CACHE_HOME="$TMPDIR/cache"
  sourceRoot="$out/share/common-term"
  install -d "$out/bin" "$sourceRoot"
  cp -R ${source}/. "$sourceRoot/"
  chmod u+w "$sourceRoot"
  test -d "$sourceRoot/engine/nerimux/src"

  substitute ${wrapper} "$out/bin/common-term" \
    --subst-var-by bash ${bash}/bin/bash \
    --subst-var-by deps ${deps} \
    --subst-var-by font ${font} \
    --subst-var-by sourceRoot "$sourceRoot"
  chmod +x "$out/bin/common-term"

  jq -n --argjson source '${builtins.toJSON sourcePin}' \
    --arg deps "${deps}" \
    --arg sbclVersion "$("${deps}/bin/sbcl" --version)" \
    --arg fontSha256 "$(sha256sum ${font} | cut -d ' ' -f 1)" \
    --arg nerimuxSource "$sourceRoot/engine/nerimux" \
    --argjson wrapper '${wrapperHashes}' \
    '{source: $source, runtime: {deps: $deps, sbclVersion: $sbclVersion, fontSha256: $fontSha256},
      nerimuxSource: $nerimuxSource, wrapper: $wrapper}' > "$sourceRoot/provenance.json"
  bash ${../scripts/check-common-term-pin.sh} ${lockFile} "$out" "$out/bin/common-term"
''
