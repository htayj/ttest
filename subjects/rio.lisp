(subject :id :rio :program "rio" :nixpkgs-attr "rio"
  :declared-claims (:rio)
  :config (:backend :tty :e2e-adapter :rio :input-encoding :utf-8 :render-profile :m3-static)
  :plain-title "Rio in an isolated X11 window"
  :explain "Rio running on a private display with a fixed font and a fresh configuration, drawn by the software Vulkan driver. Screenshots show this application's own output; they are not borrowed from another terminal."
  :notes "M5 lane K (KR, U9). Own-profile selection only; the declared claim selects nothing but Rio's own stub standard. Adapter capabilities require admission and are not inferred from this declared claim. The launch confines Rio's home, temporary, configuration, data, state and runtime directories to the instance work directory and refuses the run otherwise; Rio's own terminfo output is the only terminfo it can find, so it chooses TERM itself. Kitty keyboard protocol cases are observations, not votes for the protocol's origin.")
