(behaviour :id kitty-keyboard-protocol/keyboard/detect-before-da1 :origin :kitty
  :title "Keyboard flags arrive before the device identity"
  :description "Send the flags query followed by one primary device attributes query. Require exactly one flags reply, even if its value is zero, before the identity. Watch for late or extra bytes for 100 ms after the fence, within a 1000 ms deadline."
  :plain-title "Does the terminal answer the keyboard question first?"
  :explain "Two questions go out together. A terminal that understands the keyboard question should answer it before giving its identity. An identity alone means no keyboard answer was seen within the window."
  :you-should-see "The demo shows the two questions in words and the actual reply bytes. Look for a number followed by u before the identity ending in c. Zero is a valid answer."
  :exemplar (:system :kitty :caveat "A pinned kitty on a private virtual display, not physical hardware.")
  :sequences ((:csi "?" #\u :name "KITTY-KEYBOARD-QUERY") (:csi "" #\c :name "DA"))
  :area :keyboard :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :kitty-keyboard-protocol-doc :where "Detection of support for this protocol"))
  :status :draft
  :tests ((test :slug :scored :kind :reply :steps ((:expect-before-fence)))
          (test :slug :demo :kind :reply
            :steps ((:expect-before-fence)
                    (:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "Keyboard flags first, device identity second")
                           (:csi "3;1" #\H) (:text "Expected: flags ending in u, identity ending in c; then 100 ms quiet"))
                    (:show-observation :at (5 1) :label "Reply bytes: ")
                    (:snapshot)))))
