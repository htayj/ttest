(subject :id :xterm-220-nrcs :program "xterm" :nixpkgs-attr "xterm"
  :declared-claims (:dec-vt220 :dec-vt102 :ecma-48)
  :config (:backend :tty :e2e-adapter :xterm :identity-standard :dec-vt220
           :input-encoding :8-bit :render-profile :m3-static
           :xrm ("*utf8: 0" "*decTerminalID: 220" "*c132: true" "*showBlinkAsBold: false"
                 "*alwaysHighlight: true" "*allowWindowOps: true" "*allowSendEvents: false"
                 "*keyboardDialect: K"))
  :plain-title "xterm requesting an eight-bit German VT220 dialect"
  :explain "xterm identifying as a VT220 with UTF-8 disabled and the German keyboard dialect requested. This is a diagnostic configuration for national alphabets, not proof that the dialect works or the correct letters are drawn. It is a modern stand-in, not DEC firmware."
  :launch ("xterm" :xrm-args "-geometry" "80x24" :then "-e" :ttest-run)
  :notes "The pinned xterm manual defines keyboardDialect as the character-set designator, initially and after reset; K designates German, unlike the default B (US ASCII). This terminal dialect is separate from the harness's independently admitted US XKB physical layout. utf8 0 permits eight-bit data; E2E retains its pinned C.UTF-8 process locale. Dialect admission requires a discriminating input probe: national German maps byte 196 to 91, whereas generic seven-bit masking gives 68. The pinned input.c casts the resource character directly to a charset enum rather than translating its designator; that reading conflicts with the manual. Keep this subject diagnostic until actual dialect translation is independently proved. The existing DECNRCM reports-only rule does not demonstrate glyph semantics, and a real VT220 cannot answer its Level-3 mode report. No NRCS glyph promotion or soft-font support is claimed. Use --max-level 2 for VT220-level references.")
