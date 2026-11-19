(behaviour :id kitty-keyboard-protocol/keyboard/or-flags :origin :kitty
  :title "Adding keyboard settings without clearing others"
  :description "Mode 2 combines the requested bits with the existing mask."
  :plain-title "Adding keyboard settings without clearing others"
  :explain "A program can enable additional keyboard features without losing those already enabled. The demo starts with feature 1 and adds features 2 and 8; the answer should contain their combined value, 11."
  :you-should-see "The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC [ ? 1 1 u."
  :exemplar (:system :kitty :caveat "Kitty is the originating implementation. An owned virtual X display and pinned US keyboard layout are used; not physical keyboard hardware.")
  :sequences ((:csi "?" #\u :name "KITTY-KEYBOARD-QUERY")
              (:csi "=flags;mode" #\u :name "KITTY-KEYBOARD-FLAGS")
              (:csi ">flags" #\u :name "KITTY-KEYBOARD-PUSH")
              (:csi "<number" #\u :name "KITTY-KEYBOARD-POP"))
  :area :keyboard :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :kitty-keyboard-protocol-doc :where "Progressive enhancement: flag update modes, query and stack operations"))
  :status :verified
  :notes "Independently source-audited by V1. Shallow saved-setting tests do not prescribe stack capacity. Reference evidence is retained privately for M3c import."
  :tests ((test :slug :scored :kind :reply
            :setup ((:send (:csi "=0" #\u)))
            :steps ((:send (:csi "=1" #\u))
                    (:send (:csi "?" #\u))
                    (:expect-reply (:csi :private "?" :params (1) :final #\u))
                    (:send (:csi "=10;2" #\u))
                    (:send (:csi "?" #\u))
                    (:expect-reply (:csi :private "?" :params (11) :final #\u)))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))
          (test :slug :demo :kind :reply
            :setup ((:send (:csi "=0" #\u)))
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "Adding keyboard settings without clearing others")
                           (:csi "3;1" #\H) (:text "Gesture: Start with 1, then add bits 2 and 8")
                           (:csi "5;1" #\H) (:text "Expected escaped bytes: ESC [ ? 1 1 u"))
                    (:send (:csi "=1" #\u))
                    (:send (:csi "?" #\u))
                    (:expect-reply (:csi :private "?" :params (1) :final #\u))
                    (:send (:csi "=10;2" #\u))
                    (:send (:csi "?" #\u))
                    (:expect-reply (:csi :private "?" :params (11) :final #\u))
                    (:show-observation :at (7 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))))
