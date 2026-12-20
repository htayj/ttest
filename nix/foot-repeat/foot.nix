# Test-only Foot 1.28.0 build with a disabled-by-default counter-only seam
# for ttest's private headless Sway synthetic Escape repeat fixture.
# Never substitutes for stock pkgs.foot (distinct pname and binary name).
{
  foot,
  allowPgo ? false,
}:
let
  expectedVersion = "1.28.0";
  expectedSrcHash = "sha256-CZlbQut5jM8/dWuLlJPDaLBykV7K5l/caB3DLQ94mG8=";
  base = foot.override { inherit allowPgo; };
in
assert (foot.pname or null) == "foot";
assert (foot.version or null) == expectedVersion;
assert (foot.src.outputHash or null) == expectedSrcHash;
base.overrideAttrs (old: {
  pname = "foot-test-escape-repeat";
  version = expectedVersion;
  src = foot.src;

  patches = (old.patches or [ ]) ++ [
    ./foot-escape-repeat.patch
  ];

  postPatch = (old.postPatch or "") + ''
    cp ${./ttest-escape-repeat.h} ttest-escape-repeat.h
  '';

  postInstall =
    (old.postInstall or "")
    + ''
      mv "$out/bin/foot" "$out/bin/foot-test-escape-repeat"
      rm -f "$out/bin/footclient"
      rm -rf "$out/lib/systemd" "$out/share/applications"
    '';

  passthru = {
    upstreamSrc = foot.src;
    testOnly = true;
  };

  meta = (old.meta or { }) // {
    description = "Test-only Foot 1.28.0 build with disabled-by-default Escape repeat counter seam";
    mainProgram = "foot-test-escape-repeat";
  };
})
