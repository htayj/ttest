{ lib, stdenvNoCC, fetchurl }:

let
  release = "261130-635f9f8f";
  tag = "medley-${release}_260319-9259716e";
  asset = name: hash: fetchurl {
    url = "https://github.com/Interlisp/medley/releases/download/${tag}/medley-${release}-${name}.tgz";
    inherit hash;
  };
in
stdenvNoCC.mkDerivation {
  pname = "medley";
  version = release;

  srcs = [
    (asset "loadups" "sha256-tCjaQpAeFW6USALNK6NwIU61MXCf0wRKT76u6MNlnAY=")
    (asset "runtime" "sha256-tHoTYjZ5J6TecPdeUXfvUQOES225SgAImu09+kwuJ5k=")
  ];
  sourceRoot = "medley";

  dontConfigure = true;
  dontBuild = true;
  dontFixup = true;

  installPhase = ''
    runHook preInstall
    mkdir -p "$out/share"
    cp -a . "$out/share/medley"
    runHook postInstall
  '';

  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck
    for file in loadups/full.sysout library/CHAT.LCOM library/UNIXCHAT.LCOM library/UNIXCOMM.LCOM \
                library/VTCHAT.LCOM library/DMCHAT.LCOM sources/MEDLEYDIR.LCOM; do
      test -s "$out/share/medley/$file"
    done
    runHook postInstallCheck
  '';

  meta = {
    description = "Medley Interlisp release sysouts and library, for the maiko emulator";
    homepage = "https://github.com/Interlisp/medley";
    license = lib.licenses.mit;
    platforms = lib.platforms.all;
  };
}
