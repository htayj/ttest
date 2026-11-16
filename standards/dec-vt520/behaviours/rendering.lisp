(behaviour :id dec-vt520/rendering/decscusr-selects-visible-shape :origin :dec-vt510 :level 4
  :title "A block cursor and an underline cursor"
  :description "Two pictures show the same cursor position between brackets. The first requests a steady block; the second requests a steady underline."
  :plain-title "A block cursor and an underline cursor"
  :explain "Two pictures show the same cursor position between brackets. The first requests a steady block; the second requests a steady underline."
  :you-should-see "In block, the blank between brackets on row 8 contains a filled cursor block. In underline, the same blank has only a thin underline. The bracket text does not change. Neither picture tests blinking."
  :exemplar (:system :xterm-520 :stand-in t
             :caveat "Xterm stand-in on an owned display, not DEC firmware. Diagnostic evidence does not establish hardware conformance.")
  :sequences ((:csi "Ps " #\q :name "DECSCUSR"))
  :area :rendering :observability (:pixels) :encoding-axis :any :detection :none
  :sources ((:doc :dec-vt510-doc :where "DECSCUSR—Set Cursor Style, Ps=2 steady block, Ps=4 steady underline")
            (:doc :dec-host-interface-checklist :where "DECSCUSR, first used VT510"))
  :status :draft
  :notes "Pixel-only draft. Home matches existing dec-vt520 cursor rules; their registry Level 4 and state/report verdicts remain unchanged. The VT510 manual specifies steady styles 2 and 4. No invented vertical-bar style or temporal claim. Separate named images prevent one final cursor from impersonating both shapes."
  :tests ((test :slug :scored :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:text "A block cursor and an underline cursor") (:csi "8;1" #\H) (:text "Cursor target: [ ]") (:csi "8;17" #\H) (:csi "?25" #\h) (:csi "2 " #\q))
                    (:expect-golden :name "block" :region (:cells 8 16 8 18) :method :rgba-exact)
                    (:snapshot :name "block")
                    (:send (:csi "4 " #\q))
                    (:expect-golden :name "underline" :region (:cells 8 16 8 18) :method :rgba-exact)
                    (:snapshot :name "underline"))
            :restore ((:send (:csi "2 " #\q) (:csi "?25" #\h))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:text "A block cursor and an underline cursor") (:csi "8;1" #\H) (:text "Cursor target: [ ]") (:csi "8;17" #\H) (:csi "?25" #\h) (:csi "2 " #\q))
                    (:expect-golden :name "block" :region (:cells 8 16 8 18) :method :rgba-exact)
                    (:snapshot :name "block")
                    (:send (:csi "4 " #\q))
                    (:expect-golden :name "underline" :region (:cells 8 16 8 18) :method :rgba-exact)
                    (:snapshot :name "underline"))
            :restore ((:send (:csi "2 " #\q) (:csi "?25" #\h))))))
