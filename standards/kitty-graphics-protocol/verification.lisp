(verification :behaviour kitty-graphics-protocol/graphics/query-rgb-replies
  :source-audit (:date "2026-11-16" :agent "V2 independent verifier" :result :confirmed
                 :notes "Pinned graphics-protocol.rst, Querying support and available transmission mediums: valid identified a=q data receives OK before the following DA1 reply. Suppressing responses and Control data reference establish q=0. Strictly decoded the 1x1 RGB payload; inspected the runner DA1 barrier and actual RX order.")
  :cross-suite ((:suite :libvterm :where "t/02parser.test APC framing and t/29state_fallback.test APC fallback; no Kitty graphics semantics" :agrees :not-covered)
                (:suite :esctest2 :where "tests/apc.py ignores generic APC; no graphics query test" :agrees :not-covered))
  :reference ((:subject :kitty :run "references/2026-11-16T144928Z-f567/kitty-final-render" :outcome :pass :tier 1)
              (:subject :kitty :run "references/2026-11-16T144928Z-f567/kitty-final-render.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty :run "references/2026-11-16T144936Z-37c7/ghostty-final-render" :outcome :pass :tier 1)
              (:subject :ghostty :run "references/2026-11-16T144936Z-37c7/ghostty-final-render.lisp.repeat" :outcome :pass :tier 1)
              (:subject :xterm :run "references/2026-11-16T143218Z-87cd/xterm-query" :outcome :unsupported :tier 1
               :notes "Diagnostic negative only: answered DA1 without graphics reply, not a claim of xterm conformance to this protocol."
               :superseded-by "pairs/2026-11-20T225004Z-a6a9/run")
              (:subject :xterm :run "references/2026-11-16T143218Z-87cd/xterm-query.lisp.repeat" :outcome :unsupported :tier 1
               :superseded-by "pairs/2026-11-20T225004Z-a6a9/run.lisp.repeat")
              (:subject :xterm :run "pairs/2026-11-20T225004Z-a6a9/run" :outcome :unsupported :tier 1)
              (:subject :xterm :run "pairs/2026-11-20T225004Z-a6a9/run.lisp.repeat" :outcome :unsupported :tier 1))
  :status :verified
  :notes "Independent cold pairs and reviewed screenshots are under the V2 scratch evidence root named in private-docs/m3-jobs/m3b-V2.org. M3c owns public result/exemplar import; no scratch-only evidence is claimed imported.")

(verification :behaviour kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix
  :source-audit (:date "2026-11-16" :agent "V2 independent verifier" :result :tightened
                 :notes "Pinned graphics-protocol.rst, Requesting image ids from the terminal: simultaneous i and I requires EINVAL unless silenced. The source does not require explanatory words or a colon suffix. Accept bare EINVAL or EINVAL: followed by arbitrary text; no implementation-specific explanation is compared. Kitty and Ghostty actually use different explanations.")
  :cross-suite ((:suite :libvterm :where "t/02parser.test and t/29state_fallback.test cover APC framing/fallback, not graphics identifiers" :agrees :not-covered)
                (:suite :esctest2 :where "tests/apc.py; no Kitty identifier error oracle" :agrees :not-covered))
  :reference ((:subject :kitty :run "references/2026-11-16T144928Z-f567/kitty-final-render" :outcome :pass :tier 1)
              (:subject :kitty :run "references/2026-11-16T144928Z-f567/kitty-final-render.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty :run "references/2026-11-16T144936Z-37c7/ghostty-final-render" :outcome :pass :tier 1)
              (:subject :ghostty :run "references/2026-11-16T144936Z-37c7/ghostty-final-render.lisp.repeat" :outcome :pass :tier 1))
  :status :verified
  :notes "Actual reply observations and both cold demo captures reviewed. Evidence locations and source hash inventory are in private-docs/m3-jobs/m3b-V2.org; public import remains M3c work.")

(verification :behaviour kitty-graphics-protocol/graphics/query-does-not-store
  :source-audit (:date "2026-11-16" :agent "V2 independent verifier" :result :confirmed
                 :notes "Pinned graphics-protocol.rst, Querying support and available transmission mediums forbids storing query data. Display images on screen specifies ENOENT for absent images and echoing p. The fixture deletes a fresh positive id, queries it successfully, then attempts placement. Existing-image preservation is deliberately outside this rule.")
  :cross-suite ((:suite :libvterm :where "t/02parser.test and t/29state_fallback.test; no image-storage query oracle" :agrees :not-covered)
                (:suite :esctest2 :where "tests/apc.py; no Kitty query storage test" :agrees :not-covered))
  :reference ((:subject :kitty :run "references/2026-11-16T144928Z-f567/kitty-final-render" :outcome :pass :tier 1)
              (:subject :kitty :run "references/2026-11-16T144928Z-f567/kitty-final-render.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty :run "references/2026-11-16T144936Z-37c7/ghostty-final-render" :outcome :pass :tier 1)
              (:subject :ghostty :run "references/2026-11-16T144936Z-37c7/ghostty-final-render.lisp.repeat" :outcome :pass :tier 1))
  :status :verified
  :notes "Corrected the demo's inaccurate no-display-request label: a display is requested, but no picture should appear. Captures and independent runs are listed in private-docs/m3-jobs/m3b-V2.org.")

(verification :behaviour kitty-graphics-protocol/graphics/transmission-acknowledged
  :source-audit (:date "2026-11-16" :agent "V2 independent verifier" :result :confirmed
                 :notes "Pinned graphics-protocol.rst, Querying support and available transmission mediums specifies OK after successfully loading data with a positive id. Control data reference distinguishes transmit-only a=t from combined a=T. Strict base64 decoding confirms four red RGB pixels. Only acceptance is scored, never rendering.")
  :cross-suite ((:suite :libvterm :where "t/02parser.test and t/29state_fallback.test; no Kitty transmission acknowledgement" :agrees :not-covered)
                (:suite :esctest2 :where "tests/apc.py; no Kitty transmission test" :agrees :not-covered))
  :reference ((:subject :kitty :run "references/2026-11-16T144928Z-f567/kitty-final-render" :outcome :pass :tier 1)
              (:subject :kitty :run "references/2026-11-16T144928Z-f567/kitty-final-render.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty :run "references/2026-11-16T144936Z-37c7/ghostty-final-render" :outcome :pass :tier 1)
              (:subject :ghostty :run "references/2026-11-16T144936Z-37c7/ghostty-final-render.lisp.repeat" :outcome :pass :tier 1))
  :status :verified
  :notes "Reviewed text-only demo captures; no display action is sent. Fresh cold-pair evidence is listed in private-docs/m3-jobs/m3b-V2.org; public import is deferred to M3c.")

(verification :behaviour kitty-graphics-protocol/graphics/placement-acknowledged
  :source-audit (:date "2026-11-16" :agent "V2 independent verifier" :result :confirmed
                 :notes "Pinned graphics-protocol.rst, Display images on screen specifies OK for a known image and adds the positive placement id p to that response. Upload is a=t and placement is a=p. The visible 2x2 red illustration is not the scored assertion.")
  :cross-suite ((:suite :libvterm :where "t/02parser.test and t/29state_fallback.test; no graphics placement acknowledgement" :agrees :not-covered)
                (:suite :esctest2 :where "tests/apc.py; no Kitty placement-id test" :agrees :not-covered))
  :reference ((:subject :kitty :run "references/2026-11-16T144928Z-f567/kitty-final-render" :outcome :pass :tier 1)
              (:subject :kitty :run "references/2026-11-16T144928Z-f567/kitty-final-render.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty :run "references/2026-11-16T144936Z-37c7/ghostty-final-render" :outcome :pass :tier 1)
              (:subject :ghostty :run "references/2026-11-16T144936Z-37c7/ghostty-final-render.lisp.repeat" :outcome :pass :tier 1))
  :status :verified
  :notes "Reply and labelled tiny-square demo independently reviewed on the origin and cross-check. No ACK-derived pixel verdict. Evidence is listed in private-docs/m3-jobs/m3b-V2.org.")

(verification :behaviour kitty-graphics-protocol/graphics/missing-image-enoent
  :source-audit (:date "2026-11-16" :agent "V2 independent verifier" :result :confirmed
                 :notes "Pinned graphics-protocol.rst, Display images on screen explicitly gives ENOENT: followed by an unspecified explanation for missing images; p is included when supplied. Positive fresh ids and cleanup prevent accidental reuse. The expected-absence demo label now describes the actual attempted display.")
  :cross-suite ((:suite :libvterm :where "t/02parser.test and t/29state_fallback.test; no missing Kitty image oracle" :agrees :not-covered)
                (:suite :esctest2 :where "tests/apc.py; no Kitty ENOENT test" :agrees :not-covered))
  :reference ((:subject :kitty :run "references/2026-11-16T144928Z-f567/kitty-final-render" :outcome :pass :tier 1)
              (:subject :kitty :run "references/2026-11-16T144928Z-f567/kitty-final-render.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty :run "references/2026-11-16T144936Z-37c7/ghostty-final-render" :outcome :pass :tier 1)
              (:subject :ghostty :run "references/2026-11-16T144936Z-37c7/ghostty-final-render.lisp.repeat" :outcome :pass :tier 1))
  :status :verified
  :notes "No free-form error explanation is scored. Independent cold-pair runs and media are listed in private-docs/m3-jobs/m3b-V2.org; public import is M3c work.")

(verification :behaviour kitty-graphics-protocol/graphics/delete-frees-image
  :source-audit (:date "2026-11-16" :agent "V2 independent verifier" :result :confirmed
                 :notes "Pinned graphics-protocol.rst, Deleting images: uppercase I frees data once no references remain. An acknowledged unplaced upload has no scrollback placements; d=I without p removes it, and subsequent placement must report ENOENT under Display images on screen. This rule makes no visible-pixel-erasure claim.")
  :cross-suite ((:suite :libvterm :where "t/02parser.test and t/29state_fallback.test; no Kitty image-data lifetime oracle" :agrees :not-covered)
                (:suite :esctest2 :where "tests/apc.py; no Kitty uppercase-delete test" :agrees :not-covered))
  :reference ((:subject :kitty :run "references/2026-11-16T144928Z-f567/kitty-final-render" :outcome :pass :tier 1)
              (:subject :kitty :run "references/2026-11-16T144928Z-f567/kitty-final-render.lisp.repeat" :outcome :pass :tier 1)
              (:subject :ghostty :run "references/2026-11-16T144936Z-37c7/ghostty-final-render" :outcome :pass :tier 1)
              (:subject :ghostty :run "references/2026-11-16T144936Z-37c7/ghostty-final-render.lisp.repeat" :outcome :pass :tier 1))
  :status :verified
  :notes "Reviewed successful upload followed by missing-image response after deletion; no picture requested before deletion. Evidence is listed in private-docs/m3-jobs/m3b-V2.org.")

(verification :behaviour kitty-graphics-protocol/graphics/opaque-rgb-placement
  :source-audit (:date "2026-11-16" :agent "V2 independent verifier" :result :tightened
                 :notes "Pinned graphics-protocol.rst, RGB and RGBA data and Controlling displayed image layout establish 16x16 opaque sRGB pixels at cell upper-left anchors without c/r scaling. Removed ACK assertions that incorrectly yielded a tier-1 conformance pass. Both cases are now purely visual, with exact-colour regression comparison and explicit capture; no rendering deadline is invented.")
  :cross-suite ((:suite :libvterm :where "t/02parser.test and t/29state_fallback.test cover framing only; no Kitty pixel oracle" :agrees :not-covered)
                (:suite :esctest2 :where "tests/apc.py; no Kitty RGB rendering test" :agrees :not-covered))
  :reference ((:subject :kitty :run "pairs/2026-12-17T104632Z-f66e/run" :outcome :pass :tier 4)
              (:subject :ghostty :run "pairs/2026-12-17T104415Z-754a/run" :outcome :pass :tier 4)
              (:subject :kitty :run "pairs/2026-12-01T022832Z-8d1e/run" :superseded-by "pairs/2026-12-17T104632Z-f66e/run" :outcome :fail :tier 4)
              (:subject :ghostty :run "pairs/2026-12-01T022630Z-f601/run" :superseded-by "pairs/2026-12-17T104415Z-754a/run" :outcome :pass :tier 4)
              (:subject :kitty :run "references/2026-11-16T144928Z-f567/kitty-final-render" :superseded-by "pairs/2026-12-17T104632Z-f66e/run" :outcome :visual-unconfirmed :tier 4)
              (:subject :kitty :run "references/2026-11-16T144928Z-f567/kitty-final-render.lisp.repeat" :superseded-by "pairs/2026-12-17T104632Z-f66e/run" :outcome :visual-unconfirmed :tier 4)
              (:subject :ghostty :run "references/2026-11-16T144936Z-37c7/ghostty-final-render" :superseded-by "pairs/2026-12-17T104415Z-754a/run" :outcome :visual-unconfirmed :tier 4)
              (:subject :ghostty :run "references/2026-11-16T144936Z-37c7/ghostty-final-render.lisp.repeat" :superseded-by "pairs/2026-12-17T104415Z-754a/run" :outcome :visual-unconfirmed :tier 4))
  :status :draft
  :notes "Pixel-only rule cannot be promoted from replies or manual inspection. The 2026-11-16 kitty (f567) and Ghostty (37c7) cold pairs had identical decoded pixels, with exactly 256 pixels of each colour in the prescribed 16x16 boxes. These superseded pairs were diagnostic measurements, not an approved baseline or tier-1/2 proof. Earlier unscored kitty captures lacked the blocks despite successful acceptance in diagnostic q=0 runs; the checkpoint/footer variant drew them. Full diagnostics and capture selection are recorded in private-docs/m3-jobs/m3b-V2.org. The current rule requires exact square pixels and no changes elsewhere on the screen. In the 2026-12-01 kitty cold pair (8d1e), the scored and demo cases in both runs had 0/0/0 wrong square pixels and 395 changed pixels outside the squares, so they failed. The Ghostty cold pair (f601) passed. On 2026-12-17, kitty (f66e) and Ghostty (754a) both drew the three exact squares with no changed pixels elsewhere on the blank canvas in both cold runs.")
