;; Verification records for xterm-title, written by V8 on 2026-11-15 (m2-design.org 5.4).
;; :reference entries come from `bin/ttest verify --from-runs` over the reference runs listed in
;; private-docs/m2-jobs/xterm-verification.org; xterm-420 is the reference, ghostty-vt the cross-check.

(verification :behaviour xterm-title/title/osc-two-sets-window-title
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, OSC Ps ; Pt ST, Ps = 2 'Change Window Title to Pt'; XTWINOPS Ps = 21 'Report xterm window's title. Result is OSC l label ST'. History table: OSC 2 and CSI 21 t are CDE dtterm's. xterm.man allowWindowOps gates the report, as noted.")
  :cross-suite ((:suite :esctest2 :where "tests/xterm_winops.py test_XtermWinops_ReportWindowLabel: OSC 2 then CSI 21 t reports the same string (escutil GetWindowTitle reads OSC l)" :agrees t)
                (:suite :vttest :where "xterm.c sets titles with OSC 0 only and does not read them back" :agrees :not-covered)
                (:suite :libvterm :where "t/18state_termprops.test: OSC 2 sets the title property; no report" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T222105Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T140054Z-13ea/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T140054Z-13ea/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T222106Z" :outcome :unsupported :tier 1 :superseded-by "references/2026-11-19T004403Z-cb07/xterm-title")
  (:subject :ghostty-vt :run "references/2026-11-19T004403Z-cb07/xterm-title" :outcome :unsupported :tier 1))
  :status :verified-provisional)

(verification :behaviour xterm-title/title/osc-zero-sets-title-and-icon-label
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, OSC Ps ; Pt ST, Ps = 0 'Change Icon Name and Window Title to Pt'; XTWINOPS Ps = 20 'Report xterm window's icon label. Result is OSC L label ST', Ps = 21 as above. History table: CDE dtterm.")
  :cross-suite ((:suite :esctest2 :where "tests/xterm_winops.py test_XtermWinops_PushIconAndWindow_PopIconAndWindow: after OSC 0 both CSI 20 t and CSI 21 t report the string" :agrees t)
                (:suite :vttest :where "xterm.c sets OSC 0 but does not read back" :agrees :not-covered)
                (:suite :libvterm :where "no icon label" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T222105Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T140054Z-13ea/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T140054Z-13ea/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T222106Z" :outcome :unsupported :tier 1 :superseded-by "references/2026-11-19T004403Z-cb07/xterm-title")
  (:subject :ghostty-vt :run "references/2026-11-19T004403Z-cb07/xterm-title" :outcome :unsupported :tier 1))
  :status :verified-provisional)

(verification :behaviour xterm-title/title/title-stack-push-and-pop
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, XTWINOPS Ps = 22 ; 0 'Save xterm icon and window title on stack', Ps = 23 ; 0 'Restore xterm icon and window title from stack'; history table: xterm only.")
  :cross-suite ((:suite :esctest2 :where "tests/xterm_winops.py test_XtermWinops_PushIconAndWindow_PopIconAndWindow: push, change both titles, pop, the saved titles are reported again" :agrees t)
                (:suite :vttest :where "xterm.c tst_XTTITLEPOS pushes with 22;0 t and pops with 23;0 t but observes the stack depth through CSI # S, not the title" :agrees :not-covered)
                (:suite :libvterm :where "no title stack" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T222105Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T140054Z-13ea/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T140054Z-13ea/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T222106Z" :outcome :unsupported :tier 1 :superseded-by "references/2026-11-19T004403Z-cb07/xterm-title")
  (:subject :ghostty-vt :run "references/2026-11-19T004403Z-cb07/xterm-title" :outcome :unsupported :tier 1))
  :status :verified)

(verification :behaviour xterm-title/title/xtsmtitle-reports-title-in-hexadecimal
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :tightened
                 :notes "ctlseqs, CSI > Pm t (XTSMTITLE) Ps = 1 'Query window/icon labels using hexadecimal'; CSI > Pm T (XTRMTITLE) 'Normally, reset disables the feature'; DECRQSS selector '> Pm t -> XTSMTITLE (xterm)' with the reply 'replacing the Pt with the corresponding CSI string'. The 1/0 answer form in the description is xterm's (misc.c), not ctlseqs'; a note now says so.")
  :cross-suite ((:suite :esctest2 :where "tests/sm_title.py test_SMTitle_SetUTF8QueryHex: with query-hex set, a title set to ab is reported as 6162" :agrees t)
                (:suite :vttest :where "xterm.c rpt_XTSMTITLE: sets each title mode with CSI > n t, asks DECRQSS > n t, resets with CSI > n T and asks again (interactive display of the replies)" :agrees t)
                (:suite :libvterm :where "no title modes" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T222105Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T140054Z-13ea/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T140054Z-13ea/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T222106Z" :outcome :unsupported :tier 1 :superseded-by "references/2026-11-19T004403Z-cb07/xterm-title")
  (:subject :ghostty-vt :run "references/2026-11-19T004403Z-cb07/xterm-title" :outcome :unsupported :tier 1))
  :status :verified)
