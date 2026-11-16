(subject :id :xterm-420 :program "xterm" :nixpkgs-attr "xterm"
  :declared-claims (:dec-vt420 :dec-vt320 :dec-vt220 :dec-vt102 :ecma-48 :xterm)
  :config (:identity-standard :dec-vt420 :input-encoding :utf-8
           :xrm ("*utf8: 2" "*decTerminalID: 420" "*c132: true" "*showBlinkAsBold: false" "*cursorBlink: true" "*alwaysHighlight: true" "*allowWindowOps: true" "*allowSendEvents: false"))
  :plain-title "xterm acting as a VT420"
  :explain "xterm, the long-standing terminal for the X Window System, set to identify itself as a DEC VT420 (decTerminalID 420), in an 80×24 window. It stands in for a real VT420, and it is also the reference for xterm's own features and for reading the screen back with checksums."
  :launch ("xterm" :xrm-args "-geometry" "80x24" :then "-e" :ttest-run)
  :notes "Blinking evidence uses showBlinkAsBold false, cursorBlink true to keep the text-blink timer running, and alwaysHighlight true so cursor captures do not depend on window-manager focus. Stand-in for dec-vt420 and the reference for the xterm family and DECRQCRA. decTerminalID 420 opens xterm's Level 4 gate for DECRQCRA; the checksum also needs AllowWindowOps(GetChecksum), so allowWindowOps is true and allowSendEvents is pinned off (xterm grants window operations only with it off). checksumExtension is left at its resource default, but the harness selects csBYTE (XTCHECKSUM 16) before every checksum read, including calibration. Reference runs use --max-level 4.")
