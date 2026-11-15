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
            pkgs.imagemagick
            pkgs.ffmpeg-full
            pkgs.xdotool
            pkgs.xwininfo
            pkgs.poppler-utils
            pkgs.ocrmypdf
            pkgs.tesseract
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
      } // nixpkgs.lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux {
        terminal-simulator = pkgs.callPackage ./nix/terminal-simulator.nix { };
        mame-ttest = pkgs.callPackage ./nix/mame.nix { };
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
              sbcl --script bin/ttest functions --check-deltas > "$TMPDIR/deltas.txt"
              cat "$TMPDIR/deltas.txt"
              mkdir -p "$out"
              cp "$TMPDIR/validate.txt" "$TMPDIR/deltas.txt" "$out/"
            '';
        report =
          let
            fileset = pkgs.lib.fileset;
            dataPagesAndMedia = fileset.fileFilter
              (file: builtins.any file.hasExt [ "lisp" "md" "png" "svg" "mp4" "txt" ]) ./.;
          in
          pkgs.runCommand "ttest-report"
            {
              nativeBuildInputs = [ (lispFor pkgs) ];
              src = fileset.toSource {
                root = ./.;
                fileset = fileset.unions [
                  ./ttest.asd
                  ./bin
                  ./src
                  ./standards
                  ./subjects
                  (fileset.maybeMissing ./README.md)
                  (fileset.intersection (fileset.maybeMissing ./results) dataPagesAndMedia)
                  (fileset.intersection (fileset.maybeMissing ./library) dataPagesAndMedia)
                ];
              };
            }
            ''
              export HOME="$TMPDIR" XDG_CACHE_HOME="$TMPDIR/cache"
              cp -r "$src" source
              chmod -R u+w source
              cd source
              generated="$TMPDIR/generated"
              mkdir -p "$generated/library"
              if [ -d library ]; then
                cp -r library/. "$generated/library/"
                find "$generated/library" -name '*.md' -delete
              fi
              sbcl --script bin/ttest library --out "$generated/library" > "$TMPDIR/library.txt" || {
                echo "ttest library failed (a page links to a picture that is not in the repository?):" >&2
                cat "$TMPDIR/library.txt" >&2
                exit 1
              }
              sbcl --script bin/ttest report --out "$generated/README.md" > /dev/null
              stale=()
              while IFS= read -r page; do
                cmp -s "$generated/$page" "$page" || stale+=("$page")
              done < <(cd "$generated" && find README.md library results -name '*.md' 2>/dev/null | sort)
              while IFS= read -r page; do
                [ -e "$generated/$page" ] || stale+=("$page")
              done < <(find library results -name '*.md' 2>/dev/null | sort)
              if [ "''${#stale[@]}" -gt 0 ]; then
                echo "Generated pages are out of date; run bin/ttest library && bin/ttest report and commit:" >&2
                for page in "''${stale[@]}"; do
                  if [ ! -e "$page" ]; then
                    echo "  $page (missing from the repository)" >&2
                  elif [ ! -e "$generated/$page" ]; then
                    echo "  $page (no longer generated)" >&2
                  else
                    echo "  $page" >&2
                    diff -u "$page" "$generated/$page" | head -n 40 >&2 || true
                  fi
                done
                exit 1
              fi
              mkdir -p "$out"
              cp -r "$generated/." "$out/"
            '';
        site =
          let
            fileset = pkgs.lib.fileset;
            pagesMedia = fileset.fileFilter
              (file: builtins.any file.hasExt [ "lisp" "png" "svg" "mp4" "txt" ]) ./.;
          in
          pkgs.runCommand "ttest-site"
            {
              nativeBuildInputs = [ (lispFor pkgs) pkgs.ripgrep ];
              src = fileset.toSource {
                root = ./.;
                fileset = fileset.unions [
                  ./ttest.asd
                  ./bin
                  ./src
                  ./standards
                  ./subjects
                  ./scripts/check-site.sh
                  (fileset.intersection (fileset.maybeMissing ./results) pagesMedia)
                  (fileset.intersection (fileset.maybeMissing ./library) pagesMedia)
                ];
              };
              TTEST_SITE_COMMIT = self.shortRev or self.dirtyShortRev or "unknown";
            }
            ''
              export HOME="$TMPDIR" XDG_CACHE_HOME="$TMPDIR/cache"
              cp -r "$src" source
              chmod -R u+w source
              cd source
              sbcl --script bin/ttest site --out "$TMPDIR/site"
              sbcl --script bin/ttest site --out "$TMPDIR/again" > /dev/null
              diff -r "$TMPDIR/site" "$TMPDIR/again" || {
                echo "ttest site is not deterministic: two builds differ" >&2
                exit 1
              }
              bash scripts/check-site.sh "$TMPDIR/site"
              mkdir -p "$out"
              cp -r "$TMPDIR/site/." "$out/"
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
                  ./results/ghostty-vt/known-ecma-48.lisp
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
              claims=$(sbcl --noinform --non-interactive \
                --eval '(let ((*read-eval* nil)) (with-open-file (stream "subjects/ghostty-vt.lisp") (format t "~{~(~A~)~^ ~}" (getf (rest (read stream)) :declared-claims))))')
              mkdir -p "$out"
              for standard in $claims; do
                known="results/ghostty-vt/known-$standard.lisp"
                if [ "$standard" = dec-vt102 ]; then
                  known=results/ghostty-vt/known.lisp
                fi
                run="$TMPDIR/$standard.lisp"
                sbcl --script bin/ttest run --backend ghostty-vt --subject ghostty-vt \
                  --standard "$standard" --include-draft --out "$run" --known "$known"
                sbcl --script bin/ttest score "$run" --known "$known"
                cp "$run" "$run.card.txt" "$run.card.md" "$out/"
              done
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
