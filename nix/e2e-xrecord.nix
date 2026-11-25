{ stdenv, libX11, libXtst, libXi, xorgproto }:
stdenv.mkDerivation {
  pname = "ttest-e2e-xrecord";
  version = "1";
  src = ../scripts/e2e-xrecord.c;
  dontUnpack = true;
  buildInputs = [ libX11 libXtst libXi xorgproto ];
  buildPhase = ''
    $CC -std=c11 -O2 -Wall -Wextra -Werror "$src" -o ttest-e2e-xrecord -lX11 -lXtst
  '';
  installPhase = ''
    install -Dm755 ttest-e2e-xrecord "$out/bin/ttest-e2e-xrecord"
  '';
}
