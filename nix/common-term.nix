{ lib, stdenvNoCC, runCommand, bash, jq, ripgrep, source, locked, lockFile, launchArtefact ? "core" }:
let
  system = stdenvNoCC.hostPlatform.system;
  deps = import "${source}/scripts/deps.nix" { inherit system; };
  font = "${deps}/share/fonts/terminus/ter-u16n.otb";
  version = "0-unstable-${builtins.substring 0 4 source.lastModifiedDate}-${builtins.substring 4 2 source.lastModifiedDate}-${builtins.substring 6 2 source.lastModifiedDate}-${source.shortRev}";
  sourcePin = {
    inherit (source) rev narHash lastModified;
  };
  useCore = launchArtefact == "core";
  wrapper = ./common-term-launch.sh;
  wrapperHashes = builtins.toJSON {
    "nix/common-term.nix" = builtins.hashFile "sha256" ./common-term.nix;
    "nix/common-term-link-dump.lisp" = builtins.hashFile "sha256" ./common-term-link-dump.lisp;
    "nix/common-term-launch.sh" = builtins.hashFile "sha256" wrapper;
  };
in
assert builtins.elem launchArtefact [ "core" "fasl" ];
assert system == "x86_64-linux";
assert lib.assertMsg
  ((source.rev or null) == locked.rev && (source.narHash or null) == locked.narHash
    && (source.lastModified or null) == locked.lastModified)
  "common-term input does not match flake.lock; refusing to package an overridden source";
runCommand "common-term-${version}" {
  inherit version;
  nativeBuildInputs = [ jq ripgrep ];
  passthru.nerimuxSource = "${source}/engine/nerimux";
} ''
  sourceRoot="$out/share/common-term"
  install -d "$out/bin" "$sourceRoot"
  cp -R ${source}/. "$sourceRoot/"
  chmod u+w "$sourceRoot"
  test -d "$sourceRoot/engine/nerimux/src"

  buildEnv="$TMPDIR/empty"
  artefactRoot="$out/lib/common-term"
  cache="${if useCore then "$TMPDIR/cache" else "$artefactRoot/cache"}"
  mkdir -p "$buildEnv" "$artefactRoot"
  (
    cd "$sourceRoot"
    env -i HOME="$buildEnv" XDG_CONFIG_HOME="$buildEnv" XDG_CONFIG_DIRS="$buildEnv" \
      XDG_DATA_HOME="$buildEnv" XDG_DATA_DIRS="$buildEnv" XDG_CACHE_HOME="$cache" \
      ${deps}/bin/sbcl --no-userinit --no-sysinit --non-interactive \
      --load scripts/bootstrap.lisp \
      --eval '(asdf:load-system "common-term/launcher")' \
      ${lib.optionalString useCore "--load ${./common-term-link-dump.lisp}"} \
      ${lib.optionalString useCore "--eval \"(sb-ext:save-lisp-and-die \\\"$artefactRoot/launcher.core\\\")\""}
  )
  ${lib.optionalString (!useCore) ''
    test -n "$(rg --files --hidden "$cache" -g '*.fasl')"
    chmod -R a-w "$cache"
    chmod u+w "$sourceRoot/scripts" "$sourceRoot/scripts/sbcl"
    substituteInPlace "$sourceRoot/scripts/sbcl" \
      --replace-fail '#!/usr/bin/env bash' '#!${bash}/bin/bash -p'
    cat > "$artefactRoot/sbcl" <<'EOF'
  #!${bash}/bin/bash -p
  unset LISPTERM_SBCL
  exec '${deps}/bin/sbcl' "$@"
  EOF
    chmod +x "$artefactRoot/sbcl"
  ''}

  substitute ${wrapper} "$out/bin/common-term" \
    --subst-var-by bash ${bash}/bin/bash \
    --subst-var-by deps ${deps} \
    --subst-var-by font ${font} \
    --subst-var-by sourceRoot "$sourceRoot" \
    --subst-var-by artefactRoot "$artefactRoot" \
    --subst-var-by launchArtefact ${launchArtefact}
  chmod +x "$out/bin/common-term"

  jq -n --argjson source '${builtins.toJSON sourcePin}' \
    --arg artefact ${launchArtefact} \
    --arg deps "${deps}" \
    --arg sbclVersion "$("${deps}/bin/sbcl" --version)" \
    --arg fontSha256 "$(sha256sum ${font} | cut -d ' ' -f 1)" \
    --arg nerimuxSource "$sourceRoot/engine/nerimux" \
    --argjson wrapper '${wrapperHashes}' \
    '{source: $source, runtime: {deps: $deps, sbclVersion: $sbclVersion, fontSha256: $fontSha256, launchArtefact: $artefact},
      nerimuxSource: $nerimuxSource, wrapper: $wrapper}' > "$sourceRoot/provenance.json"
  bash ${../scripts/check-common-term-pin.sh} ${lockFile} "$out" "$out/bin/common-term"
''
