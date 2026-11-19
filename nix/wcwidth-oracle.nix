{ lib, stdenvNoCC, fetchurl, python3 }:
stdenvNoCC.mkDerivation {
  pname = "ttest-wcwidth-oracle";
  version = "cd984fb579b2dc07a1c0a72d1aabd74291263c90";
  src = fetchurl {
    name = "wcwidth-cd984fb579b2dc07a1c0a72d1aabd74291263c90.tar.gz";
    url = "https://codeload.github.com/jquast/wcwidth/tar.gz/cd984fb579b2dc07a1c0a72d1aabd74291263c90";
    sha256 = "b8b1fbaee215b532aef8426d54a9037e576aaf66becbed3a8596c011d70d7f69";
  };
  nativeBuildInputs = [ python3 ];
  dontBuild = true;
  doCheck = true;
  checkPhase = ''
    python3 -I -c 'import sys; sys.path.insert(0, "."); import wcwidth; assert wcwidth.wcswidth("A") == 1; assert wcwidth.wcswidth("\U0001f1e6\U0001f1e7") == 2'
  '';
  installPhase = ''
    mkdir -p "$out/lib" "$out/share/licenses/wcwidth"
    cp -r wcwidth "$out/lib/"
    cp LICENSE "$out/share/licenses/wcwidth/"
  '';
  meta = {
    description = "Pinned independent Unicode width differential oracle";
    license = lib.licenses.mit;
    platforms = lib.platforms.all;
  };
}
