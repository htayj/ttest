;; Verification records for xterm-queries, written by V8 on 2026-11-15 (m2-design.org 5.4).
;; :reference entries come from `bin/ttest verify --from-runs` over the reference runs listed in
;; private-docs/m2-jobs/xterm-verification.org; xterm-420 is the reference, ghostty-vt the cross-check.

(verification :behaviour xterm-queries/queries/xtversion-reports-name-and-version
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, CSI > Ps q: Ps = 0 reports name and version, 'The response is a DSR sequence identifying the version: DCS > | text ST'. The XTerm(412) spelling is xterm's own, as the behaviour's note says.")
  :cross-suite ((:suite :vttest :where "xterm.c tst_xterm_VERSION: sends CSI > q and CSI > 0 q, accepts a DCS reply starting > |" :agrees t)
                (:suite :libvterm :where "t/26state_query.test XTVERSION: CSI > q answered DCS > | libvterm(0.3) ST" :agrees t)
                (:suite :esctest2 :where "no XTVERSION test" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T222059Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T135653Z-63eb/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T135653Z-63eb/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T222101Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-20T212655Z-e987/run")
              (:subject :ghostty-vt :run "references/2026-11-20T212655Z-e987/run" :outcome :pass :tier 1))
  :status :verified)

(verification :behaviour xterm-queries/queries/xtgettcap-answers-known-capability
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, DCS + q Pt ST: names in hexadecimal, Co and TN among the extra names, 'DCS 1 + r Pt ST for valid requests, adding to Pt an = , and the value'. Case of the hexadecimal digits is not specified, as noted.")
  :cross-suite ((:suite :esctest2 :where "escutil.py GetIndexedColors: sends DCS + q 436F ST and reads the number of colours after the prefix 1+r436F= (upper-case request echoed in upper case)" :agrees t)
                (:suite :vttest :where "no XTGETTCAP test" :agrees :not-covered)
                (:suite :libvterm :where "doc/seqs.txt, Unimplemented sequences: XTGETTCAP; no known-capability reply test in t/" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T222059Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T135653Z-63eb/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T135653Z-63eb/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T222101Z" :outcome :unsupported :tier 1 :superseded-by "references/2026-11-20T212655Z-e987/run")
              (:subject :ghostty-vt :run "references/2026-11-20T212655Z-e987/run" :outcome :unsupported :tier 1))
  :status :verified)

(verification :behaviour xterm-queries/queries/xtgettcap-rejects-unknown-capability
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, DCS + q Pt ST: 'DCS 0 + r ST for invalid requests'; an invalid name ends processing of the list.")
  :cross-suite ((:suite :esctest2 :where "escutil.py GetIndexedColors falls back to 16 colours on an unexpected reply; the invalid form itself is not asserted" :agrees :not-covered)
                (:suite :vttest :where "no XTGETTCAP test" :agrees :not-covered)
                (:suite :libvterm :where "doc/seqs.txt, Unimplemented sequences: XTGETTCAP; no unknown-capability reply test in t/" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T222059Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T135653Z-63eb/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T135653Z-63eb/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T222101Z" :outcome :unsupported :tier 1 :superseded-by "references/2026-11-20T212655Z-e987/run")
              (:subject :ghostty-vt :run "references/2026-11-20T212655Z-e987/run" :outcome :unsupported :tier 1))
  :status :verified)

(verification :behaviour xterm-queries/queries/xtreportsgr-reports-common-attributes
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, CSI Pt ; Pl ; Pb ; Pr # |: 'The response is an SGR sequence which contains the attributes which are common to all cells in a rectangle.' The leading 0 in the expected replies is xterm's, as noted.")
  :cross-suite ((:suite :esctest2 :where "no XTREPORTSGR test" :agrees :not-covered)
                (:suite :vttest :where "no XTREPORTSGR test" :agrees :not-covered)
                (:suite :libvterm :where "doc/seqs.txt, Unimplemented sequences: XTREPORTSGR; no matching test in t/" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T222059Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T135653Z-63eb/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T135653Z-63eb/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T222101Z" :outcome :unsupported :tier 1 :superseded-by "references/2026-11-20T212655Z-e987/run")
              (:subject :ghostty-vt :run "references/2026-11-20T212655Z-e987/run" :outcome :unsupported :tier 1))
  :status :verified)

(verification :behaviour xterm-queries/checksum/xtchecksum-bit-one-stops-negation
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, CSI Ps # y: 'The bits of Ps modify the calculation', bit 0 'do not negate the result'; xterm.man checksumExtension lists the same bits and says the default 0 matches DEC's terminals. DECRQCRA reply shape DCS Pi ! ~ xxxx ST confirmed.")
  :cross-suite ((:suite :esctest2 :where "escutil.py AssertScreenCharsInRectEqual: with --xterm-checksum below 279 the single-cell checksum is read as 0x10000 minus the reply, i.e. the default recipe negates; later xterms are driven with the extension bits set" :agrees t)
                (:suite :vttest :where "no XTCHECKSUM test" :agrees :not-covered)
                (:suite :libvterm :where "no DECRQCRA" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T222059Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T135653Z-63eb/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T135653Z-63eb/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T222101Z" :outcome :unsupported :tier 1 :superseded-by "references/2026-11-20T212655Z-e987/run")
              (:subject :ghostty-vt :run "references/2026-11-20T212655Z-e987/run" :outcome :unsupported :tier 1))
  :status :verified)
