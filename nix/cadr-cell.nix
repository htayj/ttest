{ stdenv }:
stdenv.mkDerivation {
  pname = "ttest-cadr-cell";
  version = "1";
  src = ../scripts/cadr-cell.c;
  dontUnpack = true;
  buildPhase = ''
    $CC -std=c11 -O2 -Wall -Wextra -Werror "$src" -o cadr-cell
  '';
  installPhase = ''
    install -Dm755 cadr-cell "$out/bin/cadr-cell"
  '';
}
