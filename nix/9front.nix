{ lib, requireFile }:

requireFile {
  name = "9front-11952.amd64.qcow2.gz";
  sha256 = "3c1b57c4b609525e76cb0abac48bc657f71187fd3506674dba4e49b42141729c";
  message = ''
    The 9front 11952 QEMU image is distributed by BitTorrent only:
      http://9front.org/iso/9front-11952.amd64.qcow2.gz.torrent
    Download it, then add it to the Nix store:
      nix-store --add-fixed sha256 9front-11952.amd64.qcow2.gz
  '';
  meta = {
    description = "9front 11952 (2026-08-02) prebuilt amd64 QEMU disk image";
    homepage = "https://9front.org/releases/2026/08/02/0/";
    license = lib.licenses.mit;
  };
}
