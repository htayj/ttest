(verification :behaviour osc8-hyperlinks/cells/close-already-closed
  :source-audit (:date "2026-11-16" :agent "V3 (independent adversarial verifier)" :result :confirmed
                 :notes "Pinned OSC8 document, A note on opening/closing hyperlinks: closing while already closed is explicitly legal; the character-cell attribute model makes the next painted X unlinked. The scored case and demo both read X's URI, not its appearance.")
  :cross-suite ((:suite :libvterm :where "934bc2fbf21800ac3458a499df8820ca5fb45fd3, doc/seqs.txt OSC roster and t/: generic OSC parsing, no OSC8 per-cell URI assertion" :agrees :not-covered)
                (:suite :esctest2 :where "2798f12149a19c3295e9b4853ab2da4b2eff1b2b, esctest/tests: no OSC8 close-when-closed test located" :agrees :not-covered)
                (:suite :vttest :where "Private manifest snapshot, esc.c and test sources: osc_8 is an 8-bit introducer, not a hyperlink command test" :agrees :not-covered))
  :reference ((:subject :ghostty-vt :run "pairs/2026-12-01T061806Z-641b/run" :outcome :pass :tier 2)
              (:subject :ghostty :run "pairs/2026-12-01T140150Z-a7f7/run" :outcome :unobservable :tier 1)
              (:subject :xterm :run "pairs/2026-12-01T141243Z-67f4/run" :outcome :unsupported :tier 1)
              (:subject :ghostty-vt :run "references/2026-11-16T142725Z-a20d/ghostty-vt-final" :outcome :pass :tier 2
               :notes "Metadata cross-check only; private V3 scratch run 2026-11-16T142725Z-a20d, not an originating reference." :superseded-by "references/2026-11-20T204346Z-b967/run")
              (:subject :ghostty-vt :run "references/2026-11-20T204346Z-b967/run" :outcome :pass :tier 2)
              (:subject :ghostty :run "references/2026-11-16T142726Z-39ef/ghostty-final" :superseded-by "pairs/2026-12-01T140150Z-a7f7/run" :outcome :unobservable :tier 1
               :notes "GUI diagnostic, run 2026-11-16T142726Z-39ef; both cold starts agree. The tty has no cell URI observer.")
              (:subject :xterm :run "references/2026-11-16T143041Z-9e99/xterm-final" :superseded-by "pairs/2026-12-01T141243Z-67f4/run" :outcome :unobservable :tier 1
               :notes "GUI diagnostic, run 2026-11-16T143041Z-9e99; both cold starts agree. The tty has no cell URI observer."))
  :status :draft
  :notes "The VTE/iTerm2 origin remains disputed and its GUI reference is unavailable. Cross-check success does not justify promotion. GUI cell URI assertions are unobservable, not unsupported hyperlinks; pictures cannot prove a nil URI.")

(verification :behaviour osc8-hyperlinks/cells/direct-switch-changes-target
  :source-audit (:date "2026-11-16" :agent "V3 (independent adversarial verifier)" :result :confirmed
                 :notes "Pinned OSC8 document, A note on opening/closing hyperlinks explicitly permits replacing a target without closing. The escape sequence applies each setting to subsequently painted cells. A retains /a and B receives /b; no shared-id or hover-grouping claim is involved.")
  :cross-suite ((:suite :libvterm :where "934bc2fbf21800ac3458a499df8820ca5fb45fd3, doc/seqs.txt OSC roster and t/: no OSC8 cell target replacement assertion" :agrees :not-covered)
                (:suite :esctest2 :where "2798f12149a19c3295e9b4853ab2da4b2eff1b2b, esctest/tests: no OSC8 direct-switch test located" :agrees :not-covered)
                (:suite :vttest :where "Private manifest snapshot, test sources: no OSC8 direct-switch test located" :agrees :not-covered))
  :reference ((:subject :ghostty-vt :run "pairs/2026-12-01T061806Z-641b/run" :outcome :pass :tier 2)
              (:subject :ghostty :run "pairs/2026-12-01T140150Z-a7f7/run" :outcome :unobservable :tier 1)
              (:subject :xterm :run "pairs/2026-12-01T141243Z-67f4/run" :outcome :unsupported :tier 1)
              (:subject :ghostty-vt :run "references/2026-11-16T142725Z-a20d/ghostty-vt-final" :outcome :pass :tier 2
               :notes "Metadata cross-check only; private V3 scratch run 2026-11-16T142725Z-a20d, not an originating reference." :superseded-by "references/2026-11-20T204346Z-b967/run")
              (:subject :ghostty-vt :run "references/2026-11-20T204346Z-b967/run" :outcome :pass :tier 2)
              (:subject :ghostty :run "references/2026-11-16T142726Z-39ef/ghostty-final" :superseded-by "pairs/2026-12-01T140150Z-a7f7/run" :outcome :unobservable :tier 1
               :notes "GUI diagnostic, run 2026-11-16T142726Z-39ef; both cold starts agree. The tty has no cell URI observer.")
              (:subject :xterm :run "references/2026-11-16T143041Z-9e99/xterm-final" :superseded-by "pairs/2026-12-01T141243Z-67f4/run" :outcome :unobservable :tier 1
               :notes "GUI diagnostic, run 2026-11-16T143041Z-9e99; both cold starts agree. The tty has no cell URI observer."))
  :status :draft
  :notes "The unavailable originating reference keeps this draft. Both exact cell URI assertions are required; a GUI picture of AB or a missing OSC8 reply cannot establish the targets.")

