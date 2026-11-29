(subject :id :tmux-in-xterm :program "tmux" :nixpkgs-attr "tmux"
  :declared-claims (:dec-vt102 :ecma-48)
  :config (:tmux-conf "subjects/tmux-in-xterm.conf"
           :socket "ttest"
           :host :xterm-102
           :grid-observer :tmux-capture-pane)
  :plain-title "tmux inside xterm"
  :explain "The tmux terminal multiplexer running in the \"xterm acting as a VT102\" window. tmux keeps its own copy of the screen and redraws it through xterm, so these results show how tmux handles what programs send, not how xterm does."
  :launch ("xterm" :xrm-args "-geometry" "80x24" :then "-e"
           "tmux" "-f" "subjects/tmux-in-xterm.conf" "-L" "ttest" :ttest-run)
  :notes "tmux runs inside the xterm-102 configuration; status off keeps the pane at the full 24 lines.")
