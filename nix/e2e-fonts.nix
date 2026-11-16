{ runCommand, dejavu_fonts }:
runCommand "ttest-e2e-fonts" { } ''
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
''
