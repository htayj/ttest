;; Verification records for xterm-mouse, written by V8 on 2026-11-15 (m2-design.org 5.4).
;; :reference entries come from `bin/ttest verify --from-runs` over the reference runs listed in
;; private-docs/m2-jobs/xterm-verification.org; xterm-420 is the reference, ghostty-vt the cross-check.

(verification :behaviour xterm-mouse/modes/mouse-tracking-modes-are-stored
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, DECSET Ps = 1000 'Send Mouse X & Y on button press and release', 1002 'Use Cell Motion Mouse Tracking', 1003 'Use All Motion Mouse Tracking', with the matching DECRST entries. DECRQM values are the generic ones.")
  :cross-suite ((:suite :libvterm :where "t/17state_mouse.test: DECRQM ?1000/?1002/?1003 answer 2 before, and 1 for the mode just set" :agrees t)
                (:suite :vttest :where "xterm.c show_mousemodes lists 1000-1006 for DECRQM (interactive display)" :agrees t)
                (:suite :esctest2 :where "no mouse-mode storage test" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T193251Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T193253Z" :outcome :pass :tier 1))
  :status :verified)

(verification :behaviour xterm-mouse/modes/mouse-protocols-are-mutually-exclusive
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, Mouse Tracking: 'There are two sets of mutually exclusive modes: mouse protocol, protocol encoding'; the protocol set is DEC locator plus 9, 1000, 1001, 1002, 1003.")
  :cross-suite ((:suite :libvterm :where "t/17state_mouse.test: after CSI ? 1000 h then CSI ? 1002 h, DECRQM ?1000 answers 2 and ?1002 answers 1; after CSI ? 1003 h, ?1002 answers 2" :agrees t)
                (:suite :vttest :where "mouse modes are displayed, not asserted" :agrees :not-covered)
                (:suite :esctest2 :where "no mouse-mode test" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T193251Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T193253Z" :outcome :fail :tier 1))
  :notes "libghostty-vt (cross-check, not a reference) reports ?1000 still set after ?1002 is set; xterm 412 and libvterm agree with the rule."
  :status :verified)

(verification :behaviour xterm-mouse/modes/mouse-encodings-are-mutually-exclusive
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, DECSET Ps = 1006 'Enable SGR Mouse Mode', Ps = 1015 'Enable urxvt Mouse Mode'; Mouse Tracking: the protocol encodings (1005, 1006, 1015, 1016) are the second mutually exclusive set.")
  :cross-suite ((:suite :libvterm :where "t/17state_mouse.test: after CSI ? 1006 h DECRQM ?1006 answers 1 and ?1005/?1015 answer 2; after CSI ? 1015 h, ?1006 answers 2 and ?1015 answers 1" :agrees t)
                (:suite :vttest :where "displayed, not asserted" :agrees :not-covered)
                (:suite :esctest2 :where "no mouse-encoding test" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T193251Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T193253Z" :outcome :fail :tier 1))
  :notes "libghostty-vt (cross-check) keeps ?1006 reported set after ?1015 is set; xterm 412 and libvterm agree with the rule."
  :status :verified)

(verification :behaviour xterm-mouse/modes/focus-event-mode-is-stored
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, DECSET Ps = 1004 'Send FocusIn/FocusOut events', DECRST Ps = 1004 'Don't send FocusIn/FocusOut events'; Mouse Tracking: FocusIn/FocusOut 'can be combined with any of the mouse events'.")
  :cross-suite ((:suite :libvterm :where "t/25state_input.test: CSI ? 1004 h enables CSI I / CSI O on focus changes; the mode's DECRQM value is not asserted" :agrees :not-covered)
                (:suite :vttest :where "xterm.c show_mousemodes lists 1004 (XT_MSE_WIN) for DECRQM display" :agrees t)
                (:suite :esctest2 :where "no focus-event test" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T193251Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T193253Z" :outcome :pass :tier 1))
  :status :verified)
