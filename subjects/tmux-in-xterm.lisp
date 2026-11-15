(subject :id :tmux-in-xterm :program "tmux" :nixpkgs-attr "tmux"
  :declared-claims (:dec-vt102 :ecma-48)
  :config (:tmux-conf "subjects/tmux-in-xterm.conf"
           :socket "ttest"
           :host :xterm-102)
  :launch ("xterm" :xrm-args "-geometry" "80x24" :then "-e"
           "tmux" "-f" "subjects/tmux-in-xterm.conf" "-L" "ttest" :ttest-run)
  :notes "tmux runs inside the xterm-102 configuration; status off keeps the pane at the full 24 lines.")
