;; Verification records for xterm, written by V8 on 2026-11-15 (m2-design.org 5.4).
;; :reference entries come from `bin/ttest verify --from-runs` over the reference runs listed in
;; private-docs/m2-jobs/xterm-verification.org; xterm-420 is the reference, ghostty-vt the cross-check.

(verification :behaviour xterm/modes/xtsave-xtrestore-private-modes
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, CSI ? Pm s (XTSAVE) 'Like Save Cursor (DECSC), this uses a one-level cache ... Only those modes listed as parameters are saved'; CSI ? Pm r (XTRESTORE) 'The value of Ps previously saved is restored'.")
  :cross-suite ((:suite :esctest2 :where "tests/xterm_save.py test_XtermSave_SaveSetState / SaveResetState: DECAWM saved set (or reset), toggled, restored, observed through wrapping" :agrees t)
                (:suite :vttest :where "no XTSAVE test" :agrees :not-covered)
                (:suite :libvterm :where "doc/seqs.txt, Unimplemented sequences: XTSAVE and XTRESTORE; no matching test in t/" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T200405Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T200417Z" :outcome :pass :tier 1))
  :status :verified)

(verification :behaviour xterm/queries/xtsmgraphics-answers-in-same-form
  :source-audit (:date "2026-11-15" :agent "V8 (GPT-6.1-sol, independent re-audit)" :result :tightened
                 :notes "ctlseqs, CSI ? Pi ; Pa ; Pv S: items 1-3, actions 1-4, 'xterm replies with a control sequence of the same form: CSI ? Pi ; Ps ; Pv S' with Ps 0-3; note: graphics must be supported at compile time for the runtime-disabled failure reply to be required. Tightened the description, explanation and demo to retain this condition. xterm.man decGraphicsID confirmed.")
  :cross-suite ((:suite :esctest2 :where "no XTSMGRAPHICS test" :agrees :not-covered)
                (:suite :vttest :where "sixel.c draws, no attribute query" :agrees :not-covered)
                (:suite :libvterm :where "no graphics" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T200405Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T200417Z" :outcome :unsupported :tier 1))
  :status :verified)

(verification :behaviour xterm/queries/xtqallowed-lists-allowed-features
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, OSC Ps = 60 (XTQALLOWED): reply 'OSC 60 ; Pt ST where Pt is a comma-separated list of the allowed optional runtime feature categories' (seven resource names listed); Ps = 61 (XTQDISALLOWED): the second parameter must be one of those names, reply OSC 61 ; Pt ST.")
  :cross-suite ((:suite :esctest2 :where "no OSC 60/61 test" :agrees :not-covered)
                (:suite :vttest :where "no OSC 60/61 test" :agrees :not-covered)
                (:suite :libvterm :where "no OSC 60/61" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T200405Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T200417Z" :outcome :unsupported :tier 1))
  :status :verified)

(verification :behaviour xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :tightened
                 :notes "ctlseqs, CSI Pm # { (XTPUSHSGR): optional parameters name the attributes to save, 'If no parameters are given, all of the video attributes are saved. The stack is limited to 10 levels'; CSI # } (XTPOPSGR) 'restores the video-attributes which were saved using XTPUSHSGR to their previous state'. That unsaved attributes stay as they are is implied, not stated; the note now says so.")
  :cross-suite ((:suite :esctest2 :where "no XTPUSHSGR test" :agrees :not-covered)
                (:suite :vttest :where "no XTPUSHSGR test" :agrees :not-covered)
                (:suite :libvterm :where "doc/seqs.txt, Unimplemented sequences: XTPUSHSGR and XTPOPSGR; no matching test in t/" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T200405Z" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T200417Z" :outcome :fail :tier 1))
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
  :reference ((:subject :xterm-420 :run "run-2026-11-15T200405Z" :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-15T200417Z" :outcome :pass :tier 2))
  :status :verified)