(verification :behaviour osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor
  :source-audit (:date "2026-11-16" :agent "V3 (independent adversarial verifier)" :result :confirmed
                 :notes "Pinned OSC8 document, The escape sequence and A note on opening/closing hyperlinks: the active URI applies to later painted cells, and closing changes the current setting rather than retroactively removing earlier cell attributes. The adjacent A and B assertions test both retention and close scope.")
  :cross-suite ((:suite :libvterm :where "934bc2fbf21800ac3458a499df8820ca5fb45fd3, doc/seqs.txt OSC roster and t/: no OSC8 adjacent linked/unlinked cell assertion" :agrees :not-covered)
                (:suite :esctest2 :where "2798f12149a19c3295e9b4853ab2da4b2eff1b2b, esctest/tests: no OSC8 adjacent-cell URI test located" :agrees :not-covered)
                (:suite :vttest :where "Private manifest snapshot, test sources: no OSC8 adjacent-cell URI test located" :agrees :not-covered))
  :reference ((:subject :ghostty-vt :run "pairs/2026-12-01T061806Z-641b/run" :outcome :pass :tier 2)
              (:subject :ghostty :run "pairs/2026-12-01T140150Z-a7f7/run" :outcome :unobservable :tier 1)
              (:subject :xterm :run "pairs/2026-12-01T141243Z-67f4/run" :outcome :unsupported :tier 1)
              (:subject :ghostty-vt :run "references/2026-11-16T142725Z-a20d/ghostty-vt-final" :outcome :pass :tier 2
               :notes "Metadata cross-check only; private V3 scratch run 2026-11-16T142725Z-a20d, not an originating reference." :superseded-by "references/2026-11-20T204346Z-b967/run")
              (:subject :ghostty-vt :run "references/2026-11-20T204346Z-b967/run" :outcome :pass :tier 2)
              (:subject :ghostty :run "references/2026-11-16T142726Z-39ef/ghostty-final" :superseded-by "pairs/2026-12-01T140150Z-a7f7/run" :outcome :unobservable :tier 1
               :notes "GUI diagnostic, run 2026-11-16T142726Z-39ef; both cold starts agree. The tty has no cell URI observer.")
              (:subject :xterm :run "references/2026-11-16T143041Z-9e99/xterm-final" :superseded-by "pairs/2026-12-01T141243Z-67f4/run" :outcome :unobservable :tier 1
               :notes "GUI diagnostic, run 2026-11-16T143041Z-9e99; both cold starts agree. The tty has no cell URI observer."))
  :status :draft
  :notes "The unavailable originating reference keeps this draft. An absent metadata observer on a tty is not evidence that A lacks a hyperlink. No hyperlink styling, activation or id grouping is asserted.")

