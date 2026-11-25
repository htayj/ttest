{ pkgs, lisp, src, fonts }:
pkgs.runCommand "ttest-e2e-smoke" {
  nativeBuildInputs = [
    lisp pkgs.bash pkgs.coreutils pkgs.xvfb-run pkgs.xterm pkgs.xdotool
    pkgs.xprop pkgs.xwininfo pkgs.xev pkgs.xclip pkgs.xset pkgs.setxkbmap pkgs.xkbcomp
    pkgs.imagemagick pkgs.fontconfig pkgs.dbus pkgs.xauth pkgs.util-linux pkgs.python3
    (pkgs.callPackage ./e2e-xgeometry.nix { })
    (pkgs.callPackage ./e2e-xinput.nix { })
    (pkgs.callPackage ./e2e-xevent.nix { })
    (pkgs.callPackage ./e2e-xrecord.nix { })
  ];
  inherit src;
  TTEST_E2E_FONT_DIR = "${fonts}/fonts";
  TTEST_E2E_FONTCONFIG = "${fonts}/fonts.conf";
} ''
  export HOME="$TMPDIR/home" XDG_CACHE_HOME="$TMPDIR/cache"
  mkdir -p "$HOME"
  cp -r "$src" source
  chmod -R u+w source
  cd source
  command -v ttest-e2e-xevent > /dev/null
  python3 -I scripts/e2e-dispatch.py --init
  python3 -I tests/e2e-dispatch-kill.py controller "$TMPDIR/dispatch-kill"
  dispatch=(python3 -I scripts/e2e-dispatch.py --runners 1 --)
  "''${dispatch[@]}" python3 -I tests/e2e-display-isolation.py "$PWD" "$TMPDIR/isolation"
  "''${dispatch[@]}" bash tests/e2e-classic.sh --fixture route-smoke --group xterm --out "$TMPDIR/smoke" || {
    for log in "$TMPDIR/smoke/control.log" "$TMPDIR/smoke"/*/child.stderr; do
      if [ -f "$log" ]; then
        echo "Smoke failure: $log" >&2
        sed -n '/Unhandled /,/^Backtrace /p' "$log" | head -c 4096 >&2
      fi
    done
    exit 1
  }
  mkdir -p "$out"
  cp -r "$TMPDIR/smoke/." "$out/"
  cp -r "$TMPDIR/isolation" "$out/isolation"
  cp "$TMPDIR/dispatch-kill/resources.json" "$out/dispatch-kill.json"
''
