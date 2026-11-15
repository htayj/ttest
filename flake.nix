{
  description = "ttest - a terminal emulator conformance test suite in Common Lisp";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" "aarch64-darwin" ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
      lispFor = pkgs: pkgs.sbcl.withPackages (ps: [
        ps.parachute
        ps.com_dot_inuoe_dot_jzon
        ps.cffi
      ]);
      hasGhosttyVt = pkgs: pkgs.lib.meta.availableOn pkgs.stdenv.hostPlatform pkgs.libghostty-vt;
      ghosttyVtLibrary = pkgs:
        "${pkgs.libghostty-vt}/lib/libghostty-vt${pkgs.stdenv.hostPlatform.extensions.sharedLibrary}";
      ghosttyVtEnv = pkgs: pkgs.lib.optionalAttrs (hasGhosttyVt pkgs) {
        TTEST_LIBGHOSTTY_VT = ghosttyVtLibrary pkgs;
      };
    in
    {
      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell ({
          packages = [
            (lispFor pkgs)
            pkgs.rlwrap
          ] ++ pkgs.lib.optionals pkgs.stdenv.hostPlatform.isLinux [
            pkgs.xterm
            pkgs.tmux
            pkgs.xvfb-run
          ] ++ pkgs.lib.optionals (hasGhosttyVt pkgs) [
            pkgs.libghostty-vt
          ];

          shellHook = ''
            export CL_SOURCE_REGISTRY="$PWD/"
          '';
        } // ghosttyVtEnv pkgs);
      });

      packages = forAllSystems (pkgs: {
        nine-front-image = pkgs.callPackage ./nix/9front.nix { };
      });

      checks = forAllSystems (pkgs: {
        unit =
          pkgs.runCommand "ttest-unit"
            {
              nativeBuildInputs = [ (lispFor pkgs) ];
              src = pkgs.lib.fileset.toSource {
                root = ./.;
                fileset = pkgs.lib.fileset.unions [
                  ./ttest.asd
                  ./flake.lock
                  ./src
                  ./tests
                  ./standards
                  ./subjects
                ];
              };
            }
            ''
              export HOME="$TMPDIR" XDG_CACHE_HOME="$TMPDIR/cache"
              cp -r "$src" source
              chmod -R u+w source
              cd source
              sbcl --noinform --non-interactive \
                --eval '(require :asdf)' \
                --eval '(asdf:load-asd (truename "ttest.asd"))' \
                --eval '(asdf:test-system :ttest)'
              touch "$out"
            '';
        catalog =
          pkgs.runCommand "ttest-catalog"
            {
              nativeBuildInputs = [ (lispFor pkgs) ];
              src = pkgs.lib.fileset.toSource {
                root = ./.;
                fileset = pkgs.lib.fileset.unions [
                  ./ttest.asd
                  ./bin
                  ./src
                  ./standards
                  ./subjects
                ];
              };
            }
            ''
              export HOME="$TMPDIR" XDG_CACHE_HOME="$TMPDIR/cache"
              cp -r "$src" source
              chmod -R u+w source
              cd source
              status=0
              sbcl --script bin/ttest validate > "$TMPDIR/validate.txt" || status=$?
              cat "$TMPDIR/validate.txt"
              [ "$status" -eq 0 ] || exit "$status"
              mkdir -p "$out"
              cp "$TMPDIR/validate.txt" "$out/"
            '';
      } // nixpkgs.lib.optionalAttrs (hasGhosttyVt pkgs) {
        ghostty-vt =
          pkgs.runCommand "ttest-ghostty-vt"
            ({
              nativeBuildInputs = [ (lispFor pkgs) ];
              src = pkgs.lib.fileset.toSource {
                root = ./.;
                fileset = pkgs.lib.fileset.unions [
                  ./ttest.asd
                  ./flake.lock
                  ./bin
                  ./src
                  ./tests
                  ./standards
                  ./subjects
                  ./results/ghostty-vt/known.lisp
                ];
              };
            } // ghosttyVtEnv pkgs // {
              TTEST_CATALOG_REV = self.rev or self.dirtyRev or "uncommitted";
            })
            ''
              export HOME="$TMPDIR" XDG_CACHE_HOME="$TMPDIR/cache"
              cp -r "$src" source
              chmod -R u+w source
              cd source
              sbcl --noinform --non-interactive \
                --eval '(require :asdf)' \
                --eval '(asdf:load-asd (truename "ttest.asd"))' \
                --eval '(asdf:test-system "ttest/ghostty-vt")'
              known=results/ghostty-vt/known.lisp
              run="$TMPDIR/dec-vt102.lisp"
              sbcl --script bin/ttest run --backend ghostty-vt --subject ghostty-vt \
                --standard dec-vt102 --include-draft --out "$run" --known "$known"
              sbcl --script bin/ttest score "$run" --known "$known"
              mkdir -p "$out"
              cp "$run" "$run.card.txt" "$run.card.md" "$out/"
            '';
      });

      apps = forAllSystems (pkgs: {
        versions = {
          type = "app";
          program = pkgs.lib.getExe (
            pkgs.writeShellApplication {
              name = "ttest-versions";
              runtimeInputs = [
                pkgs.coreutils
                pkgs.jq
                pkgs.ripgrep
              ];
              text = ''
                if [ ! -f flake.lock ] || [ ! -d subjects ]; then
                  echo "run from the ttest repository root" >&2
                  exit 1
                fi
                rev=$(jq -r '.nodes.nixpkgs.locked.rev' flake.lock)
                attrs=()
                while IFS= read -r attr; do
                  attrs+=("$attr")
                done < <(rg --no-filename --only-matching --replace "\$1" \
                           ':nixpkgs-attr "([^"]+)"' subjects/ --glob '*.lisp' --glob '!versions.lisp' | sort -u)
                {
                  printf '(versions :nixpkgs "%s"\n          :attrs (' "$rev"
                  separator=""
                  for attr in "''${attrs[@]}"; do
                    version=$(nix eval --raw --inputs-from . "nixpkgs#$attr.version")
                    printf '%s("%s" . "%s")' "$separator" "$attr" "$version"
                    separator=$'\n                  '
                  done
                  printf '))\n'
                } > subjects/versions.lisp.tmp
                mv subjects/versions.lisp.tmp subjects/versions.lisp
                cat subjects/versions.lisp
              '';
            }
          );
        };
      });

      formatter = forAllSystems (pkgs: pkgs.nixfmt-rfc-style);
    };
}
