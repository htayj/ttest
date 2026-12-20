{ stdenv, pkg-config, wayland, wayland-scanner, wlr-protocols, wtype, libxkbcommon, xkeyboard_config }:
stdenv.mkDerivation {
  pname = "ttest-e2e-wayland-seat";
  version = "1";
  src = ../scripts/e2e-wayland-seat.c;
  dontUnpack = true;
  nativeBuildInputs = [ pkg-config wayland-scanner ];
  buildInputs = [ wayland libxkbcommon ];
  buildPhase = ''
    wayland-scanner client-header ${wlr-protocols}/share/wlr-protocols/unstable/wlr-virtual-pointer-unstable-v1.xml wlr-virtual-pointer-unstable-v1-client-protocol.h
    wayland-scanner private-code ${wlr-protocols}/share/wlr-protocols/unstable/wlr-virtual-pointer-unstable-v1.xml wlr-virtual-pointer-unstable-v1-protocol.c
    keyboard=${wtype.src}/protocol/virtual-keyboard-unstable-v1.xml
    wayland-scanner client-header "$keyboard" virtual-keyboard-client-protocol.h
    wayland-scanner private-code "$keyboard" virtual-keyboard-protocol.c
    $CC -std=c11 -O2 -Wall -Wextra -Werror -I. \
      -DXKB_ROOT='"${xkeyboard_config}/share/X11/xkb"' -DFIXTURE_ROOT='"${../scripts/xkb}"' \
      $src wlr-virtual-pointer-unstable-v1-protocol.c virtual-keyboard-protocol.c \
      $(pkg-config --cflags --libs wayland-client xkbcommon) -o ttest-e2e-wayland-seat
  '';
  installPhase = ''
    install -Dm755 ttest-e2e-wayland-seat $out/bin/ttest-e2e-wayland-seat
  '';
}
