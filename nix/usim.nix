{ lib, stdenv, fetchurl, libx11 }:

let
  revision = "330d8248ec2e12af071e287920e681600f75df9ffd854aada5f8a64c9adad64d";
  chaosRevision = "db2953fde68d726a605d1d1699bab6c926ef252bd4991f692bae6ee5a634764e";
  chaosSrc = fetchurl {
    name = "chaos-${chaosRevision}.tar.gz";
    url = "https://tumbleweed.nu/r/chaos/tarball/chaos.tar.gz?uuid=${chaosRevision}";
    hash = "sha256-3K2ihnMlTDP7cRNLwQNj5l/i5mVUwYQRpTwtXwogJXs=";
  };
in
stdenv.mkDerivation (finalAttrs: {
  pname = "usim";
  version = "0.9-ams-unstable-2025-12-01";

  src = fetchurl {
    name = "usim-${revision}.tar.gz";
    url = "https://tumbleweed.nu/r/usim/tarball/usim.tar.gz?uuid=${revision}";
    hash = "sha256-KM4kbfagRBJoJcNGAYBntcBL+mP3byqZ5KW6gUAaXVA=";
  };

  postUnpack = ''
    tar -xzf ${chaosSrc}
    sourceRoot=usim
  '';

  buildInputs = [ libx11 ];
  makeFlags = [
    "-f" "Makefile.usim"
    "USIM_BACKEND=x11"
    "USIM_BUILD_TYPE=release"
    "CHAOSDIR=../chaos"
  ];
  enableParallelBuilding = true;

  installPhase = ''
    runHook preInstall
    install -Dm755 usim "$out/bin/usim"
    install -Dm644 COPYING.md "$out/share/licenses/${finalAttrs.pname}/COPYING.md"
    sed -n '1,/^ \*\/$/p' ini.c > "$out/share/licenses/${finalAttrs.pname}/inih.txt"
    runHook postInstall
  '';

  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck
    notices="$out/share/licenses/${finalAttrs.pname}"
    cmp COPYING.md "$notices/COPYING.md"
    sed -n '1,/^ \*\/$/p' ini.h | cmp - "$notices/inih.txt"
    runHook postInstallCheck
  '';

  meta = {
    description = "MIT CADR Lisp Machine simulator, without guest media";
    homepage = "https://tumbleweed.nu/r/usim/";
    longDescription = ''
      usim and its INI parser carry BSD notices. No redistribution grant was
      identified for the linked Chaos support sources; build for local use only.
    '';
    license = with lib.licenses; [ bsd2 bsd3 unfree ];
    mainProgram = "usim";
    platforms = lib.platforms.linux;
  };
})
