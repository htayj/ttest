(behaviour :id kitty-keyboard-protocol/keyboard/push-default-zero :origin :kitty
  :title "Saving settings with a temporary empty mask"
  :description "A push without a flags parameter activates zero while saving the previous settings."
  :plain-title "Saving settings with a temporary empty mask"
  :explain "A program can save the current keyboard settings and temporarily turn all extra features off. The demo saves setting 9, checks that the temporary setting is 0, then restores 9."
  :you-should-see "The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC [ ? 9 u."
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
            :steps ((:send (:csi "=9" #\u))
                    (:send (:csi "?" #\u))
                    (:expect-reply (:csi :private "?" :params (9) :final #\u))
                    (:send (:csi ">" #\u))
                    (:send (:csi "?" #\u))
                    (:expect-reply (:csi :private "?" :params (0) :final #\u))
                    (:send (:csi "<" #\u))
                    (:send (:csi "?" #\u))
                    (:expect-reply (:csi :private "?" :params (9) :final #\u)))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))
          (test :slug :demo :kind :reply
            :setup ((:send (:csi "=0" #\u)))
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "Saving settings with a temporary empty mask")
                           (:csi "3;1" #\H) (:text "Gesture: Save 9 with an omitted push value; check 0; pop back to 9")
                           (:csi "5;1" #\H) (:text "Expected escaped bytes: ESC [ ? 9 u"))
                    (:send (:csi "=9" #\u))
                    (:send (:csi "?" #\u))
                    (:expect-reply (:csi :private "?" :params (9) :final #\u))
                    (:send (:csi ">" #\u))
                    (:send (:csi "?" #\u))
                    (:expect-reply (:csi :private "?" :params (0) :final #\u))
                    (:send (:csi "<" #\u))
                    (:send (:csi "?" #\u))
                    (:expect-reply (:csi :private "?" :params (9) :final #\u))
                    (:show-observation :at (7 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))))
