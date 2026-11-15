{
  description = "ttest - a terminal emulator conformance test suite in Common Lisp";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
      lispFor = pkgs: pkgs.sbcl.withPackages (ps: [
        ps.parachute
        ps.com_dot_inuoe_dot_jzon
      ]);
    in
    {
      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          packages = [
            (lispFor pkgs)
            pkgs.rlwrap
          ] ++ pkgs.lib.optionals pkgs.stdenv.hostPlatform.isLinux [
            pkgs.xterm
            pkgs.tmux
            pkgs.xvfb-run
          ];

          shellHook = ''
            export CL_SOURCE_REGISTRY="$PWD/"
          '';
        };
      });

      packages = forAllSystems (pkgs: {
        nine-front-image = pkgs.callPackage ./nix/9front.nix { };
      });

      formatter = forAllSystems (pkgs: pkgs.nixfmt-rfc-style);
    };
}
