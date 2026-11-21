;; Verification records for xterm-winops, written by V8 on 2026-11-15 (m2-design.org 5.4).
;; :reference entries come from `bin/ttest verify --from-runs` over the reference runs listed in
;; private-docs/m2-jobs/xterm-verification.org; xterm-420 is the reference, ghostty-vt the cross-check.

(verification :behaviour xterm-winops/winops/xtwinops-18-reports-text-area-in-characters
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, XTWINOPS Ps = 18: 'Report the size of the text area in characters. Result is CSI 8 ; height ; width t'. Origin Sun shelltool per the ctlseqs history table (CSI 18 t: Sun yes).")
  :cross-suite ((:suite :esctest2 :where "escutil.py GetScreenSize: CSI 18 t answered CSI 8 ; rows ; cols t, used by most tests" :agrees t)
                (:suite :vttest :where "no 18 t test" :agrees :not-covered)
                (:suite :libvterm :where "no window operations" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T200405Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131619Z-5e6f/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T131619Z-5e6f/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T200417Z" :outcome :unsupported :tier 1 :superseded-by "references/2026-11-19T004352Z-717d/xterm")
  (:subject :ghostty-vt :run "references/2026-11-19T004352Z-717d/xterm" :outcome :unsupported :tier 1))
  :status :verified-provisional)

(verification :behaviour xterm-winops/winops/xtwinops-19-reports-screen-in-characters
  :source-audit (:date "2026-11-15" :agent "V8 (GPT-6.1-sol, independent re-audit)" :result :tightened
                 :notes "ctlseqs, XTWINOPS Ps = 19: 'Report the size of the screen in characters. Result is CSI 9 ; height ; width t'; history table: xterm only. :you-should-see named the 640 by 480 display of another harness; the reference runs use a 1280 by 1024 Xvfb and xterm answers 78 rows by 213 columns, so the sentence now says that. Independent re-audit removed the unsupported requirement that the display dimensions be at least the window dimensions: ctlseqs specifies the reported display size, not a bound relative to the window. The demo now describes the display and font without that bound.")
  :cross-suite ((:suite :esctest2 :where "escutil.py GetDisplaySize: CSI 19 t answered CSI 9 ; rows ; cols t" :agrees t)
                (:suite :vttest :where "no 19 t test" :agrees :not-covered)
                (:suite :libvterm :where "no window operations" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T200405Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131619Z-5e6f/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T131619Z-5e6f/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T200417Z" :outcome :unsupported :tier 1 :superseded-by "references/2026-11-19T004352Z-717d/xterm")
  (:subject :ghostty-vt :run "references/2026-11-19T004352Z-717d/xterm" :outcome :unsupported :tier 1))
  :status :verified)

(verification :behaviour xterm-winops/winops/xtwinops-14-16-report-pixel-sizes
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, XTWINOPS Ps = 14: 'Report xterm text area size in pixels. Result is CSI 4 ; height ; width t'; Ps = 16: 'Report xterm character cell size in pixels. Result is CSI 6 ; height ; width t'. History table: 14 Sun, 16 xterm only, as the note says. The 312 by 480 and 13 by 6 figures match the reference run.")
  :cross-suite ((:suite :esctest2 :where "escutil.py GetWindowSizePixels asserts the first parameter is 4; GetCharSizePixels asserts it is 6" :agrees t)
                (:suite :vttest :where "no 14/16 t test" :agrees :not-covered)
                (:suite :libvterm :where "no window operations" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T200405Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131619Z-5e6f/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T131619Z-5e6f/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T200417Z" :outcome :unsupported :tier 1 :superseded-by "references/2026-11-19T004352Z-717d/xterm")
  (:subject :ghostty-vt :run "references/2026-11-19T004352Z-717d/xterm" :outcome :unsupported :tier 1))
  :status :verified-provisional)

(verification :behaviour xterm-winops/winops/xtwinops-11-reports-window-state
  :source-audit (:date "2026-11-15" :agent "V8 (Claude, verification job; independent of E8)" :result :confirmed
                 :notes "ctlseqs, XTWINOPS Ps = 11: 'If the xterm window is non-iconified, it returns CSI 1 t. If the xterm window is iconified, it returns CSI 2 t.' History table: Sun yes.")
  :cross-suite ((:suite :esctest2 :where "escutil.py GetIsIconified asserts the parameter is 1 or 2; tests/xterm_winops.py test_XtermWinops_IconifyDeiconfiy expects 1 after de-iconifying" :agrees t)
                (:suite :vttest :where "no 11 t test" :agrees :not-covered)
                (:suite :libvterm :where "no window operations" :agrees :not-covered))
  :reference ((:subject :xterm-420 :run "run-2026-11-15T200405Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T131619Z-5e6f/run")
              (:subject :xterm-420 :run "pairs/2026-11-21T131619Z-5e6f/run" :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T200417Z" :outcome :unsupported :tier 1 :superseded-by "references/2026-11-19T004352Z-717d/xterm")
  (:subject :ghostty-vt :run "references/2026-11-19T004352Z-717d/xterm" :outcome :unsupported :tier 1))
  :status :verified-provisional)
