(subject :id :xterm-220-8bit :program "xterm" :nixpkgs-attr "xterm"
  :declared-claims (:dec-vt220 :dec-vt102 :ecma-48)
  :config (:identity-standard :dec-vt220 :input-encoding :8-bit
           :xrm ("*decTerminalID: 220" "*c132: true" "*showBlinkAsBold: false" "*cursorBlink: true" "*alwaysHighlight: true" "*allowWindowOps: true" "*allowSendEvents: false" "*utf8: 0")
           :env ("LANG=C"))
  :plain-title "xterm acting as an eight-bit VT220"
  :explain "xterm set to identify itself as a DEC VT220, in an 80×24 window, with UTF-8 disabled so raw eight-bit control bytes work. It stands in for a real VT220, which ttest cannot run."
  :launch ("env" "LANG=C" "xterm" :xrm-args "-geometry" "80x24" :then "-e" :ttest-run)
  :notes "Blinking evidence uses showBlinkAsBold false, cursorBlink true to keep the text-blink timer running, and alwaysHighlight true so cursor captures do not depend on window-manager focus. These are legacy launch defaults. In E2E the render profile owns cursorBlink: m3-static sets false and m3-blink sets true. On pinned xterm, blinking text also starts its own timer under m3-static; mixed still/GIF plans use m3-static so static prerequisite captures remain stable. A plan-wide m3-blink request can destabilize those still captures. Eight-bit companion to xterm-220 for C1 control bytes and Latin-1 replies. Reference runs use --max-level 2. allowWindowOps answers the geometry and policy probes; allowSendEvents is pinned off. xterm refuses DECRQCRA below Level 4. Version comes from the same pinned xterm package as the UTF-8 subjects.")
