(verification :behaviour dec-vt52/cursor/cursor-moves-stop-at-edges
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the documented cursor operation and its stated bounds/defaults or saved state; CPR is evidence of position, not erased contents or glyphs. Citation: Chapter 3, 3.3.5 Valid VT52 Mode Control Sequences, Cursor Up, Cursor Down, Cursor Right and Cursor Left Only the documented VT52-emulation subset was audited; no physical-VT52 manual or hardware run is available. Firmware running in VT100 mode is a stand-in for VT52.")
  :cross-suite ((:suite :vttest :where "vt52.c tst_vt52: cursor box, out-of-range row addressing, reverse line feed, ED and EL" :agrees t)
                (:suite :esctest2 :where "esctest/tests: no VT52-mode test module identified" :agrees :not-covered)
                (:suite :libvterm :where "t/14state_encoding.test and cursor/scroll tests cover ANSI rather than VT52 escape forms" :agrees :not-covered))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :fail :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-m2c1-vt52-2026-11-15T220547Z" :outcome :fail :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220337Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T220503Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220543Z" :outcome :pass :tier 2))
  :status :verified-provisional
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks. VT100 compatibility mode is a VT52 stand-in, so it cannot support verified status. Level 1 restores now omit DECSCL; newly imported firmware pictures have no stray p.")

(verification :behaviour dec-vt52/cursor/esc-h-homes-cursor
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the documented cursor operation and its stated bounds/defaults or saved state; CPR is evidence of position, not erased contents or glyphs. Citation: Chapter 3, 3.3.5 Valid VT52 Mode Control Sequences, Cursor to Home Only the documented VT52-emulation subset was audited; no physical-VT52 manual or hardware run is available. Firmware running in VT100 mode is a stand-in for VT52.")
  :cross-suite ((:suite :vttest :where "vt52.c tst_vt52: cursor box, out-of-range row addressing, reverse line feed, ED and EL" :agrees t)
                (:suite :esctest2 :where "esctest/tests: no VT52-mode test module identified" :agrees :not-covered)
                (:suite :libvterm :where "t/14state_encoding.test and cursor/scroll tests cover ANSI rather than VT52 escape forms" :agrees :not-covered))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :fail :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-m2c1-vt52-2026-11-15T220547Z" :outcome :fail :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220337Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T220503Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220543Z" :outcome :pass :tier 2))
  :status :verified-provisional
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks. VT100 compatibility mode is a VT52 stand-in, so it cannot support verified status. Level 1 restores now omit DECSCL; newly imported firmware pictures have no stray p.")

(verification :behaviour dec-vt52/cursor/esc-y-addresses-line-and-column
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the documented cursor operation and its stated bounds/defaults or saved state; CPR is evidence of position, not erased contents or glyphs. Citation: Chapter 3, 3.3.5 Valid VT52 Mode Control Sequences, Direct Cursor Address (values are the number plus octal 37) Only the documented VT52-emulation subset was audited; no physical-VT52 manual or hardware run is available. Firmware running in VT100 mode is a stand-in for VT52.")
  :cross-suite ((:suite :vttest :where "vt52.c tst_vt52: cursor box, out-of-range row addressing, reverse line feed, ED and EL" :agrees t)
                (:suite :esctest2 :where "esctest/tests: no VT52-mode test module identified" :agrees :not-covered)
                (:suite :libvterm :where "t/14state_encoding.test and cursor/scroll tests cover ANSI rather than VT52 escape forms" :agrees :not-covered))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :fail :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-m2c1-vt52-2026-11-15T220547Z" :outcome :fail :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220337Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T220503Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220543Z" :outcome :pass :tier 2))
  :status :verified-provisional
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks. VT100 compatibility mode is a VT52 stand-in, so it cannot support verified status. Level 1 restores now omit DECSCL; newly imported firmware pictures have no stray p.")

(verification :behaviour dec-vt52/cursor/esc-y-ignores-out-of-range-values
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the documented cursor operation and its stated bounds/defaults or saved state; CPR is evidence of position, not erased contents or glyphs. Citation: Appendix A, VT52 Emulation, A.7 Control Functions, DIRECT CURSOR ADDRESS (note 1 and Algorithm, p. A-28: each coordinate outside its range is not changed) Only the documented VT52-emulation subset was audited; no physical-VT52 manual or hardware run is available. Firmware running in VT100 mode is a stand-in for VT52.")
  :cross-suite ((:suite :vttest :where "vt52.c tst_vt52: cursor box, out-of-range row addressing, reverse line feed, ED and EL" :agrees t)
                (:suite :esctest2 :where "esctest/tests: no VT52-mode test module identified" :agrees :not-covered)
                (:suite :libvterm :where "t/14state_encoding.test and cursor/scroll tests cover ANSI rather than VT52 escape forms" :agrees :not-covered))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :unobservable :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-m2c1-vt52-2026-11-15T220547Z" :outcome :unobservable :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220337Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T220503Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220543Z" :outcome :pass :tier 2))
  :status :verified-provisional
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks. VT100 compatibility mode is a VT52 stand-in, so it cannot support verified status. Level 1 restores now omit DECSCL; newly imported firmware pictures have no stray p.")

