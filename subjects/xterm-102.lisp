(subject :id :xterm-102 :program "xterm" :nixpkgs-attr "xterm"
  :declared-claims (:dec-vt102 :ecma-48)
  :config (:xrm ("*decTerminalID: 102" "*allowWindowOps: true" "*allowSendEvents: false"))
  :launch ("xterm" :xrm-args "-geometry" "80x24" :then "-e" :ttest-run)
  :notes "allowWindowOps answers XTWINOPS 18t for the geometry probe; allowSendEvents is pinned off so the DECRQCRA gate stays predictable.")
