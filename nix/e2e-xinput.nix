{ stdenv, libX11, libpng, openssl, xdotool }:
stdenv.mkDerivation {
  pname = "ttest-e2e-xinput";
  version = "1";
  src = ../scripts/e2e-xinput.c;
  dontUnpack = true;
  buildInputs = [ libX11 libpng openssl xdotool ];
  buildPhase = ''
    $CC -std=c11 -O2 -Wall -Wextra -Werror "$src" -o ttest-e2e-xinput -lX11 -lpng -lcrypto -lxdo
  '';
  installPhase = ''
    install -Dm755 ttest-e2e-xinput "$out/bin/ttest-e2e-xinput"
  '';
}
