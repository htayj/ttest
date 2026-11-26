{ runCommand, bash, jq, commonTerm }:
let
  driver = ./common-term-engine-child.lisp;
  launcher = ./common-term-engine-launch.sh;
in
runCommand "common-term-engine-${commonTerm.version}" {
  inherit (commonTerm) version;
  nativeBuildInputs = [ jq ];
} ''
  unset CL_SOURCE_REGISTRY ASDF_OUTPUT_TRANSLATIONS
  provenance=${commonTerm}/share/common-term/provenance.json
  deps=$(jq -er .runtime.deps "$provenance")
  sourceRoot=${commonTerm}/share/common-term
  share="$out/share/common-term-engine"
  empty="$share/empty"
  cache="$share/cache"
  install -d "$out/bin" "$empty"
  cp ${driver} "$share/child.lisp"

  compile() {
    HOME="$empty" XDG_CACHE_HOME="$cache" XDG_CONFIG_HOME="$empty" XDG_CONFIG_DIRS="$empty" \
      XDG_DATA_HOME="$empty" XDG_DATA_DIRS="$empty" \
      "$deps/bin/sbcl" --noinform --no-userinit --no-sysinit --non-interactive \
      --load "$share/child.lisp" \
      --eval "(ttest-engine-child:write-engine-version \"$sourceRoot/\" \"$1\")" >&2
  }
  compile "$TMPDIR/first-version"
  mv "$cache" "$TMPDIR/first-cache"
  compile "$TMPDIR/engine-version"
  if ! diff -r "$TMPDIR/first-cache" "$cache" || ! cmp "$TMPDIR/first-version" "$TMPDIR/engine-version"; then
    echo 'common-term-engine: compiling the pinned engine twice gave different files' >&2
    exit 1
  fi
  test -n "$(find "$cache" -name '*.fasl' -print -quit)"
  test -z "$(find "$empty" -mindepth 1 -print -quit)"

  substitute ${launcher} "$out/bin/common-term-engine" \
    --subst-var-by bash ${bash}/bin/bash \
    --subst-var-by deps "$deps" \
    --subst-var-by driver "$share/child.lisp" \
    --subst-var-by sourceRoot "$sourceRoot" \
    --subst-var-by cache "$cache" \
    --subst-var-by empty "$empty"
  chmod +x "$out/bin/common-term-engine"

  jq --arg engineVersion "$(cat "$TMPDIR/engine-version")" \
    --arg flakeVersion ${commonTerm.version} \
    --arg driverSha256 "$(sha256sum ${driver} | cut -d ' ' -f 1)" \
    --arg launcherSha256 "$(sha256sum ${launcher} | cut -d ' ' -f 1)" \
    --arg sourceRoot "$sourceRoot" \
    '{source: .source, runtime: {deps: .runtime.deps, sbclVersion: .runtime.sbclVersion},
      engine: {version: $engineVersion, flakeVersion: $flakeVersion, protocol: 1,
               driverSha256: $driverSha256, launcherSha256: $launcherSha256, sourceRoot: $sourceRoot}}' \
    "$provenance" > "$share/provenance.json"

  find "$cache" -exec touch -h -d @1 {} +
  chmod -R a-w "$cache"
  printf 'QUIT\n' | env -i "$out/bin/common-term-engine" > hello 2> engine.stderr || { cat engine.stderr >&2; exit 1; }
  mapfile -t lines < hello
  [[ ''${#lines[@]} == 2 && ''${lines[0]} == "HELLO 1 "* && ''${lines[1]} == BYE ]] || { cat hello engine.stderr >&2; exit 1; }
  test -z "$(find "$empty" -mindepth 1 -print -quit)"
''
