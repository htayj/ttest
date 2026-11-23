{ stdenv, libxcb }:
stdenv.mkDerivation {
  pname = "ttest-e2e-xres";
  version = "1";
  src = ../scripts/e2e-xres.c;
  dontUnpack = true;
  buildInputs = [ libxcb ];
  buildPhase = ''
    $CC -std=c11 -O2 -Wall -Wextra -Werror "$src" -o ttest-e2e-xres -lxcb -lxcb-res
  '';
  installPhase = ''
    install -Dm755 ttest-e2e-xres "$out/bin/ttest-e2e-xres"
  '';
}
