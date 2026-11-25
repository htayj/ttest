(subject :id :xterm-220-udk :program "xterm" :nixpkgs-attr "xterm"
  :declared-claims (:dec-vt220 :dec-vt102 :ecma-48)
  :config (:backend :tty :e2e-adapter :xterm :identity-standard :dec-vt220
           :input-encoding :utf-8 :render-profile :m3-static
           :xrm ("*utf8: 2" "*decTerminalID: 220" "*c132: true" "*showBlinkAsBold: false"
                 "*alwaysHighlight: true" "*allowWindowOps: true" "*allowSendEvents: false"
                 "*keyboardType: vt220" "*modifyKeyboard: 0"))
  :plain-title "xterm with a VT220 programmable keyboard"
  :explain "xterm identifying as a VT220 with its VT220 keyboard compatibility selected. Programs can load text into a shifted function key, then read that text when the key is pressed. This is a modern stand-in, not DEC firmware."
  :launch ("xterm" :xrm-args "-geometry" "80x24" :then "-e" :ttest-run)
  :notes "Dedicated fresh-process UDK subject. The pinned xterm manual's keyboardType and modifyKeyboard resources select the Shift-function-key UDK route; modifyKeyboard 0 preserves Shift for UDK rather than numbered modifier encoding. Each E2E case has independent input admission and process teardown. The bounded case uses Shift-F6, selector 17, Pc=0/Pl=1, and clears definitions without locking. This does not claim persistence, locking or the full key catalogue. Use --max-level 2 for VT220-level references. The E2E render profile owns cursor blinking: m3-static is steady by default; m3-blink keeps the text-blink timer running.")
