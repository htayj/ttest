{
  lib,
  stdenv,
  fetchFromGitHub,
  alsa-lib,
  expat,
  flac,
  fontconfig,
  glm,
  libGL,
  libjpeg,
  libx11,
  libxcb,
  libxi,
  libxinerama,
  pkg-config,
  pugixml,
  python3,
  rapidjson,
  sdl3,
  sdl3-ttf,
  sqlite,
  utf8proc,
  which,
  zlib,
}:

let
  rev = "a5bb8e9e5a75124df7ac2e9b980b0090f52da0a8";
  drivers = [
    "src/mame/dec/vt100.cpp"
    "src/mame/dec/vt52.cpp"
    "src/mame/dec/vt240.cpp"
    "src/mame/dec/vt520.cpp"
    "src/mame/televideo/tv990.cpp"
    "src/mame/heathzenith/h19.cpp"
    "src/mame/heathzenith/z29.cpp"
  ];
in
stdenv.mkDerivation {
  pname = "mame-ttest";
  version = "0-unstable-2026-11-15";

  src = fetchFromGitHub {
    owner = "mamedev";
    repo = "mame";
    inherit rev;
    hash = "sha256-zCiShoguFg73smLSo8qjYQeiyF89iBkpiszCGkiqiFc=";
  };

  makeFlags = [
    "CC=${stdenv.cc.targetPrefix}cc"
    "CXX=${stdenv.cc.targetPrefix}c++"
    "SUBTARGET=ttest"
    "SOURCES=${lib.concatStringsSep "," drivers}"
    "NOWERROR=1"
    "TOOLS=0"
    "REGENIE=1"
    "OPTIMIZE=2"
    "IGNORE_GIT=1"
    "OSD=sdl3"
    "USE_LIBSDL=1"
    "USE_QTDEBUG=0"
    "NO_USE_MIDI=1"
    "NO_USE_PORTAUDIO=1"
    "NO_USE_PULSEAUDIO=1"
    "NO_USE_PIPEWIRE=1"
    "USE_SYSTEM_LIB_EXPAT=1"
    "USE_SYSTEM_LIB_FLAC=1"
    "USE_SYSTEM_LIB_GLM=1"
    "USE_SYSTEM_LIB_JPEG=1"
    "USE_SYSTEM_LIB_PUGIXML=1"
    "USE_SYSTEM_LIB_RAPIDJSON=1"
    "USE_SYSTEM_LIB_SQLITE3=1"
    "USE_SYSTEM_LIB_UTF8PROC=1"
    "USE_SYSTEM_LIB_ZLIB=1"
  ];

  buildInputs = [
    alsa-lib
    expat
    flac
    fontconfig
    glm
    libGL
    libjpeg
    libx11
    libxcb
    libxi
    libxinerama
    pugixml
    rapidjson
    sdl3
    sdl3-ttf
    sqlite
    utf8proc
    zlib
  ];

  nativeBuildInputs = [
    pkg-config
    python3
    which
  ];

  enableParallelBuilding = true;

  installPhase = ''
    runHook preInstall
    install -Dm755 ttest "$out/bin/mame-ttest"
    mkdir -p "$out/share/mame/ini"
    cat > "$out/share/mame/ini/mame.ini" <<'EOF'
    video                     soft
    window                    1
    maximize                  0
    skip_gameinfo             1
    sound                     none
    EOF
    install -Dm644 -t "$out/share/doc/mame-ttest" COPYING
    runHook postInstall
  '';

  passthru.drivers = drivers;

  meta = {
    description = "MAME at master ${builtins.substring 0 7 rev}, built with only the terminal drivers ttest uses";
    longDescription = ''
      A SOURCES subtarget of MAME holding the DEC VT52/VT100/VT240/VT420/VT520 drivers, the TeleVideo 990
      and the Heath H-19 / Zenith Z-29. ROMs are user-supplied (TTEST_MAME_ROMPATH) and never part of this
      package; see scripts/run-mame.sh.
    '';
    homepage = "https://www.mamedev.org/";
    license = with lib.licenses; [
      bsd3
      gpl2Plus
    ];
    platforms = lib.platforms.linux;
    mainProgram = "mame-ttest";
  };
}
