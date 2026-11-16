(behaviour :id kitty-keyboard-protocol/keyboard/query-current-flags :origin :kitty
  :title "Reading the current keyboard settings"
  :description "A query reports the current enhancement bit mask rather than changing it."
  :plain-title "Reading the current keyboard settings"
  :explain "Programs can ask which keyboard features are enabled without changing them. The demo selects setting 9 and asks twice; the final answer should still contain 9."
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
                    (:send (:csi "?" #\u))
                    (:expect-reply (:csi :private "?" :params (9) :final #\u)))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))
          (test :slug :demo :kind :reply
            :setup ((:send (:csi "=0" #\u)))
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "Reading the current keyboard settings")
                           (:csi "3;1" #\H) (:text "Gesture: Set flags to 9, then ask twice for the current flags")
                           (:csi "5;1" #\H) (:text "Expected escaped bytes: ESC [ ? 9 u"))
                    (:send (:csi "=9" #\u))
                    (:send (:csi "?" #\u))
                    (:expect-reply (:csi :private "?" :params (9) :final #\u))
                    (:send (:csi "?" #\u))
                    (:expect-reply (:csi :private "?" :params (9) :final #\u))
                    (:show-observation :at (7 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))))
