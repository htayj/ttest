(behaviour :id kitty-keyboard-protocol/keyboard/repeat-event :origin :kitty
  :title "Distinguishing a repeated key from its first press"
  :description "Event reporting assigns event type 2 to a repeated Escape key while it remains held."
  :plain-title "Distinguishing a repeated key from its first press"
  :explain "A program can distinguish a held key repeating from its first press. The demo requests one Escape repeat followed by release; the expected event numbers are 2 and 3. This requires a repeat injection route, which the real Kitty adapter does not currently provide."
  :you-should-see "The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. On an unavailable repeat route the observation must say unavailable; on the library route the final displayed bytes include both the repeat and the release."
  :exemplar (:system :kitty :caveat "Kitty is the originating implementation. An owned virtual X display and pinned US keyboard layout are used; not physical keyboard hardware.")
  :sequences ((:csi "?" #\u :name "KITTY-KEYBOARD-QUERY")
              (:csi "=flags;mode" #\u :name "KITTY-KEYBOARD-FLAGS")
              (:csi ">flags" #\u :name "KITTY-KEYBOARD-PUSH")
              (:csi "<number" #\u :name "KITTY-KEYBOARD-POP"))
  :area :keyboard :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :kitty-keyboard-protocol-doc :where "Event types") (:doc :kitty-keyboard-protocol-doc :where "Report event types"))
  :status :draft
  :notes "Independently source-audited by V1; pinned US layout. The library encoder supports an explicit repeat action. Real kitty admission does not advertise :key-repeat. The reference attempt aborts after its held press because cleanup release bytes are classified as late input following the unavailable repeat. This is a harness blocker, not a terminal conformance failure or OS autorepeat proof. Draft: captured bytes pass the library cross-check, but the shared observation formatter displays (no answer) for input observations. Kitty captures confirm this display gap; promotion awaits an honest observed-byte demo."
  :tests ((test :slug :scored :kind :input
            :setup ((:send (:csi "=0" #\u)))
            :steps ((:send (:csi "=3" #\u))
                    (:input (:press :escape :mods () :event :down) (:expect-input (:one-of (:bytes 27 91 50 55 117) (:bytes 27 91 50 55 59 49 58 49 117))) (:press :escape :mods () :event :repeat) (:press :escape :mods () :event :up) (:expect-input (:bytes 27 91 50 55 59 49 58 50 117 27 91 50 55 59 49 58 51 117))))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))
          (test :slug :demo :kind :input
            :setup ((:send (:csi "=0" #\u)))
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "Distinguishing a repeated key from its first press")
                           (:csi "3;1" #\H) (:text "Gesture: Hold Escape, request one repeat, then release")
                           (:csi "5;1" #\H) (:text "Expected escaped bytes: ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 3 u"))
                    (:send (:csi "=3" #\u))
                    (:input (:press :escape :mods () :event :down) (:expect-input (:one-of (:bytes 27 91 50 55 117) (:bytes 27 91 50 55 59 49 58 49 117))) (:press :escape :mods () :event :repeat) (:press :escape :mods () :event :up) (:expect-input (:bytes 27 91 50 55 59 49 58 50 117 27 91 50 55 59 49 58 51 117)))
                    (:show-observation :at (7 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))))
