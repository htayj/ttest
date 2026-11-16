(behaviour :id kitty-keyboard-protocol/keyboard/associated-text :origin :kitty
  :title "Including the typed letter inside a key report"
  :description "With flags 8 and 16 together, the key report includes the associated lowercase a as Unicode decimal value 97."
  :plain-title "Including the typed letter inside a key report"
  :explain "A program can ask for both the key identity and the letter it would type in one report. The demo taps A without Shift; the expected report contains 97 twice, for the key and for lowercase a."
  :you-should-see "The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The observed report may spell out the default modifier as 1 between the two semicolons. ESC means the escape byte, and 0x0D means carriage return."
  :exemplar (:system :kitty :caveat "Kitty is the originating implementation. An owned virtual X display and pinned US keyboard layout are used; not physical keyboard hardware.")
  :sequences ((:csi "?" #\u :name "KITTY-KEYBOARD-QUERY")
              (:csi "=flags;mode" #\u :name "KITTY-KEYBOARD-FLAGS")
              (:csi ">flags" #\u :name "KITTY-KEYBOARD-PUSH")
              (:csi "<number" #\u :name "KITTY-KEYBOARD-POP"))
  :area :keyboard :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :kitty-keyboard-protocol-doc :where "Report associated text") (:doc :kitty-keyboard-protocol-doc :where "Text as code points"))
  :status :draft
  :notes "Independently source-audited by V1; pinned US layout. Flag 16 is never tested alone; its behavior without flag 8 is undefined. Draft: captured bytes pass the library cross-check, but the shared observation formatter displays (no answer) for input observations. Kitty captures confirm this display gap; promotion awaits an honest observed-byte demo."
  :tests ((test :slug :scored :kind :input
            :setup ((:send (:csi "=0" #\u)))
            :steps ((:send (:csi "=24" #\u))
                    (:input (:press :a :mods () :event :tap) (:expect-input (:one-of (:bytes 27 91 57 55 59 59 57 55 117) (:bytes 27 91 57 55 59 49 59 57 55 117)))))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))
          (test :slug :demo :kind :input
            :setup ((:send (:csi "=0" #\u)))
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "Including the typed letter inside a key report")
                           (:csi "3;1" #\H) (:text "Gesture: Tap A without modifiers")
                           (:csi "5;1" #\H) (:text "Expected escaped bytes: ESC [ 9 7 ; ; 9 7 u"))
                    (:send (:csi "=24" #\u))
                    (:input (:press :a :mods () :event :tap) (:expect-input (:one-of (:bytes 27 91 57 55 59 59 57 55 117) (:bytes 27 91 57 55 59 49 59 57 55 117))))
                    (:show-observation :at (7 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))))
