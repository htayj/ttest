{ stdenv, libX11 }:
stdenv.mkDerivation {
  pname = "ttest-e2e-xevent";
  version = "1";
  src = ../scripts/e2e-xevent.c;
  dontUnpack = true;
  buildInputs = [ libX11 ];
  buildPhase = ''
    $CC -std=c11 -O2 -Wall -Wextra -Werror "$src" -o ttest-e2e-xevent -lX11
  '';
  installPhase = ''
    install -Dm755 ttest-e2e-xevent "$out/bin/ttest-e2e-xevent"
  '';
}
