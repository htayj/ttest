(subject :id :wezterm-kitty-keyboard :program "wezterm" :nixpkgs-attr "wezterm"
  :declared-claims (:wezterm)
  :config (:backend :tty :e2e-adapter :wezterm :input-encoding :utf-8 :render-profile :m3-static
           :wezterm-config (:enable-kitty-keyboard t))
  :plain-title "WezTerm with the kitty keyboard protocol turned on"
  :explain "The same WezTerm program as the default WezTerm subject, on a private display with a fixed font and a fresh configuration, except that its configuration turns on enable_kitty_keyboard. WezTerm leaves that protocol off unless asked, so this subject shows what WezTerm does when it is enabled. Results here are never merged with the default WezTerm subject."
  :notes "Declared configuration variant of the wezterm subject for the kitty keyboard protocol (M5 lane K). The typed :wezterm-config option makes the adapter write enable_kitty_keyboard = true into the generated configuration and enters the render policy's terminal flags, so this subject has its own policy fingerprint, admission and results directory. Nothing is inherited from the default subject's admission or results. Same declared claims as the default subject; kitty keyboard cases are observations unless a later decision adds a claim.")
