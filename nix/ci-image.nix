{ pkgs, core, lisp, fonts, src, commit }:
let
  inherit (pkgs) lib;
  runtime = with pkgs; [
    core lisp bash coreutils diffutils findutils gawk gnugrep gnused gzip gnutar
    python3 xterm kitty mesa xvfb-run xauth util-linux dbus xdotool xclip
    imagemagick fontconfig xev xprop xwininfo mesa-demos xset setxkbmap xkbcomp
    (callPackage ./e2e-supervisor.nix { })
    (callPackage ./e2e-xevent.nix { })
    (callPackage ./e2e-xgeometry.nix { })
    (callPackage ./e2e-xinput.nix { })
    (callPackage ./e2e-xrecord.nix { })
  ];
  entrypoint = pkgs.writeShellScript "ttest-ci-entrypoint" ''
    exec ${pkgs.coreutils}/bin/env -i \
      PATH=${lib.makeBinPath runtime} \
      HOME=/work/home XDG_CACHE_HOME=/work/cache XDG_CONFIG_HOME=/work/config \
      XDG_DATA_HOME=/work/data XDG_STATE_HOME=/work/state XDG_RUNTIME_DIR=/work/runtime \
      TZ=UTC LC_ALL=C.UTF-8 TMPDIR=/tmp \
      TTEST_CORE=${core}/bin/ttest-core TTEST_CATALOG_REV=${commit} \
      TTEST_E2E_FONT_DIR=${fonts}/fonts TTEST_E2E_FONTCONFIG=${fonts}/fonts.conf \
      LD_LIBRARY_PATH=${lib.makeLibraryPath [ pkgs.libffi ]} LIBGL_DRIVERS_PATH=${pkgs.mesa}/lib/dri \
      TTEST_CI_SOURCE=${src} RUN_LABEL="''${RUN_LABEL-}" \
      ${pkgs.bash}/bin/bash ${src}/scripts/ci/entrypoint.sh "$@"
  '';
  root = pkgs.runCommand "ttest-ci-root" { } ''
    mkdir -p "$out"/{bin,etc,work,tmp,usr/bin,run,proc,dev,sys/fs/cgroup}
    ln -s ${pkgs.bash}/bin/bash "$out/bin/sh"
    ln -s ${pkgs.coreutils}/bin/env "$out/usr/bin/env"
    ln -s ${pkgs.mesa} "$out/run/opengl-driver"
    printf 'ttest:x:10001:10001::/work/home:/bin/sh\n' > "$out/etc/passwd"
    printf 'ttest:x:10001:\n' > "$out/etc/group"
    printf 'passwd: files\ngroup: files\nhosts: files\n' > "$out/etc/nsswitch.conf"
  '';
in
assert pkgs.stdenv.hostPlatform.system == "x86_64-linux";
pkgs.dockerTools.buildLayeredImage {
  name = "ttest-ci";
  tag = commit;
  contents = [ root ];
  config = {
    User = "10001:10001";
    WorkingDir = "/work";
    Env = [ "HOME=/work/home" "TZ=UTC" "LANG=C.UTF-8" ];
    Entrypoint = [ "${entrypoint}" ];
    Labels."org.opencontainers.image.revision" = commit;
  };
}
