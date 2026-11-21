
(verification :behaviour kitty/sgr/sgr-221-resets-only-bold
  :source-audit (:date "2026-11-16" :agent "V8 (GPT-6-astra; independent verification)" :result :confirmed
                 :notes "Independently retrieved kitty miscellaneous protocol extensions, Independent control of bold and faint SGR properties, 2026-11-16 (SHA256 c5ff0cee1900a93d95613db7d50e36082696601b9812a248a8a62828abc8ca2d). SGR 221 and 222 reset bold and faint independently. DECRQSS 0;22;2 and 0;22;1 are equivalent reset-then-reapply spellings, not permission to retain both properties. Numeric state and visible appearance remain separate.")
  :cross-suite ((:suite :libvterm :where "doc/seqs.txt: Graphic Renditions lists standard resets, not SGR 221/222" :agrees :not-covered :notes "A documentation omission is not an implementation failure. Actual libghostty-vt cross-check failures are retained below."))
  :reference ((:subject :kitty :run "references/2026-11-16T172317Z-ebf9/kitty-221-retry" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T214055Z-a7e5/run")
              (:subject :kitty :run "references/2026-11-16T172317Z-ebf9/kitty-221-retry.lisp.repeat" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T214055Z-a7e5/run.lisp.repeat")
              (:subject :kitty :run "references/2026-11-16T171853Z-8e30/kitty-sgr-221-resets-only-bold-scored" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T214055Z-a7e5/run")
              (:subject :kitty :run "references/2026-11-16T171853Z-8e30/kitty-sgr-221-resets-only-bold-scored.lisp.repeat" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T214055Z-a7e5/run.lisp.repeat")
              (:subject :ghostty-vt :run "references/2026-11-16T172228Z-62fe/selected-library-kitty-sgr-sgr-221-resets-only-bold-demo" :outcome :fail :tier 1 :superseded-by "references/2026-11-20T203001Z-b65d/run")
              (:subject :ghostty-vt :run "references/2026-11-16T172228Z-cc77/selected-library-kitty-sgr-sgr-221-resets-only-bold-scored" :outcome :fail :tier 1 :superseded-by "references/2026-11-20T203001Z-b65d/run")
              (:subject :ghostty-vt :run "references/2026-11-20T203001Z-b65d/run" :outcome :fail :tier 1)
              (:subject :kitty :run "pairs/2026-11-17T100542Z-2de7/run" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T214055Z-a7e5/run")
              (:subject :kitty :run "pairs/2026-11-17T100542Z-2de7/run.lisp.repeat" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T214055Z-a7e5/run.lisp.repeat")
              (:subject :kitty :run "pairs/2026-11-20T214055Z-a7e5/run" :outcome :pass :tier 1)
              (:subject :kitty :run "pairs/2026-11-20T214055Z-a7e5/run.lisp.repeat" :outcome :pass :tier 1))
  :status :verified
  :notes "Native kitty state cases pass; libghostty-vt retains both bold and faint and fails. Native paired images were reviewed separately. The native kitty reference passes. The independent library discrepancy is retained; it does not define kitty rendition semantics.")

(verification :behaviour kitty/sgr/sgr-222-resets-only-faint
  :source-audit (:date "2026-11-16" :agent "V8 (GPT-6-astra; independent verification)" :result :confirmed
                 :notes "Independently retrieved kitty miscellaneous protocol extensions, Independent control of bold and faint SGR properties, 2026-11-16 (SHA256 c5ff0cee1900a93d95613db7d50e36082696601b9812a248a8a62828abc8ca2d). SGR 221 and 222 reset bold and faint independently. DECRQSS 0;22;2 and 0;22;1 are equivalent reset-then-reapply spellings, not permission to retain both properties. Numeric state and visible appearance remain separate.")
  :cross-suite ((:suite :libvterm :where "doc/seqs.txt: Graphic Renditions lists standard resets, not SGR 221/222" :agrees :not-covered :notes "A documentation omission is not an implementation failure. Actual libghostty-vt cross-check failures are retained below."))
  :reference ((:subject :kitty :run "references/2026-11-16T172048Z-c666/kitty-sgr-222-resets-only-faint-demo" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T214055Z-a7e5/run")
              (:subject :kitty :run "references/2026-11-16T172048Z-c666/kitty-sgr-222-resets-only-faint-demo.lisp.repeat" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T214055Z-a7e5/run.lisp.repeat")
              (:subject :kitty :run "references/2026-11-16T172025Z-dad5/kitty-sgr-222-resets-only-faint-scored" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T214055Z-a7e5/run")
              (:subject :kitty :run "references/2026-11-16T172025Z-dad5/kitty-sgr-222-resets-only-faint-scored.lisp.repeat" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T214055Z-a7e5/run.lisp.repeat")
              (:subject :ghostty-vt :run "references/2026-11-16T172228Z-c3b2/selected-library-kitty-sgr-sgr-222-resets-only-faint-demo" :outcome :fail :tier 1 :superseded-by "references/2026-11-20T203001Z-b65d/run")
              (:subject :ghostty-vt :run "references/2026-11-16T172228Z-470d/selected-library-kitty-sgr-sgr-222-resets-only-faint-scored" :outcome :fail :tier 1 :superseded-by "references/2026-11-20T203001Z-b65d/run")
              (:subject :ghostty-vt :run "references/2026-11-20T203001Z-b65d/run" :outcome :fail :tier 1)
              (:subject :kitty :run "pairs/2026-11-17T100542Z-2de7/run" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T214055Z-a7e5/run")
              (:subject :kitty :run "pairs/2026-11-17T100542Z-2de7/run.lisp.repeat" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-20T214055Z-a7e5/run.lisp.repeat")
              (:subject :kitty :run "pairs/2026-11-20T214055Z-a7e5/run" :outcome :pass :tier 1)
              (:subject :kitty :run "pairs/2026-11-20T214055Z-a7e5/run.lisp.repeat" :outcome :pass :tier 1))
  :status :verified
  :notes "Native kitty state cases pass; libghostty-vt retains both bold and faint and fails. Native paired images were reviewed separately. The native kitty reference passes. The independent library discrepancy is retained; it does not define kitty rendition semantics.")
