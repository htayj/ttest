(verification :behaviour dec-vt220/edit/ich-leaves-cursor-in-place
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V4" :result :confirmed
                 :notes "VT220 RM 4.11 ICH explicitly leaves the cursor at the first inserted blank; STD 070 p. 5-142 Note 3 agrees. ECMA-48 8.3.64 instead specifies line home, so this concrete DEC rule remains at Level 2.")
  :cross-suite ((:suite :esctest2 :where "tests/: no direct assertion for this specific rule found" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule.")
                (:suite :vttest :where "reset.c tst_DECSTR and VT220/VT320 menus: no direct assertion for this specific rule" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule.")
                (:suite :libvterm :where "t/13state_edit.test, ICH" :agrees t :notes "ICH leaves the active position unchanged."))
  :reference ((:subject :xterm-220 :run "run-2026-11-15T221135Z" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220 :run "pairs/2026-11-21T194936Z-e88f/run" :max-level 2 :outcome :pass :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-15T221217Z" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T212450Z-9e17/run")
              (:subject :xterm-220-8bit :run "pairs/2026-11-21T212450Z-9e17/run" :max-level 2 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221254Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221141Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :pass :tier 1))
  :status :verified
  :notes "Retained the independently source-confirmed rule. Stand-in evidence is capped at verified-provisional (Q1); no DEC firmware reference is available.")

(verification :behaviour dec-vt220/edit/ich-zero-parameter-inserts-one
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V4" :result :tightened
                 :notes "VT220 RM 4.11 ICH explicitly equates parameters 0 and 1; STD 070 p. 5-142 agrees. ECMA-48 8.3.64 only supplies the omitted default.")
  :cross-suite ((:suite :esctest2 :where "tests/: no direct assertion for this specific rule found" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule.")
                (:suite :vttest :where "reset.c tst_DECSTR and VT220/VT320 menus: no direct assertion for this specific rule" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule.")
                (:suite :libvterm :where "t/: no direct assertion for this specific rule found" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule."))
  :reference ((:subject :xterm-220 :run "run-2026-11-15T221135Z" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-15T221217Z" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221254Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221141Z" :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :pass :tier 2))
  :status :verified
  :notes "Added the inherited ICH content assumption. M2c-1 adds a separate checksum alternative: the uncapped xterm-420 observer now passes. Planned Level 2 runs remain unobservable, while ghostty-vt passes.")

(verification :behaviour dec-vt220/erase/decsed-skips-protected-cells
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V4" :result :confirmed
                 :notes "VT220 RM 4.12 DECSED and 4.9.2 DECSCA define inclusive ranges 0/1/2 and preserve protected text; STD 070 p. 5-162 and VT510 DECSED agree.")
  :cross-suite ((:suite :esctest2 :where "tests/decsed.py test_DECSED_0_Protection, test_DECSED_1_Protection, test_DECSED_2_Protection" :agrees t :notes "Protected characters survive selective screen erase.")
                (:suite :vttest :where "vt220.c tst_DECSCA_selective" :agrees t :notes "The protected-area display leaves protected text visible.")
                (:suite :libvterm :where "t/65screen_protect.test, Selective erase" :agrees t :notes "The protected middle character remains."))
  :reference ((:subject :xterm-220 :run "run-2026-11-15T221135Z" :max-level 2 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220 :run "pairs/2026-11-21T194936Z-e88f/run" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-15T221217Z" :max-level 2 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T212450Z-9e17/run")
              (:subject :xterm-220-8bit :run "pairs/2026-11-21T212450Z-9e17/run" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221254Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221141Z" :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :pass :tier 2))
  :status :verified
  :notes "Retained the independently source-confirmed rule. Stand-in evidence is capped at verified-provisional (Q1); no DEC firmware reference is available.")

(verification :behaviour dec-vt220/erase/decsel-skips-protected-cells
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V4" :result :confirmed
                 :notes "VT220 RM 4.12 DECSEL and 4.9.2 DECSCA define inclusive line ranges 0/1/2; STD 070 p. 5-159 and VT510 DECSEL agree.")
  :cross-suite ((:suite :esctest2 :where "tests/decsel.py test_DECSEL_0_Protection, test_DECSEL_1_Protection, test_DECSEL_2_Protection" :agrees t :notes "Only unprotected positions in the selected line range are erased.")
                (:suite :vttest :where "vt220.c tst_DECSCA_selective" :agrees t :notes "Selective line erase preserves protected text.")
                (:suite :libvterm :where "t/13state_edit.test, SEL" :agrees t :notes "Selective erasing is bounded to the active line."))
  :reference ((:subject :xterm-220 :run "run-2026-11-15T221135Z" :max-level 2 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220 :run "pairs/2026-11-21T194936Z-e88f/run" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-15T221217Z" :max-level 2 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T212450Z-9e17/run")
              (:subject :xterm-220-8bit :run "pairs/2026-11-21T212450Z-9e17/run" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221254Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221141Z" :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :pass :tier 2))
  :status :verified
  :notes "Retained the independently source-confirmed rule. Stand-in evidence is capped at verified-provisional (Q1); no DEC firmware reference is available.")

(verification :behaviour dec-vt220/erase/ed-and-el-ignore-protection
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V4" :result :confirmed
                 :notes "VT220 RM 4.9.2 limits DECSCA protection to DECSEL/DECSED. STD 070 ED p. 5-156 and EL p. 5-154 clear every position in range without a protection test; VT510 DECSCA agrees.")
  :cross-suite ((:suite :esctest2 :where "tests/: no direct assertion for this specific rule found" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule.")
                (:suite :vttest :where "vt220.c tst_DECSCA_edit_line" :agrees t :notes "Ordinary ED/EL remove protected text.")
                (:suite :libvterm :where "t/65screen_protect.test, Non-selective erase" :agrees t :notes "Ordinary erase removes the protected character too."))
  :reference ((:subject :xterm-220 :run "run-2026-11-15T221135Z" :max-level 2 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220 :run "pairs/2026-11-21T194936Z-e88f/run" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-15T221217Z" :max-level 2 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T212450Z-9e17/run")
              (:subject :xterm-220-8bit :run "pairs/2026-11-21T212450Z-9e17/run" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221254Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221141Z" :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :pass :tier 2))
  :status :verified
  :notes "Retained the independently source-confirmed rule. Stand-in evidence is capped at verified-provisional (Q1); no DEC firmware reference is available.")

(verification :behaviour dec-vt220/erase/decsc-saves-protection-state
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V4" :result :confirmed
                 :notes "VT220 RM 4.7 DECSC explicitly saves selective-erase state; Table 4-10 and STD 070 p. 5-187 corroborate the saved attribute and DECRC restoration.")
  :cross-suite ((:suite :esctest2 :where "tests/: no direct assertion for this specific rule found" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule.")
                (:suite :vttest :where "reset.c tst_DECSTR and VT220/VT320 menus: no direct assertion for this specific rule" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule.")
                (:suite :libvterm :where "t/: no direct assertion for this specific rule found" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule."))
  :reference ((:subject :xterm-220 :run "run-2026-11-15T221135Z" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-15T221217Z" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221254Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221141Z" :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :pass :tier 2))
  :status :verified
  :notes "Retained the independently source-confirmed rule. Stand-in evidence is capped at verified-provisional (Q1); no DEC firmware reference is available.")

(verification :behaviour dec-vt220/erase/selective-erase-leaves-cursor-in-place
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V4" :result :confirmed
                 :notes "VT220 RM 4.12 explicitly says erasing does not change cursor position. STD 070 DECSEL/DECSED describe changes to display positions, not the active position.")
  :cross-suite ((:suite :esctest2 :where "tests/: no direct assertion for this specific rule found" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule.")
                (:suite :vttest :where "reset.c tst_DECSTR and VT220/VT320 menus: no direct assertion for this specific rule" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule.")
                (:suite :libvterm :where "t/13state_edit.test, SEL and SED" :agrees t :notes "All three parameter values preserve the cursor."))
  :reference ((:subject :xterm-220 :run "run-2026-11-15T221135Z" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220 :run "pairs/2026-11-21T194936Z-e88f/run" :max-level 2 :outcome :pass :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-15T221217Z" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T212450Z-9e17/run")
              (:subject :xterm-220-8bit :run "pairs/2026-11-21T212450Z-9e17/run" :max-level 2 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221254Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221141Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :pass :tier 1))
  :status :verified
  :notes "Retained the independently source-confirmed rule. Stand-in evidence is capped at verified-provisional (Q1); no DEC firmware reference is available.")

(verification :behaviour dec-vt220/erase/ech-leaves-cursor-in-place
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V4" :result :confirmed
                 :notes "VT220 RM 4.12 ECH and STD 070 p. 5-152 explicitly preserve the active position. ECMA-48 8.3.38 describes the erased positions but does not supply this explicit DEC cursor rule.")
  :cross-suite ((:suite :esctest2 :where "tests/: no direct assertion for this specific rule found" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule.")
                (:suite :vttest :where "reset.c tst_DECSTR and VT220/VT320 menus: no direct assertion for this specific rule" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule.")
                (:suite :libvterm :where "t/13state_edit.test, ECH" :agrees t :notes "Default and explicit counts preserve the cursor."))
  :reference ((:subject :xterm-220 :run "run-2026-11-15T221135Z" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220 :run "pairs/2026-11-21T194936Z-e88f/run" :max-level 2 :outcome :pass :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-15T221217Z" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T212450Z-9e17/run")
              (:subject :xterm-220-8bit :run "pairs/2026-11-21T212450Z-9e17/run" :max-level 2 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221254Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221141Z" :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :pass :tier 2))
  :status :verified
  :notes "Retained the independently source-confirmed rule. Stand-in evidence is capped at verified-provisional (Q1); no DEC firmware reference is available.")

(verification :behaviour dec-vt220/erase/ech-zero-parameter-erases-one
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V4" :result :tightened
                 :notes "VT220 RM 4.12 ECH explicitly equates 0 and 1; STD 070 p. 5-152 and VT510 ECH Parameters agree. ECMA-48 8.3.38 supplies only the omitted default.")
  :cross-suite ((:suite :esctest2 :where "tests/: no direct assertion for this specific rule found" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule.")
                (:suite :vttest :where "reset.c tst_DECSTR and VT220/VT320 menus: no direct assertion for this specific rule" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule.")
                (:suite :libvterm :where "t/: no direct assertion for this specific rule found" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule."))
  :reference ((:subject :xterm-220 :run "run-2026-11-15T221135Z" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-15T221217Z" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221254Z" :outcome :pass :tier 2 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T221141Z" :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :pass :tier 2))
  :status :verified
  :notes "Added the inherited ECH content assumption; did not make the independent cursor-side rule depend on a grid route.")

(verification :behaviour dec-vt220/level/decscl-performs-soft-reset
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V4" :result :tightened
                 :notes "VT220 RM 4.5 explicitly says DECSCL performs a soft reset; STD 070 DECSCL Note 3 p. 22 agrees. VT510 DECSCL says hard reset. The tested origin and margin defaults are common to both readings.")
  :cross-suite ((:suite :esctest2 :where "tests/: no direct assertion for this specific rule found" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule.")
                (:suite :vttest :where "reset.c tst_DECSTR and VT220/VT320 menus: no direct assertion for this specific rule" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule.")
                (:suite :libvterm :where "t/: no direct assertion for this specific rule found" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule."))
  :reference ((:subject :xterm-220 :run "run-2026-11-15T221135Z" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220 :run "pairs/2026-11-21T194936Z-e88f/run" :max-level 2 :outcome :pass :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-15T221217Z" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T212450Z-9e17/run")
              (:subject :xterm-220-8bit :run "pairs/2026-11-21T212450Z-9e17/run" :max-level 2 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221254Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :fail :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221141Z" :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :pass :tier 2))
  :status :verified-provisional
  :notes "Put the origin manual first and made its location precise. The test does not establish whether the screen clears; later-manual reset wording remains a documented difference.")

(verification :behaviour dec-vt220/level/decscl-ignores-unsupported-level
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V4" :result :tightened
                 :notes "STD 070 DECSCL Note 4 p. 22 explicitly ignores unsupported levels; its algorithm returns before resetting for an unknown first parameter. VT220 RM 4.3 supplies levels 61 and 62, not the unsupported-parameter rule; ctlseqs only lists implemented levels.")
  :cross-suite ((:suite :esctest2 :where "tests/: no direct assertion for this specific rule found" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule.")
                (:suite :vttest :where "reset.c tst_DECSTR and VT220/VT320 menus: no direct assertion for this specific rule" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule.")
                (:suite :libvterm :where "t/: no direct assertion for this specific rule found" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule."))
  :reference ((:subject :xterm-220 :run "run-2026-11-15T221135Z" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220 :run "pairs/2026-11-21T194936Z-e88f/run" :max-level 2 :outcome :pass :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-15T221217Z" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T212450Z-9e17/run")
              (:subject :xterm-220-8bit :run "pairs/2026-11-21T212450Z-9e17/run" :max-level 2 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221254Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220" :historical-only "dec-vt220/level/decscl-ignores-unsupported-level#keeps-origin-mode: unobservable (assumes dec-vt220/level/decscl-performs-soft-reset, which came out fail); unchanged pinned library prerequisite/detection blocks the authored cases. Reopen only with a demonstrated observer error or an independently reviewed scope change.")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221141Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :pass :tier 1))
  :status :verified-provisional
  :notes "Corrected origin to dec-std-070, the earliest cited source explicitly specifying this rule. Home and Level 2 remain dec-vt220 under the newest-function rule. Kept the working-DECSCL assumption.")

(verification :behaviour dec-vt220/level/decstr-ignored-at-level-one
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V4" :result :confirmed
                 :notes "VT220 RM 4.18.1 explicitly ignores DECSTR in VT100 and VT52 modes; STD 070 DECSTR Note b p. 32 agrees. VT220 RM 4.3 supplies DECSCL 61.")
  :cross-suite ((:suite :esctest2 :where "tests/: no direct assertion for this specific rule found" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule.")
                (:suite :vttest :where "reset.c tst_DECSTR and VT220/VT320 menus: no direct assertion for this specific rule" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule.")
                (:suite :libvterm :where "t/: no direct assertion for this specific rule found" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule."))
  :reference ((:subject :xterm-220 :run "run-2026-11-15T221135Z" :max-level 2 :outcome :fail :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220 :run "pairs/2026-11-21T194936Z-e88f/run" :max-level 2 :outcome :fail :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-15T221217Z" :max-level 2 :outcome :fail :tier 1 :superseded-by "pairs/2026-11-21T212450Z-9e17/run")
              (:subject :xterm-220-8bit :run "pairs/2026-11-21T212450Z-9e17/run" :max-level 2 :outcome :fail :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221254Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220" :historical-only "dec-vt220/level/decstr-ignored-at-level-one#keeps-origin-mode: unobservable (assumes dec-vt220/level/decscl-performs-soft-reset, which came out fail); unchanged pinned library prerequisite/detection blocks the authored cases. Reopen only with a demonstrated observer error or an independently reviewed scope change.")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221141Z" :outcome :fail :tier 1 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :fail :tier 1))
  :status :draft
  :notes "Both xterm stand-ins execute DECSTR at Level 1 and fail. Ghostty is unobservable because its required reset assumptions fail. No passing reference was invented.")

(verification :behaviour dec-vt220/level/c1-csi-byte-starts-control-sequence
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V4" :result :confirmed
                 :notes "VT220 RM Table 4-2 lists CSI byte 9/11; 4.3 says the eighth bit is significant in VT200 mode; 4.5 explicitly accepts either C1 form in either VT200 mode.")
  :cross-suite ((:suite :esctest2 :where "tests/: no direct assertion for this specific rule found" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule.")
                (:suite :vttest :where "reset.c tst_DECSTR and VT220/VT320 menus: no direct assertion for this specific rule" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule.")
                (:suite :libvterm :where "t/: no direct assertion for this specific rule found" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule."))
  :reference ((:subject :xterm-220 :run "run-2026-11-16T010752Z" :outcome :not-applicable :tier 1 :historical-only "not-applicable before execution: subject :input-encoding :utf-8 vs behaviour :encoding-axis :8-bit (§A2-xterm-220--dec-vt220-x)")
              (:subject :xterm-220-8bit :run "run-2026-11-16T011852Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T221141Z-bace/run")
              (:subject :xterm-220-8bit :run "pairs/2026-11-21T221141Z-bace/run" :outcome :pass :tier 1))
  :status :verified-provisional
  :notes "Final-run review: all three cases pass on the explicitly eight-bit companion; the inspected demo places the star correctly and reports row 6, column 41. UTF-8 subjects now honor the declared input axis and do not execute isolated C1 bytes as a conformance test. Fixed sequence and cursor expectations are unchanged.")

(verification :behaviour dec-vt220/modes/dectcem-is-a-mode
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V4" :result :tightened
                 :notes "VT220 RM 4.6.7, STD 070 p. 5-21 and VT510 DECTCEM agree on set=visible/reset=invisible. DECRQM is a later observer, not a VT220 requirement.")
  :cross-suite ((:suite :esctest2 :where "tests/decrqm.py test_DECRQM_DEC_DECTCEM" :agrees t :notes "The mode round-trip is checked at Level 3.")
                (:suite :vttest :where "vt220.c tst_DECTCEM" :agrees t :notes "The visual cursor toggle agrees; this is not a pixel assertion in ttest.")
                (:suite :libvterm :where "t/: no direct assertion for this specific rule found" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule."))
  :reference ((:subject :xterm-220 :run "run-2026-11-15T221135Z" :max-level 2 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220 :run "pairs/2026-11-21T194936Z-e88f/run" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-15T221217Z" :max-level 2 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T212450Z-9e17/run")
              (:subject :xterm-220-8bit :run "pairs/2026-11-21T212450Z-9e17/run" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221254Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221141Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :pass :tier 1))
  :status :verified
  :notes "Corrected the human instructions: no report on a genuine VT220 is not a hiding failure. Promotion concerns the recorded mode state only; physical cursor rendering remains outside the scored check.")

(verification :behaviour dec-vt220/modes/decnrcm-is-a-mode
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V4" :result :tightened
                 :notes "VT220 RM 4.6.19 and VT510 DECNRCM specify national/multinational selection. STD 070 p. 5-126 Note 3 permits ignoring the sequence for North American and Dutch dialects, so the unconditional report round-trip is insufficient for those configurations.")
  :cross-suite ((:suite :esctest2 :where "tests/decrqm.py test_DECRQM_DEC_DECNRCM" :agrees :resolved :notes "The suite checks a modifiable mode at Level 3. STD 070 permits ignoring the sequence for North American/Dutch dialects; retain draft until the harness selects a suitable dialect and observes glyphs.")
                (:suite :vttest :where "reset.c tst_DECSTR and VT220/VT320 menus: no direct assertion for this specific rule" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule.")
                (:suite :libvterm :where "t/: no direct assertion for this specific rule found" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule."))
  :reference ((:subject :xterm-220 :run "run-2026-11-15T221135Z" :max-level 2 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220 :run "pairs/2026-11-21T194936Z-e88f/run" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-15T221217Z" :max-level 2 :outcome :unobservable :tier 1 :superseded-by "pairs/2026-11-21T212450Z-9e17/run")
              (:subject :xterm-220-8bit :run "pairs/2026-11-21T212450Z-9e17/run" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221254Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :fail :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221141Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :pass :tier 1))
  :status :draft
  :notes "Added the keyboard-dialect exception and removed the claim that an unavailable report proves failure. The demo draws no alphabet sample. An uncapped stand-in pass alone does not resolve this precondition.")

(verification :behaviour dec-vt220/reports/da2-reply-shape
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V4" :result :confirmed
                 :notes "VT220 RM 4.17.1.2 gives CSI > 1 ; Pv ; Po c. STD 070 DA2 p. 24 permits a variable number of option parameters after model and revision; VT510 DA2 and ctlseqs supply model-specific examples.")
  :cross-suite ((:suite :esctest2 :where "tests/da2.py test_DA2_NoParameter and test_DA2_0" :agrees :resolved :notes "The suite requires exactly three parameters and model/version-specific values. STD 070 explicitly permits variable additional option parameters, so this inherited rule checks only its generic shape.")
                (:suite :vttest :where "reports.c tst_DA_2" :agrees :resolved :notes "The suite parses three numbers. The generic architecture permits variable option counts, while the VT220 concrete example has three. Model-specific values are not this rule.")
                (:suite :libvterm :where "t/: no direct assertion for this specific rule found" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule."))
  :reference ((:subject :xterm-220 :run "run-2026-11-15T221135Z" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220 :run "pairs/2026-11-21T194936Z-e88f/run" :max-level 2 :outcome :pass :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-15T221217Z" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T212450Z-9e17/run")
              (:subject :xterm-220-8bit :run "pairs/2026-11-21T212450Z-9e17/run" :max-level 2 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221254Z" :outcome :pass :tier 1 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221141Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :pass :tier 1))
  :status :verified
  :notes "Retained the independently source-confirmed rule. Stand-in evidence is capped at verified-provisional (Q1); no DEC firmware reference is available.")

(verification :behaviour dec-vt220/reports/dsr-printer-status-answered
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V4" :result :confirmed
                 :notes "VT220 RM 4.17.2 DSR Printer Port gives 10/11/13; VT510 DSR Printer Port additionally gives 18/19 for two-session configurations. ctlseqs omits 13 although the reference actually returns it.")
  :cross-suite ((:suite :esctest2 :where "tests/decdsr.py test_DECDSR_DSRPrinterPort" :agrees t :notes "The same five reply values are accepted.")
                (:suite :vttest :where "vt220.c show_PrinterStatus" :agrees t :notes "The same printer statuses are decoded.")
                (:suite :libvterm :where "t/: no direct assertion for this specific rule found" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule."))
  :reference ((:subject :xterm-220 :run "run-2026-11-15T221135Z" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220 :run "pairs/2026-11-21T194936Z-e88f/run" :max-level 2 :outcome :pass :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-15T221217Z" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T212450Z-9e17/run")
              (:subject :xterm-220-8bit :run "pairs/2026-11-21T212450Z-9e17/run" :max-level 2 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221254Z" :outcome :unsupported :tier 1 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :unsupported :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221141Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :pass :tier 1))
  :status :verified-provisional
  :notes "Retained the independently source-confirmed rule. Stand-in evidence is capped at verified-provisional (Q1); no DEC firmware reference is available.")

(verification :behaviour dec-vt220/reports/dsr-udk-status-answered
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V4" :result :confirmed
                 :notes "VT220 RM 4.17.2 DSR User Defined Keys and VT510 DSR-UDK specify exactly 20/21; ctlseqs agrees.")
  :cross-suite ((:suite :esctest2 :where "tests/decdsr.py test_DECDSR_DSRUDKLocked" :agrees t :notes "Exactly the unlocked/locked replies are accepted.")
                (:suite :vttest :where "vt220.c show_UDK_Status" :agrees :resolved :notes "The suite also decodes 23 as unsupported; the cited DEC manuals specify only 20 and 21, so 23 is not accepted as a conforming reply.")
                (:suite :libvterm :where "t/: no direct assertion for this specific rule found" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule."))
  :reference ((:subject :xterm-220 :run "run-2026-11-15T221135Z" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220 :run "pairs/2026-11-21T194936Z-e88f/run" :max-level 2 :outcome :pass :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-15T221217Z" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T212450Z-9e17/run")
              (:subject :xterm-220-8bit :run "pairs/2026-11-21T212450Z-9e17/run" :max-level 2 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221254Z" :outcome :unsupported :tier 1 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :unsupported :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221141Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :pass :tier 1))
  :status :verified-provisional
  :notes "Retained the independently source-confirmed rule. Stand-in evidence is capped at verified-provisional (Q1); no DEC firmware reference is available.")

(verification :behaviour dec-vt220/reports/dsr-keyboard-language-answered
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V4" :result :tightened
                 :notes "VT220 RM 4.17.2 DSR Keyboard Language documents 1..15 and explicitly says the VT220 never returns 0. VT510 DSR Keyboard Table 5-14 adds languages and status/type fields; ctlseqs describes trailing fields.")
  :cross-suite ((:suite :esctest2 :where "tests/decdsr.py test_DECDSR_DSRKeyboard" :agrees :resolved :notes "The suite validates model-dependent lengths and legal values; this rule only checks the shared reply structure. Removed the demo claim that every numeric language code is valid.")
                (:suite :vttest :where "vt220.c show_KeyboardStatus" :agrees t :notes "The shared prefix and language field agree; later-model fields are decoded separately.")
                (:suite :libvterm :where "t/: no direct assertion for this specific rule found" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule."))
  :reference ((:subject :xterm-220 :run "run-2026-11-15T221135Z" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220 :run "pairs/2026-11-21T194936Z-e88f/run" :max-level 2 :outcome :pass :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-15T221217Z" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T212450Z-9e17/run")
              (:subject :xterm-220-8bit :run "pairs/2026-11-21T212450Z-9e17/run" :max-level 2 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221254Z" :outcome :unsupported :tier 1 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :unsupported :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221141Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :pass :tier 1))
  :status :verified-provisional
  :notes "Corrected the VT220 zero-code qualification and limited the stated test coverage to reply shape. Reworded the demo without changing its matcher.")

(verification :behaviour dec-vt220/reset/decstr-keeps-cursor-position
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V4" :result :tightened
                 :notes "VT220 RM Table 4-10 assigns home only to saved cursor state for later DECRC, not the active cursor. STD 070 DECSTR Note c p. 32 explicitly preserves Active Position; VT510 Table 5-9 corroborates the save-buffer distinction.")
  :cross-suite ((:suite :esctest2 :where "tests/decstr.py test_DECSTR_CursorStaysPut" :agrees t :notes "The active cursor stays at its original position.")
                (:suite :vttest :where "reset.c tst_DECSTR and VT220/VT320 menus: no direct assertion for this specific rule" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule.")
                (:suite :libvterm :where "t/: no direct assertion for this specific rule found" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule."))
  :reference ((:subject :xterm-220 :run "run-2026-11-16T000114Z" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220 :run "pairs/2026-11-21T194936Z-e88f/run" :max-level 2 :outcome :pass :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T000324Z" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T212450Z-9e17/run")
              (:subject :xterm-220-8bit :run "pairs/2026-11-21T212450Z-9e17/run" :max-level 2 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000529Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220" :historical-only "Source freshness fails first. Only the co-located character-set form changed. The unchanged cursor/margin prerequisite fails on this library; all cursor-position cases are still assumption-skipped. Native C16 evidence cannot replace this subject.")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :unobservable :tier 1 :historical-only "Source freshness fails first. Only the co-located character-set form changed. The unchanged cursor/margin prerequisite fails on this library; all cursor-position cases are still assumption-skipped. Native C16 evidence cannot replace this subject.")
              (:subject :xterm-420 :run "run-2026-11-16T000534Z" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T000824Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420" :historical-only "Source freshness fails first. Only the co-located character-set form changed. The unchanged cursor/margin prerequisite fails on this library; all cursor-position cases are still assumption-skipped. Native C16 evidence cannot replace this subject.")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :unobservable :tier 1 :historical-only "Source freshness fails first. Only the co-located character-set form changed. The unchanged cursor/margin prerequisite fails on this library; all cursor-position cases are still assumption-skipped. Native C16 evidence cannot replace this subject.")
              (:subject :xterm-520 :run "run-2026-11-16T000828Z" :max-level 5 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-520 :run "pairs/2026-11-22T211236Z-b63d/run" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001210Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :xterm-525 :run "pairs/2026-11-22T233538Z-edf7/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001548Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520" :historical-only "Source freshness fails first. Only the co-located character-set form changed. The unchanged cursor/margin prerequisite fails on this library; all cursor-position cases are still assumption-skipped. Native C16 evidence cannot replace this subject.")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :unobservable :tier 1 :historical-only "Source freshness fails first. Only the co-located character-set form changed. The unchanged cursor/margin prerequisite fails on this library; all cursor-position cases are still assumption-skipped. Native C16 evidence cannot replace this subject.")
              (:subject :xterm-420 :run "run-2026-11-15T235613Z" :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420" :historical-only "Source freshness fails first. Only the co-located character-set form changed. The unchanged cursor/margin prerequisite fails on this library; all cursor-position cases are still assumption-skipped. Native C16 evidence cannot replace this subject.")
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520" :historical-only "Source freshness fails first. Only the co-located character-set form changed. The unchanged cursor/margin prerequisite fails on this library; all cursor-position cases are still assumption-skipped. Native C16 evidence cannot replace this subject."))
  :status :verified-provisional
  :notes "Put the origin source first and added a working-DECSTR assumption: a backend ignoring DECSTR no longer earns a vacuous pass. Baseline ghostty passed; after the guard it is unobservable, while xterm still passes.")

(verification :behaviour dec-vt220/reset/decstr-resets-origin-mode-and-margins
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V4" :result :confirmed
                 :notes "VT220 RM Table 4-10 resets origin to absolute and top/bottom margins to 1/24; STD 070 uses the page length and VT510 Table 5-9 agrees.")
  :cross-suite ((:suite :esctest2 :where "tests/decstr.py test_DECSTR_DECOM and test_DECSTR_STBM" :agrees t :notes "Origin mode is absolute and the scrolling band is reset.")
                (:suite :vttest :where "reset.c tst_DECSTR and VT220/VT320 menus: no direct assertion for this specific rule" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule.")
                (:suite :libvterm :where "t/: no direct assertion for this specific rule found" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule."))
  :reference ((:subject :xterm-220 :run "run-2026-11-16T000114Z" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220 :run "pairs/2026-11-21T194936Z-e88f/run" :max-level 2 :outcome :pass :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T000324Z" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T212450Z-9e17/run")
              (:subject :xterm-220-8bit :run "pairs/2026-11-21T212450Z-9e17/run" :max-level 2 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000529Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :fail :tier 1)
              (:subject :xterm-420 :run "run-2026-11-16T000534Z" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T000824Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :fail :tier 1)
              (:subject :xterm-520 :run "run-2026-11-16T000828Z" :max-level 5 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-520 :run "pairs/2026-11-22T211236Z-b63d/run" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001210Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :xterm-525 :run "pairs/2026-11-22T233538Z-edf7/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001548Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :fail :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235613Z" :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520"))
  :status :verified-provisional
  :notes "Retained the independently source-confirmed rule. Stand-in evidence is capped at verified-provisional (Q1); no DEC firmware reference is available.")

(verification :behaviour dec-vt220/reset/decstr-turns-autowrap-off
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V4" :result :confirmed
                 :notes "VT220 RM Table 4-10 says auto wrap Off with the stored NVR value ignored; VT510 Table 5-9 agrees. STD 070 adds an NVM qualification, recorded in the behaviour notes.")
  :cross-suite ((:suite :esctest2 :where "tests/decstr.py test_DECSTR_DECAWM" :agrees :resolved :notes "The suite asserts xterm-compatible wrapping-on and explicitly marks an intentional deviation from the specification. Retain the VT220 manual rule; the failing stand-ins do not justify promotion.")
                (:suite :vttest :where "reset.c tst_DECSTR and VT220/VT320 menus: no direct assertion for this specific rule" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule.")
                (:suite :libvterm :where "t/: no direct assertion for this specific rule found" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule."))
  :reference ((:subject :xterm-220 :run "run-2026-11-16T000114Z" :max-level 2 :outcome :fail :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220 :run "pairs/2026-11-21T194936Z-e88f/run" :max-level 2 :outcome :fail :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T000324Z" :max-level 2 :outcome :fail :tier 1 :superseded-by "pairs/2026-11-21T212450Z-9e17/run")
              (:subject :xterm-220-8bit :run "pairs/2026-11-21T212450Z-9e17/run" :max-level 2 :outcome :fail :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000529Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :fail :tier 1)
              (:subject :xterm-420 :run "run-2026-11-16T000534Z" :max-level 4 :outcome :fail :tier 1 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :fail :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000824Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :fail :tier 1)
              (:subject :xterm-520 :run "run-2026-11-16T000828Z" :max-level 5 :outcome :fail :tier 1 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-520 :run "pairs/2026-11-22T211236Z-b63d/run" :max-level 5 :outcome :fail :tier 1)
              (:subject :xterm-525 :run "run-2026-11-16T001210Z" :max-level 5 :outcome :fail :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :xterm-525 :run "pairs/2026-11-22T233538Z-edf7/run" :max-level 5 :outcome :fail :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001548Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :fail :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235613Z" :outcome :fail :tier 1 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :fail :tier 1)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :fail :tier 1 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :fail :tier 1 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :fail :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520"))
  :status :draft
  :notes "No passing reference. The screenshot shows ABCD at the edge and E on the next line, exactly the documented failure picture.")

(verification :behaviour dec-vt220/reset/decstr-resets-insert-mode
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V4" :result :tightened
                 :notes "VT220 RM Table 4-10, STD 070 DECSTR and VT510 Table 5-9 reset IRM to Replace.")
  :cross-suite ((:suite :esctest2 :where "tests/decstr.py test_DECSTR_IRM" :agrees t :notes "Typing after reset replaces rather than inserts.")
                (:suite :vttest :where "reset.c tst_DECSTR and VT220/VT320 menus: no direct assertion for this specific rule" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule.")
                (:suite :libvterm :where "t/: no direct assertion for this specific rule found" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule."))
  :reference ((:subject :xterm-220 :run "run-2026-11-16T000114Z" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T000324Z" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000529Z" :outcome :fail :tier 2 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :fail :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T000534Z" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T000824Z" :outcome :fail :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :fail :tier 2)
              (:subject :xterm-520 :run "run-2026-11-16T000828Z" :max-level 5 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-520 :run "pairs/2026-11-22T211236Z-b63d/run" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001210Z" :max-level 5 :outcome :unobservable :tier 1 :historical-only "every case assumption-skipped (ecma-48/edit/irm-inserts-written-characters refused-by-policy: xterm-525 refuses DECRQCRA by design); no observation, no I/O, 0 ms, so case-execution-evidence-p is false")
              (:subject :ghostty-vt :run "run-2026-11-16T001548Z" :outcome :fail :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :fail :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235613Z" :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :fail :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :unobservable :tier 1 :historical-only "every case assumption-skipped (ecma-48/edit/irm-inserts-written-characters refused-by-policy: xterm-525 refuses DECRQCRA by design); no observation, no I/O, 0 ms, so case-execution-evidence-p is false")
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :fail :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520"))
  :status :draft
  :notes "Added the inherited IRM content assumption. xterm-420 checksum passes, but the planned xterm-220 is unobservable and ghostty fails, so the present promotion rule supplies no eligible pass/agreement.")

(verification :behaviour dec-vt220/reset/decstr-resets-character-attributes
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V4" :result :confirmed
                 :notes "VT220 RM Table 4-10 resets rendition to Normal and selective-erase attributes to erasable; STD 070 and VT510 Table 5-9 corroborate both state groups.")
  :cross-suite ((:suite :esctest2 :where "tests/decstr.py test_DECSTR_DECSCA" :agrees t :notes "New characters after reset are selectively erasable.")
                (:suite :vttest :where "reset.c tst_DECSTR and VT220/VT320 menus: no direct assertion for this specific rule" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule.")
                (:suite :libvterm :where "t/30state_pen.test, DECSTR resets pen attributes" :agrees t :notes "Bold and underline return to normal."))
  :reference ((:subject :xterm-220 :run "run-2026-11-16T000114Z" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T000324Z" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000529Z" :outcome :fail :tier 2 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :fail :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T000534Z" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "run-2026-11-16T000824Z" :outcome :fail :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :fail :tier 2)
              (:subject :xterm-520 :run "run-2026-11-16T000828Z" :max-level 5 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-520 :run "pairs/2026-11-22T211236Z-b63d/run" :max-level 5 :outcome :pass :tier 2)
              (:subject :xterm-525 :run "run-2026-11-16T001210Z" :max-level 5 :outcome :unobservable :tier 1 :historical-only "every case assumption-skipped (dec-vt220/erase/decsel-skips-protected-cells refused-by-policy (DECRQCRA)); no observation, no I/O, 0 ms, so case-execution-evidence-p is false")
              (:subject :ghostty-vt :run "run-2026-11-16T001548Z" :outcome :fail :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :fail :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235613Z" :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :pass :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :fail :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 2 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :unobservable :tier 1 :historical-only "every case assumption-skipped (dec-vt220/erase/decsel-skips-protected-cells refused-by-policy (DECRQCRA)); no observation, no I/O, 0 ms, so case-execution-evidence-p is false")
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :fail :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520"))
  :status :draft
  :notes "xterm-420 checksum passes; xterm-220 cannot observe this and ghostty protection fails. Keep draft rather than treating a different unplanned xterm personality as the Level 2 reference.")

(verification :behaviour dec-vt220/reset/decstr-resets-saved-cursor
  :source-audit (:date "2026-11-15" :agent "gpt-6.1-sol V4" :result :tightened
                 :notes "VT220 RM Table 4-10 resets the saved cursor to home, explicitly for later DECRC. STD 070 DECSC p. 5-187 Note 4 and VT510 Table 5-9 agree.")
  :cross-suite ((:suite :esctest2 :where "tests/decstr.py test_DECSTR_DECSC" :agrees t :notes "Restoring after reset goes home.")
                (:suite :vttest :where "reset.c tst_DECSTR and VT220/VT320 menus: no direct assertion for this specific rule" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule.")
                (:suite :libvterm :where "t/: no direct assertion for this specific rule found" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule."))
  :reference ((:subject :xterm-220 :run "run-2026-11-16T000114Z" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220 :run "pairs/2026-11-21T194936Z-e88f/run" :max-level 2 :outcome :pass :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T000324Z" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T212450Z-9e17/run")
              (:subject :xterm-220-8bit :run "pairs/2026-11-21T212450Z-9e17/run" :max-level 2 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000529Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :fail :tier 1)
              (:subject :xterm-420 :run "run-2026-11-16T000534Z" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T032414Z-44f2/run" :max-level 4 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000824Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :fail :tier 1)
              (:subject :xterm-520 :run "run-2026-11-16T000828Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-520 :run "pairs/2026-11-22T211236Z-b63d/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :xterm-525 :run "run-2026-11-16T001210Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :xterm-525 :run "pairs/2026-11-22T233538Z-edf7/run" :max-level 5 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001548Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :fail :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T235613Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :pass :tier 1)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T032414Z-44f2/run")
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T211236Z-b63d/run")
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T233538Z-edf7/run")
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520"))
  :status :verified-provisional
  :notes "Added the inherited saved-position assumption so failure to save cannot count as correct reset of a save buffer.")

(verification :behaviour dec-vt220/reset/decstr-resets-character-sets
  :source-audit (:date "2026-11-16" :agent "gpt-6-astra / M3b V7" :result :confirmed
                 :notes "Independently rechecked VT220 RM 4.18.1 Table 4-10 and VT510 DECSTR Table 5-9: character-set designations and invocation return to defaults. The existing GL subset and both designation assumptions remain. The new before-reset and after-reset targets bracket the reset without replacing either numerical glyph assertion; no G2/G3/GR completeness claim.")
  :cross-suite ((:suite :esctest2 :where "tests/: no direct assertion for this specific rule found" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule.")
                (:suite :vttest :where "reset.c tst_DECSTR and VT220/VT320 menus: no direct assertion for this specific rule" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule.")
                (:suite :libvterm :where "t/: no direct assertion for this specific rule found" :agrees :not-covered :notes "Related function coverage is not counted as coverage of this rule."))
  :reference ((:subject :xterm-220 :run "pairs/2026-12-03T020550Z-8087/run" :max-level 2 :glyph-anchor t :outcome :pass :tier 4)
              (:subject :xterm-220 :run "run-2026-11-16T000114Z" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T000324Z" :max-level 2 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000529Z" :outcome :fail :tier 2 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :fail :tier 2)
              (:subject :xterm-420 :run "run-2026-11-16T000534Z" :max-level 4 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T000824Z" :outcome :fail :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
  (:subject :ghostty-vt :run "references/2026-11-19T004326Z-c3a7/dec-vt420" :outcome :fail :tier 2)
              (:subject :xterm-520 :run "run-2026-11-16T000828Z" :max-level 5 :outcome :unobservable :tier 1)
              (:subject :xterm-525 :run "run-2026-11-16T001210Z" :max-level 5 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001548Z" :outcome :fail :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
  (:subject :ghostty-vt :run "references/2026-11-19T004334Z-19fd/dec-vt520" :outcome :fail :tier 2)
              (:subject :xterm-420 :run "run-2026-11-15T235613Z" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-16T001237Z" :max-level 4 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T001526Z" :outcome :fail :tier 2 :superseded-by "references/2026-11-19T004326Z-c3a7/dec-vt420")
              (:subject :xterm-520 :run "run-2026-11-16T001530Z" :max-level 5 :outcome :unobservable :tier 1)
              (:subject :xterm-525 :run "run-2026-11-16T001917Z" :max-level 5 :outcome :unobservable :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-16T002256Z" :outcome :fail :tier 2 :superseded-by "references/2026-11-19T004334Z-19fd/dec-vt520")
              (:subject :ghostty-vt :run "references/2026-11-16T173304Z-e426/v7-ghostty-vt220" :outcome :fail :tier 2 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
              (:subject :xterm :run "pairs/2026-11-23T152630Z-8e1b/run" :max-level 4 :glyph-anchor t :outcome :pass :tier 4)
              (:subject :xterm-220 :run "pairs/2026-11-23T154103Z-ddf1/run" :max-level 2 :glyph-anchor t :outcome :pass :tier 4 :superseded-by "pairs/2026-12-03T020550Z-8087/run")
              (:subject :xterm-320 :run "pairs/2026-11-23T154934Z-ba93/run" :max-level 3 :glyph-anchor t :outcome :pass :tier 4)
              (:subject :xterm-420 :run "pairs/2026-11-23T155753Z-50ea/run" :max-level 4 :glyph-anchor t :outcome :pass :tier 4)
              (:subject :xterm-520 :run "pairs/2026-11-23T160544Z-a9e9/run" :max-level 5 :glyph-anchor t :outcome :pass :tier 4)
              (:subject :xterm-525 :run "pairs/2026-11-23T161400Z-f9b9/run" :max-level 5 :glyph-anchor t :outcome :pass :tier 4)
              (:subject :xterm-220-udk :run "pairs/2026-11-23T162144Z-5306/run" :max-level 2 :glyph-anchor t :outcome :pass :tier 4))
  :status :draft
  :notes "Historical xterm pictures were judged visually correct but were not glyph-readback passes. The fresh library run still fails the numerical assertions. New E2E regression attempts and their acquisition/prerequisite blockers are recorded separately; no unavailable or unobservable capture is a passing exemplar. Existing historical evidence and both ECMA-35 assumptions are retained.")

(verification :behaviour dec-vt220/level/s7c1t-selects-seven-bit-replies
  :source-audit (:date "2026-11-15" :agent "M2c-1" :result :confirmed
                 :notes "STD 070 Chapter 3 p. 3-71 specifies ESC SP F and conversion of transmitted C1 controls to ESC Fe pairs. VT220 RM 4.5.1 agrees in prose but misprints the byte-column label. The test first selects eight-bit replies so ignoring S7C1T cannot pass.")
  :cross-suite ((:suite :vttest :where "vttest vt220.c tst_S8C1T toggles transmission and requests CPR; libvterm t/26state_query.test returns to seven-bit after its S8C1T case." :agrees t)
                (:suite :esctest2 :where "tests/decscl.py: normalized seven-bit control coverage, no raw introducer assertion" :agrees :not-covered)
                (:suite :libvterm :where "t/26state_query.test, S8C1T on DSR" :agrees :not-covered))
  :reference ((:subject :xterm-220 :run "run-2026-11-15T221135Z" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220 :run "pairs/2026-11-21T194936Z-e88f/run" :max-level 2 :outcome :pass :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-15T221217Z" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T212450Z-9e17/run")
              (:subject :xterm-220-8bit :run "pairs/2026-11-21T212450Z-9e17/run" :max-level 2 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221254Z" :outcome :unobservable :tier 1 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220" :historical-only "dec-vt220/level/s7c1t-selects-seven-bit-replies#reply-prefix: unobservable (assumes dec-vt220/level/s8c1t-selects-eight-bit-replies, which came out fail); unchanged pinned library prerequisite/detection blocks the authored cases. Reopen only with a demonstrated observer error or an independently reviewed scope change.")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :unobservable :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221141Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :pass :tier 1))
  :status :verified-provisional
  :notes "M2c-1: both planned xterm personalities pass the raw introducer checks at tier 1; promoted to verified-provisional. Ghostty-vt fails the eight-bit forms, and the S7C1T test is guarded by working S8C1T. No genuine DEC reference is available.")

(verification :behaviour dec-vt220/level/s8c1t-selects-eight-bit-replies
  :source-audit (:date "2026-11-15" :agent "M2c-1" :result :confirmed
                 :notes "STD 070 Chapter 3 p. 3-72 specifies ESC SP G and single-byte transmitted C1 controls, with an eight-bit host-port precondition. VT220 RM 4.5.2 agrees in prose but misprints the byte-column label. The test first selects seven-bit replies; raw introducer matching makes ignored S8C1T fail.")
  :cross-suite ((:suite :vttest :where "vttest vt220.c tst_S8C1T toggles transmission and requests CPR; libvterm t/26state_query.test S8C1T on DSR expects a single CSI byte." :agrees t)
                (:suite :esctest2 :where "tests/decscl.py: normalized seven-bit control coverage, no raw introducer assertion" :agrees :not-covered)
                (:suite :libvterm :where "t/26state_query.test, S8C1T on DSR" :agrees t))
  :reference ((:subject :xterm-220 :run "run-2026-11-15T221135Z" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220 :run "pairs/2026-11-21T194936Z-e88f/run" :max-level 2 :outcome :pass :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-15T221217Z" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T212450Z-9e17/run")
              (:subject :xterm-220-8bit :run "pairs/2026-11-21T212450Z-9e17/run" :max-level 2 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221254Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :fail :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221141Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :pass :tier 1))
  :status :verified-provisional
  :notes "M2c-1: both planned xterm personalities pass the raw introducer checks at tier 1; promoted to verified-provisional. Ghostty-vt fails the eight-bit forms, and the S7C1T test is guarded by working S8C1T. No genuine DEC reference is available.")

(verification :behaviour dec-vt220/level/decscl-pc-selects-reply-form
  :source-audit (:date "2026-11-15" :agent "M2c-1" :result :confirmed
                 :notes "VT220 RM 4.3 explicitly assigns Pc 1 to seven-bit controls and Pc 0, 2 or omitted to eight-bit controls at Level 2. STD 070 Chapter 4 DECSCL p. 22 agrees. Each case requests CPR after selecting Level 2 and checks its raw introducer, not merely the normalized parsed reply.")
  :cross-suite ((:suite :vttest :where "esctest2 tests/decscl.py test_DSCSCL_Level2Supports7BitControls checks CPR after Pc 1 but does not distinguish the raw reply introducer; not counted as direct coverage. No direct Pc byte-form assertion located in vttest or libvterm. " :agrees :not-covered)
                (:suite :esctest2 :where "tests/decscl.py: normalized seven-bit control coverage, no raw introducer assertion" :agrees :not-covered)
                (:suite :libvterm :where "t/26state_query.test, S8C1T on DSR" :agrees :not-covered))
  :reference ((:subject :xterm-220 :run "run-2026-11-15T221135Z" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220 :run "pairs/2026-11-21T194936Z-e88f/run" :max-level 2 :outcome :pass :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-15T221217Z" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T212450Z-9e17/run")
              (:subject :xterm-220-8bit :run "pairs/2026-11-21T212450Z-9e17/run" :max-level 2 :outcome :pass :tier 1)
              (:subject :ghostty-vt :run "run-2026-11-15T221254Z" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :fail :tier 1)
              (:subject :xterm-420 :run "run-2026-11-15T221141Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-22T023608Z-b465/run")
              (:subject :xterm-420 :run "pairs/2026-11-22T023608Z-b465/run" :outcome :pass :tier 1))
  :status :verified-provisional
  :notes "M2c-1: both planned xterm personalities pass the raw introducer checks at tier 1; promoted to verified-provisional. Ghostty-vt fails the eight-bit forms, and the S7C1T test is guarded by working S8C1T. No genuine DEC reference is available.")

(verification :behaviour dec-vt100/reports/da1-vt100-parameters
  :source-audit (:date "2026-11-16" :agent "M2c final-run review" :result :confirmed
                 :notes "VT220 Reference Manual 4.17.1.1 gives native DA1 class 62 and distinguishes configured VT100 aliases. The inherited VT102 expectation 6 was inappropriate in the native VT220 profile.")
  :cross-suite ()
  :reference ((:subject :xterm-220 :run "run-2026-11-16T010752Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T203639Z-d89a/run")
              (:subject :xterm-220 :run "pairs/2026-11-21T203639Z-d89a/run" :outcome :pass :tier 1)
              (:subject :xterm-220-8bit :run "run-2026-11-16T011852Z" :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T221141Z-bace/run")
              (:subject :xterm-220-8bit :run "pairs/2026-11-21T221141Z-bace/run" :outcome :pass :tier 1))
  :status :verified-provisional
  :notes "Fresh full runs in both encodings; native reply and inspected demo agree. No new cross-suite or DEC firmware evidence is claimed.")

(verification :behaviour dec-vt220/keyboard/decudk-invokes-loaded-string
  :source-audit (:date "2026-11-16" :agent "gpt-6-astra / M3b V7" :result :confirmed
                 :notes "VT220 RM 4.15 and 4.15.1 define Shift-function invocation, F6 selector 17, hex payload, Pc=0 clearing, and Pl=1 not locking (not unlocking). 55444B is UDK. Dedicated per-case process and final empty clear are appropriate; no full UDK claim.")
  :cross-suite ((:suite :xterm-doc :where "ctlseqs DECUDK; xterm.man keyboardType/modifyKeyboard Shift-UDK handling" :agrees t))
  :reference ((:subject :xterm-220 :run "references/2026-11-16T173232Z-312d/dec-vt220_keyboard_decudk-invokes-loaded-string_scored" :outcome :fail :tier 1 :superseded-by "pairs/2026-11-21T203639Z-d89a/run")
              (:subject :xterm-220 :run "pairs/2026-11-21T203639Z-d89a/run" :outcome :fail :tier 1)
              (:subject :xterm-220 :run "references/2026-11-16T173256Z-1540/dec-vt220_keyboard_decudk-invokes-loaded-string_demo" :outcome :fail :tier 1 :superseded-by "pairs/2026-11-21T203639Z-d89a/run")
              (:subject :ghostty-vt :run "references/2026-11-16T173304Z-e426/v7-ghostty-vt220" :outcome :fail :tier 1 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :fail :tier 1)
              (:subject :xterm-220 :run "pairs/2026-11-16T200531Z-cbe9/run" :max-level 2 :outcome :fail :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220 :run "pairs/2026-11-21T194936Z-e88f/run" :max-level 2 :outcome :fail :tier 1)
              (:subject :xterm-220 :run "pairs/2026-11-16T200531Z-cbe9/run.lisp.repeat" :max-level 2 :outcome :fail :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220 :run "pairs/2026-11-16T200618Z-9720/run" :max-level 2 :outcome :fail :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220 :run "pairs/2026-11-16T200618Z-9720/run.lisp.repeat" :max-level 2 :outcome :fail :tier 1 :superseded-by "pairs/2026-11-21T194936Z-e88f/run")
              (:subject :xterm-220-udk :run "pairs/2026-11-16T195929Z-3572/run" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T012714Z-8be6/run")
              (:subject :xterm-220-udk :run "pairs/2026-11-16T195929Z-3572/run.lisp.repeat" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T012714Z-8be6/run.lisp.repeat")
              (:subject :xterm-220-udk :run "pairs/2026-11-17T144414Z-5a27/run" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T012714Z-8be6/run")
              (:subject :xterm-220-udk :run "pairs/2026-11-17T144414Z-5a27/run.lisp.repeat" :max-level 2 :outcome :pass :tier 1 :superseded-by "pairs/2026-11-21T012714Z-8be6/run.lisp.repeat")
              (:subject :xterm-220-udk :run "pairs/2026-11-21T012714Z-8be6/run" :max-level 2 :outcome :pass :tier 1)
              (:subject :xterm-220-udk :run "pairs/2026-11-21T012714Z-8be6/run.lisp.repeat" :max-level 2 :outcome :pass :tier 1))
  :status :verified-provisional
  :notes "Both dedicated xterm VT220-keyboard captures send UDK. The ordinary keyboard profile and the library do not; this stand-in does not verify hardware behaviour.")

(verification :behaviour dec-vt220/rendering/dectcem-hides-cursor
  :source-audit (:date "2026-11-16" :agent "gpt-6-astra / M3b V7" :result :confirmed
                 :notes "VT220 RM 4.6.7 specifies that reset mode 25 makes the cursor invisible. The blank target is column 17 inside brackets at columns 16 and 18; the demo does not claim blinking.")
  :cross-suite ((:suite :xterm-doc :where "ctlseqs DECTCEM mode 25 reset/set" :agrees t))
  :reference ((:subject :xterm-220 :run "references/2026-11-16T173321Z-bb70/dec-vt220_rendering_dectcem-hides-cursor_scored" :outcome :visual-unconfirmed :tier 4)
              (:subject :xterm-220 :run "references/2026-11-16T173343Z-22d1/dec-vt220_rendering_dectcem-hides-cursor_demo" :outcome :visual-unconfirmed :tier 4)
              (:subject :ghostty-vt :run "references/2026-11-16T173304Z-e426/v7-ghostty-vt220" :outcome :visual-unconfirmed :tier 4 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :visual-unconfirmed :tier 4)
              (:subject :xterm-220 :run "pairs/2026-11-16T200649Z-6b76/run" :max-level 2 :outcome :visual-unconfirmed :tier 4)
              (:subject :xterm-220 :run "pairs/2026-11-16T200649Z-6b76/run.lisp.repeat" :max-level 2 :outcome :visual-unconfirmed :tier 4)
              (:subject :xterm-220 :run "pairs/2026-11-18T100957Z-79d5/run" :max-level 2 :outcome :visual-unconfirmed :tier 4)
              (:subject :xterm-220 :run "pairs/2026-11-18T100957Z-79d5/run.lisp.repeat" :max-level 2 :outcome :visual-unconfirmed :tier 4)
              (:subject :xterm-220-udk :run "pairs/2026-11-18T124624Z-5b40/run" :max-level 2 :outcome :visual-unconfirmed :tier 4)
              (:subject :xterm-220-udk :run "pairs/2026-11-18T124624Z-5b40/run.lisp.repeat" :max-level 2 :outcome :visual-unconfirmed :tier 4)
              (:subject :xterm-220-udk :run "pairs/2026-11-18T124651Z-5d0c/run" :max-level 2 :outcome :visual-unconfirmed :tier 4)
              (:subject :xterm-220-udk :run "pairs/2026-11-18T124651Z-5d0c/run.lisp.repeat" :max-level 2 :outcome :visual-unconfirmed :tier 4))
  :status :draft
  :notes "Inspected xterm picture has no cursor at the blank bracket target. No approved baseline; library has no raster observer. Q1 does not promote pixel-only observations; draft.")

(verification :behaviour dec-vt220/rendering/decdld-loads-custom-glyph
  :source-audit (:date "2026-11-16" :agent "gpt-6-astra / M3b V7" :result :confirmed
                 :notes "VT220 RM 4.16.1-4.16.2 and Table 4-9 define Pcn=1, Pcms=4 (7x10), Pw=1 and Pt=1. The supplied seven upper/lower sixel columns independently decode to a hollow 7x10 rectangle; space-@ is its designation. This is one glyph, not full DRCS coverage.")
  :cross-suite ((:suite :xterm-doc :where "xterm.man DESCRIPTION explicitly excludes soft-font support from VT220 emulation" :agrees :not-covered))
  :reference ((:subject :xterm-220 :run "references/2026-11-16T173406Z-ad3b/dec-vt220_rendering_decdld-loads-custom-glyph_scored" :outcome :visual-unconfirmed :tier 4)
              (:subject :xterm-220 :run "references/2026-11-16T173429Z-38b3/dec-vt220_rendering_decdld-loads-custom-glyph_demo" :outcome :visual-unconfirmed :tier 4)
              (:subject :ghostty-vt :run "references/2026-11-16T173304Z-e426/v7-ghostty-vt220" :outcome :visual-unconfirmed :tier 4 :superseded-by "references/2026-11-19T004315Z-36b5/dec-vt220")
  (:subject :ghostty-vt :run "references/2026-11-19T004315Z-36b5/dec-vt220" :outcome :visual-unconfirmed :tier 4)
              (:subject :xterm-220 :run "pairs/2026-11-18T101022Z-ab5d/run" :max-level 2 :outcome :visual-unconfirmed :tier 4)
              (:subject :xterm-220 :run "pairs/2026-11-18T101022Z-ab5d/run.lisp.repeat" :max-level 2 :outcome :visual-unconfirmed :tier 4)
              (:subject :xterm-220 :run "pairs/2026-11-18T101047Z-438f/run" :max-level 2 :outcome :visual-unconfirmed :tier 4)
              (:subject :xterm-220 :run "pairs/2026-11-18T101047Z-438f/run.lisp.repeat" :max-level 2 :outcome :visual-unconfirmed :tier 4)
              (:subject :xterm-220-udk :run "pairs/2026-11-18T124718Z-b9e2/run" :max-level 2 :outcome :visual-unconfirmed :tier 4)
              (:subject :xterm-220-udk :run "pairs/2026-11-18T124718Z-b9e2/run.lisp.repeat" :max-level 2 :outcome :visual-unconfirmed :tier 4)
              (:subject :xterm-220-udk :run "pairs/2026-11-18T124844Z-d4d4/run" :max-level 2 :outcome :visual-unconfirmed :tier 4)
              (:subject :xterm-220-udk :run "pairs/2026-11-18T124844Z-d4d4/run.lisp.repeat" :max-level 2 :outcome :visual-unconfirmed :tier 4))
  :status :draft
  :notes "Inspected xterm picture shows !!! on the Custom line, not boxes, matching the documented missing feature. No positive soft-font reference, approved baseline, or library raster observer. Keep draft; do not import this diagnostic as a passing exemplar.")
