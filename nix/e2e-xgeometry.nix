{ stdenv, libX11 }:
stdenv.mkDerivation {
  pname = "ttest-e2e-xgeometry";
  version = "1";
  src = ../scripts/e2e-xgeometry.c;
  dontUnpack = true;
  buildInputs = [ libX11 ];
  buildPhase = ''
    $CC -std=c11 -O2 -Wall -Wextra -Werror "$src" -o ttest-e2e-xgeometry -lX11
  '';
  installPhase = ''
    install -Dm755 ttest-e2e-xgeometry "$out/bin/ttest-e2e-xgeometry"
  '';
}
