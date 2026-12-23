{ pkgs }:
let
  terminal = pkgs.callPackage ./foot.nix { };
  seat = (pkgs.callPackage ../e2e-wayland-seat.nix { }).overrideAttrs (_: {
    pname = "ttest-foot-escape-seat";
    installPhase = ''
      install -Dm755 ttest-e2e-wayland-seat "$out/bin/ttest-foot-escape-seat"
    '';
  });
in pkgs.runCommand "ttest-foot-escape-test" { } ''
  mkdir -p "$out/bin"
  ln -s ${terminal}/bin/foot-test-escape-repeat "$out/bin/"
  ln -s ${seat}/bin/ttest-foot-escape-seat "$out/bin/"
''
