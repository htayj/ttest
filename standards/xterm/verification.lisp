;; Verification records for xterm, written by V8 on 2026-11-15 (m2-design.org 5.4).
;; :reference entries come from `bin/ttest verify --from-runs` over the reference runs listed in
;; private-docs/m2-jobs/xterm-verification.org; xterm-420 is the reference, ghostty-vt the cross-check.

(verification :behaviour xterm/modes/xtsave-xtrestore-private-modes
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, CSI ? Pm s (XTSAVE) 'Like Save Cursor (DECSC), this uses a one-level cache ... Only those modes listed as parameters are saved'; CSI ? Pm r (XTRESTORE) 'The value of Ps previously saved is restored'.")
  :cross-suite ((:suite :esctest2 :where "tests/xterm_save.py test_XtermSave_SaveSetState / SaveResetState: DECAWM saved set (or reset), toggled, restored, observed through wrapping" :agrees t)
                (:suite :vttest :where "no XTSAVE test" :agrees :not-covered)
                (:suite :libvterm :where "doc/seqs.txt, Unimplemented sequences: XTSAVE and XTRESTORE; no matching test in t/" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T222042Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131619Z-5e6f/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T131619Z-5e6f/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T222054Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004352Z-717d/xterm")
  (:subject :ghostty-vt :run "references/2026-11-19T004352Z-717d/xterm" :outcome :pass :tier 1))
  :status :verified)

(verification :behaviour xterm/queries/xtsmgraphics-answers-in-same-form
  :source-audit (:date "2026-11-15" :agent "V8 (GPT-6.1-sol, independent re-audit)" :result :tightened
                 :notes "ctlseqs, CSI ? Pi ; Pa ; Pv S: items 1-3, actions 1-4, 'xterm replies with a control sequence of the same form: CSI ? Pi ; Ps ; Pv S' with Ps 0-3; note: graphics must be supported at compile time for the runtime-disabled failure reply to be required. Tightened the description, explanation and demo to retain this condition. xterm.man decGraphicsID confirmed.")
  :cross-suite ((:suite :esctest2 :where "no XTSMGRAPHICS test" :agrees :not-covered)
                (:suite :vttest :where "sixel.c draws, no attribute query" :agrees :not-covered)
                (:suite :libvterm :where "no graphics" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T222042Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131619Z-5e6f/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T131619Z-5e6f/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T222054Z" :outcome :unsupported :tier 1 :superseded-by "references/2026-11-19T004352Z-717d/xterm")
  (:subject :ghostty-vt :run "references/2026-11-19T004352Z-717d/xterm" :outcome :unsupported :tier 1))
  :status :verified)

(verification :behaviour xterm/queries/xtqallowed-lists-allowed-features
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, OSC Ps = 60 (XTQALLOWED): reply 'OSC 60 ; Pt ST where Pt is a comma-separated list of the allowed optional runtime feature categories' (seven resource names listed); Ps = 61 (XTQDISALLOWED): the second parameter must be one of those names, reply OSC 61 ; Pt ST.")
  :cross-suite ((:suite :esctest2 :where "no OSC 60/61 test" :agrees :not-covered)
                (:suite :vttest :where "no OSC 60/61 test" :agrees :not-covered)
                (:suite :libvterm :where "no OSC 60/61" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T222042Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131619Z-5e6f/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T131619Z-5e6f/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T222054Z" :outcome :unsupported :tier 1 :superseded-by "references/2026-11-19T004352Z-717d/xterm")
  (:subject :ghostty-vt :run "references/2026-11-19T004352Z-717d/xterm" :outcome :unsupported :tier 1))
  :status :verified)

(verification :behaviour xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :tightened
                 :notes "ctlseqs, CSI Pm # { (XTPUSHSGR): optional parameters name the attributes to save, 'If no parameters are given, all of the video attributes are saved. The stack is limited to 10 levels'; CSI # } (XTPOPSGR) 'restores the video-attributes which were saved using XTPUSHSGR to their previous state'. That unsaved attributes stay as they are is implied, not stated; the note now says so.")
  :cross-suite ((:suite :esctest2 :where "no XTPUSHSGR test" :agrees :not-covered)
                (:suite :vttest :where "no XTPUSHSGR test" :agrees :not-covered)
                (:suite :libvterm :where "doc/seqs.txt, Unimplemented sequences: XTPUSHSGR and XTPOPSGR; no matching test in t/" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T222042Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131619Z-5e6f/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T131619Z-5e6f/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T222054Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004352Z-717d/xterm")
  (:subject :ghostty-vt :run "references/2026-11-19T004352Z-717d/xterm" :outcome :fail :tier 1))
  :notes "libghostty-vt (cross-check) does not implement the stack and fails rather than scoring unsupported, since the DECRQSS route cannot tell an ignored push from a wrong pop."
  :status :verified)

(verification :behaviour xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :tightened
                 :notes "ctlseqs, DECSET Ps = 45 'Reverse-wraparound mode (XTREVWRAP)' and Ps = 1045 'Extended Reverse-wraparound mode (XTREVWRAP2)'; xterm.man reverseWrap. The DECAWM condition and the wrapped-line condition are xterm's implementation (cursor.c CursorBack), which the behaviour's note already says; the note now also names 1045 as the unconditional form.")
  :cross-suite ((:suite :esctest2 :where "tests/bs.py test_BS_AfterOneWrappedInline: with 45 and DECAWM set, backspacing from a wrapped continuation goes up only across lines that wrapped (xterm 383 and later); tests/decset.py test_DECSET_ReverseWraparound_RequiresDECAWM: no reverse wrap without DECAWM" :agrees t)
                (:suite :esctest2 :where "tests/decset.py test_DECSET_ReverseWraparound_BS: expects BS at column 1 of a line that did not wrap to reach the last column of the line above under mode 45" :agrees :resolved
                 :notes "That test predates the 383 split: esccmd.ReverseWraparound() switches to mode 1045 (XTREVWRAP2) for xterm 383 and later, and bs.py encodes the wrapped-line condition for 45. This behaviour only backs up across a line that wrapped, which both readings cover.")
                (:suite :vttest :where "main.c resets ?45 before the movement tests; no reverse-wrap test" :agrees :not-covered)
                (:suite :libvterm :where "t/20state_wrapping.test has no reverse wrap" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T222042Z" :outcome :pass :tier 2 :superseded-by "pairs/2026-11-21T131619Z-5e6f/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T131619Z-5e6f/run" :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-15T222054Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004352Z-717d/xterm")
  (:subject :ghostty-vt :run "references/2026-11-19T004352Z-717d/xterm" :outcome :pass :tier 2))
  :status :verified)

(verification :behaviour xterm/queries/da2-has-three-parameters
  :source-audit (:date "2026-11-16" :agent "V8 (GPT-6-astra; independent verification)" :result :confirmed
                 :notes "Independently read ctlseqs Secondary DA: omitted/zero request, exactly Pp;Pv;Pc, with model determined by decTerminalID. DEC VT220 4.17.1.2 gives its three-field example; STD070 ch.4 p.24 permits product-dependent additional option fields. The explicit xterm alternative narrows that generic rule without rehoming DA2 or hardcoding version/model.")
  :cross-suite ((:suite :dec-docs :where "VT220 RM 4.17.1.2; STD070 ch.4 p.24 Secondary DA" :agrees :resolved :notes "VT220's example has three fields; the general architecture permits variable option fields. Exactly three is retained only as the sourced xterm specialization."))
  :reference ((:subject :ghostty-vt :run "references/2026-11-16T172228Z-a9d5/selected-library-xterm-queries-da2-has-three-parameters-demo" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004352Z-717d/xterm")
  (:subject :ghostty-vt :run "references/2026-11-19T004352Z-717d/xterm" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "references/2026-11-16T172227Z-869d/selected-library-xterm-queries-da2-has-three-parameters-omitted" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004352Z-717d/xterm")
              (:subject :ghostty-vt :run "references/2026-11-16T172228Z-026f/selected-library-xterm-queries-da2-has-three-parameters-zero" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004352Z-717d/xterm")
              (:subject :xterm :run "references/2026-11-16T171710Z-30b4/xterm-da2-has-three-parameters-demo" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run")
              (:subject :xterm :run "references/2026-11-16T171710Z-30b4/xterm-da2-has-three-parameters-demo.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm :run "references/2026-11-16T171627Z-2129/xterm-da2-has-three-parameters-omitted" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run")
              (:subject :xterm :run "references/2026-11-16T171627Z-2129/xterm-da2-has-three-parameters-omitted.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run.lisp.repeat")
              (:subject :xterm :run "references/2026-11-16T171647Z-f240/xterm-da2-has-three-parameters-zero" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run")
              (:subject :xterm :run "references/2026-11-16T171647Z-f240/xterm-da2-has-three-parameters-zero.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run")
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run.lisp.repeat")
              (:subject :xterm-420 :run "pairs/2026-11-18T163237Z-b3ae/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T131023Z-c017/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :xterm-420 :run "pairs/2026-11-18T163237Z-b3ae/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T163300Z-df45/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T163300Z-df45/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T163323Z-20b8/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T163323Z-20b8/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run"))
  :status :verified
  :notes "Native xterm and fresh libghostty-vt cases pass. Native xterm passes its own documented identity rule. The library observation is a cross-check, not the origin.")

(verification :behaviour xterm/queries/da3-uses-zero-unit-id
  :source-audit (:date "2026-11-16" :agent "V8 (GPT-6-astra; independent verification)" :result :confirmed
                 :notes "Independently read ctlseqs Tertiary DA: xterm uses zeros for site code and serial number. Compared DEC VT510 DA3 framing and the inherited VT420 rule: eight hexadecimal digits identify a unit, whereas all-zero payload is specifically xterm policy. Omitted and zero requests both have exact DCS framing.")
  :cross-suite ((:suite :dec-docs :where "VT510 RM DA3; inherited VT420 unit-id semantics" :agrees t :notes "Framing agrees; no universal zero hardware serial number is inferred."))
  :reference ((:subject :ghostty-vt :run "references/2026-11-16T172228Z-c9fc/selected-library-xterm-queries-da3-uses-zero-unit-id-demo" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004352Z-717d/xterm")
  (:subject :ghostty-vt :run "references/2026-11-19T004352Z-717d/xterm" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "references/2026-11-16T172228Z-e000/selected-library-xterm-queries-da3-uses-zero-unit-id-omitted" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004352Z-717d/xterm")
              (:subject :ghostty-vt :run "references/2026-11-16T172228Z-f5bf/selected-library-xterm-queries-da3-uses-zero-unit-id-zero" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004352Z-717d/xterm")
              (:subject :xterm :run "references/2026-11-16T171828Z-83ee/xterm-da3-uses-zero-unit-id-demo" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run")
              (:subject :xterm :run "references/2026-11-16T171828Z-83ee/xterm-da3-uses-zero-unit-id-demo.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run" :outcome :pass :tier 1)
              (:subject :xterm :run "pairs/2026-11-20T233707Z-879c/run.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm :run "references/2026-11-16T171743Z-143f/xterm-da3-uses-zero-unit-id-omitted" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run")
              (:subject :xterm :run "references/2026-11-16T171743Z-143f/xterm-da3-uses-zero-unit-id-omitted.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run.lisp.repeat")
              (:subject :xterm :run "references/2026-11-16T171804Z-a924/xterm-da3-uses-zero-unit-id-zero" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run")
              (:subject :xterm :run "references/2026-11-16T171804Z-a924/xterm-da3-uses-zero-unit-id-zero.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run")
              (:subject :xterm :run "pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.repeat" :outcome :pass :tier 1
               :superseded-by "pairs/2026-11-20T233707Z-879c/run.lisp.repeat")
              (:subject :xterm-420 :run "pairs/2026-11-18T163348Z-8089/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T131023Z-c017/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :xterm-420 :run "pairs/2026-11-18T163348Z-8089/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T163411Z-830a/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T163411Z-830a/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T163436Z-e066/run" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run")
              (:subject :xterm-420 :run "pairs/2026-11-18T163436Z-e066/run.lisp.repeat" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131023Z-c017/run"))
  :status :verified
  :notes "Native xterm and fresh libghostty-vt cases pass. Native xterm passes its own documented identity rule. The library observation is a cross-check, not the origin.")
