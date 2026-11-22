(verification :behaviour ecma-35/designation/scs-into-g0-takes-effect-at-once
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked ECMA-35 14.3.2 immediate/deferred invocation and 9.3.1/9.3.3/9.3.4 locking-shift and designation persistence rules; DEC private graphics is only the test vehicle. Citation: 14.3.2 Specifications (a set designated to a code element that has shift status is invoked immediately), p. 35")
  :cross-suite ((:suite :libvterm :where "t/14state_encoding.test: Designate G0=DEC drawing; Designate G1 + LS1; LS0" :agrees t)
                (:suite :vttest :where "charsets.c tst_vt100_charsets and tst_shift_in_out" :agrees t)
                (:suite :esctest2 :where "esctest/tests: no SCS/locking-shift test module identified" :agrees :not-covered))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :unobservable :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T183801Z-17b1/run")
              (:subject :xterm-102 :run "pairs/2026-11-21T183801Z-17b1/run" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T091504Z-a134/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T091504Z-a134/run" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-22T004509Z-aeca/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T004509Z-aeca/run" :max-level 1 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220420Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-20T201944Z-1990/run")
              (:subject :ghostty-vt :run "references/2026-11-20T201944Z-1990/run" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220406Z" :outcome :unobservable :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T220510Z" :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T010129Z-cbf8/run")
              (:subject :xterm-102 :run "pairs/2026-11-21T010129Z-cbf8/run" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220424Z" :max-level 1 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T123418Z-070d/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T123418Z-070d/run" :max-level 1 :outcome :unobservable :tier 1))
  :status :verified-provisional
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour ecma-35/designation/scs-into-g1-waits-for-shift-out
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked ECMA-35 14.3.2 immediate/deferred invocation and 9.3.1/9.3.3/9.3.4 locking-shift and designation persistence rules; DEC private graphics is only the test vehicle. Citation: 14.3.2 Specifications (a set designated to a code element without shift status is invoked at the next corresponding locking shift), p. 35")
  :cross-suite ((:suite :libvterm :where "t/14state_encoding.test: Designate G0=DEC drawing; Designate G1 + LS1; LS0" :agrees t)
                (:suite :vttest :where "charsets.c tst_vt100_charsets and tst_shift_in_out" :agrees t)
                (:suite :esctest2 :where "esctest/tests: no SCS/locking-shift test module identified" :agrees :not-covered))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :unobservable :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T183801Z-17b1/run")
              (:subject :xterm-102 :run "pairs/2026-11-21T183801Z-17b1/run" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T091504Z-a134/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T091504Z-a134/run" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-22T004509Z-aeca/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T004509Z-aeca/run" :max-level 1 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220420Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-20T201944Z-1990/run")
              (:subject :ghostty-vt :run "references/2026-11-20T201944Z-1990/run" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220406Z" :outcome :unobservable :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T220510Z" :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T010129Z-cbf8/run")
              (:subject :xterm-102 :run "pairs/2026-11-21T010129Z-cbf8/run" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220424Z" :max-level 1 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T123418Z-070d/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T123418Z-070d/run" :max-level 1 :outcome :unobservable :tier 1))
  :status :verified-provisional
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour ecma-35/designation/locking-shifts-invoke-g0-and-g1
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked ECMA-35 14.3.2 immediate/deferred invocation and 9.3.1/9.3.3/9.3.4 locking-shift and designation persistence rules; DEC private graphics is only the test vehicle. Citation: 9.3.1 SHIFT-IN, SHIFT-OUT, LOCKING-SHIFT TWO, and LOCKING-SHIFT THREE (each locking shift invokes the set last designated as the element into GL), p. 23")
  :cross-suite ((:suite :libvterm :where "t/14state_encoding.test: Designate G0=DEC drawing; Designate G1 + LS1; LS0" :agrees t)
                (:suite :vttest :where "charsets.c tst_vt100_charsets and tst_shift_in_out" :agrees t)
                (:suite :esctest2 :where "esctest/tests: no SCS/locking-shift test module identified" :agrees :not-covered))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :unobservable :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T183801Z-17b1/run")
              (:subject :xterm-102 :run "pairs/2026-11-21T183801Z-17b1/run" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T091504Z-a134/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T091504Z-a134/run" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-22T004509Z-aeca/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T004509Z-aeca/run" :max-level 1 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220420Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-20T201944Z-1990/run")
              (:subject :ghostty-vt :run "references/2026-11-20T201944Z-1990/run" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220406Z" :outcome :unobservable :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T220510Z" :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T010129Z-cbf8/run")
              (:subject :xterm-102 :run "pairs/2026-11-21T010129Z-cbf8/run" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220424Z" :max-level 1 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T123418Z-070d/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T123418Z-070d/run" :max-level 1 :outcome :unobservable :tier 1))
  :status :verified-provisional
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour ecma-35/designation/designation-survives-locking-shifts
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V2" :result :confirmed
                 :notes "Checked ECMA-35 14.3.2 immediate/deferred invocation and 9.3.1/9.3.3/9.3.4 locking-shift and designation persistence rules; DEC private graphics is only the test vehicle. Citation: 9.3.4 Interactions of locking-shift functions (a designated set may be invoked repeatedly until a different set is designated), p. 23")
  :cross-suite ((:suite :libvterm :where "t/14state_encoding.test: Designate G0=DEC drawing; Designate G1 + LS1; LS0" :agrees :not-covered :notes "No repeated locking-shift persistence assertion identified.")
                (:suite :vttest :where "charsets.c tst_vt100_charsets and tst_shift_in_out" :agrees :not-covered :notes "No repeated-shift persistence assertion identified.")
                (:suite :esctest2 :where "esctest/tests: no SCS/locking-shift test module identified" :agrees :not-covered))
  :reference ((:subject :ghostty-vt :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004305Z-f995/dec-vt100")
  (:subject :ghostty-vt :run "references/2026-11-19T004305Z-f995/dec-vt100" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-m2c1-lnm-final-2026-11-15T222100Z" :outcome :unobservable :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T221353Z" :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T183801Z-17b1/run")
              (:subject :xterm-102 :run "pairs/2026-11-21T183801Z-17b1/run" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T222125Z" :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T091504Z-a134/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T091504Z-a134/run" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221322Z" :max-level 1 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-22T004509Z-aeca/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T004509Z-aeca/run" :max-level 1 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T220420Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-20T201944Z-1990/run")
              (:subject :ghostty-vt :run "references/2026-11-20T201944Z-1990/run" :outcome :pass :tier 2)
              (:subject :terminal-simulator-vt100 :run "run-2026-11-15T220406Z" :outcome :unobservable :tier 1)
              (:subject :xterm-102 :run "run-2026-11-15T220510Z" :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T010129Z-cbf8/run")
              (:subject :xterm-102 :run "pairs/2026-11-21T010129Z-cbf8/run" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T220424Z" :max-level 1 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T123418Z-070d/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T123418Z-070d/run" :max-level 1 :outcome :unobservable :tier 1))
  :status :verified-provisional
  :notes "M2c-1: refreshed references from current behaviour files; retained the independent source audit and cross-suite checks.")

(verification :behaviour ecma-35/invocation/ls2-invokes-g2-until-shift-in
  :source-audit (:date "2026-11-16" :agent "V8 (GPT-6-astra; independent verification)" :result :confirmed
                 :notes "Independently read ECMA-35 9.3.1 and 9.4, pp. 23-24, and 14.3.2, p. 35: locking shifts select the last-designated G2/G3; single shifts borrow exactly one character and preserve locking status. ctlseqs confirms ESC * / + designation and n/o/N/O invocation. ASCII q is the DEC graphics vehicle, not a Unicode substitute. VT100 UG SCS documents only G0/G1; base-firmware diagnostic images do not provide an originating G2/G3 exemplar.")
  :cross-suite ((:suite :libvterm :where "doc/seqs.txt: C1 SS2/SS3 and escape LS2/LS3 allocations" :agrees t :notes "Documentation comparison, not a claim of an independently executed libvterm suite."))
  :reference ((:subject :ghostty-vt :run "references/2026-11-16T172227Z-5c0c/selected-library-ecma-35-invocation-ls2-invokes-g2-until-shift-in-demo" :outcome :pass :tier 2 :superseded-by "references/2026-11-20T201944Z-1990/run")
              (:subject :ghostty-vt :run "references/2026-11-16T172227Z-6ae7/selected-library-ecma-35-invocation-ls2-invokes-g2-until-shift-in-scored" :outcome :pass :tier 2 :superseded-by "references/2026-11-20T201944Z-1990/run")
              (:subject :ghostty-vt :run "references/2026-11-20T201944Z-1990/run" :outcome :pass :tier 2)
              (:subject :xterm :run "references/2026-11-16T172402Z-c725/xterm-ls2-invokes-g2-until-shift-in-demo" :outcome :unobservable :tier 1)
              (:subject :xterm :run "references/2026-11-16T172402Z-c725/xterm-ls2-invokes-g2-until-shift-in-demo.lisp.repeat" :outcome :unobservable :tier 1)
              (:subject :xterm :run "references/2026-11-16T172340Z-b427/xterm-ls2-invokes-g2-until-shift-in-scored" :outcome :unobservable :tier 1)
              (:subject :xterm :run "references/2026-11-16T172340Z-b427/xterm-ls2-invokes-g2-until-shift-in-scored.lisp.repeat" :outcome :unobservable :tier 1))
  :status :draft
  :notes "Fresh grid passes are a library cross-check. Native xterm has no glyph reader; images are diagnostic, not automatic conformance. Missing originating G2/G3 reference and pixel-only native evidence keep this draft. V8 report records paired captures and legacy VT100 counterexamples.")

(verification :behaviour ecma-35/invocation/ls3-invokes-g3-until-shift-in
  :source-audit (:date "2026-11-16" :agent "V8 (GPT-6-astra; independent verification)" :result :confirmed
                 :notes "Independently read ECMA-35 9.3.1 and 9.4, pp. 23-24, and 14.3.2, p. 35: locking shifts select the last-designated G2/G3; single shifts borrow exactly one character and preserve locking status. ctlseqs confirms ESC * / + designation and n/o/N/O invocation. ASCII q is the DEC graphics vehicle, not a Unicode substitute. VT100 UG SCS documents only G0/G1; base-firmware diagnostic images do not provide an originating G2/G3 exemplar.")
  :cross-suite ((:suite :libvterm :where "doc/seqs.txt: C1 SS2/SS3 and escape LS2/LS3 allocations" :agrees t :notes "Documentation comparison, not a claim of an independently executed libvterm suite."))
  :reference ((:subject :ghostty-vt :run "references/2026-11-16T172227Z-5498/selected-library-ecma-35-invocation-ls3-invokes-g3-until-shift-in-demo" :outcome :pass :tier 2 :superseded-by "references/2026-11-20T201944Z-1990/run")
              (:subject :ghostty-vt :run "references/2026-11-16T172227Z-94fc/selected-library-ecma-35-invocation-ls3-invokes-g3-until-shift-in-scored" :outcome :pass :tier 2 :superseded-by "references/2026-11-20T201944Z-1990/run")
              (:subject :ghostty-vt :run "references/2026-11-20T201944Z-1990/run" :outcome :pass :tier 2)
              (:subject :xterm :run "references/2026-11-16T172529Z-8842/xterm-ls3-invokes-g3-until-shift-in-demo" :outcome :unobservable :tier 1)
              (:subject :xterm :run "references/2026-11-16T172529Z-8842/xterm-ls3-invokes-g3-until-shift-in-demo.lisp.repeat" :outcome :unobservable :tier 1)
              (:subject :xterm :run "references/2026-11-16T172508Z-5958/xterm-ls3-invokes-g3-until-shift-in-scored" :outcome :unobservable :tier 1)
              (:subject :xterm :run "references/2026-11-16T172508Z-5958/xterm-ls3-invokes-g3-until-shift-in-scored.lisp.repeat" :outcome :unobservable :tier 1))
  :status :draft
  :notes "Fresh grid passes are a library cross-check. Native xterm has no glyph reader; images are diagnostic, not automatic conformance. Missing originating G2/G3 reference and pixel-only native evidence keep this draft. V8 report records paired captures and legacy VT100 counterexamples.")

(verification :behaviour ecma-35/invocation/ss2-invokes-g2-for-one-character
  :source-audit (:date "2026-11-16" :agent "V8 (GPT-6-astra; independent verification)" :result :confirmed
                 :notes "Independently read ECMA-35 9.3.1 and 9.4, pp. 23-24, and 14.3.2, p. 35: locking shifts select the last-designated G2/G3; single shifts borrow exactly one character and preserve locking status. ctlseqs confirms ESC * / + designation and n/o/N/O invocation. ASCII q is the DEC graphics vehicle, not a Unicode substitute. VT100 UG SCS documents only G0/G1; base-firmware diagnostic images do not provide an originating G2/G3 exemplar.")
  :cross-suite ((:suite :libvterm :where "doc/seqs.txt: C1 SS2/SS3 and escape LS2/LS3 allocations" :agrees t :notes "Documentation comparison, not a claim of an independently executed libvterm suite."))
  :reference ((:subject :ghostty-vt :run "references/2026-11-16T172227Z-7efc/selected-library-ecma-35-invocation-ss2-invokes-g2-for-one-character-demo" :outcome :pass :tier 2 :superseded-by "references/2026-11-20T201944Z-1990/run")
              (:subject :ghostty-vt :run "references/2026-11-16T172227Z-51a5/selected-library-ecma-35-invocation-ss2-invokes-g2-for-one-character-scored" :outcome :pass :tier 2 :superseded-by "references/2026-11-20T201944Z-1990/run")
              (:subject :ghostty-vt :run "references/2026-11-20T201944Z-1990/run" :outcome :pass :tier 2)
              (:subject :xterm :run "references/2026-11-16T172445Z-503f/xterm-ss2-invokes-g2-for-one-character-demo" :outcome :unobservable :tier 1)
              (:subject :xterm :run "references/2026-11-16T172445Z-503f/xterm-ss2-invokes-g2-for-one-character-demo.lisp.repeat" :outcome :unobservable :tier 1)
              (:subject :xterm :run "references/2026-11-16T173232Z-7a8b/ss2-scored-retry" :outcome :unobservable :tier 1)
              (:subject :xterm :run "references/2026-11-16T173232Z-7a8b/ss2-scored-retry.lisp.repeat" :outcome :unobservable :tier 1))
  :status :draft
  :notes "Fresh grid passes are a library cross-check. Native xterm has no glyph reader; images are diagnostic, not automatic conformance. Missing originating G2/G3 reference and pixel-only native evidence keep this draft. V8 report records paired captures and legacy VT100 counterexamples.")

(verification :behaviour ecma-35/invocation/ss3-invokes-g3-for-one-character
  :source-audit (:date "2026-11-16" :agent "V8 (GPT-6-astra; independent verification)" :result :confirmed
                 :notes "Independently read ECMA-35 9.3.1 and 9.4, pp. 23-24, and 14.3.2, p. 35: locking shifts select the last-designated G2/G3; single shifts borrow exactly one character and preserve locking status. ctlseqs confirms ESC * / + designation and n/o/N/O invocation. ASCII q is the DEC graphics vehicle, not a Unicode substitute. VT100 UG SCS documents only G0/G1; base-firmware diagnostic images do not provide an originating G2/G3 exemplar.")
  :cross-suite ((:suite :libvterm :where "doc/seqs.txt: C1 SS2/SS3 and escape LS2/LS3 allocations" :agrees t :notes "Documentation comparison, not a claim of an independently executed libvterm suite."))
  :reference ((:subject :ghostty-vt :run "references/2026-11-16T172227Z-b1a5/selected-library-ecma-35-invocation-ss3-invokes-g3-for-one-character-demo" :outcome :pass :tier 2 :superseded-by "references/2026-11-20T201944Z-1990/run")
              (:subject :ghostty-vt :run "references/2026-11-16T172227Z-02c1/selected-library-ecma-35-invocation-ss3-invokes-g3-for-one-character-scored" :outcome :pass :tier 2 :superseded-by "references/2026-11-20T201944Z-1990/run")
              (:subject :ghostty-vt :run "references/2026-11-20T201944Z-1990/run" :outcome :pass :tier 2)
              (:subject :xterm :run "references/2026-11-16T172613Z-7bf2/xterm-ss3-invokes-g3-for-one-character-demo" :outcome :unobservable :tier 1)
              (:subject :xterm :run "references/2026-11-16T172613Z-7bf2/xterm-ss3-invokes-g3-for-one-character-demo.lisp.repeat" :outcome :unobservable :tier 1)
              (:subject :xterm :run "references/2026-11-16T172552Z-69f7/xterm-ss3-invokes-g3-for-one-character-scored" :outcome :unobservable :tier 1)
              (:subject :xterm :run "references/2026-11-16T172552Z-69f7/xterm-ss3-invokes-g3-for-one-character-scored.lisp.repeat" :outcome :unobservable :tier 1))
  :status :draft
  :notes "Fresh grid passes are a library cross-check. Native xterm has no glyph reader; images are diagnostic, not automatic conformance. Missing originating G2/G3 reference and pixel-only native evidence keep this draft. V8 report records paired captures and legacy VT100 counterexamples.")
