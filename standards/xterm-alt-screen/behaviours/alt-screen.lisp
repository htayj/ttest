(behaviour :id xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor :origin :xterm
  :title "Mode 1049 saves the cursor on entry and restores it when reset"
  :description "Setting private mode 1049 saves the cursor as DECSC does before switching to the alternate screen; resetting it switches back to the normal screen and restores the cursor as DECRC does, so the cursor returns to where it was when the mode was set."
  :plain-title "Coming back from a full-screen program with the cursor where it was"
  :explain "Full-screen programs such as editors and pagers switch to a separate, second screen while they run and switch back when they exit. The switch remembers where the cursor was, so after the program quits the cursor is back at the end of the shell's text, ready for the next command."
  :you-should-see "The cursor was put between the brackets on row 8, then the terminal switched to the second screen, moved the cursor elsewhere and switched back. The cursor must be resting between the brackets again, and all the text must be on screen as it was drawn. A cursor somewhere else means the position was not remembered."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where mode 1049 comes from, so it is the reference itself; the picture is xterm's own window.")
  :sequences ((:csi "?1049" #\h :name "?1049"))
  :area :alt-screen :observability (:cursor) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Functions using CSI, CSI ? Pm h, DECSET, Ps = 1 0 4 9, Save cursor as in DECSC ... switch to the Alternate Screen Buffer")
            (:doc :ctlseqs :where "Functions using CSI, CSI ? Pm l, DECRST, Ps = 1 0 4 9, Use Normal Screen Buffer and restore cursor as in DECRC"))
  :status :verified
  :notes "Every test resets mode 1049 in :restore so a failure does not leave the terminal on the alternate screen."
  :tests ((test :slug :cursor-returns :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:csi "?1049" #\h) (:csi "20;30" #\H) (:csi "?1049" #\l))
                    (:expect-cursor 5 10))
            :restore ((:send (:csi "?1049" #\l))))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Coming back from a full-screen program with the cursor where it was")
                           (:csi "3;1" #\H)
                           (:text "The cursor was put between the brackets below, then the terminal switched")
                           (:csi "4;1" #\H)
                           (:text "to its second screen, moved the cursor away there, and switched back.")
                           (:csi "6;1" #\H)
                           (:text "If the position was remembered the cursor rests in the brackets again.")
                           (:csi "8;1" #\H) (:text "The cursor should rest between these brackets: [ ]")
                           (:csi "8;49" #\H) (:csi "?1049" #\h)
                           (:csi "12;1" #\H) (:text "This is the second screen; it must not be visible.")
                           (:csi "20;30" #\H) (:csi "?1049" #\l))
                    (:expect-cursor 8 49)
                    (:snapshot))
            :restore ((:send (:csi "?1049" #\l))))))

(behaviour :id xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry :origin :xterm
  :title "Mode 1049 clears the alternate screen when switching to it"
  :description "Setting private mode 1049 switches to the alternate screen buffer and clears it first, so text left on the alternate screen earlier (for example with mode 47, which does not clear) is gone, and nothing from the normal screen shows."
  :plain-title "A full-screen program starts on an empty second screen"
  :explain "When a full-screen program switches to the second screen, that screen is wiped first. The program starts from a blank page instead of seeing leftovers from the last program that used the second screen, and the shell's text stays safe on the first screen."
  :you-should-see "The picture shows the second screen. Only the title and the explanation are on it; rows 6 and 8 are empty. Text there was written earlier on the second screen (row 6) and on the first screen (row 8) and says what went wrong if it is visible: row 6 means the second screen was not wiped, row 8 means the terminal did not switch screens at all."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where mode 1049 comes from, so it is the reference itself; the picture is xterm's own window.")
  :sequences ((:csi "?1049" #\h :name "?1049"))
  :area :alt-screen :observability (:grid :checksum) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Functions using CSI, CSI ? Pm h, DECSET, Ps = 1 0 4 9, ... switch to the Alternate Screen Buffer, clearing it first"))
  :status :verified
  :notes "Mode 47 is used to leave text on the alternate screen beforehand because it switches without clearing; on a terminal whose mode 47 also clears, the first test passes without proving the clearing. Content is read through the library grid or, on xterm, through DECRQCRA."
  :tests ((test :slug :stale-text-cleared :kind :grid
            :steps ((:send (:csi "?47" #\h) (:csi "3;1" #\H) (:text "stale alternate text") (:csi "?47" #\l)
                           (:csi "4;1" #\H) (:text "normal screen text") (:csi "?1049" #\h))
                    (:expect-grid (:row 3 "") (:row 4 "")))
            :restore ((:send (:csi "?47" #\l) (:csi "?1049" #\l))))
          (test :slug :demo :kind :grid
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "?47" #\h) (:csi "2" #\J)
                           (:csi "6;1" #\H)
                           (:text "If you can read this line, the second screen was not wiped.")
                           (:csi "?47" #\l)
                           (:csi "8;1" #\H)
                           (:text "If you can read this line, the terminal did not switch screens."))
                    (:send (:csi "?1049" #\h)
                           (:csi "1;1" #\H) (:text "A full-screen program starts on an empty second screen")
                           (:csi "3;1" #\H)
                           (:text "This is the second screen. It was wiped when the terminal switched to it,")
                           (:csi "4;1" #\H) (:text "so rows 6 and 8 below should be empty."))
                    (:expect-grid (:row 6 "") (:row 8 ""))
                    (:snapshot))
            :restore ((:send (:csi "?47" #\l) (:csi "?1049" #\l))))))

(behaviour :id xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit :origin :xterm
  :title "Resetting mode 1049 shows the normal screen again with its contents intact"
  :description "While mode 1049 is set, output goes to the alternate screen buffer and the normal screen's contents are kept aside; resetting the mode switches back and shows the normal screen as it was, whatever was written on the alternate screen. DECRQM reports mode 1049 as set while the alternate screen is in use and reset after."
  :plain-title "The shell's text comes back after a full-screen program exits"
  :explain "While a full-screen program such as an editor runs on the second screen, the shell's text is kept safe on the first. When the program exits, the terminal switches back and the shell's earlier output reappears exactly as it was, instead of the editor's last screen."
  :you-should-see "Row 6 reads \"Normal screen text: this line must be back after the switch.\" The terminal switched to the second screen, filled rows 6 to 10 with a warning there, and switched back, so no warning about the second screen is visible. A visible warning means the terminal did not switch back, or never had a second screen and wrote over the first."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where mode 1049 comes from, so it is the reference itself; the picture is xterm's own window.")
  :sequences ((:csi "?1049" #\h :name "?1049")
              (:csi "?1049" #\l :name "?1049"))
  :area :alt-screen :observability (:grid :checksum :mode) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Functions using CSI, CSI ? Pm l, DECRST, Ps = 1 0 4 9, Use Normal Screen Buffer and restore cursor as in DECRC")
            (:doc :ctlseqs :where "The Alternate Screen Buffer"))
  :status :verified
  :tests ((test :slug :contents-return :kind :grid
            :steps ((:send (:csi "3;1" #\H) (:text "normal screen text") (:csi "?1049" #\h)
                           (:csi "3;1" #\H) (:text "alternate text"))
                    (:expect-grid (:row 3 "alternate text"))
                    (:send (:csi "?1049" #\l))
                    (:expect-grid (:row 3 "normal screen text")))
            :restore ((:send (:csi "?1049" #\l))))
          (test :slug :mode-reported :kind :mode
            :steps ((:send (:csi "?1049" #\h))
                    (:expect-mode (:dec 1049) :set)
                    (:send (:csi "?1049" #\l))
                    (:expect-mode (:dec 1049) :reset))
            :restore ((:send (:csi "?1049" #\l))))
          (test :slug :demo :kind :grid
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "The shell's text comes back after a full-screen program exits")
                           (:csi "3;1" #\H)
                           (:text "The terminal switched to its second screen, wrote a warning over rows 6 to 10")
                           (:csi "4;1" #\H) (:text "there, and switched back. No warning should be visible.")
                           (:csi "6;1" #\H)
                           (:text "Normal screen text: this line must be back after the switch."))
                    (:send (:csi "?1049" #\h)
                           (:csi "6;1" #\H)
                           (:text "SECOND SCREEN: if you can read this, the terminal did not switch back")
                           (:csi "7;1" #\H) (:text "SECOND SCREEN SECOND SCREEN SECOND SCREEN SECOND SCREEN")
                           (:csi "8;1" #\H) (:text "SECOND SCREEN SECOND SCREEN SECOND SCREEN SECOND SCREEN")
                           (:csi "9;1" #\H) (:text "SECOND SCREEN SECOND SCREEN SECOND SCREEN SECOND SCREEN")
                           (:csi "10;1" #\H) (:text "SECOND SCREEN SECOND SCREEN SECOND SCREEN SECOND SCREEN")
                           (:csi "?1049" #\l) (:csi "12;1" #\H))
                    (:expect-grid (:row 6 "Normal screen text: this line must be back after the switch.")
                                  (:row 7 ""))
                    (:snapshot))
            :restore ((:send (:csi "?1049" #\l))))))

(behaviour :id xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit :origin :xterm
  :title "Resetting mode 1047 clears the alternate screen before switching back"
  :description "Setting private mode 1047 switches to the alternate screen buffer; resetting it clears that buffer first and then switches to the normal screen, so the alternate screen holds nothing when it is next shown without clearing (mode 47)."
  :plain-title "Leaving the second screen wipes it behind you"
  :explain "One of the ways to switch to the second screen wipes it on the way out. Whatever a program left there is gone, so the next program that shows the second screen without wiping it first does not reveal the last program's text."
  :you-should-see "The picture shows the second screen. A line was written on row 8 of the second screen and the terminal then left it with the wiping switch; now the second screen is shown again without wiping. Only the title and explanation should be visible: if row 8 says \"If you can read this line, leaving the second screen did not wipe it\", the wipe did not happen."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where mode 1047 comes from, so it is the reference itself; the picture is xterm's own window.")
  :sequences ((:csi "?1047" #\l :name "?1047")
              (:csi "?47" #\h :name "?47"))
  :area :alt-screen :observability (:grid :checksum) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Functions using CSI, CSI ? Pm l, DECRST, Ps = 1 0 4 7, Use Normal Screen Buffer, xterm. Clear the screen first if in the Alternate Screen Buffer"))
  :status :verified
  :notes "Mode 47 shows the alternate screen without clearing it, which makes the leftover text visible when the clear on leaving was skipped; on a terminal whose mode 47 clears anyway, the test passes without proving the rule."
  :tests ((test :slug :left-empty :kind :grid
            :steps ((:send (:csi "?1047" #\h) (:csi "4;1" #\H) (:text "alternate text") (:csi "?1047" #\l)
                           (:csi "?47" #\h))
                    (:expect-grid (:row 4 "")))
            :restore ((:send (:csi "?47" #\l) (:csi "?1047" #\l))))
          (test :slug :demo :kind :grid
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "?1047" #\h) (:csi "2" #\J)
                           (:csi "8;1" #\H)
                           (:text "If you can read this line, leaving the second screen did not wipe it.")
                           (:csi "?1047" #\l) (:csi "?47" #\h)
                           (:csi "1;1" #\H) (:text "Leaving the second screen wipes it behind you")
                           (:csi "3;1" #\H)
                           (:text "This is the second screen, shown again without wiping it. A line was")
                           (:csi "4;1" #\H)
                           (:text "written on row 8 before the terminal left it the last time, and leaving")
                           (:csi "5;1" #\H) (:text "should have wiped it, so row 8 should be empty."))
                    (:expect-grid (:row 8 ""))
                    (:snapshot))
            :restore ((:send (:csi "?47" #\l) (:csi "?1047" #\l))))))

(behaviour :id xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor :origin :xterm
  :title "Setting mode 1048 saves the cursor as DECSC does and resetting it restores the cursor"
  :description "Setting private mode 1048 saves the cursor as DECSC does, without changing screens; resetting it restores the cursor as DECRC does, so the cursor returns to the position it had when the mode was set."
  :plain-title "Remembering the cursor position with the screen-switching codes"
  :explain "Some terminal descriptions save and restore the cursor with the same family of codes that switch screens, but without switching. The terminal remembers where the cursor was and puts it back when told, so a program can draw elsewhere and return."
  :you-should-see "The cursor was put between the brackets on row 8 and its position remembered; it was then moved elsewhere and told to return. The cursor must be resting between the brackets. A cursor somewhere else means the position was not remembered or not restored."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where mode 1048 comes from, so it is the reference itself; the picture is xterm's own window.")
  :sequences ((:csi "?1048" #\h :name "?1048")
              (:csi "?1048" #\l :name "?1048"))
  :area :alt-screen :observability (:cursor) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Functions using CSI, CSI ? Pm h, DECSET, Ps = 1 0 4 8, Save cursor as in DECSC")
            (:doc :ctlseqs :where "Functions using CSI, CSI ? Pm l, DECRST, Ps = 1 0 4 8, Restore cursor as in DECRC"))
  :status :verified
  :notes "xterm answers DECRQM ?1048 with 1 (set) whether or not a position was saved, so this behaviour is observed only through the cursor."
  :tests ((test :slug :cursor-returns :kind :cursor
            :steps ((:send (:csi "6;12" #\H) (:csi "?1048" #\h) (:csi "1;1" #\H) (:csi "?1048" #\l))
                    (:expect-cursor 6 12)))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Remembering the cursor position with the screen-switching codes")
                           (:csi "3;1" #\H)
                           (:text "The cursor was put between the brackets below and its position saved,")
                           (:csi "4;1" #\H) (:text "then it was moved away and told to return.")
                           (:csi "6;1" #\H)
                           (:text "If the position was remembered the cursor rests in the brackets again.")
                           (:csi "8;1" #\H) (:text "The cursor should rest between these brackets: [ ]")
                           (:csi "8;49" #\H) (:csi "?1048" #\h) (:csi "20;30" #\H) (:csi "?1048" #\l))
                    (:expect-cursor 8 49)
                    (:snapshot)))))
