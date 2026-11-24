(subject :id :xterm-320 :program "xterm" :nixpkgs-attr "xterm"
  :declared-claims (:dec-vt320 :dec-vt220 :dec-vt102 :ecma-48)
  :config (:identity-standard :dec-vt320 :input-encoding :utf-8
           :xrm ("*utf8: 2" "*decTerminalID: 320" "*c132: true" "*showBlinkAsBold: false" "*cursorBlink: true" "*alwaysHighlight: true" "*allowWindowOps: true" "*allowSendEvents: false"))
  :plain-title "xterm acting as a VT320"
  :explain "xterm, the long-standing terminal for the X Window System, set to identify itself as a DEC VT320 (decTerminalID 320), in an 80×24 window. It stands in for a real VT320, which ttest cannot run."
  :launch ("xterm" :xrm-args "-geometry" "80x24" :then "-e" :ttest-run)
  :notes "Blinking evidence uses showBlinkAsBold false, cursorBlink true to keep the text-blink timer running, and alwaysHighlight true so captures do not depend on window-manager focus. These are legacy launch defaults. In E2E the render profile owns cursorBlink: m3-static sets false and m3-blink sets true. On pinned xterm, blinking text also starts its own timer under m3-static; mixed still/GIF plans use m3-static so static prerequisite captures remain stable. A plan-wide m3-blink request can destabilize those still captures. Stand-in for dec-vt320 (no VT320 emulator exists). Reference runs use --max-level 3: DECRQM, DECRQSS and DECRQPSR are Level 3 reports, DECRQCRA is Level 4 and xterm refuses it at this decTerminalID anyway. allowWindowOps answers XTWINOPS 18t and the OSC 60/61 policy probe; allowSendEvents is pinned off, since xterm grants window operations only with it off.")
