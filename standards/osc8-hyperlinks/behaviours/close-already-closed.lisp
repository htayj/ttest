(behaviour :id osc8-hyperlinks/cells/close-already-closed :origin (:disputed :vte :iterm2)
  :title "Closing an already closed hyperlink leaves the next painted cell unlinked"
  :description "An OSC 8 close is legal even when no hyperlink is open. After two closes, the next painted cell has no hyperlink URI."
  :plain-title "Closing a link twice leaves ordinary text"
  :explain "The demo closes the link setting twice, then prints X. X should be ordinary text, with no stored destination."
  :you-should-see "Row 6 contains X. The expected line says that X has no link. A library cell readback checks that invisible property; a window picture cannot prove it."
  :exemplar (:system :ghostty-vt :stand-in t
             :caveat "Diagnostic cross-check only: libghostty-vt is not the VTE/iTerm2 origin and its synthetic pictures are not GUI screenshots. The originating reference is unavailable; no original exemplar is asserted.")
  :sequences ((:osc "8;;URI" :name "OSC8"))
  :area :cells :observability (:hyperlink) :encoding-axis :any :detection :none
  :sources ((:doc :osc8-hyperlinks-doc :where "A note on opening/closing hyperlinks, closing when not open"))
  :status :draft
  :notes "VTE/iTerm2 origin remains disputed. Neither originating GUI reference is available this wave. libghostty-vt is a metadata cross-check, never an origin exemplar. A GUI picture alone is diagnostic. An admitted native readback of the tested cells, tied to the current case by a fresh marker, can check their contents; a link claim needs the target metadata, not just the visible text. No OSC 8 query or reply is assumed; missing replies say nothing about support. No id grouping, hover styling, URI length limit or click-launch claim is made. Independent source audit and metadata cross-check are recorded in verification.lisp. The unavailable originating reference keeps this rule draft."
  :tests ((test :slug :scored :kind :hyperlink :geometry (24 80)
            :steps ((:send (:osc "8;;") (:csi "0" #\m) (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:csi "6;1" #\H) (:osc "8;;") (:osc "8;;") (:text "X"))
                    (:expect-link 6 1 :uri nil))
            :restore ((:send (:osc "8;;"))))
          (test :slug :demo :kind :hyperlink :geometry (24 80)
            :steps ((:send (:osc "8;;") (:csi "0" #\m) (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:csi "1;1" #\H) (:text "Closing a link twice leaves ordinary text") (:csi "3;1" #\H) (:text "OSC 8: no browser is opened; addresses are never retrieved.") (:csi "8;1" #\H) (:text "Expected: X has no link") (:csi "9;1" #\H) (:text "Cell URI readback is required; the picture is diagnostic only."))
                    (:send (:csi "6;1" #\H) (:osc "8;;") (:osc "8;;") (:text "X"))
                    (:expect-link 6 1 :uri nil)
                    (:snapshot))
            :restore ((:send (:osc "8;;"))))))
