{ stdenv, pkg-config, freetype }:
stdenv.mkDerivation {
  pname = "ttest-e2e-glyph-raster";
  version = "1";
  src = ../scripts/e2e-glyph-raster.c;
  dontUnpack = true;
  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ freetype ];
  buildPhase = ''
    $CC -std=c11 -O2 -Wall -Wextra -Werror $(pkg-config --cflags freetype2) "$src" -o ttest-e2e-glyph-raster $(pkg-config --libs freetype2)
  '';
  installPhase = ''
    install -Dm755 ttest-e2e-glyph-raster "$out/bin/ttest-e2e-glyph-raster"
  '';
}
