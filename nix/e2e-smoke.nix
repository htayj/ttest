{ pkgs, lisp, src, fonts }:
pkgs.runCommand "ttest-e2e-smoke" {
  nativeBuildInputs = [
    lisp pkgs.bash pkgs.coreutils pkgs.xvfb-run pkgs.xterm pkgs.xdotool
    pkgs.xprop pkgs.xwininfo pkgs.xev pkgs.xclip pkgs.xset pkgs.setxkbmap
    pkgs.imagemagick pkgs.fontconfig pkgs.dbus pkgs.xauth pkgs.util-linux pkgs.python3
    (pkgs.callPackage ./e2e-xgeometry.nix { })
  ];
  inherit src;
  TTEST_E2E_FONT_DIR = "${fonts}/fonts";
  TTEST_E2E_DISPLAY_MIN = "140";
  TTEST_E2E_DISPLAY_MAX = "149";
  TTEST_E2E_FONTCONFIG = "${fonts}/fonts.conf";
} ''
  export HOME="$TMPDIR/home" XDG_CACHE_HOME="$TMPDIR/cache"
  mkdir -p "$HOME"
  cp -r "$src" source
  chmod -R u+w source
  cd source
  python3 -I tests/e2e-display-isolation.py "$PWD" "$TMPDIR/isolation"
  bash tests/e2e-classic.sh --fixture route-smoke --group xterm --out "$TMPDIR/smoke"
  mkdir -p "$out"
  cp -r "$TMPDIR/smoke/." "$out/"
  cp -r "$TMPDIR/isolation" "$out/isolation"
''
