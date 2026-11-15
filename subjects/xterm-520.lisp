(subject :id :xterm-520 :program "xterm" :nixpkgs-attr "xterm"
  :declared-claims (:dec-vt520 :dec-vt420 :dec-vt320 :dec-vt220 :dec-vt102 :ecma-48 :xterm)
  :config (:xrm ("*decTerminalID: 520" "*c132: true" "*allowWindowOps: true" "*allowSendEvents: false" "*checksumExtension: 0"))
  :plain-title "xterm acting as a VT520"
  :explain "xterm, the long-standing terminal for the X Window System, set to identify itself as a DEC VT520 (decTerminalID 520), in an 80×24 window. It stands in for a real VT520, which ttest cannot run."
  :launch ("xterm" :xrm-args "-geometry" "80x24" :then "-e" :ttest-run)
  :notes "Stand-in for dec-vt520 (no VT520 emulator runs here). Same gate as xterm-420 for DECRQCRA (Level 4 or above, allowWindowOps true, allowSendEvents pinned off); checksumExtension is set to 0 explicitly so the DEC recipe cannot drift with a changed default. Reference runs use --max-level 5.")
