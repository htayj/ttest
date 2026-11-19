(behaviour :id kitty-keyboard-protocol/keyboard/stack-underflow :origin :kitty
  :title "Resetting settings after popping past saved levels"
  :description "A pop that exhausts the saved entries resets the enhancement flags. No maximum stack depth is assumed."
  :plain-title "Resetting settings after popping past saved levels"
  :explain "Restoring more saved keyboard settings than exist should turn all extra features off. The demo saves one level, restores two, and tries once more; both final answers should contain 0."
  :you-should-see "The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC [ ? 0 u."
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
                    (:send (:csi ">9" #\u))
                    (:send (:csi "<2" #\u))
                    (:send (:csi "?" #\u))
                    (:expect-reply (:csi :private "?" :params (0) :final #\u))
                    (:send (:csi "<" #\u))
                    (:send (:csi "?" #\u))
                    (:expect-reply (:csi :private "?" :params (0) :final #\u)))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))
          (test :slug :demo :kind :reply
            :setup ((:send (:csi "=0" #\u)))
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "Resetting settings after popping past saved levels")
                           (:csi "3;1" #\H) (:text "Gesture: Make one saved level, pop two, then pop the empty stack")
                           (:csi "5;1" #\H) (:text "Expected escaped bytes: ESC [ ? 0 u"))
                    (:send (:csi "=1" #\u))
                    (:send (:csi "?" #\u))
                    (:expect-reply (:csi :private "?" :params (1) :final #\u))
                    (:send (:csi ">9" #\u))
                    (:send (:csi "<2" #\u))
                    (:send (:csi "?" #\u))
                    (:expect-reply (:csi :private "?" :params (0) :final #\u))
                    (:send (:csi "<" #\u))
                    (:send (:csi "?" #\u))
                    (:expect-reply (:csi :private "?" :params (0) :final #\u))
                    (:show-observation :at (7 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))))
