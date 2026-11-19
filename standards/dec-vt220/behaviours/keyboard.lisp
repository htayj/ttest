(behaviour :id dec-vt220/keyboard/decudk-invokes-loaded-string :origin :dec-vt220 :level 2
  :title "A loaded Shift-function key sends its text"
  :description "The program loads UDK into Shift-F6, presses Shift-F6 and then clears the user-defined keys. Only one unlocked key definition is tested, not the whole programmable keyboard."
  :plain-title "A loaded Shift-function key sends its text"
  :explain "The program loads UDK into Shift-F6, presses Shift-F6 and then clears the user-defined keys. Only one unlocked key definition is tested, not the whole programmable keyboard."
  :you-should-see "The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label."
  :exemplar (:system :xterm-220-udk :stand-in t
             :caveat "Xterm stand-in with the admitted VT220 keyboard profile on an owned display, not DEC firmware. Diagnostic evidence does not establish hardware conformance.")
  :sequences ((:dcs "Pc;Pl|Ky/St" :name "DECUDK"))
  :area :keyboard :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :dec-vt220-doc :where "Chapter 4, §§4.15, 4.15.1, User Defined Keys (DECUDK), F6 selector 17, clear parameter Pc and lock parameter Pl"))
  :status :verified-provisional
  :notes "Each e2e case is a dedicated fresh process. Pc=0 clears prior definitions and Pl=1 leaves keys unlocked; Pl=1 does not unlock an already locked keyboard. Restore clears all definitions without locking. No storage limit, key catalogue, locking or persistence claim. An unavailable or locked route stays unobservable/draft."
  :tests ((test :slug :scored :kind :input :geometry (24 80)
            :steps ((:send (:dcs "0;1|17/55444B"))
                    (:input (:press :f6 :mods (:shift) :event :tap) (:expect-input (:bytes 85 68 75))))
            :restore ((:send (:csi "?25" #\h) (:dcs "0;1|"))))
          (test :slug :demo :kind :input :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:text "A loaded Shift-function key sends its text"))
                    (:send (:csi "3;1" #\H) (:text "Gesture: Shift-F6 after loading UDK") (:csi "4;1" #\H) (:text "Expected escaped bytes: U D K"))
                    (:send (:dcs "0;1|17/55444B"))
                    (:input (:press :f6 :mods (:shift) :event :tap) (:expect-input (:bytes 85 68 75)))
                    (:show-observation :at (5 1) :label "Observed escaped bytes: ")
                    (:send (:csi "?25" #\l))
                    (:snapshot))
            :restore ((:send (:csi "?25" #\h) (:dcs "0;1|"))))))
