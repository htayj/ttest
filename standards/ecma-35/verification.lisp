(verification :behaviour ecma-35/designation/scs-into-g0-takes-effect-at-once
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked ECMA-35 14.3.2 immediate/deferred invocation and 9.3.1/9.3.3/9.3.4 locking-shift and designation persistence rules; DEC private graphics is only the test vehicle. Citation: 14.3.2 Specifications (a set designated to a code element that has shift status is invoked immediately), p. 35")
  :cross-suite ((:suite :libvterm :where "t/14state_encoding.test: Designate G0=DEC drawing; Designate G1 + LS1; LS0" :agrees t)
                (:suite :vttest :where "charsets.c tst_vt100_charsets and tst_shift_in_out" :agrees t)
                (:suite :esctest2 :where "esctest/tests: no SCS/locking-shift test module identified" :agrees :not-covered))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :unobservable :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220420Z" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220406Z" :outcome :unobservable :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T220510Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220424Z" :max-level 1 :outcome :unobservable :tier 1))
  :status :verified-provisional
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour ecma-35/designation/scs-into-g1-waits-for-shift-out
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked ECMA-35 14.3.2 immediate/deferred invocation and 9.3.1/9.3.3/9.3.4 locking-shift and designation persistence rules; DEC private graphics is only the test vehicle. Citation: 14.3.2 Specifications (a set designated to a code element without shift status is invoked at the next corresponding locking shift), p. 35")
  :cross-suite ((:suite :libvterm :where "t/14state_encoding.test: Designate G0=DEC drawing; Designate G1 + LS1; LS0" :agrees t)
                (:suite :vttest :where "charsets.c tst_vt100_charsets and tst_shift_in_out" :agrees t)
                (:suite :esctest2 :where "esctest/tests: no SCS/locking-shift test module identified" :agrees :not-covered))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :unobservable :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220420Z" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220406Z" :outcome :unobservable :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T220510Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220424Z" :max-level 1 :outcome :unobservable :tier 1))
  :status :verified-provisional
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour ecma-35/designation/locking-shifts-invoke-g0-and-g1
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked ECMA-35 14.3.2 immediate/deferred invocation and 9.3.1/9.3.3/9.3.4 locking-shift and designation persistence rules; DEC private graphics is only the test vehicle. Citation: 9.3.1 SHIFT-IN, SHIFT-OUT, LOCKING-SHIFT TWO, and LOCKING-SHIFT THREE (each locking shift invokes the set last designated as the element into GL), p. 23")
  :cross-suite ((:suite :libvterm :where "t/14state_encoding.test: Designate G0=DEC drawing; Designate G1 + LS1; LS0" :agrees t)
                (:suite :vttest :where "charsets.c tst_vt100_charsets and tst_shift_in_out" :agrees t)
                (:suite :esctest2 :where "esctest/tests: no SCS/locking-shift test module identified" :agrees :not-covered))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :unobservable :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220420Z" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220406Z" :outcome :unobservable :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T220510Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220424Z" :max-level 1 :outcome :unobservable :tier 1))
  :status :verified-provisional
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour ecma-35/designation/designation-survives-locking-shifts
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked ECMA-35 14.3.2 immediate/deferred invocation and 9.3.1/9.3.3/9.3.4 locking-shift and designation persistence rules; DEC private graphics is only the test vehicle. Citation: 9.3.4 Interactions of locking-shift functions (a designated set may be invoked repeatedly until a different set is designated), p. 23")
  :cross-suite ((:suite :libvterm :where "t/14state_encoding.test: Designate G0=DEC drawing; Designate G1 + LS1; LS0" :agrees :not-covered :notes "No repeated locking-shift persistence assertion identified.")
                (:suite :vttest :where "charsets.c tst_vt100_charsets and tst_shift_in_out" :agrees :not-covered :notes "No repeated-shift persistence assertion identified.")
                (:suite :esctest2 :where "esctest/tests: no SCS/locking-shift test module identified" :agrees :not-covered))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :unobservable :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220420Z" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220406Z" :outcome :unobservable :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T220510Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220424Z" :max-level 1 :outcome :unobservable :tier 1))
  :status :verified-provisional
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")
