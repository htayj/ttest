{ stdenv, pkg-config, wayland, wayland-scanner, wayland-protocols, libxkbcommon }:
stdenv.mkDerivation {
  pname = "ttest-e2e-wayland-receiver";
  version = "1";
  src = ../scripts/e2e-wayland-receiver.c;
  dontUnpack = true;
  nativeBuildInputs = [ pkg-config wayland-scanner ];
  buildInputs = [ wayland libxkbcommon ];
  buildPhase = ''
    wayland-scanner client-header ${wayland-protocols}/share/wayland-protocols/stable/xdg-shell/xdg-shell.xml xdg-shell-client-protocol.h
    wayland-scanner private-code ${wayland-protocols}/share/wayland-protocols/stable/xdg-shell/xdg-shell.xml xdg-shell-protocol.c
    $CC -std=c11 -Wall -Wextra -Werror -I. $src xdg-shell-protocol.c $(pkg-config --cflags --libs wayland-client xkbcommon) -o ttest-e2e-wayland-receiver
  '';
  installPhase = ''
    install -Dm755 ttest-e2e-wayland-receiver $out/bin/ttest-e2e-wayland-receiver
  '';
}
