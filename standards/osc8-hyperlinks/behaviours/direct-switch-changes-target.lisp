(behaviour :id osc8-hyperlinks/cells/direct-switch-changes-target :origin (:disputed :vte :iterm2)
  :title "Opening a different URI without closing first changes only subsequently painted cells"
  :description "A new OSC 8 target replaces the current hyperlink setting without requiring a close. Earlier painted cells keep their own URI; later cells use the new URI."
  :plain-title "Switching directly to a different link"
  :explain "The demo prints A with one destination, changes directly to a second destination and prints B, then closes the link setting."
  :you-should-see "Row 6 contains AB. The expected lines list a different reserved destination for each letter. Cell URI readback checks the difference; identical-looking letters in a screenshot do not prove it."
  :exemplar (:system :ghostty-vt :stand-in t
             :caveat "Diagnostic cross-check only: libghostty-vt is not the VTE/iTerm2 origin and its synthetic pictures are not GUI screenshots. The originating reference is unavailable; no original exemplar is asserted.")
  :sequences ((:osc "8;;URI" :name "OSC8"))
  :area :cells :observability (:hyperlink) :encoding-axis :any :detection :none
  :sources ((:doc :osc8-hyperlinks-doc :where "A note on opening/closing hyperlinks, direct switch without closing") (:doc :osc8-hyperlinks-doc :where "The escape sequence, subsequent painted cells"))
  :status :draft
  :notes "VTE/iTerm2 origin remains disputed. Neither originating GUI reference is available this wave. libghostty-vt is a metadata cross-check, never an origin exemplar. A GUI picture alone is diagnostic. An admitted native readback of the tested cells, tied to the current case by a fresh marker, can check their contents; a link claim needs the target metadata, not just the visible text. No OSC 8 query or reply is assumed; missing replies say nothing about support. No id grouping, hover styling, URI length limit or click-launch claim is made. Independent source audit and metadata cross-check are recorded in verification.lisp. The unavailable originating reference keeps this rule draft."
  :tests ((test :slug :scored :kind :hyperlink :geometry (24 80)
            :steps ((:send (:osc "8;;") (:csi "0" #\m) (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:csi "6;1" #\H) (:osc "8;;https://example.invalid/a") (:text "A") (:osc "8;;https://example.invalid/b") (:text "B") (:osc "8;;"))
                    (:expect-link 6 1 :uri "https://example.invalid/a")
                    (:expect-link 6 2 :uri "https://example.invalid/b"))
            :restore ((:send (:osc "8;;"))))
          (test :slug :demo :kind :hyperlink :geometry (24 80)
            :steps ((:send (:osc "8;;") (:csi "0" #\m) (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:csi "1;1" #\H) (:text "Switching directly to a different link") (:csi "3;1" #\H) (:text "OSC 8: no browser is opened; addresses are never retrieved.") (:csi "8;1" #\H) (:text "Expected A: https://example.invalid/a") (:csi "9;1" #\H) (:text "Expected B: https://example.invalid/b"))
                    (:send (:csi "6;1" #\H) (:osc "8;;https://example.invalid/a") (:text "A") (:osc "8;;https://example.invalid/b") (:text "B") (:osc "8;;"))
                    (:expect-link 6 1 :uri "https://example.invalid/a")
                    (:expect-link 6 2 :uri "https://example.invalid/b")
                    (:snapshot))
            :restore ((:send (:osc "8;;"))))))
