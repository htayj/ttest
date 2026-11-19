(subject :id :xterm-102 :program "xterm" :nixpkgs-attr "xterm"
  :declared-claims (:dec-vt102 :ecma-48)
  :config (:identity-standard :dec-vt102 :input-encoding :utf-8
           :xrm ("*utf8: 2" "*decTerminalID: 102" "*c132: true" "*showBlinkAsBold: false" "*cursorBlink: true" "*alwaysHighlight: true" "*allowWindowOps: true" "*allowSendEvents: false"))
  :plain-title "xterm acting as a VT102"
  :explain "xterm, the long-standing terminal for the X Window System, set to identify itself as a DEC VT102 (decTerminalID 102), in an 80×24 window."
  :launch ("xterm" :xrm-args "-geometry" "80x24" :then "-e" :ttest-run)
  :notes "Blinking evidence uses showBlinkAsBold false, cursorBlink true to keep the text-blink timer running, and alwaysHighlight true so cursor captures do not depend on window-manager focus. These are legacy launch defaults. In E2E the render profile owns cursorBlink: m3-static sets false and m3-blink sets true. On pinned xterm, blinking text also starts its own timer under m3-static; mixed still/GIF plans use m3-static so static prerequisite captures remain stable. A plan-wide m3-blink request can destabilize those still captures. allowWindowOps answers XTWINOPS 18t for the geometry probe; allowSendEvents is pinned off so the DECRQCRA gate stays predictable.")
