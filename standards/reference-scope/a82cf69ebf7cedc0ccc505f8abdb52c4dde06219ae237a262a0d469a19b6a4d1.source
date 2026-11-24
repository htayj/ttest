(subject :id :xterm-525 :program "xterm" :nixpkgs-attr "xterm"
  :declared-claims (:dec-vt520 :dec-vt420 :dec-vt320 :dec-vt220 :dec-vt102 :ecma-48 :xterm)
  :config (:identity-standard :dec-vt520 :input-encoding :utf-8
           :xrm ("*utf8: 2" "*decTerminalID: 525" "*c132: true" "*showBlinkAsBold: false" "*cursorBlink: false" "*alwaysHighlight: true" "*allowWindowOps: false" "*allowSendEvents: false" "*checksumExtension: 0"))
  :plain-title "xterm acting as a colour VT525"
  :explain "xterm set to identify itself as a DEC VT525, the colour member of the VT520 family, in an 80×24 window. It stands in for a real VT525, which ttest cannot run. Screen checksum requests are disabled."
  :launch ("xterm" :xrm-args "-geometry" "80x24" :then "-e" :ttest-run)
  :notes "Blinking evidence uses showBlinkAsBold false, cursorBlink false so the default cursorBlinkXOR policy honors DECSCUSR rather than inverting its blink request, and alwaysHighlight true so cursor captures do not depend on window-manager focus. Companion to xterm-520 for DECAC and DECATC colour operations. Reference runs use --max-level 5. At decTerminalID 525 xterm includes colour in its DEC checksum; allowWindowOps is false so DECRQCRA is refused rather than decoded with the monochrome recipe. Other window operations remain subject to xterm's individual operation allowlist. allowSendEvents is pinned off. Version comes from the same pinned xterm package as the other stand-ins.")
