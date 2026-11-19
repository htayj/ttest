(behaviour :id kitty-keyboard-protocol/keyboard/nested-stack :origin :kitty
  :title "Restoring nested keyboard settings in order"
  :description "Two nested pushes restore the most recently saved setting first. This shallow test asserts no implementation-specific capacity."
  :plain-title "Restoring nested keyboard settings in order"
  :explain "Programs can save settings inside other temporary settings, like putting one bookmark inside another. The demo saves 1 and then 3, uses 9, and restores 3 followed by 1."
  :you-should-see "The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC [ ? 1 u."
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
                    (:send (:csi ">3" #\u))
                    (:send (:csi "?" #\u))
                    (:expect-reply (:csi :private "?" :params (3) :final #\u))
                    (:send (:csi ">9" #\u))
                    (:send (:csi "?" #\u))
                    (:expect-reply (:csi :private "?" :params (9) :final #\u))
                    (:send (:csi "<" #\u))
                    (:send (:csi "?" #\u))
                    (:expect-reply (:csi :private "?" :params (3) :final #\u))
                    (:send (:csi "<" #\u))
                    (:send (:csi "?" #\u))
                    (:expect-reply (:csi :private "?" :params (1) :final #\u)))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))
          (test :slug :demo :kind :reply
            :setup ((:send (:csi "=0" #\u)))
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "Restoring nested keyboard settings in order")
                           (:csi "3;1" #\H) (:text "Gesture: Save 1 then 3; use 9; pop back through 3 to 1")
                           (:csi "5;1" #\H) (:text "Expected escaped bytes: ESC [ ? 1 u"))
                    (:send (:csi "=1" #\u))
                    (:send (:csi "?" #\u))
                    (:expect-reply (:csi :private "?" :params (1) :final #\u))
                    (:send (:csi ">3" #\u))
                    (:send (:csi "?" #\u))
                    (:expect-reply (:csi :private "?" :params (3) :final #\u))
                    (:send (:csi ">9" #\u))
                    (:send (:csi "?" #\u))
                    (:expect-reply (:csi :private "?" :params (9) :final #\u))
                    (:send (:csi "<" #\u))
                    (:send (:csi "?" #\u))
                    (:expect-reply (:csi :private "?" :params (3) :final #\u))
                    (:send (:csi "<" #\u))
                    (:send (:csi "?" #\u))
                    (:expect-reply (:csi :private "?" :params (1) :final #\u))
                    (:show-observation :at (7 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))))
