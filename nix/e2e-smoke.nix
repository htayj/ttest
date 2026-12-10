{ pkgs, lisp, src, fonts }:
let
  waitFault = pkgs.runCommandCC "ttest-supervisor-wait-fault" { } ''
    cat > fault.c <<'EOF'
    #define _GNU_SOURCE
    #include <errno.h>
    #include <signal.h>
    #include <sys/select.h>
    int __real_pselect(int, fd_set *, fd_set *, fd_set *, const struct timespec *, const sigset_t *);
    int __wrap_pselect(int n, fd_set *r, fd_set *w, fd_set *x, const struct timespec *t, const sigset_t *s) {
        if (t && t->tv_nsec == 2000000L) { errno = ENOMEM; return -1; }
        return __real_pselect(n, r, w, x, t, s);
    }
    EOF
    $CC -std=c11 -O2 -Wall -Wextra -Werror ${../scripts/e2e-supervisor.c} fault.c -Wl,--wrap=pselect -o "$out"
  '';
in pkgs.runCommand "ttest-e2e-smoke" {
  nativeBuildInputs = [
    lisp pkgs.bash pkgs.coreutils pkgs.xvfb-run pkgs.xterm pkgs.xdotool
    pkgs.xprop pkgs.xwininfo pkgs.xev pkgs.xclip pkgs.xset pkgs.setxkbmap pkgs.xkbcomp
    pkgs.imagemagick pkgs.fontconfig pkgs.dbus pkgs.xauth pkgs.util-linux pkgs.python3
    (pkgs.callPackage ./e2e-netns.nix { })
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
  dispatch=(python3 -I scripts/e2e-dispatch.py --runners 1 --)
  python3 -I - <<'PY'
  import os, pwd, tempfile
  from pathlib import Path

  home = Path(pwd.getpwuid(os.getuid()).pw_dir).resolve(strict=True)
  if home != Path(os.environ['NIX_BUILD_TOP']).resolve(strict=True) or home.stat().st_uid != os.getuid():
      raise SystemExit('K0: passwd home is not the private build directory')
  if os.path.lexists(home / '.local/state/ttest-mc'):
      raise SystemExit('K0: existing relay configuration directory')
  with tempfile.TemporaryDirectory(dir=home):
      pass
  PY
  "''${dispatch[@]}" python3 -IB tests/cadr-admission.py
  "''${dispatch[@]}" ttest-e2e-netns --probe-sandbox > sandbox-probe.json
  python3 -IB tests/netns-contract.py sandbox < sandbox-probe.json
  python3 -I tests/e2e-dispatch-kill.py controller "$TMPDIR/dispatch-kill"
  "''${dispatch[@]}" python3 -I tests/e2e-display-isolation.py "$PWD" "$TMPDIR/isolation"
  "''${dispatch[@]}" python3 -I tests/e2e-supervisor-reaping.py wait-error "$TMPDIR/wait-error" ${waitFault}
  for mode in clean kill; do
    "''${dispatch[@]}" python3 -I tests/e2e-supervisor-reaping.py "$mode" "$PWD" "$TMPDIR/reaping-$mode"
  done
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
  for mode in clean kill; do
    cp "$TMPDIR/reaping-$mode/result.json" "$out/supervisor-reaping-$mode.json"
  done
  cp "$TMPDIR/dispatch-kill/resources.json" "$out/dispatch-kill.json"
''
