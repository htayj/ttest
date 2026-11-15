(subject :id :xterm-220 :program "xterm" :nixpkgs-attr "xterm"
  :declared-claims (:dec-vt220 :dec-vt102 :ecma-48)
  :config (:xrm ("*decTerminalID: 220" "*c132: true" "*allowWindowOps: true" "*allowSendEvents: false"))
  :plain-title "xterm acting as a VT220"
  :explain "xterm, the long-standing terminal for the X Window System, set to identify itself as a DEC VT220 (decTerminalID 220), in an 80×24 window. It stands in for a real VT220, which ttest cannot run."
  :launch ("xterm" :xrm-args "-geometry" "80x24" :then "-e" :ttest-run)
  :notes "Stand-in for dec-vt220 (no VT220 emulator runs here; MAME vt240 needs ROMs). Reference runs use --max-level 2 because xterm answers DECRQM at every decTerminalID while a real VT220 has no Level 3 reports. allowWindowOps answers XTWINOPS 18t for the geometry probe and the OSC 60/61 policy probe; allowSendEvents is pinned off, since xterm grants window operations only with it off. xterm refuses DECRQCRA below Level 4, so this subject has no checksum route.")
