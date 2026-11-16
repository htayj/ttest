(verification :behaviour kitty-keyboard-protocol/keyboard/all-keys-as-escape
  :source-audit (:date "2026-11-16" :agent "V1 independent adversarial verifier" :result :confirmed
                 :notes "Report all keys as escape codes, lines 409-426: feature 8 converts even ordinary text keys to canonical key reports and implies disambiguation. This rule is specifically the unmodified US A key, not the whole key table.")
  :cross-suite ((:suite :libvterm :where "t/25state_input.test and src/state.c: legacy input/mode coverage, no Kitty progressive-enhancement/stack test found by independent search." :agrees :not-covered)
                (:suite :esctest2 :where "esctest/tests: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered)
                (:suite :vttest :where "vttest-snapshots: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered))
  :reference ((:subject :kitty :run "all-keys-as-escape-scored-first" :outcome :pass :tier 1) (:subject :kitty :run "all-keys-as-escape-scored-first.lisp.repeat" :outcome :pass :tier 1) (:subject :kitty :run "all-keys-as-escape-demo-first" :outcome :pass :tier 1) (:subject :kitty :run "all-keys-as-escape-demo-first.lisp.repeat" :outcome :pass :tier 1) (:subject :ghostty-vt :run "ghostty-final" :outcome :pass :tier 1))
  :status :draft
  :notes "Draft despite numerical passes: both Kitty input demos show (no answer), not captured bytes. Shared formatter repair and fresh readable captures are required before promotion. Evidence paths and acquisition commands are in private-docs/m3-jobs/m3b-V1.org. Fresh acquisition uses the immutable V1 catalog snapshot; test-body hashes match the current catalog. The wave forbids results/ import, so --stale cannot resolve these filenames until M3c imports the complete generations.")

(verification :behaviour kitty-keyboard-protocol/keyboard/alternate-key-identity
  :source-audit (:date "2026-11-16" :agent "V1 independent adversarial verifier" :result :confirmed
                 :notes "Key codes, lines 154-181, and Report alternate keys, lines 395-405: primary identity is unshifted; an optional shifted identity requires Shift; an optional base identity occupies the next subfield. The former section permits alternatives while the latter describes their reporting as an enhancement. The bounded US-layout test accepts optional fields and does not establish non-US base-layout support.")
  :cross-suite ((:suite :libvterm :where "t/25state_input.test and src/state.c: legacy input/mode coverage, no Kitty progressive-enhancement/stack test found by independent search." :agrees :not-covered)
                (:suite :esctest2 :where "esctest/tests: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered)
                (:suite :vttest :where "vttest-snapshots: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered))
  :reference ((:subject :kitty :run "alternate-key-identity-scored-first" :outcome :pass :tier 1) (:subject :kitty :run "alternate-key-identity-scored-first.lisp.repeat" :outcome :pass :tier 1) (:subject :kitty :run "alternate-key-identity-demo-first" :outcome :pass :tier 1) (:subject :kitty :run "alternate-key-identity-demo-first.lisp.repeat" :outcome :pass :tier 1) (:subject :ghostty-vt :run "ghostty-final" :outcome :pass :tier 1))
  :status :draft
  :notes "Draft despite numerical passes: both Kitty input demos show (no answer), not captured bytes. Shared formatter repair and fresh readable captures are required before promotion. Evidence paths and acquisition commands are in private-docs/m3-jobs/m3b-V1.org. Fresh acquisition uses the immutable V1 catalog snapshot; test-body hashes match the current catalog. The wave forbids results/ import, so --stale cannot resolve these filenames until M3c imports the complete generations.")

(verification :behaviour kitty-keyboard-protocol/keyboard/associated-text
  :source-audit (:date "2026-11-16" :agent "V1 independent adversarial verifier" :result :tightened
                 :notes "Report associated text, lines 430-437, and Text as code points, lines 247-266: enable 8 and 16 together and encode the typed lowercase a as decimal 97 in the third field. Modifiers, lines 206-210, permits either omitted default or explicit 1; both are now accepted. No flag-16-only expectation.")
  :cross-suite ((:suite :libvterm :where "t/25state_input.test and src/state.c: legacy input/mode coverage, no Kitty progressive-enhancement/stack test found by independent search." :agrees :not-covered)
                (:suite :esctest2 :where "esctest/tests: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered)
                (:suite :vttest :where "vttest-snapshots: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered))
  :reference ((:subject :kitty :run "associated-text-scored-first" :outcome :pass :tier 1) (:subject :kitty :run "associated-text-scored-first.lisp.repeat" :outcome :pass :tier 1) (:subject :kitty :run "associated-text-demo-first" :outcome :pass :tier 1) (:subject :kitty :run "associated-text-demo-first.lisp.repeat" :outcome :pass :tier 1) (:subject :ghostty-vt :run "ghostty-final" :outcome :pass :tier 1))
  :status :draft
  :notes "Draft despite numerical passes: both Kitty input demos show (no answer), not captured bytes. Shared formatter repair and fresh readable captures are required before promotion. Evidence paths and acquisition commands are in private-docs/m3-jobs/m3b-V1.org. Fresh acquisition uses the immutable V1 catalog snapshot; test-body hashes match the current catalog. The wave forbids results/ import, so --stale cannot resolve these filenames until M3c imports the complete generations.")

(verification :behaviour kitty-keyboard-protocol/keyboard/clear-selected-flags
  :source-audit (:date "2026-11-16" :agent "V1 independent adversarial verifier" :result :tightened
                 :notes "Progressive enhancement, lines 294-310: update mode 3 removes requested bits and leaves other bits unchanged. Changed 31 minus bits 2 and 8 (21, undefined text-without-all-keys combination) to 31 minus bits 1 and 2 (28), preserving the required 16-with-8 pairing from Report associated text.")
  :cross-suite ((:suite :libvterm :where "t/25state_input.test and src/state.c: legacy input/mode coverage, no Kitty progressive-enhancement/stack test found by independent search." :agrees :not-covered)
                (:suite :esctest2 :where "esctest/tests: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered)
                (:suite :vttest :where "vttest-snapshots: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered))
  :reference ((:subject :kitty :run "clear-selected-flags-scored-first" :outcome :pass :tier 1) (:subject :kitty :run "clear-selected-flags-scored-first.lisp.repeat" :outcome :pass :tier 1) (:subject :kitty :run "clear-selected-flags-demo-first" :outcome :pass :tier 1) (:subject :kitty :run "clear-selected-flags-demo-first.lisp.repeat" :outcome :pass :tier 1) (:subject :ghostty-vt :run "ghostty-final" :outcome :pass :tier 1))
  :status :verified
  :notes "Both cold-start Kitty demos were visually reviewed against their plain descriptions and the observed numeric replies; the library agrees. Evidence paths and acquisition commands are in private-docs/m3-jobs/m3b-V1.org. Fresh acquisition uses the immutable V1 catalog snapshot; test-body hashes match the current catalog. The wave forbids results/ import, so --stale cannot resolve these filenames until M3c imports the complete generations.")

(verification :behaviour kitty-keyboard-protocol/keyboard/disambiguated-control-i
  :source-audit (:date "2026-11-16" :agent "V1 independent adversarial verifier" :result :confirmed
                 :notes "Disambiguate escape codes, lines 347-374, Key codes, lines 154-159, and Modifiers, lines 197-210: Control-I uses unshifted identity 105 and modifier 1+4=5 rather than the legacy tab byte. The rule does not test a physical Tab injection.")
  :cross-suite ((:suite :libvterm :where "t/25state_input.test: legacy Control-I encoding and additive modifier examples corroborate these numbers, but the suite does not exercise Kitty progressive flags or its shifted primary-identity rule." :agrees :not-covered)
                (:suite :esctest2 :where "esctest/tests: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered)
                (:suite :vttest :where "vttest-snapshots: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered))
  :reference ((:subject :kitty :run "disambiguated-control-i-scored-first" :outcome :pass :tier 1) (:subject :kitty :run "disambiguated-control-i-scored-first.lisp.repeat" :outcome :pass :tier 1) (:subject :kitty :run "disambiguated-control-i-demo-first" :outcome :pass :tier 1) (:subject :kitty :run "disambiguated-control-i-demo-first.lisp.repeat" :outcome :pass :tier 1) (:subject :ghostty-vt :run "ghostty-final" :outcome :pass :tier 1))
  :status :draft
  :notes "Draft despite numerical passes: both Kitty input demos show (no answer), not captured bytes. Shared formatter repair and fresh readable captures are required before promotion. Evidence paths and acquisition commands are in private-docs/m3-jobs/m3b-V1.org. Fresh acquisition uses the immutable V1 catalog snapshot; test-body hashes match the current catalog. The wave forbids results/ import, so --stale cannot resolve these filenames until M3c imports the complete generations.")

(verification :behaviour kitty-keyboard-protocol/keyboard/disambiguated-escape
  :source-audit (:date "2026-11-16" :agent "V1 independent adversarial verifier" :result :confirmed
                 :notes "Disambiguate escape codes, lines 347-374, and Functional key definitions, line 604: Escape uses key number 27 with final u under flag 1. Without event reporting, a tap produces the press only.")
  :cross-suite ((:suite :libvterm :where "t/25state_input.test and src/state.c: legacy input/mode coverage, no Kitty progressive-enhancement/stack test found by independent search." :agrees :not-covered)
                (:suite :esctest2 :where "esctest/tests: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered)
                (:suite :vttest :where "vttest-snapshots: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered))
  :reference ((:subject :kitty :run "disambiguated-escape-scored-first" :outcome :pass :tier 1) (:subject :kitty :run "disambiguated-escape-scored-first.lisp.repeat" :outcome :pass :tier 1) (:subject :kitty :run "disambiguated-escape-demo-first" :outcome :pass :tier 1) (:subject :kitty :run "disambiguated-escape-demo-first.lisp.repeat" :outcome :pass :tier 1) (:subject :ghostty-vt :run "ghostty-final" :outcome :pass :tier 1))
  :status :draft
  :notes "Draft despite numerical passes: both Kitty input demos show (no answer), not captured bytes. Shared formatter repair and fresh readable captures are required before promotion. Evidence paths and acquisition commands are in private-docs/m3-jobs/m3b-V1.org. Fresh acquisition uses the immutable V1 catalog snapshot; test-body hashes match the current catalog. The wave forbids results/ import, so --stale cannot resolve these filenames until M3c imports the complete generations.")

(verification :behaviour kitty-keyboard-protocol/keyboard/functional-key-table
  :source-audit (:date "2026-11-16" :agent "V1 independent adversarial verifier" :result :confirmed
                 :notes "Functional key definitions, lines 614-619 and 668-671: F3 uses 13 with final tilde; its former R ending conflicts with CPR and is excluded. This is an F3-specific table check, not a claim that every function key ends with u.")
  :cross-suite ((:suite :libvterm :where "t/25state_input.test and src/state.c: legacy input/mode coverage, no Kitty progressive-enhancement/stack test found by independent search." :agrees :not-covered)
                (:suite :esctest2 :where "esctest/tests: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered)
                (:suite :vttest :where "vttest-snapshots: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered))
  :reference ((:subject :kitty :run "functional-key-table-scored-first" :outcome :pass :tier 1) (:subject :kitty :run "functional-key-table-scored-first.lisp.repeat" :outcome :pass :tier 1) (:subject :kitty :run "functional-key-table-demo-first" :outcome :pass :tier 1) (:subject :kitty :run "functional-key-table-demo-first.lisp.repeat" :outcome :pass :tier 1) (:subject :ghostty-vt :run "ghostty-final" :outcome :pass :tier 1))
  :status :draft
  :notes "Draft despite numerical passes: both Kitty input demos show (no answer), not captured bytes. Shared formatter repair and fresh readable captures are required before promotion. Evidence paths and acquisition commands are in private-docs/m3-jobs/m3b-V1.org. Fresh acquisition uses the immutable V1 catalog snapshot; test-body hashes match the current catalog. The wave forbids results/ import, so --stale cannot resolve these filenames until M3c imports the complete generations.")

(verification :behaviour kitty-keyboard-protocol/keyboard/independent-screen-stacks
  :source-audit (:date "2026-11-16" :agent "V1 independent adversarial verifier" :result :confirmed
                 :notes "Progressive enhancement, lines 321-340: normal and alternate screens keep independent saved settings. The test changes and restores each, checks main setting 9 survives alternate use, then restores main 1. It does not require alternate-screen persistence across re-entry.")
  :cross-suite ((:suite :libvterm :where "t/25state_input.test and src/state.c: legacy input/mode coverage, no Kitty progressive-enhancement/stack test found by independent search." :agrees :not-covered)
                (:suite :esctest2 :where "esctest/tests: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered)
                (:suite :vttest :where "vttest-snapshots: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered))
  :reference ((:subject :kitty :run "independent-screen-stacks-scored-first" :outcome :pass :tier 1) (:subject :kitty :run "independent-screen-stacks-scored-first.lisp.repeat" :outcome :pass :tier 1) (:subject :kitty :run "independent-screen-stacks-demo-first" :outcome :pass :tier 1) (:subject :kitty :run "independent-screen-stacks-demo-first.lisp.repeat" :outcome :pass :tier 1) (:subject :ghostty-vt :run "ghostty-final" :outcome :pass :tier 1))
  :status :verified
  :notes "Both cold-start Kitty demos were visually reviewed against their plain descriptions and the observed numeric replies; the library agrees. Evidence paths and acquisition commands are in private-docs/m3-jobs/m3b-V1.org. Fresh acquisition uses the immutable V1 catalog snapshot; test-body hashes match the current catalog. The wave forbids results/ import, so --stale cannot resolve these filenames until M3c imports the complete generations.")

(verification :behaviour kitty-keyboard-protocol/keyboard/legacy-enter-exception
  :source-audit (:date "2026-11-16" :agent "V1 independent adversarial verifier" :result :confirmed
                 :notes "Disambiguate escape codes, lines 368-374: Enter, Tab and Backspace retain legacy behavior under disambiguation alone. This bounded rule injects only Enter and expects carriage return 13.")
  :cross-suite ((:suite :libvterm :where "t/25state_input.test and src/state.c: legacy input/mode coverage, no Kitty progressive-enhancement/stack test found by independent search." :agrees :not-covered)
                (:suite :esctest2 :where "esctest/tests: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered)
                (:suite :vttest :where "vttest-snapshots: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered))
  :reference ((:subject :kitty :run "legacy-enter-exception-scored-first" :outcome :pass :tier 1) (:subject :kitty :run "legacy-enter-exception-scored-first.lisp.repeat" :outcome :pass :tier 1) (:subject :kitty :run "legacy-enter-exception-demo-first" :outcome :pass :tier 1) (:subject :kitty :run "legacy-enter-exception-demo-first.lisp.repeat" :outcome :pass :tier 1) (:subject :ghostty-vt :run "ghostty-final" :outcome :pass :tier 1))
  :status :draft
  :notes "Draft despite numerical passes: both Kitty input demos show (no answer), not captured bytes. Shared formatter repair and fresh readable captures are required before promotion. Evidence paths and acquisition commands are in private-docs/m3-jobs/m3b-V1.org. Fresh acquisition uses the immutable V1 catalog snapshot; test-body hashes match the current catalog. The wave forbids results/ import, so --stale cannot resolve these filenames until M3c imports the complete generations.")

(verification :behaviour kitty-keyboard-protocol/keyboard/modifier-mask
  :source-audit (:date "2026-11-16" :agent "V1 independent adversarial verifier" :result :confirmed
                 :notes "Modifiers, lines 197-212, and Key codes, lines 154-159: Shift and Control contribute 1 and 4, with wire offset 1, yielding 6; primary identity remains lowercase i, decimal 105. No claim about untested lock or extended modifiers.")
  :cross-suite ((:suite :libvterm :where "t/25state_input.test: legacy Control-I encoding and additive modifier examples corroborate these numbers, but the suite does not exercise Kitty progressive flags or its shifted primary-identity rule." :agrees :not-covered)
                (:suite :esctest2 :where "esctest/tests: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered)
                (:suite :vttest :where "vttest-snapshots: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered))
  :reference ((:subject :kitty :run "modifier-mask-scored-first" :outcome :pass :tier 1) (:subject :kitty :run "modifier-mask-scored-first.lisp.repeat" :outcome :pass :tier 1) (:subject :kitty :run "modifier-mask-demo-first" :outcome :pass :tier 1) (:subject :kitty :run "modifier-mask-demo-first.lisp.repeat" :outcome :pass :tier 1) (:subject :ghostty-vt :run "ghostty-final" :outcome :pass :tier 1))
  :status :draft
  :notes "Draft despite numerical passes: both Kitty input demos show (no answer), not captured bytes. Shared formatter repair and fresh readable captures are required before promotion. Evidence paths and acquisition commands are in private-docs/m3-jobs/m3b-V1.org. Fresh acquisition uses the immutable V1 catalog snapshot; test-body hashes match the current catalog. The wave forbids results/ import, so --stale cannot resolve these filenames until M3c imports the complete generations.")

(verification :behaviour kitty-keyboard-protocol/keyboard/multi-pop
  :source-audit (:date "2026-11-16" :agent "V1 independent adversarial verifier" :result :confirmed
                 :notes "Progressive enhancement, lines 321-331: explicit count restores that number of saved levels. Two pushes followed by pop 2 return to setting 1; no capacity or overflow limit is assumed.")
  :cross-suite ((:suite :libvterm :where "t/25state_input.test and src/state.c: legacy input/mode coverage, no Kitty progressive-enhancement/stack test found by independent search." :agrees :not-covered)
                (:suite :esctest2 :where "esctest/tests: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered)
                (:suite :vttest :where "vttest-snapshots: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered))
  :reference ((:subject :kitty :run "multi-pop-scored-first" :outcome :pass :tier 1) (:subject :kitty :run "multi-pop-scored-first.lisp.repeat" :outcome :pass :tier 1) (:subject :kitty :run "multi-pop-demo-first" :outcome :pass :tier 1) (:subject :kitty :run "multi-pop-demo-first.lisp.repeat" :outcome :pass :tier 1) (:subject :ghostty-vt :run "ghostty-final" :outcome :pass :tier 1))
  :status :verified
  :notes "Both cold-start Kitty demos were visually reviewed against their plain descriptions and the observed numeric replies; the library agrees. Evidence paths and acquisition commands are in private-docs/m3-jobs/m3b-V1.org. Fresh acquisition uses the immutable V1 catalog snapshot; test-body hashes match the current catalog. The wave forbids results/ import, so --stale cannot resolve these filenames until M3c imports the complete generations.")

(verification :behaviour kitty-keyboard-protocol/keyboard/nested-stack
  :source-audit (:date "2026-11-16" :agent "V1 independent adversarial verifier" :result :confirmed
                 :notes "Progressive enhancement, lines 321-340: saved settings are restored in last-saved-first order. The shallow 1/3/9 sequence restores 3 then 1. Stack capacity remains implementation-chosen.")
  :cross-suite ((:suite :libvterm :where "t/25state_input.test and src/state.c: legacy input/mode coverage, no Kitty progressive-enhancement/stack test found by independent search." :agrees :not-covered)
                (:suite :esctest2 :where "esctest/tests: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered)
                (:suite :vttest :where "vttest-snapshots: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered))
  :reference ((:subject :kitty :run "nested-stack-scored-first" :outcome :pass :tier 1) (:subject :kitty :run "nested-stack-scored-first.lisp.repeat" :outcome :pass :tier 1) (:subject :kitty :run "nested-stack-demo-first" :outcome :pass :tier 1) (:subject :kitty :run "nested-stack-demo-first.lisp.repeat" :outcome :pass :tier 1) (:subject :ghostty-vt :run "ghostty-final" :outcome :pass :tier 1))
  :status :verified
  :notes "Both cold-start Kitty demos were visually reviewed against their plain descriptions and the observed numeric replies; the library agrees. Evidence paths and acquisition commands are in private-docs/m3-jobs/m3b-V1.org. Fresh acquisition uses the immutable V1 catalog snapshot; test-body hashes match the current catalog. The wave forbids results/ import, so --stale cannot resolve these filenames until M3c imports the complete generations.")

(verification :behaviour kitty-keyboard-protocol/keyboard/or-flags
  :source-audit (:date "2026-11-16" :agent "V1 independent adversarial verifier" :result :confirmed
                 :notes "Progressive enhancement, lines 294-310: update mode 2 enables requested bits without clearing other bits. Existing 1 plus requested 2 and 8 gives 11.")
  :cross-suite ((:suite :libvterm :where "t/25state_input.test and src/state.c: legacy input/mode coverage, no Kitty progressive-enhancement/stack test found by independent search." :agrees :not-covered)
                (:suite :esctest2 :where "esctest/tests: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered)
                (:suite :vttest :where "vttest-snapshots: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered))
  :reference ((:subject :kitty :run "or-flags-scored-first" :outcome :pass :tier 1) (:subject :kitty :run "or-flags-scored-first.lisp.repeat" :outcome :pass :tier 1) (:subject :kitty :run "or-flags-demo-first" :outcome :pass :tier 1) (:subject :kitty :run "or-flags-demo-first.lisp.repeat" :outcome :pass :tier 1) (:subject :ghostty-vt :run "ghostty-final" :outcome :pass :tier 1))
  :status :verified
  :notes "Both cold-start Kitty demos were visually reviewed against their plain descriptions and the observed numeric replies; the library agrees. Evidence paths and acquisition commands are in private-docs/m3-jobs/m3b-V1.org. Fresh acquisition uses the immutable V1 catalog snapshot; test-body hashes match the current catalog. The wave forbids results/ import, so --stale cannot resolve these filenames until M3c imports the complete generations.")

(verification :behaviour kitty-keyboard-protocol/keyboard/pop-default-one
  :source-audit (:date "2026-11-16" :agent "V1 independent adversarial verifier" :result :confirmed
                 :notes "Progressive enhancement, lines 321-331: omitted pop count is one. Saving 1 and activating 8, then omitting the count, restores 1.")
  :cross-suite ((:suite :libvterm :where "t/25state_input.test and src/state.c: legacy input/mode coverage, no Kitty progressive-enhancement/stack test found by independent search." :agrees :not-covered)
                (:suite :esctest2 :where "esctest/tests: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered)
                (:suite :vttest :where "vttest-snapshots: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered))
  :reference ((:subject :kitty :run "pop-default-one-scored-first" :outcome :pass :tier 1) (:subject :kitty :run "pop-default-one-scored-first.lisp.repeat" :outcome :pass :tier 1) (:subject :kitty :run "pop-default-one-demo-first" :outcome :pass :tier 1) (:subject :kitty :run "pop-default-one-demo-first.lisp.repeat" :outcome :pass :tier 1) (:subject :ghostty-vt :run "ghostty-final" :outcome :pass :tier 1))
  :status :verified
  :notes "Both cold-start Kitty demos were visually reviewed against their plain descriptions and the observed numeric replies; the library agrees. Evidence paths and acquisition commands are in private-docs/m3-jobs/m3b-V1.org. Fresh acquisition uses the immutable V1 catalog snapshot; test-body hashes match the current catalog. The wave forbids results/ import, so --stale cannot resolve these filenames until M3c imports the complete generations.")

(verification :behaviour kitty-keyboard-protocol/keyboard/push-default-zero
  :source-audit (:date "2026-11-16" :agent "V1 independent adversarial verifier" :result :confirmed
                 :notes "Progressive enhancement, lines 321-331: omitted push flags mean zero. Saving 9 with an omitted value activates 0 and a subsequent pop restores 9.")
  :cross-suite ((:suite :libvterm :where "t/25state_input.test and src/state.c: legacy input/mode coverage, no Kitty progressive-enhancement/stack test found by independent search." :agrees :not-covered)
                (:suite :esctest2 :where "esctest/tests: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered)
                (:suite :vttest :where "vttest-snapshots: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered))
  :reference ((:subject :kitty :run "push-default-zero-scored-first" :outcome :pass :tier 1) (:subject :kitty :run "push-default-zero-scored-first.lisp.repeat" :outcome :pass :tier 1) (:subject :kitty :run "push-default-zero-demo-first" :outcome :pass :tier 1) (:subject :kitty :run "push-default-zero-demo-first.lisp.repeat" :outcome :pass :tier 1) (:subject :ghostty-vt :run "ghostty-final" :outcome :pass :tier 1))
  :status :verified
  :notes "Both cold-start Kitty demos were visually reviewed against their plain descriptions and the observed numeric replies; the library agrees. Evidence paths and acquisition commands are in private-docs/m3-jobs/m3b-V1.org. Fresh acquisition uses the immutable V1 catalog snapshot; test-body hashes match the current catalog. The wave forbids results/ import, so --stale cannot resolve these filenames until M3c imports the complete generations.")

(verification :behaviour kitty-keyboard-protocol/keyboard/query-current-flags
  :source-audit (:date "2026-11-16" :agent "V1 independent adversarial verifier" :result :tightened
                 :notes "Progressive enhancement, lines 312-319: the query returns the current feature value. Added a second consecutive query of setting 9 to exercise the stated non-mutating behavior rather than checking only the first response.")
  :cross-suite ((:suite :libvterm :where "t/25state_input.test and src/state.c: legacy input/mode coverage, no Kitty progressive-enhancement/stack test found by independent search." :agrees :not-covered)
                (:suite :esctest2 :where "esctest/tests: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered)
                (:suite :vttest :where "vttest-snapshots: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered))
  :reference ((:subject :kitty :run "query-current-flags-scored-first" :outcome :pass :tier 1) (:subject :kitty :run "query-current-flags-scored-first.lisp.repeat" :outcome :pass :tier 1) (:subject :kitty :run "query-current-flags-demo-first" :outcome :pass :tier 1) (:subject :kitty :run "query-current-flags-demo-first.lisp.repeat" :outcome :pass :tier 1) (:subject :ghostty-vt :run "ghostty-final" :outcome :pass :tier 1))
  :status :verified
  :notes "Both cold-start Kitty demos were visually reviewed against their plain descriptions and the observed numeric replies; the library agrees. Evidence paths and acquisition commands are in private-docs/m3-jobs/m3b-V1.org. Fresh acquisition uses the immutable V1 catalog snapshot; test-body hashes match the current catalog. The wave forbids results/ import, so --stale cannot resolve these filenames until M3c imports the complete generations.")

(verification :behaviour kitty-keyboard-protocol/keyboard/release-event
  :source-audit (:date "2026-11-16" :agent "V1 independent adversarial verifier" :result :confirmed
                 :notes "Event types, lines 223-243, and Report event types, lines 378-391: press defaults to type 1 and release is type 3. Accept omitted or explicit press type; Escape is outside the Enter/Tab/Backspace exception.")
  :cross-suite ((:suite :libvterm :where "t/25state_input.test and src/state.c: legacy input/mode coverage, no Kitty progressive-enhancement/stack test found by independent search." :agrees :not-covered)
                (:suite :esctest2 :where "esctest/tests: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered)
                (:suite :vttest :where "vttest-snapshots: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered))
  :reference ((:subject :kitty :run "release-event-scored-first" :outcome :pass :tier 1) (:subject :kitty :run "release-event-scored-first.lisp.repeat" :outcome :pass :tier 1) (:subject :kitty :run "release-event-demo-first" :outcome :pass :tier 1) (:subject :kitty :run "release-event-demo-first.lisp.repeat" :outcome :pass :tier 1) (:subject :ghostty-vt :run "ghostty-final" :outcome :pass :tier 1))
  :status :draft
  :notes "Draft despite numerical passes: both Kitty input demos show (no answer), not captured bytes. Shared formatter repair and fresh readable captures are required before promotion. Evidence paths and acquisition commands are in private-docs/m3-jobs/m3b-V1.org. Fresh acquisition uses the immutable V1 catalog snapshot; test-body hashes match the current catalog. The wave forbids results/ import, so --stale cannot resolve these filenames until M3c imports the complete generations.")

(verification :behaviour kitty-keyboard-protocol/keyboard/repeat-event
  :source-audit (:date "2026-11-16" :agent "V1 independent adversarial verifier" :result :confirmed
                 :notes "Event types, lines 223-243, and Report event types, lines 378-391: repeated Escape uses event type 2 and release uses 3. Library explicit repeat is not OS autorepeat. Kitty's missing admitted key-repeat route prevents original-reference verification.")
  :cross-suite ((:suite :libvterm :where "t/25state_input.test and src/state.c: legacy input/mode coverage, no Kitty progressive-enhancement/stack test found by independent search." :agrees :not-covered)
                (:suite :esctest2 :where "esctest/tests: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered)
                (:suite :vttest :where "vttest-snapshots: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered))
  :reference ((:subject :kitty :run "shard" :outcome :error :tier 1) (:subject :ghostty-vt :run "ghostty-final" :outcome :pass :tier 1))
  :status :draft
  :notes "Draft: Kitty's admitted repeat route is unavailable; release during cleanup is classified as late input and aborts the scheduler. The error reference is the actual retained private shard, not a completed aggregate or terminal failure. No repeat demo or cold pair was acquired. Library repeat is API-only. Input demos also lack an observed-byte formatter. Evidence paths and acquisition commands are in private-docs/m3-jobs/m3b-V1.org. Fresh acquisition uses the immutable V1 catalog snapshot; test-body hashes match the current catalog. The wave forbids results/ import, so --stale cannot resolve these filenames until M3c imports the complete generations.")

(verification :behaviour kitty-keyboard-protocol/keyboard/replace-flags
  :source-audit (:date "2026-11-16" :agent "V1 independent adversarial verifier" :result :tightened
                 :notes "Progressive enhancement, lines 294-310: explicit mode 1 and omitted mode replace all feature bits. The matrix checks 31,1,2,4,24,0,8. Replaced standalone 16 with 24 because Report associated text, lines 430-437, leaves use without 8 undefined, including no inference about its flag query.")
  :cross-suite ((:suite :libvterm :where "t/25state_input.test and src/state.c: legacy input/mode coverage, no Kitty progressive-enhancement/stack test found by independent search." :agrees :not-covered)
                (:suite :esctest2 :where "esctest/tests: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered)
                (:suite :vttest :where "vttest-snapshots: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered))
  :reference ((:subject :kitty :run "replace-flags-scored-first" :outcome :pass :tier 1) (:subject :kitty :run "replace-flags-scored-first.lisp.repeat" :outcome :pass :tier 1) (:subject :kitty :run "replace-flags-demo-first" :outcome :pass :tier 1) (:subject :kitty :run "replace-flags-demo-first.lisp.repeat" :outcome :pass :tier 1) (:subject :ghostty-vt :run "ghostty-final" :outcome :pass :tier 1))
  :status :verified
  :notes "Both cold-start Kitty demos were visually reviewed against their plain descriptions and the observed numeric replies; the library agrees. Evidence paths and acquisition commands are in private-docs/m3-jobs/m3b-V1.org. Fresh acquisition uses the immutable V1 catalog snapshot; test-body hashes match the current catalog. The wave forbids results/ import, so --stale cannot resolve these filenames until M3c imports the complete generations.")

(verification :behaviour kitty-keyboard-protocol/keyboard/stack-underflow
  :source-audit (:date "2026-11-16" :agent "V1 independent adversarial verifier" :result :confirmed
                 :notes "Progressive enhancement, lines 321-331: exhausting saved levels resets flags. With one saved level, pop 2 yields 0; another pop leaves 0. No arbitrary full-stack depth is tested.")
  :cross-suite ((:suite :libvterm :where "t/25state_input.test and src/state.c: legacy input/mode coverage, no Kitty progressive-enhancement/stack test found by independent search." :agrees :not-covered)
                (:suite :esctest2 :where "esctest/tests: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered)
                (:suite :vttest :where "vttest-snapshots: independently searched Kitty and progressive-enhancement coverage; no matching protocol tests found." :agrees :not-covered))
  :reference ((:subject :kitty :run "stack-underflow-scored-first" :outcome :pass :tier 1) (:subject :kitty :run "stack-underflow-scored-first.lisp.repeat" :outcome :pass :tier 1) (:subject :kitty :run "stack-underflow-demo-first" :outcome :pass :tier 1) (:subject :kitty :run "stack-underflow-demo-first.lisp.repeat" :outcome :pass :tier 1) (:subject :ghostty-vt :run "ghostty-final" :outcome :pass :tier 1))
  :status :verified
  :notes "Both cold-start Kitty demos were visually reviewed against their plain descriptions and the observed numeric replies; the library agrees. Evidence paths and acquisition commands are in private-docs/m3-jobs/m3b-V1.org. Fresh acquisition uses the immutable V1 catalog snapshot; test-body hashes match the current catalog. The wave forbids results/ import, so --stale cannot resolve these filenames until M3c imports the complete generations.")

