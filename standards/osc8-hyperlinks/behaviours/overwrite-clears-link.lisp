(behaviour :id osc8-hyperlinks/cells/overwrite-clears-link :origin (:disputed :vte :iterm2)
  :title "An unlinked overwrite replaces the URI on the overwritten cell only"
  :description "Hyperlinks belong to painted cells. Painting an ordinary character over a linked cell replaces its link attribute, while a neighboring cell that was not repainted keeps its URI."
  :plain-title "Replacing a letter removes its old link"
  :explain "The demo paints linked AB, closes the link setting, moves back over A and replaces it with an ordinary X. B is left untouched."
  :you-should-see "Row 6 contains XB. X should have no link, while B still points to the expected address printed below. The library checks cell URIs; the window picture cannot establish them."
  :exemplar (:system :ghostty-vt :stand-in t
             :caveat "Diagnostic cross-check only: libghostty-vt is not the VTE/iTerm2 origin and its synthetic pictures are not GUI screenshots. The originating reference is unavailable; no original exemplar is asserted.")
  :sequences ((:osc "8;;URI" :name "OSC8"))
  :area :cells :observability (:hyperlink) :encoding-axis :any :detection :none
  :sources ((:doc :osc8-hyperlinks-doc :where "The escape sequence, subsequent painted cells") (:doc :osc8-hyperlinks-doc :where "A note on opening/closing hyperlinks, hyperlink as a character-cell attribute"))
  :status :draft
  :notes "VTE/iTerm2 origin remains disputed. Neither originating GUI reference is available this wave. libghostty-vt is a metadata cross-check, never an origin exemplar. A GUI picture alone is diagnostic. An admitted native readback of the tested cells, tied to the current case by a fresh marker, can check their contents; a link claim needs the target metadata, not just the visible text. No OSC 8 query or reply is assumed; missing replies say nothing about support. No id grouping, hover styling, URI length limit or click-launch claim is made. Independent source audit and metadata cross-check are recorded in verification.lisp. The unavailable originating reference keeps this rule draft."
  :tests ((test :slug :scored :kind :hyperlink :geometry (24 80)
            :steps ((:send (:osc "8;;") (:csi "0" #\m) (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:csi "6;1" #\H) (:osc "8;;https://example.invalid/a") (:text "AB") (:osc "8;;") (:csi "6;1" #\H) (:text "X"))
                    (:expect-link 6 1 :uri nil)
                    (:expect-link 6 2 :uri "https://example.invalid/a"))
            :restore ((:send (:osc "8;;"))))
          (test :slug :demo :kind :hyperlink :geometry (24 80)
            :steps ((:send (:osc "8;;") (:csi "0" #\m) (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:csi "1;1" #\H) (:text "Replacing a letter removes its old link") (:csi "3;1" #\H) (:text "OSC 8: no browser is opened; addresses are never retrieved.") (:csi "8;1" #\H) (:text "Expected X: no link") (:csi "9;1" #\H) (:text "Expected B: https://example.invalid/a"))
                    (:send (:csi "6;1" #\H) (:osc "8;;https://example.invalid/a") (:text "AB") (:osc "8;;") (:csi "6;1" #\H) (:text "X"))
                    (:expect-link 6 1 :uri nil)
                    (:expect-link 6 2 :uri "https://example.invalid/a")
                    (:snapshot))
            :restore ((:send (:osc "8;;"))))))
