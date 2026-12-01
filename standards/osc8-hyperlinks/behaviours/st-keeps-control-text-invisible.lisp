(behaviour :id osc8-hyperlinks/parser/st-keeps-control-text-invisible :origin (:disputed :vte :iterm2)
  :title "An ST-terminated OSC 8 sequence consumes its control text without painting it"
  :description "Opening and closing a short hyperlink must leave only the intended printable letters on screen, including on a terminal that ignores hyperlinks. This checks parser compatibility, not link support."
  :plain-title "Link instructions stay invisible"
  :explain "The demo writes A, asks for a link on B, then closes the link setting and writes C. The address and the invisible instructions must not appear as extra text, even if the terminal ignores the link request."
  :you-should-see "Row 6 must start with ABC followed by blank space. The expected line below also says ABC. This picture checks visible text only; it cannot show whether B has a stored link."
  :exemplar (:system :ghostty-vt :stand-in t
             :caveat "Diagnostic cross-check only: libghostty-vt is not the VTE/iTerm2 origin and its synthetic pictures are not GUI screenshots. The originating reference is unavailable; no original exemplar is asserted.")
  :sequences ((:osc "8;;URI" :name "OSC8"))
  :area :parser :observability (:cursor :grid) :encoding-axis :any :detection :none
  :sources ((:doc :osc8-hyperlinks-doc :where "The escape sequence, syntax and ST termination")
            (:doc :osc8-hyperlinks-doc :where "Backward compatibility")
            (:doc :ecma-48-5 :where "8.3.89 OSC; 8.3.143 ST"))
  :status :draft
  :notes "VTE/iTerm2 origin remains disputed. Neither originating GUI reference is available this wave. libghostty-vt is a metadata cross-check, never an origin exemplar. A GUI picture alone is diagnostic. An admitted native readback of the tested cells, tied to the current case by a fresh marker, can check their contents; a link claim needs the target metadata, not just the visible text. No OSC 8 query or reply is assumed; missing replies say nothing about support. No id grouping, hover styling, URI length limit or click-launch claim is made. Independent source audit and parser cross-check are recorded in verification.lisp. The unavailable originating reference keeps this rule draft. The primary document labels ST as ECMA-48 section 8.3.89, but that section defines OSC; ST is defined in section 8.3.143."
  :tests ((test :slug :scored :kind :grid :geometry (24 80)
            :steps ((:send (:osc "8;;") (:csi "0" #\m) (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:csi "6;1" #\H) (:text "A") (:osc "8;;https://example.invalid/a") (:text "B") (:osc "8;;") (:text "C"))
                    (:expect-grid (:row 6 "ABC                                                                             ")))
            :restore ((:send (:osc "8;;"))))
          (test :slug :demo :kind :grid :geometry (24 80)
            :steps ((:send (:osc "8;;") (:csi "0" #\m) (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:csi "1;1" #\H) (:text "Link instructions stay invisible") (:csi "3;1" #\H) (:text "OSC 8: no browser is opened; addresses are never retrieved.") (:csi "8;1" #\H) (:text "Expected text: ABC") (:csi "9;1" #\H) (:text "Parser safety only; this is not a hyperlink-support test."))
                    (:send (:csi "6;1" #\H) (:text "A") (:osc "8;;https://example.invalid/a") (:text "B") (:osc "8;;") (:text "C"))
                    (:expect-grid (:row 6 "ABC                                                                             "))
                    (:snapshot))
            :restore ((:send (:osc "8;;"))))))
