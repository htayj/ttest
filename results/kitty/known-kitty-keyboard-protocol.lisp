(known :subject :kitty :version "0.50.0"
  :entries (("kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#up" :fail
             :since "2026-11-27T115051Z-1bd0" :note "Kitty used Ctrl+Shift+Up for its built-in scroll_line_up shortcut. The keys reached Kitty, but the application received nothing. The byte check failed; it did not measure how Kitty encodes that chord.")
            ("kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock" :fail
             :since "2026-11-27T140808Z-4186" :note "The Caps Lock press reports the previous state instead of including the effect of that press.")
            ("kitty-keyboard-protocol/keyboard/lock-modifier-bits#num-lock" :fail
             :since "2026-11-27T140808Z-4186" :note "The Num Lock press reports the previous state instead of including the effect of that press.")
            ("kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock-and-num-lock" :fail
             :since "2026-11-27T140808Z-4186" :note "The following letter reports both locks correctly; each lock press still reports its previous state.")))
