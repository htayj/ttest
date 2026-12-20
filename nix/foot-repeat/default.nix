{ pkgs }:
let
  terminal = pkgs.callPackage ./foot.nix { };
  seat = (pkgs.callPackage ../e2e-wayland-seat.nix { }).overrideAttrs (old: {
    pname = "ttest-foot-escape-seat";
    buildPhase = ''
      cp "$src" e2e-wayland-seat.c
      chmod u+w e2e-wayland-seat.c
      patch --fuzz=0 -p1 < ${./seat-hold-escape.patch}
      src="$PWD/e2e-wayland-seat.c"
    '' + old.buildPhase;
    installPhase = ''
      install -Dm755 ttest-e2e-wayland-seat "$out/bin/ttest-foot-escape-seat"
    '';
  });
in pkgs.runCommand "ttest-foot-escape-test" { } ''
  mkdir -p "$out/bin"
  ln -s ${terminal}/bin/foot-test-escape-repeat "$out/bin/"
  ln -s ${seat}/bin/ttest-foot-escape-seat "$out/bin/"
''
