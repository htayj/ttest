(behaviour :id osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor :origin (:disputed :vte :iterm2)
  :title "A painted cell retains its target URI while the adjacent cell after close is unlinked"
  :description "Opening OSC 8 assigns its URI to the cells painted before the close. Closing changes the setting for later painted cells, not the URI already stored on earlier cells."
  :plain-title "A link stops before the next letter"
  :explain "The demo prints a linked A, closes the link setting, and prints B immediately next to it. A points to the reserved example address and B has no link."
  :you-should-see "Row 6 contains AB. The expected lines name A's destination and say B has no link. Only cell URI readback, not the visible letters or their styling, checks those destinations."
  :exemplar (:system :ghostty-vt :stand-in t
             :caveat "Diagnostic cross-check only: libghostty-vt is not the VTE/iTerm2 origin and its synthetic pictures are not GUI screenshots. The originating reference is unavailable; no original exemplar is asserted.")
  :sequences ((:osc "8;;URI" :name "OSC8"))
  :area :cells :observability (:hyperlink) :encoding-axis :any :detection :none
  :sources ((:doc :osc8-hyperlinks-doc :where "The escape sequence, subsequent painted cells and closing") (:doc :osc8-hyperlinks-doc :where "A note on opening/closing hyperlinks, per-cell attribute model"))
  :status :draft
  :notes "VTE/iTerm2 origin remains disputed. Neither originating GUI reference is available this wave. libghostty-vt is a metadata cross-check, never an origin exemplar. A GUI picture alone is diagnostic. An admitted native readback of the tested cells, tied to the current case by a fresh marker, can check their contents; a link claim needs the target metadata, not just the visible text. No OSC 8 query or reply is assumed; missing replies say nothing about support. No id grouping, hover styling, URI length limit or click-launch claim is made. Independent source audit and metadata cross-check are recorded in verification.lisp. The unavailable originating reference keeps this rule draft."
  :tests ((test :slug :scored :kind :hyperlink :geometry (24 80)
            :steps ((:send (:osc "8;;") (:csi "0" #\m) (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:csi "6;1" #\H) (:osc "8;;https://example.invalid/a") (:text "A") (:osc "8;;") (:text "B"))
                    (:expect-link 6 1 :uri "https://example.invalid/a")
                    (:expect-link 6 2 :uri nil))
            :restore ((:send (:osc "8;;"))))
          (test :slug :demo :kind :hyperlink :geometry (24 80)
            :steps ((:send (:osc "8;;") (:csi "0" #\m) (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:csi "1;1" #\H) (:text "A link stops before the next letter") (:csi "3;1" #\H) (:text "OSC 8: no browser is opened; addresses are never retrieved.") (:csi "8;1" #\H) (:text "Expected A: https://example.invalid/a") (:csi "9;1" #\H) (:text "Expected B: no link"))
                    (:send (:csi "6;1" #\H) (:osc "8;;https://example.invalid/a") (:text "A") (:osc "8;;") (:text "B"))
                    (:expect-link 6 1 :uri "https://example.invalid/a")
                    (:expect-link 6 2 :uri nil)
                    (:snapshot))
            :restore ((:send (:osc "8;;"))))))
