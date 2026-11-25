{ stdenv, libX11, libXtst, libXi, libpng, openssl, xdotool, xkeyboard_config }:
stdenv.mkDerivation {
  pname = "ttest-e2e-xinput";
  version = "1";
  src = ../scripts/e2e-xinput.c;
  dontUnpack = true;
  buildInputs = [ libX11 libXtst libXi libpng openssl xdotool ];
  buildPhase = ''
    $CC '-DTTEST_XKB_ROOT="${xkeyboard_config}/share/X11/xkb"' -std=c11 -O2 -Wall -Wextra -Werror "$src" -o ttest-e2e-xinput -lX11 -lXtst -lpng -lcrypto -lxdo
  '';
  installPhase = ''
    install -Dm755 ttest-e2e-xinput "$out/bin/ttest-e2e-xinput"
  '';
}
