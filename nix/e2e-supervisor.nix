{ stdenv }:
stdenv.mkDerivation {
  pname = "ttest-e2e-supervisor";
  version = "1";
  src = ../scripts/e2e-supervisor.c;
  dontUnpack = true;
  buildPhase = ''
    $CC -std=c11 -O2 -Wall -Wextra -Werror "$src" -o ttest-e2e-supervisor
  '';
  installPhase = ''
    install -Dm755 ttest-e2e-supervisor "$out/bin/ttest-e2e-supervisor"
  '';
}
