;; Verification records for xterm-mouse, written by V8 on 2026-11-15 (m2-design.org 5.4).
;; :reference entries come from `bin/ttest verify --from-runs` over the reference runs listed in
;; private-docs/m2-jobs/xterm-verification.org; xterm-420 is the reference, ghostty-vt the cross-check.

(verification :behaviour xterm-mouse/modes/mouse-tracking-modes-are-stored
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, DECSET Ps = 1000 'Send Mouse X & Y on button press and release', 1002 'Use Cell Motion Mouse Tracking', 1003 'Use All Motion Mouse Tracking', with the matching DECRST entries. DECRQM values are the generic ones.")
  :cross-suite ((:suite :libvterm :where "t/17state_mouse.test: DECRQM ?1000/?1002/?1003 answer 2 before, and 1 for the mode just set" :agrees t)
                (:suite :vttest :where "xterm.c show_mousemodes lists 1000-1006 for DECRQM (interactive display)" :agrees t)
                (:suite :esctest2 :where "no mouse-mode storage test" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T193251Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T135039Z-d3a8/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T135039Z-d3a8/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T193253Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-20T211735Z-293a/run")
              (:subject :ghostty-vt :run "references/2026-11-20T211735Z-293a/run" :outcome :pass :tier 1))
  :status :verified)

(verification :behaviour xterm-mouse/modes/mouse-protocols-are-mutually-exclusive
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, Mouse Tracking: 'There are two sets of mutually exclusive modes: mouse protocol, protocol encoding'; the protocol set is DEC locator plus 9, 1000, 1001, 1002, 1003.")
  :cross-suite ((:suite :libvterm :where "t/17state_mouse.test: after CSI ? 1000 h then CSI ? 1002 h, DECRQM ?1000 answers 2 and ?1002 answers 1; after CSI ? 1003 h, ?1002 answers 2" :agrees t)
                (:suite :vttest :where "mouse modes are displayed, not asserted" :agrees :not-covered)
                (:suite :esctest2 :where "no mouse-mode test" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T193251Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T135039Z-d3a8/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T135039Z-d3a8/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T193253Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-20T211735Z-293a/run")
              (:subject :ghostty-vt :run "references/2026-11-20T211735Z-293a/run" :outcome :fail :tier 1))
  :notes "libghostty-vt (cross-check, not a reference) reports ?1000 still set after ?1002 is set; xterm 412 and libvterm agree with the rule."
  :status :verified)

(verification :behaviour xterm-mouse/modes/mouse-encodings-are-mutually-exclusive
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, DECSET Ps = 1006 'Enable SGR Mouse Mode', Ps = 1015 'Enable urxvt Mouse Mode'; Mouse Tracking: the protocol encodings (1005, 1006, 1015, 1016) are the second mutually exclusive set.")
  :cross-suite ((:suite :libvterm :where "t/17state_mouse.test: after CSI ? 1006 h DECRQM ?1006 answers 1 and ?1005/?1015 answer 2; after CSI ? 1015 h, ?1006 answers 2 and ?1015 answers 1" :agrees t)
                (:suite :vttest :where "displayed, not asserted" :agrees :not-covered)
                (:suite :esctest2 :where "no mouse-encoding test" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T193251Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T135039Z-d3a8/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T135039Z-d3a8/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T193253Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-20T211735Z-293a/run")
              (:subject :ghostty-vt :run "references/2026-11-20T211735Z-293a/run" :outcome :fail :tier 1))
  :notes "libghostty-vt (cross-check) keeps ?1006 reported set after ?1015 is set; xterm 412 and libvterm agree with the rule."
  :status :verified)

(verification :behaviour xterm-mouse/modes/focus-event-mode-is-stored
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, DECSET Ps = 1004 'Send FocusIn/FocusOut events', DECRST Ps = 1004 'Don't send FocusIn/FocusOut events'; Mouse Tracking: FocusIn/FocusOut 'can be combined with any of the mouse events'.")
  :cross-suite ((:suite :libvterm :where "t/25state_input.test: CSI ? 1004 h enables CSI I / CSI O on focus changes; the mode's DECRQM value is not asserted" :agrees :not-covered)
                (:suite :vttest :where "xterm.c show_mousemodes lists 1004 (XT_MSE_WIN) for DECRQM display" :agrees t)
                (:suite :esctest2 :where "no focus-event test" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T193251Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T135039Z-d3a8/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T135039Z-d3a8/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T193253Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-20T211735Z-293a/run")
              (:subject :ghostty-vt :run "references/2026-11-20T211735Z-293a/run" :outcome :pass :tier 1))
  :status :verified)

(verification :behaviour xterm-mouse/events/normal-reports-press-release
  :source-audit (:date "2026-11-16" :agent "V6 (independent adversarial verification)" :result :confirmed
                 :notes "ctlseqs Normal tracking: left press code 0 and release code 3; each legacy field adds 32. Cell column 4, row 2 therefore yields button/column/row 32,36,34 and 35,36,34. Selection and coordinate modes are reset independently before enabling 1000.")
  :cross-suite ((:suite :libvterm :where
                 "t/17state_mouse.test, simple button report mode, release and position cases"
                 :agrees t))
  :reference ((:subject :xterm :run "references/2026-11-16T172207Z-c3ba/xterm-xterm-mouse-serial" :outcome :pass
               :tier 1
               :superseded-by "pairs/2026-11-21T000500Z-6519/run")
              (:subject :ghostty-vt :run
               "references/2026-11-16T171909Z-c20e/xterm-mouse-events-normal-reports-press-release-demo" :outcome
               :pass :tier 1 :superseded-by "references/2026-11-20T211735Z-293a/run")
              (:subject :ghostty-vt :run
               "references/2026-11-16T171909Z-e81d/xterm-mouse-events-normal-reports-press-release-scored"
               :outcome :pass :tier 1 :superseded-by "references/2026-11-20T211735Z-293a/run")
              (:subject :ghostty-vt :run "references/2026-11-20T211735Z-293a/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run")
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-17T003617Z-ac90/xterm-lowmem-ratchet" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T225630Z-0b22/run")
              (:subject :xterm :run "pairs/2026-11-17T003617Z-ac90/xterm-lowmem-ratchet.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T225630Z-0b22/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-20T225630Z-0b22/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-20T225630Z-0b22/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-17T035027Z-c4bd/xterm-lowmem-xterm-mouse" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-21T000500Z-6519/run")
              (:subject :xterm :run "pairs/2026-11-17T035027Z-c4bd/xterm-lowmem-xterm-mouse.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-21T000500Z-6519/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-21T000500Z-6519/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-21T000500Z-6519/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "pairs/2026-11-18T163503Z-3841/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T130222Z-dc73/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :xterm-420 :run "pairs/2026-11-18T163503Z-3841/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T163528Z-9304/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T163528Z-9304/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run"))
  :status :verified
  :notes " The reviewed native xterm reference passes the byte assertions. Adoption cross-checks retain their own outcomes.")

(verification :behaviour xterm-mouse/events/highlight-handshake-completes
  :source-audit (:date "2026-11-16" :agent "V6 (independent adversarial verification)" :result :confirmed
                 :notes "ctlseqs Highlight tracking specifies the press/host-feedback/release handshake and exclusive last-row bound. Its short-report wording is ambiguous. Independently read xterm 412 button.c TrackMouse and EndExtend: only nonempty selections reply; the short form compares raw start to selection start and released pointer to selection end. Dragging from column 4 to 6 on row 2 supports the exact short endpoint bytes. One input block retains the held button across two segments.")
  :cross-suite ((:suite :libvterm :where
                 "t/17state_mouse.test covers 1000/1002/1003 but no 1001 host-feedback handshake"
                 :agrees :not-covered))
  :reference ((:subject :xterm :run "references/2026-11-16T172207Z-c3ba/xterm-xterm-mouse-serial" :outcome :pass
               :tier 1
               :superseded-by "pairs/2026-11-21T000500Z-6519/run")
              (:subject :ghostty-vt :run
               "references/2026-11-16T171909Z-7be4/xterm-mouse-events-highlight-handshake-completes-demo" :outcome
               :fail :tier 1 :superseded-by "references/2026-11-20T211735Z-293a/run")
              (:subject :ghostty-vt :run
               "references/2026-11-16T171909Z-2a46/xterm-mouse-events-highlight-handshake-completes-scored"
               :outcome :fail :tier 1 :superseded-by "references/2026-11-20T211735Z-293a/run")
              (:subject :ghostty-vt :run "references/2026-11-20T211735Z-293a/run" :outcome :fail :tier 1)
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run")
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-17T035027Z-c4bd/xterm-lowmem-xterm-mouse" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-21T000500Z-6519/run")
              (:subject :xterm :run "pairs/2026-11-17T035027Z-c4bd/xterm-lowmem-xterm-mouse.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-21T000500Z-6519/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-21T000500Z-6519/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-21T000500Z-6519/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "pairs/2026-11-18T163556Z-e6d9/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T131023Z-c017/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :xterm-420 :run "pairs/2026-11-18T163556Z-e6d9/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T163623Z-8e5d/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T163623Z-8e5d/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run"))
  :status :verified
  :notes "The demo displays the final endpoint comparison; the initial press is separately asserted in the same transaction and retained in wire evidence. Native library mode enumeration has no highlight event, and the independent library capture is silent at the first expectation. No missing bytes were fabricated. The reviewed native xterm reference passes the byte assertions. Adoption cross-checks retain their own outcomes.")

(verification :behaviour xterm-mouse/events/button-motion-requires-button
  :source-audit (:date "2026-11-16" :agent "V6 (independent adversarial verification)" :result :confirmed
                 :notes "ctlseqs Button-event tracking adds 32 to the event code for held-button motion into another cell. The independent no-button move must be silent; the held move is 32+32=64, followed by the ordinary release code. Pointer positioning precedes enable.")
  :cross-suite ((:suite :libvterm :where
                 "t/17state_mouse.test, Drag events: held motion, release, and no-button silence"
                 :agrees t))
  :reference ((:subject :xterm :run "references/2026-11-16T172207Z-c3ba/xterm-xterm-mouse-serial" :outcome :pass
               :tier 1
               :superseded-by "pairs/2026-11-21T000500Z-6519/run")
              (:subject :ghostty-vt :run
               "references/2026-11-16T171910Z-6531/xterm-mouse-events-button-motion-requires-button-demo" :outcome
               :pass :tier 1 :superseded-by "references/2026-11-20T211735Z-293a/run")
              (:subject :ghostty-vt :run
               "references/2026-11-16T171910Z-28b7/xterm-mouse-events-button-motion-requires-button-scored"
               :outcome :pass :tier 1 :superseded-by "references/2026-11-20T211735Z-293a/run")
              (:subject :ghostty-vt :run "references/2026-11-20T211735Z-293a/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run")
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-17T003617Z-ac90/xterm-lowmem-ratchet" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T225630Z-0b22/run")
              (:subject :xterm :run "pairs/2026-11-17T003617Z-ac90/xterm-lowmem-ratchet.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T225630Z-0b22/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-20T225630Z-0b22/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-20T225630Z-0b22/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-17T035027Z-c4bd/xterm-lowmem-xterm-mouse" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-21T000500Z-6519/run")
              (:subject :xterm :run "pairs/2026-11-17T035027Z-c4bd/xterm-lowmem-xterm-mouse.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-21T000500Z-6519/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-21T000500Z-6519/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-21T000500Z-6519/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "pairs/2026-11-18T163652Z-aa31/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T130222Z-dc73/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :xterm-420 :run "pairs/2026-11-18T163652Z-aa31/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T163722Z-cbb2/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T163722Z-cbb2/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run"))
  :status :verified
  :notes " The reviewed native xterm reference passes the byte assertions. Adoption cross-checks retain their own outcomes.")

(verification :behaviour xterm-mouse/events/any-motion-reports-movement
  :source-audit (:date "2026-11-16" :agent "V6 (independent adversarial verification)" :result :confirmed
                 :notes "ctlseqs Any-event tracking extends button tracking to motion without a held button. No-button code 3 plus motion 32 plus legacy offset 32 yields 67; column 5 and row 2 yield 37 and 34.")
  :cross-suite ((:suite :libvterm :where
                 "t/17state_mouse.test, Non-drag motion events" :agrees t))
  :reference ((:subject :xterm :run "references/2026-11-16T172207Z-c3ba/xterm-xterm-mouse-serial" :outcome :pass
               :tier 1
               :superseded-by "pairs/2026-11-21T000500Z-6519/run")
              (:subject :ghostty-vt :run
               "references/2026-11-16T171911Z-294e/xterm-mouse-events-any-motion-reports-movement-demo" :outcome
               :pass :tier 1 :superseded-by "references/2026-11-20T211735Z-293a/run")
              (:subject :ghostty-vt :run
               "references/2026-11-16T171911Z-655f/xterm-mouse-events-any-motion-reports-movement-scored" :outcome
               :pass :tier 1 :superseded-by "references/2026-11-20T211735Z-293a/run")
              (:subject :ghostty-vt :run "references/2026-11-20T211735Z-293a/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run")
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-17T003617Z-ac90/xterm-lowmem-ratchet" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T225630Z-0b22/run")
              (:subject :xterm :run "pairs/2026-11-17T003617Z-ac90/xterm-lowmem-ratchet.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T225630Z-0b22/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-20T225630Z-0b22/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-20T225630Z-0b22/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-17T035027Z-c4bd/xterm-lowmem-xterm-mouse" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-21T000500Z-6519/run")
              (:subject :xterm :run "pairs/2026-11-17T035027Z-c4bd/xterm-lowmem-xterm-mouse.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-21T000500Z-6519/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-21T000500Z-6519/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-21T000500Z-6519/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "pairs/2026-11-18T163753Z-abe9/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T130222Z-dc73/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :xterm-420 :run "pairs/2026-11-18T163753Z-abe9/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T163820Z-da04/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T163820Z-da04/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run"))
  :status :verified
  :notes " The reviewed native xterm reference passes the byte assertions. Adoption cross-checks retain their own outcomes.")

(verification :behaviour xterm-mouse/events/utf8-encodes-coordinates
  :source-audit (:date "2026-11-16" :agent "V6 (independent adversarial verification)" :result :confirmed
                 :notes "ctlseqs UTF-8 (1005) encodes the legacy coordinate values as UTF-8. Column 100 plus 32 is U+0084, bytes C2 84. The 120-column resize provides a real in-bounds high coordinate; button selection remains mode 1000.")
  :cross-suite ((:suite :libvterm :where
                 "t/17state_mouse.test, UTF-8 extended encoding mode" :agrees t))
  :reference ((:subject :xterm :run "references/2026-11-16T172207Z-c3ba/xterm-xterm-mouse-serial" :outcome :pass
               :tier 1
               :superseded-by "pairs/2026-11-21T000500Z-6519/run")
              (:subject :ghostty-vt :run
               "references/2026-11-16T171912Z-719c/xterm-mouse-events-utf8-encodes-coordinates-demo" :outcome
               :pass :tier 1 :superseded-by "references/2026-11-20T211735Z-293a/run")
              (:subject :ghostty-vt :run
               "references/2026-11-16T171912Z-8347/xterm-mouse-events-utf8-encodes-coordinates-scored" :outcome
               :pass :tier 1 :superseded-by "references/2026-11-20T211735Z-293a/run")
              (:subject :ghostty-vt :run "references/2026-11-20T211735Z-293a/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run")
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-17T003617Z-ac90/xterm-lowmem-ratchet" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T225630Z-0b22/run")
              (:subject :xterm :run "pairs/2026-11-17T003617Z-ac90/xterm-lowmem-ratchet.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T225630Z-0b22/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-20T225630Z-0b22/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-20T225630Z-0b22/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-17T035027Z-c4bd/xterm-lowmem-xterm-mouse" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-21T000500Z-6519/run")
              (:subject :xterm :run "pairs/2026-11-17T035027Z-c4bd/xterm-lowmem-xterm-mouse.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-21T000500Z-6519/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-21T000500Z-6519/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-21T000500Z-6519/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "pairs/2026-11-18T163847Z-55e9/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T130222Z-dc73/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :xterm-420 :run "pairs/2026-11-18T163847Z-55e9/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T163914Z-9dba/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T163914Z-9dba/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run"))
  :status :verified
  :notes "Full persistent library runs expose a separate baseline-size restoration failure after this case. Fresh real transports reproduce its byte assertions without removing the high-coordinate fixture or weakening reset checks. Shared lifetime repair is proposed for M3c. The reviewed native xterm reference passes the byte assertions. Adoption cross-checks retain their own outcomes.")

(verification :behaviour xterm-mouse/events/sgr-encodes-press-release
  :source-audit (:date "2026-11-16" :agent "V6 (independent adversarial verification)" :result :confirmed
                 :notes "ctlseqs SGR (1006) removes the legacy button offset and uses decimal one-based coordinates. Uppercase M marks press and lowercase m release while preserving left-button identity zero.")
  :cross-suite ((:suite :libvterm :where
                 "t/17state_mouse.test, SGR extended encoding mode" :agrees t))
  :reference ((:subject :xterm :run "references/2026-11-16T172207Z-c3ba/xterm-xterm-mouse-serial" :outcome :pass
               :tier 1
               :superseded-by "pairs/2026-11-21T000500Z-6519/run")
              (:subject :ghostty-vt :run
               "references/2026-11-16T171913Z-8743/xterm-mouse-events-sgr-encodes-press-release-demo" :outcome
               :pass :tier 1 :superseded-by "references/2026-11-20T211735Z-293a/run")
              (:subject :ghostty-vt :run
               "references/2026-11-16T171913Z-b626/xterm-mouse-events-sgr-encodes-press-release-scored" :outcome
               :pass :tier 1 :superseded-by "references/2026-11-20T211735Z-293a/run")
              (:subject :ghostty-vt :run "references/2026-11-20T211735Z-293a/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run")
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-17T003617Z-ac90/xterm-lowmem-ratchet" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T225630Z-0b22/run")
              (:subject :xterm :run "pairs/2026-11-17T003617Z-ac90/xterm-lowmem-ratchet.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T225630Z-0b22/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-20T225630Z-0b22/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-20T225630Z-0b22/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-17T035027Z-c4bd/xterm-lowmem-xterm-mouse" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-21T000500Z-6519/run")
              (:subject :xterm :run "pairs/2026-11-17T035027Z-c4bd/xterm-lowmem-xterm-mouse.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-21T000500Z-6519/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-21T000500Z-6519/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-21T000500Z-6519/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "pairs/2026-11-18T163942Z-de19/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T130222Z-dc73/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :xterm-420 :run "pairs/2026-11-18T163942Z-de19/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T164007Z-0561/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T164007Z-0561/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run"))
  :status :verified
  :notes " The reviewed native xterm reference passes the byte assertions. Adoption cross-checks retain their own outcomes.")

(verification :behaviour xterm-mouse/events/urxvt-encodes-coordinates
  :source-audit (:date "2026-11-16" :agent "V6 (independent adversarial verification)" :result :confirmed
                 :notes "ctlseqs URXVT (1015) and rxvt(7) Mode 1015 agree: decimal coordinates are one-based and only the button retains offset 32. Left press/release are 32/35. Origin remains rxvt-unicode, not xterm.")
  :cross-suite ((:suite :libvterm :where
                 "t/17state_mouse.test, rxvt extended encoding mode" :agrees
                 :resolved :notes
                 "The pinned libvterm fixture expects button 0/3 without the offset. Both the originating rxvt(7) Mode 1015 documentation and xterm ctlseqs explicitly retain button offset 32; the rule keeps 32/35. The disagreement is recorded, not copied into the oracle."))
  :reference ((:subject :xterm :run "references/2026-11-16T172207Z-c3ba/xterm-xterm-mouse-serial" :outcome :pass
               :tier 1
               :superseded-by "pairs/2026-11-21T000500Z-6519/run")
              (:subject :urxvt :run "references/2026-11-16T173949Z-8171/urxvt-origin-scored-serial" :outcome :pass
               :tier 1 :superseded-by "pairs/2026-11-20T222900Z-2d95/run")
              (:subject :urxvt :run "references/2026-11-16T174014Z-f5e2/urxvt-origin-demo-serial" :outcome :pass
               :tier 1 :superseded-by "pairs/2026-11-20T222900Z-2d95/run")
              (:subject :urxvt :run "pairs/2026-11-20T222900Z-2d95/run" :outcome :pass :tier 1)
              (:subject :urxvt :run "pairs/2026-11-20T222900Z-2d95/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run
               "references/2026-11-16T171913Z-b42a/xterm-mouse-events-urxvt-encodes-coordinates-demo" :outcome
               :pass :tier 1 :superseded-by "references/2026-11-20T211735Z-293a/run")
              (:subject :ghostty-vt :run
               "references/2026-11-16T171913Z-5318/xterm-mouse-events-urxvt-encodes-coordinates-scored" :outcome
               :pass :tier 1 :superseded-by "references/2026-11-20T211735Z-293a/run")
              (:subject :ghostty-vt :run "references/2026-11-20T211735Z-293a/run" :outcome :pass :tier 1)
              (:subject :urxvt :run "pairs/2026-11-17T084805Z-a1a5/urxvt-lowmem-xterm-mouse" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T222900Z-2d95/run")
              (:subject :urxvt :run "pairs/2026-11-17T084805Z-a1a5/urxvt-lowmem-xterm-mouse.lisp.repeat" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T222900Z-2d95/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run")
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-17T003617Z-ac90/xterm-lowmem-ratchet" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T225630Z-0b22/run")
              (:subject :xterm :run "pairs/2026-11-17T003617Z-ac90/xterm-lowmem-ratchet.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T225630Z-0b22/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-20T225630Z-0b22/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-20T225630Z-0b22/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-17T035027Z-c4bd/xterm-lowmem-xterm-mouse" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-21T000500Z-6519/run")
              (:subject :xterm :run "pairs/2026-11-17T035027Z-c4bd/xterm-lowmem-xterm-mouse.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-21T000500Z-6519/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-21T000500Z-6519/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-21T000500Z-6519/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "pairs/2026-11-18T164034Z-b0f6/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T130222Z-dc73/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :xterm-420 :run "pairs/2026-11-18T164034Z-b0f6/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T164059Z-d0ba/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T164059Z-d0ba/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run"))
  :status :verified
  :notes " The originating rxvt-unicode implementation passes the 1015 byte assertions. xterm and libghostty-vt results are adoption cross-checks.")

(verification :behaviour xterm-mouse/events/sgr-pixel-uses-text-pixels
  :source-audit (:date "2026-11-16" :agent "V6 (independent adversarial verification)" :result :confirmed
                 :notes "ctlseqs SGR-Pixels (1016) replaces cells with pixels. xterm 412 button.c mouse event handling subtracts OriginX/OriginY; EmitMousePosition adds one for SET_PIXEL_POSITION_MOUSE. Text-relative pixel (20,12) thus reports (21,13), with SGR press/release button identity. This is a numerical input assertion, not a pixel-only visual rule.")
  :cross-suite ((:suite :libvterm :where
                 "t/17state_mouse.test covers 1005/1006/1015, not 1016" :agrees
                 :not-covered))
  :reference ((:subject :xterm :run "references/2026-11-16T172207Z-c3ba/xterm-xterm-mouse-serial" :outcome :pass
               :tier 1
               :superseded-by "pairs/2026-11-21T000500Z-6519/run")
              (:subject :ghostty-vt :run
               "references/2026-11-16T171914Z-b2e8/xterm-mouse-events-sgr-pixel-uses-text-pixels-demo" :outcome
               :fail :tier 1 :superseded-by "references/2026-11-20T211735Z-293a/run")
              (:subject :ghostty-vt :run
               "references/2026-11-16T171914Z-d73a/xterm-mouse-events-sgr-pixel-uses-text-pixels-scored" :outcome
               :fail :tier 1 :superseded-by "references/2026-11-20T211735Z-293a/run")
              (:subject :ghostty-vt :run "references/2026-11-20T211735Z-293a/run" :outcome :fail :tier 1)
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run")
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-17T035027Z-c4bd/xterm-lowmem-xterm-mouse" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-21T000500Z-6519/run")
              (:subject :xterm :run "pairs/2026-11-17T035027Z-c4bd/xterm-lowmem-xterm-mouse.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-21T000500Z-6519/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-21T000500Z-6519/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-21T000500Z-6519/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "pairs/2026-11-18T164125Z-764b/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T131023Z-c017/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :xterm-420 :run "pairs/2026-11-18T164125Z-764b/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T164151Z-66d4/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T164151Z-66d4/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run"))
  :status :verified
  :notes "The native library directly emits rounded terminal-space positions 20;12. The binding passes zero-padding text-relative positions and terminal options correctly; its output remains a failing cross-check, not an adjusted oracle. The reviewed native xterm reference passes the byte assertions. Adoption cross-checks retain their own outcomes.")

(verification :behaviour xterm-mouse/events/focus-reports-transitions
  :source-audit (:date "2026-11-16" :agent "V6 (independent adversarial verification)" :result :confirmed
                 :notes "ctlseqs FocusIn/FocusOut defines CSI I on focus gain and CSI O on loss independently of mouse reporting. The fixture disables tracking before enabling 1004 and exercises separate actual focus-out/in actions.")
  :cross-suite ((:suite :libvterm :where
                 "t/25state_input.test, Focus reporting enabled" :agrees t))
  :reference ((:subject :xterm :run "references/2026-11-16T172207Z-c3ba/xterm-xterm-mouse-serial" :outcome :pass
               :tier 1
               :superseded-by "pairs/2026-11-21T000500Z-6519/run")
              (:subject :ghostty-vt :run
               "references/2026-11-16T171915Z-d9cd/xterm-mouse-events-focus-reports-transitions-demo" :outcome
               :pass :tier 1 :superseded-by "references/2026-11-20T211735Z-293a/run")
              (:subject :ghostty-vt :run
               "references/2026-11-16T171914Z-b826/xterm-mouse-events-focus-reports-transitions-scored" :outcome
               :pass :tier 1 :superseded-by "references/2026-11-20T211735Z-293a/run")
              (:subject :ghostty-vt :run "references/2026-11-20T211735Z-293a/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run")
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-17T003617Z-ac90/xterm-lowmem-ratchet" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T225630Z-0b22/run")
              (:subject :xterm :run "pairs/2026-11-17T003617Z-ac90/xterm-lowmem-ratchet.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T225630Z-0b22/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-20T225630Z-0b22/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-20T225630Z-0b22/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-17T035027Z-c4bd/xterm-lowmem-xterm-mouse" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-21T000500Z-6519/run")
              (:subject :xterm :run "pairs/2026-11-17T035027Z-c4bd/xterm-lowmem-xterm-mouse.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-21T000500Z-6519/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-21T000500Z-6519/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-21T000500Z-6519/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "pairs/2026-11-18T164217Z-5a26/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T130222Z-dc73/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :xterm-420 :run "pairs/2026-11-18T164217Z-5a26/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T164242Z-060e/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T164242Z-060e/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T130222Z-dc73/run"))
  :status :verified
  :notes " The reviewed native xterm reference passes the byte assertions. Adoption cross-checks retain their own outcomes.")
