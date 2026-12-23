{
  description = "ttest - a terminal emulator conformance test suite in Common Lisp";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  inputs.common-term = { url = "github:htayj/common-term"; flake = false; };

  outputs = { self, nixpkgs, common-term }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" "aarch64-darwin" ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
      lispFor = pkgs: pkgs.sbcl.withPackages (ps: [
        ps.parachute
        ps.com_dot_inuoe_dot_jzon
        ps.cffi
        ps.cffi-libffi
        ps.pngload
        ps.ironclad
      ]);
      coreExecutable = pkgs: "${self.packages.${pkgs.stdenv.hostPlatform.system}.ttest-core}/bin/ttest-core";
      # Keep the expanded recordings on disk during page builds. A tmpfs
      # build directory would keep several GiB of evidence resident at
      # the same time as the scorecards and their comparison tables.
      pageSource = ''
        export HOME="$TMPDIR" XDG_CACHE_HOME="$TMPDIR/cache"
        mkdir -p "$out"
        cp -r "$src" "$out/.source"
        chmod -R u+w "$out/.source"
        cd "$out/.source"
        python3 -I scripts/evidence.py check --snapshot
        python3 -I scripts/evidence.py materialize
      '';
      # The site holds scorecards and comparisons together for size checks.
      # The report keeps the selected cards while printing their evidence.
      pageCommand = command:
        let heap = if command == "library" then "3456" else "4352";
        in ''sbcl --noinform --dynamic-space-size ${heap} --core "$TTEST_CORE" "$PWD/" ${command}'';
      lockFile = ./flake.lock;
      lock = builtins.fromJSON (builtins.readFile lockFile);
      commonTerm = pkgs: pkgs.callPackage ./nix/common-term.nix {
        source = common-term;
        locked = lock.nodes.${lock.nodes.${lock.root}.inputs.common-term}.locked;
        inherit lockFile;
      };
      commonTermFasl = pkgs: (commonTerm pkgs).override { launchArtefact = "fasl"; };
      commonTermEngine = pkgs: pkgs.callPackage ./nix/common-term-engine.nix {
        commonTerm = commonTerm pkgs;
      };
      commonTermEngineEnv = pkgs: pkgs.lib.optionalAttrs (pkgs.stdenv.hostPlatform.system == "x86_64-linux") {
        TTEST_COMMON_TERM_ENGINE = "${commonTermEngine pkgs}";
      };
      gatedSupervisor = pkgs: pkgs.runCommandCC "ttest-test-gated-supervisor" { } ''
        mkdir -p "$out/bin"
        $CC -std=c11 -O2 -Wall -Wextra -Werror ${./scripts/e2e-supervisor.c} \
          ${./tests/supervisor-stop-barrier.c} -Wl,--wrap=kill -o "$out/bin/ttest-test-gated-supervisor"
      '';
      e2eFonts = pkgs: pkgs.callPackage ./nix/e2e-fonts.nix { };
      e2eGlyphFonts = pkgs: pkgs.callPackage ./nix/e2e-fonts.nix { glyph = true; };
      hasGhosttyVt = pkgs: pkgs.lib.meta.availableOn pkgs.stdenv.hostPlatform pkgs.libghostty-vt;
      ghosttyVtLibrary = pkgs:
        "${pkgs.libghostty-vt}/lib/libghostty-vt${pkgs.stdenv.hostPlatform.extensions.sharedLibrary}";
      ghosttyVtEnv = pkgs: pkgs.lib.optionalAttrs (hasGhosttyVt pkgs) {
        TTEST_LIBGHOSTTY_VT = ghosttyVtLibrary pkgs;
      };
      bellEnv = pkgs: pkgs.lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux {
        TTEST_BELL_PLAN9PORT = "${pkgs.plan9port}";
        TTEST_BELL_XRES = "${pkgs.libxres}/lib/libXRes.so.1";
      };
      usim = pkgs:
        let
          usimPkgs = import nixpkgs {
            inherit (pkgs.stdenv.hostPlatform) system;
            config.allowUnfreePredicate = drv: nixpkgs.lib.getName drv == "usim";
          };
        in
        usimPkgs.callPackage ./nix/usim.nix { };
    in
    {
      ciImage = commit:
        let
          pkgs = nixpkgs.legacyPackages.x86_64-linux;
          fileset = pkgs.lib.fileset;
        in
        if builtins.match "[0-9a-f]{40}" commit == null then throw "Expected a full commit SHA"
        else import ./nix/ci-image.nix {
          inherit pkgs commit;
          core = self.packages.x86_64-linux.ttest-core;
          lisp = lispFor pkgs;
          fonts = e2eFonts pkgs;
          src = fileset.toSource {
            root = ./.;
            fileset = fileset.unions [
              ./bin/ttest ./flake.lock ./flake.nix ./scripts/build-core.lisp ./goldens ./src ./standards ./subjects ./third_party/unicode ./ttest.asd
              ./scripts/e2e-matrix.py ./scripts/e2e-dispatch.py ./scripts/e2e-display.sh ./scripts/e2e-bus.sh
              ./scripts/e2e-child.sh ./scripts/e2e-printer.sh ./scripts/e2e-supervisor.c
              ./scripts/e2e-xevent.c ./scripts/e2e-xgeometry.c ./scripts/e2e-xinput.c ./scripts/e2e-xrecord.c
              ./scripts/xkb ./scripts/capture-animation.sh
              ./scripts/ci/acquire.py ./scripts/ci/compare.py ./scripts/ci/entrypoint.sh
              ./scripts/ci/fixture.json ./scripts/ci/pair-records.lisp
            ];
          };
        };

      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell ({
          packages = [
            (lispFor pkgs)
            (pkgs.callPackage ./nix/e2e-glyph-raster.nix { })
            pkgs.rlwrap
          ] ++ pkgs.lib.optionals pkgs.stdenv.hostPlatform.isLinux [
            (pkgs.callPackage ./nix/e2e-supervisor.nix { })
            (pkgs.callPackage ./nix/e2e-netns.nix { })
            (gatedSupervisor pkgs)
            (pkgs.callPackage ./nix/e2e-xevent.nix { })
            (pkgs.callPackage ./nix/e2e-xgeometry.nix { })
            (pkgs.callPackage ./nix/e2e-xinput.nix { })
            (pkgs.callPackage ./nix/e2e-xrecord.nix { })
            (pkgs.callPackage ./nix/e2e-xres.nix { })
            (pkgs.callPackage ./nix/e2e-wayland-receiver.nix { })
            (pkgs.callPackage ./nix/e2e-wayland-seat.nix { })
            pkgs.xterm
            pkgs.kitty
            pkgs.ghostty
            pkgs.alacritty
            pkgs.wezterm
            pkgs.rio
            pkgs.contour
            pkgs.rxvt-unicode
            pkgs.st
            pkgs.foot
            pkgs.sway
            pkgs.wtype
            pkgs.wl-clipboard
            pkgs.grim
            pkgs.xclip
            pkgs.xprop
            pkgs.xev
            pkgs.xset
            pkgs.setxkbmap
            pkgs.xkbcomp
            pkgs.dbus
            pkgs.mesa-demos
            pkgs.fontconfig
            pkgs.dejavu_fonts
            pkgs.python3
            pkgs.ripgrep
            pkgs.tmux
            pkgs.xvfb-run
            pkgs.xauth
            pkgs.util-linux
            pkgs.imagemagick
            pkgs.ffmpeg-full
            pkgs.xdotool
            pkgs.xwininfo
            pkgs.poppler-utils
            pkgs.ocrmypdf
            pkgs.tesseract
            pkgs.plan9port
          ] ++ pkgs.lib.optionals (hasGhosttyVt pkgs) [
            pkgs.libghostty-vt
          ] ++ pkgs.lib.optionals (pkgs.stdenv.hostPlatform.system == "x86_64-linux") [
            (commonTerm pkgs)
            # Keep the reviewed clients in the shell closure without
            # replacing unrelated host utilities from inetutils.
            (pkgs.linkFarm "ttest-telnet-clients" [
              { name = "bin/plink"; path = "${pkgs.putty}/bin/plink"; }
              { name = "bin/telnet"; path = "${pkgs.inetutils}/bin/telnet"; }
            ])
          ];

          TTEST_TERMINFO_TPUT = "${pkgs.lib.getBin pkgs.ncurses}/bin/tput";
          TTEST_TERMINFO_NCURSES = "${pkgs.ncurses}/share/terminfo";
          TTEST_TERMINFO_KITTY = "${pkgs.kitty.terminfo}/share/terminfo";
          TTEST_TERMINFO_ALACRITTY = "${pkgs.alacritty.terminfo}/share/terminfo";
          TTEST_TERMINFO_GHOSTTY = "${pkgs.ghostty.terminfo}/share/terminfo";
          TTEST_TERMINFO_FOOT = "${pkgs.foot.terminfo}/share/terminfo";
          TTEST_TERMINFO_WEZTERM = "${pkgs.wezterm.terminfo}/share/terminfo";
          TTEST_TERMINFO_RIO = "${pkgs.rio.terminfo}/share/terminfo";
          TTEST_TERMINFO_CONTOUR = "${pkgs.contour.terminfo}/share/terminfo";
          TTEST_TERMINFO_URXVT = "${pkgs.rxvt-unicode-unwrapped.terminfo}/share/terminfo";
          TTEST_E2E_FONT_DIR = "${e2eFonts pkgs}/fonts";
          TTEST_E2E_GLYPH_FONTCONFIG = "${e2eGlyphFonts pkgs}/fonts-glyph.conf";
          TTEST_E2E_FONTCONFIG = "${e2eFonts pkgs}/fonts.conf";
          LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath [ pkgs.libffi ];
          shellHook = ''
            export CL_SOURCE_REGISTRY="$PWD/"
          '';
        } // ghosttyVtEnv pkgs // commonTermEngineEnv pkgs // bellEnv pkgs
          // pkgs.lib.optionalAttrs (pkgs.stdenv.hostPlatform.system == "x86_64-linux") {
            TTEST_E2E_VT100 = "${self.packages.x86_64-linux.terminal-simulator-flat}/bin/vt100";
          });
      } // nixpkgs.lib.optionalAttrs (pkgs.stdenv.hostPlatform.system == "x86_64-linux") {
        linux-vt-kernel = pkgs.mkShell {
          packages = with pkgs; [ bc bison flex gnumake gnutar gawk gzip jq perl pkg-config xz ];
          buildInputs = with pkgs; [ elfutils elfutils.dev ];
          hardeningDisable = [ "all" ];
          NIX_NO_SELF_RPATH = "1";
        };
      });

      packages = forAllSystems (pkgs: {
        ttest-core = pkgs.runCommand "ttest-core" {
          nativeBuildInputs = [ (lispFor pkgs) ];
          src = pkgs.lib.fileset.toSource {
            root = ./.;
            fileset = pkgs.lib.fileset.unions [
              ./src ./ttest.asd ./flake.lock ./flake.nix ./bin/ttest ./scripts/build-core.lisp ./third_party/unicode
            ];
          };
        } ''
          export HOME="$TMPDIR" XDG_CACHE_HOME="$TMPDIR/cache"
          cd "$src"
          mkdir -p "$out/bin"
          sbcl --dynamic-space-size 8192 --script scripts/build-core.lisp
        '';
        nine-front-image = pkgs.callPackage ./nix/9front.nix { };
        e2e-fonts = e2eFonts pkgs;
        e2e-glyph-fontconfig = e2eGlyphFonts pkgs;
        e2e-glyph-raster = pkgs.callPackage ./nix/e2e-glyph-raster.nix { };
        wcwidth-oracle = pkgs.callPackage ./nix/wcwidth-oracle.nix { };
      } // nixpkgs.lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux {
        foot-escape-test = import ./nix/foot-repeat { inherit pkgs; };
        terminal-simulator = pkgs.callPackage ./nix/terminal-simulator.nix { };
        terminal-simulator-flat = pkgs.callPackage ./nix/terminal-simulator.nix { flat = true; };
        mame-ttest = pkgs.callPackage ./nix/mame.nix { };
        usim = usim pkgs;
        medley = pkgs.callPackage ./nix/medley.nix { };
      } // nixpkgs.lib.optionalAttrs (pkgs.stdenv.hostPlatform.system == "x86_64-linux") ({
        common-term = commonTerm pkgs;
        common-term-fasl = commonTermFasl pkgs;
        common-term-engine = commonTermEngine pkgs;
        linux-vt-guest = pkgs.callPackage ./nix/linux-vt-guest.nix { };
      } // nixpkgs.lib.mapAttrs' (line: pin:
          let
            version = nixpkgs.lib.removePrefix "v" pin.tag;
            major = builtins.head (nixpkgs.lib.splitString "." version);
          in nixpkgs.lib.nameValuePair "linux-vt-source-${line}" (pkgs.fetchurl {
            url = "https://cdn.kernel.org/pub/linux/kernel/v${major}.x/linux-${version}.tar.xz";
            inherit (pin) sha256;
          })) (import ./nix/linux-vt-kernel-pins.nix)
      ));

      checks = forAllSystems (pkgs: {
        unit =
          pkgs.runCommand "ttest-unit"
            {
              TTEST_E2E_FONT_DIR = "${e2eFonts pkgs}/fonts";
              TTEST_E2E_GLYPH_FONTCONFIG = "${e2eGlyphFonts pkgs}/fonts-glyph.conf";
              nativeBuildInputs = [ (lispFor pkgs) pkgs.ripgrep pkgs.python3 pkgs.fontconfig pkgs.util-linux
                pkgs.gitMinimal pkgs.zstd pkgs.imagemagick (pkgs.callPackage ./nix/e2e-glyph-raster.nix { }) ]
                ++ pkgs.lib.optionals pkgs.stdenv.hostPlatform.isLinux [
                  pkgs.stdenv.cc
                  (pkgs.callPackage ./nix/e2e-supervisor.nix { })
                  (pkgs.callPackage ./nix/e2e-wayland-seat.nix { })
                  (gatedSupervisor pkgs)
                ];
              src = pkgs.lib.fileset.toSource {
                root = ./.;
                fileset = pkgs.lib.fileset.unions [
                  ./goldens/glyph-atlas
                  ./goldens/vt100-chart
                  ./bin/ttest
                  ./ttest.asd
                  ./flake.lock
                  ./.githooks
                  ./nix/cadr-cell.nix
                  ./nix/common-term.nix
                  ./nix/common-term-engine-child.lisp
                  ./nix/common-term-launch.sh
                  ./nix/common-term-link-dump.lisp
                  ./nix/e2e-netns.nix
                  ./nix/terminal-simulator-flat.shader
                  ./nix/terminal-simulator.nix
                  ./nix/vt100-text.h
                  ./src
                  ./tests
                  ./standards
                  ./subjects
                  ./third_party/unicode
                  ./scripts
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
              patchShebangs .githooks
              bash tests/script-harnesses.sh "$TMPDIR"
              touch "$out"
            '';
        catalog =
          pkgs.runCommand "ttest-catalog"
            {
              TTEST_CORE = coreExecutable pkgs;
              nativeBuildInputs = [ (lispFor pkgs) pkgs.ripgrep pkgs.python3 ];
              src = pkgs.lib.fileset.toSource {
                root = ./.;
                fileset = pkgs.lib.fileset.unions [
                  ./ttest.asd
                  ./flake.nix
                  ./flake.lock
                  ./bin
                  ./src
                  ./standards
                  ./subjects
                  ./third_party/unicode
                  ./scripts
                ];
              };
            }
            ''
              export HOME="$TMPDIR" XDG_CACHE_HOME="$TMPDIR/cache"
              cp -r "$src" source
              chmod -R u+w source
              cd source
              status=0
              bash bin/ttest validate > "$TMPDIR/validate.txt" || status=$?
              cat "$TMPDIR/validate.txt"
              [ "$status" -eq 0 ] || exit "$status"
              bash bin/ttest functions --check-deltas > "$TMPDIR/deltas.txt"
              cat "$TMPDIR/deltas.txt"
              mkdir -p "$out"
              cp "$TMPDIR/validate.txt" "$TMPDIR/deltas.txt" "$out/"
            '';
        report =
          let
            fileset = pkgs.lib.fileset;
            dataPagesAndMedia = fileset.fileFilter
              (file: builtins.any file.hasExt [ "lisp" "sexp" "md" "png" "svg" "gif" "mp4" "txt" "json" "ack" "zst" ]) ./.;
          in
          pkgs.runCommand "ttest-report"
            {
              TTEST_CORE = coreExecutable pkgs;
              nativeBuildInputs = [ (lispFor pkgs) pkgs.ripgrep pkgs.python3 ];
              src = fileset.toSource {
                root = ./.;
                fileset = fileset.unions [
                  ./ttest.asd
                  ./bin
                  ./src
                  ./standards
                  ./subjects
                  ./third_party/unicode
                  ./scripts
                  ./flake.nix
                  ./flake.lock
                  ./nix/common-term-engine-child.lisp
                  (fileset.maybeMissing ./goldens)
                  (fileset.maybeMissing ./README.md)
                  (fileset.maybeMissing ./results)
                  (fileset.intersection (fileset.maybeMissing ./library) dataPagesAndMedia)
                ];
              };
            }
            ''
              ${pageSource}
              python3 -I scripts/evidence.py check
              generated="$out"
              mkdir -p "$generated/library"
              if [ -d library ]; then
                cp -r library/. "$generated/library/"
                while IFS= read -r page; do rm "$page"; done < <(rg --files "$generated/library" -g '*.md')
              fi
              ${pageCommand "library"} --out "$generated/library" > "$TMPDIR/library.txt" || {
                echo "ttest library failed (a page links to a picture that is not in the repository?):" >&2
                cat "$TMPDIR/library.txt" >&2
                exit 1
              }
              ${pageCommand "report"} --out "$generated/README.md" > /dev/null
              bash bin/ttest validate > "$TMPDIR/validate.txt" || {
                cat "$TMPDIR/validate.txt" >&2
                exit 1
              }
              stale=()
              while IFS= read -r page; do
                cmp -s "$generated/$page" "$page" || stale+=("$page")
              done < <(cd "$generated" && rg --files README.md library results -g '*.md' 2>/dev/null | sort)
              while IFS= read -r page; do
                [ -e "$generated/$page" ] || stale+=("$page")
              done < <(rg --files library results -g '*.md' -g '!**/pairs/**' -g '!**/references/**' 2>/dev/null | sort)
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
              cd "$out"
              rm -r .source
            '';
        site =
          let
            fileset = pkgs.lib.fileset;
            pagesMedia = fileset.fileFilter
              (file: builtins.any file.hasExt [ "lisp" "sexp" "md" "png" "svg" "gif" "mp4" "txt" "json" "ack" "zst" ]) ./.;
          in
          pkgs.runCommand "ttest-site"
            {
              TTEST_CORE = coreExecutable pkgs;
              nativeBuildInputs = [ (lispFor pkgs) pkgs.ripgrep pkgs.python3 ];
              src = fileset.toSource {
                root = ./.;
                fileset = fileset.unions [
                  ./ttest.asd
                  ./bin
                  ./src
                  ./standards
                  ./subjects
                  ./third_party/unicode
                  ./scripts
                  ./flake.nix
                  ./flake.lock
                  ./nix/common-term-engine-child.lisp
                  (fileset.maybeMissing ./goldens)
                  ./scripts/check-site.sh
                  (fileset.maybeMissing ./results)
                  (fileset.intersection (fileset.maybeMissing ./library) pagesMedia)
                ];
              };
              TTEST_SITE_COMMIT = self.shortRev or self.dirtyShortRev or "unknown";
            }
            ''
              ${pageSource}
              ${pageCommand "site"} --out "$out/.site"
              ${pageCommand "site"} --out "$out/.again" > /dev/null
              diff -r "$out/.site" "$out/.again" || {
                echo "ttest site is not deterministic: two builds differ" >&2
                exit 1
              }
              bash scripts/check-site.sh "$out/.site"
              python3 -I scripts/evidence-inventory.py --root . --site "$out/.site" \
                --baseline scripts/evidence-baseline.json --check --out "$TMPDIR/inventory.json"
              cd "$out"
              rm -r .source .again
              shopt -s dotglob
              mv .site/* .
              rmdir .site
            '';
      } // nixpkgs.lib.optionalAttrs (hasGhosttyVt pkgs) {
        ghostty-vt =
          pkgs.runCommand "ttest-ghostty-vt"
            ({
              TTEST_CORE = coreExecutable pkgs;
              nativeBuildInputs = [ (lispFor pkgs) pkgs.ripgrep pkgs.python3 ];
              src = pkgs.lib.fileset.toSource {
                root = ./.;
                fileset = pkgs.lib.fileset.unions [
                  ./ttest.asd
                  ./flake.nix
                  ./flake.lock
                  ./bin
                  ./src
                  ./tests
                  ./standards
                  ./subjects
                  ./third_party/unicode
                  ./scripts
                  ./results/acquisitions.lisp
                  (pkgs.lib.fileset.maybeMissing ./results/.gitignore)
                  ./results/ghostty-vt/known-dec-vt102.lisp
                  ./results/ghostty-vt/known-ecma-48.lisp
                  (pkgs.lib.fileset.maybeMissing ./results/kitty/pairs/2026-11-27T193718Z-e0bf)
                  (pkgs.lib.fileset.maybeMissing ./results/kitty/pairs/2026-11-27T193718Z-e0bf.tar.zst)
                  (pkgs.lib.fileset.maybeMissing ./results/media)
                  (pkgs.lib.fileset.maybeMissing ./results/bundles)
                ];
              };
            } // ghosttyVtEnv pkgs // {
              TTEST_CATALOG_REV = self.rev or self.dirtyRev or "uncommitted";
              TTEST_LIBGHOSTTY_VT_INCLUDE = "${pkgs.libghostty-vt.dev}/include";
              LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath [ pkgs.libffi ];
            })
            ''
              export HOME="$TMPDIR" XDG_CACHE_HOME="$TMPDIR/cache"
              cp -r "$src" source
              chmod -R u+w source
              cd source
              mv results "$TMPDIR/input-results"
              bash scripts/prepare-evidence-fileset.sh "$TMPDIR/input-results" kitty/pairs/2026-11-27T193718Z-e0bf/run.lisp
              python3 -I scripts/evidence.py check --snapshot
              python3 -I scripts/evidence.py materialize
              sbcl --noinform --non-interactive \
                --eval '(require :asdf)' \
                --eval '(asdf:load-asd (truename "ttest.asd"))' \
                --eval '(asdf:test-system "ttest/ghostty-vt")'
              claims=$(sbcl --noinform --non-interactive \
                --eval '(let ((*read-eval* nil)) (with-open-file (stream "subjects/ghostty-vt.lisp") (format t "~{~(~A~)~^ ~}" (getf (rest (read stream)) :declared-claims))))')
              mkdir -p "$out"
              for standard in $claims; do
                known="results/ghostty-vt/known-$standard.lisp"
                run="$TMPDIR/$standard.lisp"
                sbcl --script bin/ttest run --backend ghostty-vt --subject ghostty-vt \
                  --standard "$standard" --include-draft --out "$run" --known "$known"
                bash bin/ttest score "$run" --known "$known"
                cp "$run" "$run.card.txt" "$run.card.md" "$out/"
              done
            '';
      } // nixpkgs.lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux {
        e2e-smoke = (pkgs.callPackage ./nix/e2e-smoke.nix {
          lisp = lispFor pkgs;
          fonts = e2eFonts pkgs;
          src = pkgs.lib.fileset.toSource {
            root = ./.;
            fileset = pkgs.lib.fileset.unions [
              ./ttest.asd ./flake.lock ./bin ./src ./tests ./scripts
              ./standards ./subjects ./third_party/unicode
            ];
          };
        }).overrideAttrs (old: {
          nativeBuildInputs = old.nativeBuildInputs ++ [ (pkgs.callPackage ./nix/e2e-supervisor.nix { }) ];
        });
      } // nixpkgs.lib.optionalAttrs (pkgs.stdenv.hostPlatform.system == "x86_64-linux") {
        common-term = pkgs.runCommand "ttest-common-term" {
          nativeBuildInputs = [
            pkgs.jq pkgs.ripgrep pkgs.python3 pkgs.strace pkgs.xvfb-run pkgs.xdotool
            pkgs.xset pkgs.setxkbmap pkgs.imagemagick pkgs.dbus pkgs.xauth pkgs.util-linux
            (pkgs.callPackage ./nix/e2e-supervisor.nix { })
          ];
        } ''
          bash ${./tests/common-term-package.sh} ${commonTerm pkgs} ${lockFile} ${./scripts/check-common-term-pin.sh} core
          bash ${./tests/common-term-package.sh} ${commonTermFasl pkgs} ${lockFile} ${./scripts/check-common-term-pin.sh} fasl
          cp ${./scripts/e2e-dispatch.py} e2e-dispatch.py
          python3 -I e2e-dispatch.py --init
          cp ${./scripts/e2e-display.sh} e2e-display.sh
          cp ${./scripts/e2e-bus.sh} e2e-bus.sh
          export XDG_CACHE_HOME="$TMPDIR/slot-cache"
          live=${./tests/common-term-launch-live.py}
          for package in ${commonTerm pkgs} ${commonTermFasl pkgs}; do
            role=$(jq -er .runtime.launchArtefact "$package/share/common-term/provenance.json")
            mkdir "$TMPDIR/$role"
            python3 -I e2e-dispatch.py --runners 1 -- bash e2e-display.sh "$TMPDIR/display-$role" 310 319 ${e2eFonts pkgs}/fonts.conf -- \
              python3 -I "$live" "$package/bin/common-term" "$TMPDIR/$role" 20 --trace-first > "$role.jsonl"
          done
          python3 -I "$live" --compare 20 core.jsonl fasl.jsonl
          touch "$out"
        '';
        common-term-engine = pkgs.runCommand "ttest-common-term-engine"
          {
            nativeBuildInputs = [ (lispFor pkgs) pkgs.ripgrep ];
            src = pkgs.lib.fileset.toSource {
              root = ./.;
              fileset = pkgs.lib.fileset.unions [
                ./ttest.asd
                ./flake.lock
                ./nix/common-term-engine-child.lisp
                ./src
                ./tests
                ./standards
                ./subjects
                ./third_party/unicode
                ./scripts
              ];
            };
            TTEST_LIVE_COMMON_TERM_ENGINE = "${commonTermEngine pkgs}";
          }
          ''
            export HOME="$TMPDIR" XDG_CACHE_HOME="$TMPDIR/cache"
            cp -r "$src" source
            chmod -R u+w source
            cd source
            sbcl --noinform --non-interactive \
              --eval '(require :asdf)' \
              --eval '(asdf:load-asd (truename "ttest.asd"))' \
              --eval '(asdf:test-system "ttest/common-term-engine/tests")'
            touch "$out"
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
                  version=$(nix eval --raw --no-write-lock-file .#packages.x86_64-linux.common-term.version)
                  medley=$(nix eval --raw --no-write-lock-file .#packages.x86_64-linux.medley.version)
                  printf ')\n          :flake (("common-term" . "%s")\n                  ("medley" . "%s")))\n' "$version" "$medley"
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