(verification :behaviour dec-vt52/cursor/esc-i-moves-cursor-up
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the documented cursor operation and its stated bounds/defaults or saved state; CPR is evidence of position, not erased contents or glyphs. Citation: Chapter 3, 3.3.5 Valid VT52 Mode Control Sequences, Reverse Line Feed Only the documented VT52-emulation subset was audited; no physical-VT52 manual or hardware run is available. Firmware running in VT100 mode is a stand-in for VT52.")
  :cross-suite ((:suite :vttest :where "vt52.c tst_vt52: cursor box, out-of-range row addressing, reverse line feed, ED and EL" :agrees t)
                (:suite :esctest2 :where "esctest/tests: no VT52-mode test module identified" :agrees :not-covered)
                (:suite :libvterm :where "t/14state_encoding.test and cursor/scroll tests cover ANSI rather than VT52 escape forms" :agrees :not-covered))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :fail :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-m2c1-vt52-2026-11-15T220547Z" :outcome :fail :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220337Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T220503Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220543Z" :outcome :pass :tier 2))
  :status :verified-provisional
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks. VT100 compatibility mode is a VT52 stand-in, so it cannot support verified status. Level 1 restores now omit DECSCL; newly imported firmware pictures have no stray p.")

(verification :behaviour dec-vt52/erase/esc-j-erases-to-end-of-screen
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the documented erase extent and cursor invariance; the DEC cursor-side rules are separate from ECMA-48 content rules. Citation: Chapter 3, 3.3.5 Valid VT52 Mode Control Sequences, Erase to End of Screen (the active position is not changed) Only the documented VT52-emulation subset was audited; no physical-VT52 manual or hardware run is available. Firmware running in VT100 mode is a stand-in for VT52.")
  :cross-suite ((:suite :vttest :where "vt52.c tst_vt52: cursor box, out-of-range row addressing, reverse line feed, ED and EL" :agrees t)
                (:suite :esctest2 :where "esctest/tests: no VT52-mode test module identified" :agrees :not-covered)
                (:suite :libvterm :where "t/14state_encoding.test and cursor/scroll tests cover ANSI rather than VT52 escape forms" :agrees :not-covered))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :fail :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :fail :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :unobservable :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-m2c1-vt52-2026-11-15T220547Z" :outcome :fail :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220337Z" :outcome :unobservable :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T220503Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220543Z" :outcome :pass :tier 2))
  :status :draft
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks. VT100 compatibility mode is a VT52 stand-in, so it cannot support verified status. Level 1 restores now omit DECSCL; newly imported firmware pictures have no stray p. Both full dec-vt100 and standalone xterm-420 now pass with byte checksums. Still draft: firmware cannot read the erased content, and ghostty-vt fails VT52 rather than passing or being unobservable, so the promotion rule has no passing stand-in or emulator agreement.")

(verification :behaviour dec-vt52/erase/esc-k-erases-to-end-of-line
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the documented erase extent and cursor invariance; the DEC cursor-side rules are separate from ECMA-48 content rules. Citation: Chapter 3, 3.3.5 Valid VT52 Mode Control Sequences, Erase to End of Line (the active position is not changed) Only the documented VT52-emulation subset was audited; no physical-VT52 manual or hardware run is available. Firmware running in VT100 mode is a stand-in for VT52.")
  :cross-suite ((:suite :vttest :where "vt52.c tst_vt52: cursor box, out-of-range row addressing, reverse line feed, ED and EL" :agrees t)
                (:suite :esctest2 :where "esctest/tests: no VT52-mode test module identified" :agrees :not-covered)
                (:suite :libvterm :where "t/14state_encoding.test and cursor/scroll tests cover ANSI rather than VT52 escape forms" :agrees :not-covered))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :fail :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :fail :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :unobservable :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-m2c1-vt52-2026-11-15T220547Z" :outcome :fail :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220337Z" :outcome :unobservable :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T220503Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220543Z" :outcome :pass :tier 2))
  :status :draft
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks. VT100 compatibility mode is a VT52 stand-in, so it cannot support verified status. Level 1 restores now omit DECSCL; newly imported firmware pictures have no stray p. Both full dec-vt100 and standalone xterm-420 now pass with byte checksums. Still draft: firmware cannot read the erased content, and ghostty-vt fails VT52 rather than passing or being unobservable, so the promotion rule has no passing stand-in or emulator agreement.")

(verification :behaviour dec-vt52/modes/esc-less-than-returns-to-ansi-mode
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :tightened
                 :notes "Checked the documented set/reset effect; readback availability is not evidence that a Level 1 reference supports later reporting protocols. Citation: Chapter 3, 3.3.5 Valid VT52 Mode Control Sequences, Enter ANSI Mode Only the documented VT52-emulation subset was audited; no physical-VT52 manual or hardware run is available. Firmware running in VT100 mode is a stand-in for VT52.")
  :cross-suite ((:suite :vttest :where "vt52.c tst_vt52: cursor box, out-of-range row addressing, reverse line feed, ED and EL" :agrees :not-covered)
                (:suite :esctest2 :where "esctest/tests: no VT52-mode test module identified" :agrees :not-covered)
                (:suite :libvterm :where "t/14state_encoding.test and cursor/scroll tests cover ANSI rather than VT52 escape forms" :agrees :not-covered))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :unobservable :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-m2c1-vt52-2026-11-15T220547Z" :outcome :unobservable :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220337Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T220503Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220543Z" :outcome :pass :tier 2))
  :status :verified-provisional
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks. VT100 compatibility mode is a VT52 stand-in, so it cannot support verified status. Level 1 restores now omit DECSCL; newly imported firmware pictures have no stray p.")

