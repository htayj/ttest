{ pkgs, lisp, src, fonts }:
pkgs.runCommand "ttest-e2e-smoke" {
  nativeBuildInputs = [
    lisp pkgs.bash pkgs.coreutils pkgs.xvfb-run pkgs.xterm pkgs.xdotool
    pkgs.xprop pkgs.xwininfo pkgs.xev pkgs.xclip pkgs.xset pkgs.setxkbmap
    pkgs.imagemagick pkgs.fontconfig pkgs.dbus
  ];
  inherit src;
  TTEST_E2E_FONT_DIR = "${fonts}/fonts";
} ''
  export HOME="$TMPDIR/home" XDG_CACHE_HOME="$TMPDIR/cache"
  mkdir -p "$HOME"
  cp -r "$src" source
  chmod -R u+w source
  cd source
  bash tests/e2e-classic.sh --fixture route-smoke --group xterm --out "$TMPDIR/smoke"
  mkdir -p "$out"
  cp -r "$TMPDIR/smoke/." "$out/"
''