(verification :behaviour osc8-hyperlinks/cells/overwrite-clears-link
  :source-audit (:date "2026-11-16" :agent "V3 (independent adversarial verifier)" :result :confirmed
                 :notes "Pinned OSC8 document, The escape sequence and A note on opening/closing hyperlinks: combining subsequent painting with the per-character-cell attribute model implies that painting an unlinked X replaces A's link, while the untouched B retains its target. This is an attribute-model consequence, not a separately quoted overwrite example.")
  :cross-suite ((:suite :libvterm :where "934bc2fbf21800ac3458a499df8820ca5fb45fd3, doc/seqs.txt OSC roster and t/: no OSC8 overwrite URI assertion" :agrees :not-covered)
                (:suite :esctest2 :where "2798f12149a19c3295e9b4853ab2da4b2eff1b2b, esctest/tests: no OSC8 overwrite test located" :agrees :not-covered)
                (:suite :vttest :where "Private manifest snapshot, test sources: no OSC8 overwrite URI test located" :agrees :not-covered))
  :reference ((:subject :ghostty-vt :run "pairs/2026-12-01T061806Z-641b/run" :outcome :pass :tier 2)
              (:subject :ghostty :run "pairs/2026-12-01T140150Z-a7f7/run" :outcome :unobservable :tier 1)
              (:subject :xterm :run "pairs/2026-12-01T141243Z-67f4/run" :outcome :unsupported :tier 1)
              (:subject :ghostty-vt :run "references/2026-11-16T142725Z-a20d/ghostty-vt-final" :outcome :pass :tier 2
               :notes "Metadata cross-check only; private V3 scratch run 2026-11-16T142725Z-a20d, not an originating reference." :superseded-by "references/2026-11-20T204346Z-b967/run")
              (:subject :ghostty-vt :run "references/2026-11-20T204346Z-b967/run" :outcome :pass :tier 2)
              (:subject :ghostty :run "references/2026-11-16T142726Z-39ef/ghostty-final" :superseded-by "pairs/2026-12-01T140150Z-a7f7/run" :outcome :unobservable :tier 1
               :notes "GUI diagnostic, run 2026-11-16T142726Z-39ef; both cold starts agree. The tty has no cell URI observer.")
              (:subject :xterm :run "references/2026-11-16T143041Z-9e99/xterm-final" :superseded-by "pairs/2026-12-01T141243Z-67f4/run" :outcome :unobservable :tier 1
               :notes "GUI diagnostic, run 2026-11-16T143041Z-9e99; both cold starts agree. The tty has no cell URI observer."))
  :status :draft
  :notes "The unavailable originating reference keeps this draft. The unchanged-neighbour assertion guards against a false pass from clearing all links. GUI images show XB but cannot prove either cell attribute.")

(verification :behaviour osc8-hyperlinks/parser/st-keeps-control-text-invisible
  :source-audit (:date "2026-11-16" :agent "V3 (independent adversarial verifier)" :result :tightened
                 :notes "Pinned OSC8 document, The escape sequence and Backward compatibility: an ST-terminated control payload must not paint garbage, whether hyperlinks are implemented or ignored. ECMA-48 fifth edition 8.3.89 defines OSC and 8.3.143 defines ST; the gist's reference to 8.3.89 as ST is a section-number typo. Added precise citations and made the plain explanation describe requesting, not proving, a link on B.")
  :cross-suite ((:suite :libvterm :where "934bc2fbf21800ac3458a499df8820ca5fb45fd3, t/02parser.test, OSC ST (7bit)" :agrees t
                 :notes "Independently checked control-callback rather than printable-text delivery. This covers generic OSC/ST framing, not OSC8 URI storage or the exact ABC case.")
                (:suite :esctest2 :where "2798f12149a19c3295e9b4853ab2da4b2eff1b2b, esctest/tests: no OSC8 payload-invisibility test located" :agrees :not-covered)
                (:suite :vttest :where "Private manifest snapshot, esc.c and test sources: no OSC8 payload-invisibility assertion located" :agrees :not-covered))
  :reference ((:subject :ghostty-vt :run "pairs/2026-12-01T061806Z-641b/run" :outcome :pass :tier 2)
              (:subject :ghostty :run "pairs/2026-12-01T140150Z-a7f7/run" :outcome :pass :tier 2)
              (:subject :xterm :run "pairs/2026-12-01T141243Z-67f4/run" :outcome :pass :tier 2)
              (:subject :ghostty-vt :run "references/2026-11-16T142725Z-a20d/ghostty-vt-final" :outcome :pass :tier 2
               :notes "Parser/grid cross-check only; private V3 scratch run 2026-11-16T142725Z-a20d, not an originating reference." :superseded-by "references/2026-11-20T204346Z-b967/run")
              (:subject :ghostty-vt :run "references/2026-11-20T204346Z-b967/run" :outcome :pass :tier 2)
              (:subject :ghostty :run "references/2026-11-16T142726Z-39ef/ghostty-final" :superseded-by "pairs/2026-12-01T140150Z-a7f7/run" :outcome :pass :tier 2
               :notes "Parser/checksum cross-check, run 2026-11-16T142726Z-39ef; both cold starts agree, not a cell URI or originating-reference observation.")
              (:subject :xterm :run "references/2026-11-16T143041Z-9e99/xterm-final" :superseded-by "pairs/2026-12-01T141243Z-67f4/run" :outcome :pass :tier 2
               :notes "Parser/checksum cross-check, run 2026-11-16T143041Z-9e99; both cold starts agree, not a cell URI or originating-reference observation."))
  :status :draft
  :notes "The unavailable originating reference keeps this draft. The exact visible row assertion is separate from the four cell-URI rules. No reply, cursor position alone, screenshot alone or successful parsing is treated as proof of hyperlink support.")