(verification :behaviour dec-vt52/reports/esc-z-identifies-as-vt52
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :tightened
                 :notes "Checked the request and reply structure and the documented meaning of parameters; strict VT100 DA permits only the no-option and AVO cases by catalog scope. Citation: Chapter 3, 3.3.5 Valid VT52 Mode Control Sequences, Identify (response ESC / Z) Only the documented VT52-emulation subset was audited; no physical-VT52 manual or hardware run is available. Firmware running in VT100 mode is a stand-in for VT52.")
  :cross-suite ((:suite :vttest :where "vt52.c tst_vt52 resptable" :agrees :resolved :notes "ESC / K labels a Standard VT52; ESC / Z labels a VT100 emulating VT52. Description and origin now explicitly scope this rule to VT100 compatibility mode.")
                (:suite :esctest2 :where "esctest/tests: no VT52-mode test module identified" :agrees :not-covered)
                (:suite :libvterm :where "t/14state_encoding.test and cursor/scroll tests cover ANSI rather than VT52 escape forms" :agrees :not-covered))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :unsupported :tier 1 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :unsupported :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-m2c1-vt52-2026-11-15T220547Z" :outcome :unsupported :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220337Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T220503Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220543Z" :outcome :pass :tier 1))
  :status :verified-provisional
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks. VT100 compatibility mode is a VT52 stand-in, so it cannot support verified status. Level 1 restores now omit DECSCL; newly imported firmware pictures have no stray p.")

(verification :behaviour dec-vt52/scroll/esc-i-at-top-scrolls-down
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked the margin-dependent operation against the VT100/VT102 descriptions and STD 070 margin/index notes; content and cursor assertions remain separate. Citation: Chapter 3, 3.3.5 Valid VT52 Mode Control Sequences, Reverse Line Feed (at the top margin a scroll down is performed) Only the documented VT52-emulation subset was audited; no physical-VT52 manual or hardware run is available. Firmware running in VT100 mode is a stand-in for VT52.")
  :cross-suite ((:suite :vttest :where "vt52.c tst_vt52: cursor box, out-of-range row addressing, reverse line feed, ED and EL" :agrees t)
                (:suite :esctest2 :where "esctest/tests: no VT52-mode test module identified" :agrees :not-covered)
                (:suite :libvterm :where "t/14state_encoding.test and cursor/scroll tests cover ANSI rather than VT52 escape forms" :agrees :not-covered))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :fail :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-m2c1-vt52-2026-11-15T220547Z" :outcome :fail :tier 1)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220337Z" :outcome :pass :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T220503Z" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220543Z" :outcome :pass :tier 2))
  :status :verified-provisional
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks. VT100 compatibility mode is a VT52 stand-in, so it cannot support verified status. Level 1 restores now omit DECSCL; newly imported firmware pictures have no stray p.")
