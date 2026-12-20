{
  lib,
  stdenv,
  fetchFromGitHub,
  SDL2,
  SDL2_image,
  libGL,
  flat ? false,
}:

stdenv.mkDerivation {
  pname = if flat then "terminal-simulator-flat" else "terminal-simulator";
  version = "0-unstable-2024-03-03";

  src = fetchFromGitHub {
    owner = "larsbrinkhoff";
    repo = "terminal-simulator";
    rev = "0fe6abf2656ea052ef68a9e17e46891f31a526f7";
    hash = "sha256-Vyq26xiGSX2+6ZGgBl1zaamM8gAphmx6P0r3WYi0Vu0=";
  };

  buildInputs = [
    SDL2
    SDL2_image
    libGL
  ];

  nativeBuildInputs = [ SDL2 ];

  postPatch = ''
    substituteInPlace common/pty.c --replace-fail \
      '(new.c_iflag & IXON) != 0 &&' \
      '(getenv ("VT100_XONXOFF") != NULL || (new.c_iflag & IXON) != 0) &&' \
      --replace-fail \
      'LOG (PTY, "End of file or error from pty.");' \
      'LOG (PTY, "End of file or error from pty."); _exit (0);'
  '' + lib.optionalString flat ''
    cp ${./vt100-text.h} vt100/ttest-text.h
    substituteInPlace vt100/video.c \
      --replace-fail '#include "vt100.h"' '#include "vt100.h"
    #include "ttest-text.h"' \
      --replace-fail 'register_port (0xA2, video_a2_in, video_a2_out);' \
        'text_init (); register_port (0xA2, video_a2_in, video_a2_out);' \
      --replace-fail 'for (i = 0; i < 27; i++)' \
        'text_begin (columns, hertz, offset_counter); for (i = 0; i < 27; i++)' \
      --replace-fail 'draw_line (offset_counter, line_attr & 0xE0, n - skip, line_buffer);' \
        '{ text_line (n - skip, line_attr, line_buffer); draw_line (offset_counter, line_attr & 0xE0, n - skip, line_buffer); }' \
      --replace-fail 'sdl_refresh (&draw_data);' 'text_end (); sdl_refresh (&draw_data);'
  '';

  buildPhase = ''
    runHook preBuild
    make -C vt100 vt100 CFLAGS="-O2 -DSHADERDIR=\\\"$out/share/terminal-simulator/\\\""
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    install -Dm755 vt100/vt100 "$out/bin/vt100"
    install -Dm644 -t "$out/share/terminal-simulator" common/vertex.shader common/crt.shader vt100/icon.jpg${lib.optionalString flat ''

      install -Dm644 ${./terminal-simulator-flat.shader} "$out/share/terminal-simulator/crt.shader"''}
    install -Dm644 -t "$out/share/doc/terminal-simulator" README.md LICENSE
    runHook postInstall
  '';

  meta = {
    description =
      "DEC VT100 simulator running the genuine firmware (23-061E2/032E2/033E2/034E2) on an 8080 emulator; no AVO"
      + lib.optionalString flat "; flat nearest-neighbour presentation instead of the CRT shader";
    longDescription = ''
      Dev-time oracle for ttest's dec-vt100 exemplars only. The firmware ROM is embedded in the
      upstream source; this package is never redistributed and is not part of the flake checks.
    '';
    homepage = "https://github.com/larsbrinkhoff/terminal-simulator";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.linux;
    mainProgram = "vt100";
  };
}
