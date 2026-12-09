{ stdenv, python3 }:
stdenv.mkDerivation {
  pname = "ttest-e2e-netns";
  version = "1";
  src = ../scripts/e2e-netns.c;
  dispatch = ../scripts/e2e-dispatch.py;
  dontUnpack = true;
  buildPhase = ''
    $CC -std=c11 -O2 -Wall -Wextra -Werror \
      -DTTEST_DISPATCH_PYTHON="\"${python3}/bin/python3\"" -DTTEST_DISPATCH_SCRIPT="\"$dispatch\"" \
      "$src" -o ttest-e2e-netns
  '';
  doCheck = true;
  checkPhase = ''
    ${python3}/bin/python3 -IB ${./netns-binary-check.py} ./ttest-e2e-netns
  '';
  installPhase = ''
    install -Dm755 ttest-e2e-netns "$out/bin/ttest-e2e-netns"
  '';
}
