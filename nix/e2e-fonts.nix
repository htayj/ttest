{ runCommand, dejavu_fonts, fontconfig, glyph ? false }:
let
  base = runCommand "ttest-e2e-fonts" { } ''
  mkdir -p "$out/fonts"
  for face in DejaVuSansMono.ttf DejaVuSansMono-Bold.ttf DejaVuSansMono-Oblique.ttf DejaVuSansMono-BoldOblique.ttf; do
    cp "${dejavu_fonts}/share/fonts/truetype/$face" "$out/fonts/$face"
  done
  cat > "$out/fonts.conf" <<EOF
  <?xml version="1.0"?>
  <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
  <fontconfig>
    <dir>$out/fonts</dir>
    <cachedir prefix="xdg">fontconfig</cachedir>
    <match target="pattern"><edit name="dpi" mode="assign"><double>96</double></edit></match>
  </fontconfig>
  EOF
  (cd "$out/fonts"; sha256sum *.ttf) > "$out/manifest.sha256"
'';
in if !glyph then base else runCommand "ttest-e2e-fontconfig-glyph" {
  nativeBuildInputs = [ fontconfig ];
} ''
  mkdir -p "$out"
  cat > "$out/fonts-glyph.conf" <<EOF
  <?xml version="1.0"?>
  <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
  <fontconfig>
    <dir>${base}/fonts</dir>
    <cachedir prefix="xdg">fontconfig</cachedir>
    <match target="pattern"><edit name="dpi" mode="assign"><double>96</double></edit></match>
    <match target="font">
      <edit name="antialias" mode="assign"><bool>false</bool></edit>
      <edit name="hinting" mode="assign"><bool>true</bool></edit>
      <edit name="hintstyle" mode="assign"><const>hintfull</const></edit>
      <edit name="rgba" mode="assign"><const>none</const></edit>
      <edit name="lcdfilter" mode="assign"><const>lcdnone</const></edit>
      <edit name="embeddedbitmap" mode="assign"><bool>false</bool></edit>
    </match>
  </fontconfig>
  EOF
  for file in ${base}/fonts/*.ttf; do
    printf '%s\t' "$(basename "$file")"
    fc-query --format '%{charset}\n' "$file"
  done > "$out/coverage.tsv"
''
