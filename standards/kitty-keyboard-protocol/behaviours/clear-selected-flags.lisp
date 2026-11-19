(behaviour :id kitty-keyboard-protocol/keyboard/clear-selected-flags :origin :kitty
  :title "Turning off selected keyboard settings"
  :description "Mode 3 removes selected bits and preserves the other enabled bits."
  :plain-title "Turning off selected keyboard settings"
  :explain "A program can turn off selected keyboard features without disturbing the others. The demo enables all five features, then removes features 1 and 2; the remaining settings add up to 28."
  :you-should-see "The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC [ ? 2 8 u."
  :exemplar (:system :kitty :caveat "Kitty is the originating implementation. An owned virtual X display and pinned US keyboard layout are used; not physical keyboard hardware.")
  :sequences ((:csi "?" #\u :name "KITTY-KEYBOARD-QUERY")
              (:csi "=flags;mode" #\u :name "KITTY-KEYBOARD-FLAGS")
              (:csi ">flags" #\u :name "KITTY-KEYBOARD-PUSH")
              (:csi "<number" #\u :name "KITTY-KEYBOARD-POP"))
  :area :keyboard :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :kitty-keyboard-protocol-doc :where "Progressive enhancement: flag update modes, query and stack operations"))
  :status :verified
  :notes "Independently source-audited by V1. Shallow saved-setting tests do not prescribe stack capacity. Clearing features 1 and 2 leaves feature 16 paired with feature 8; no undefined combination is asserted. Reference evidence is retained privately for M3c import."
  :tests ((test :slug :scored :kind :reply
            :setup ((:send (:csi "=0" #\u)))
            :steps ((:send (:csi "=31" #\u))
                    (:send (:csi "?" #\u))
                    (:expect-reply (:csi :private "?" :params (31) :final #\u))
                    (:send (:csi "=3;3" #\u))
                    (:send (:csi "?" #\u))
                    (:expect-reply (:csi :private "?" :params (28) :final #\u)))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))
          (test :slug :demo :kind :reply
            :setup ((:send (:csi "=0" #\u)))
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "Turning off selected keyboard settings")
                           (:csi "3;1" #\H) (:text "Gesture: Start with 31, then remove bits 1 and 2")
                           (:csi "5;1" #\H) (:text "Expected escaped bytes: ESC [ ? 2 8 u"))
                    (:send (:csi "=31" #\u))
                    (:send (:csi "?" #\u))
                    (:expect-reply (:csi :private "?" :params (31) :final #\u))
                    (:send (:csi "=3;3" #\u))
                    (:send (:csi "?" #\u))
                    (:expect-reply (:csi :private "?" :params (28) :final #\u))
                    (:show-observation :at (7 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))))
