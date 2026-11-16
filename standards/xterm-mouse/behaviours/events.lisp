(behaviour :id xterm-mouse/events/normal-reports-press-release :origin :xterm
  :title "Reporting a mouse press and release"
  :description "The terminal is asked to report clicks, then the left button is pressed and released at column 4, row 2. Two reports identify the press and release at that cell."
  :plain-title "Reporting a mouse press and release"
  :explain "The terminal is asked to report clicks, then the left button is pressed and released at column 4, row 2. Two reports identify the press and release at that cell."
  :you-should-see "Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation."
  :exemplar (:system :xterm :caveat "Owned xterm on a virtual X display with pinned US layout; GUI input, not physical hardware.")
  :sequences ((:csi "?1000" #\h :name "?1000"))
  :area :modes :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Mouse Tracking, Normal tracking mode"))
  :status :verified-provisional
  :notes "Independent V6 source audit and two cold xterm scored/demo runs pass. The declared xterm-420 profile fails capture stabilization, while subject xterm is not yet in the shared reference plan. Current policy permits emulator-agreement provisional status. Complete evidence remains in V6 scratch pending M3c import. "
  :tests ((test :slug :scored :kind :input
            :steps ((:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))
                    (:send (:csi "?1000" #\h))
                    (:input (:mouse :down :button :left :at (:cell 2 4)) (:mouse :up :button :left :at (:cell 2 4)) (:expect-input (:bytes 27 91 77 32 36 34 27 91 77 35 36 34))))
            :restore ((:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))))
          (test :slug :demo :kind :input
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:text "Reporting a mouse press and release"))
                    (:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))
                    (:send (:csi "?1000" #\h))
                    (:send (:csi "3;1" #\H) (:text "Gesture: Left click at row 2 column 4") (:csi "4;1" #\H) (:text "Expected escaped bytes: ESC [ M 0x20 $ \" + ESC [ M # $ \""))
                    (:input (:mouse :down :button :left :at (:cell 2 4)) (:mouse :up :button :left :at (:cell 2 4)) (:expect-input (:bytes 27 91 77 32 36 34 27 91 77 35 36 34)))
                    (:show-observation :at (6 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))))))

(behaviour :id xterm-mouse/events/highlight-handshake-completes :origin :xterm
  :title "Finishing a mouse selection handshake"
  :description "The left button is held at column 4, row 2 over a line of text. After its press report, the program supplies the allowed selection rows and starting point, then drags to column 6 before release. The final short selection report identifies column 6, row 2."
  :plain-title "Finishing a mouse selection handshake"
  :explain "The left button is held at column 4, row 2 over a line of text. After its press report, the program supplies the allowed selection rows and starting point, then drags to column 6 before release. The final short selection report identifies column 6, row 2."
  :you-should-see "Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation."
  :exemplar (:system :xterm :caveat "Owned xterm on a virtual X display with pinned US layout; GUI input, not physical hardware.")
  :sequences ((:csi "?1001" #\h :name "?1001") (:csi "1;4;2;1;24" #\T :name "XTHIGHLIGHT"))
  :area :modes :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Mouse Tracking, Highlight tracking, host feedback parameters and short endpoint report")
            (:doc :xterm-button-source :where "TrackMouse and EndExtend: nonempty selection, raw/start and pointer/end comparisons for the short endpoint report"))
  :status :draft
  :notes "Independent V6 source audit and two cold xterm scored/demo runs pass. The declared xterm-420 profile fails capture stabilization, while subject xterm is not yet in the shared reference plan. The library cross-check fails, so current policy leaves this draft. Complete evidence remains in V6 scratch pending M3c import.  The ctlseqs short-report condition is ambiguous about matching start/end locations. xterm button.c EndExtend uses the short report when the raw starting point equals selection start and the released pointer equals selection end. A zero-length selection sent no report in xterm 412; this demo selects two characters and expects the short endpoint report. Both expectations share one input block so the button remains held across host feedback; transactional timeout/watchdog cleanup owns release."
  :tests ((test :slug :scored :kind :input
            :steps ((:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))
                    (:send (:csi "2;1" #\H) (:text "abcdefghijklmnop"))
                    (:send (:csi "?1001" #\h))
                    (:input (:mouse :down :button :left :at (:cell 2 4)) (:expect-input (:bytes 27 91 77 32 36 34)) (:send (:csi "1;4;2;1;24" #\T)) (:mouse :move :at (:cell 2 6)) (:mouse :up :button :left :at (:cell 2 6)) (:expect-input (:bytes 27 91 116 38 34))))
            :restore ((:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))))
          (test :slug :demo :kind :input
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:text "Finishing a mouse selection handshake"))
                    (:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))
                    (:send (:csi "2;1" #\H) (:text "abcdefghijklmnop"))
                    (:send (:csi "?1001" #\h))
                    (:send (:csi "3;1" #\H) (:text "Gesture: Hold left at (2,4); host permits rows; drag to (2,6); release") (:csi "4;1" #\H) (:text "Expected escaped bytes: ESC [ t & \""))
                    (:input (:mouse :down :button :left :at (:cell 2 4)) (:expect-input (:bytes 27 91 77 32 36 34)) (:send (:csi "1;4;2;1;24" #\T)) (:mouse :move :at (:cell 2 6)) (:mouse :up :button :left :at (:cell 2 6)) (:expect-input (:bytes 27 91 116 38 34)))
                    (:show-observation :at (6 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))))))

(behaviour :id xterm-mouse/events/button-motion-requires-button :origin :xterm
  :title "Reporting motion only while a button is held"
  :description "A move without a button produces no input. Holding the left button while moving one cell right produces a press, a motion report, and a release. The pointer is positioned before reporting is enabled."
  :plain-title "Reporting motion only while a button is held"
  :explain "A move without a button produces no input. Holding the left button while moving one cell right produces a press, a motion report, and a release. The pointer is positioned before reporting is enabled."
  :you-should-see "Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation."
  :exemplar (:system :xterm :caveat "Owned xterm on a virtual X display with pinned US layout; GUI input, not physical hardware.")
  :sequences ((:csi "?1002" #\h :name "?1002"))
  :area :modes :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Mouse Tracking, Button-event tracking"))
  :status :verified-provisional
  :notes "Independent V6 source audit and two cold xterm scored/demo runs pass. The declared xterm-420 profile fails capture stabilization, while subject xterm is not yet in the shared reference plan. Current policy permits emulator-agreement provisional status. Complete evidence remains in V6 scratch pending M3c import. "
  :tests ((test :slug :scored :kind :input
            :steps ((:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))
                    (:input (:mouse :move :at (:cell 2 4)) (:expect-input (:bytes )))
                    (:send (:csi "?1002" #\h))
                    (:input (:mouse :move :at (:cell 2 5)) (:expect-input (:bytes )))
                    (:input (:mouse :down :button :left :at (:cell 2 5)) (:mouse :move :at (:cell 2 6)) (:mouse :up :button :left :at (:cell 2 6)) (:expect-input (:bytes 27 91 77 32 37 34 27 91 77 64 38 34 27 91 77 35 38 34))))
            :restore ((:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))))
          (test :slug :demo :kind :input
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:text "Reporting motion only while a button is held"))
                    (:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))
                    (:input (:mouse :move :at (:cell 2 4)) (:expect-input (:bytes )))
                    (:send (:csi "?1002" #\h))
                    (:send (:csi "3;1" #\H) (:text "Gesture: Move to row 2 column 5, no button") (:csi "4;1" #\H) (:text "Expected escaped bytes: (empty capture)"))
                    (:input (:mouse :move :at (:cell 2 5)) (:expect-input (:bytes )))
                    (:show-observation :at (6 1) :label "Observed escaped bytes: ")
                    (:send (:csi "9;1" #\H) (:text "Gesture: Hold at column 5, move to 6, release") (:csi "10;1" #\H) (:text "Expected escaped bytes: ESC [ M 0x20 % \" + ESC [ M @ & \" + ESC [ M # & \""))
                    (:input (:mouse :down :button :left :at (:cell 2 5)) (:mouse :move :at (:cell 2 6)) (:mouse :up :button :left :at (:cell 2 6)) (:expect-input (:bytes 27 91 77 32 37 34 27 91 77 64 38 34 27 91 77 35 38 34)))
                    (:show-observation :at (12 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))))))

(behaviour :id xterm-mouse/events/any-motion-reports-movement :origin :xterm
  :title "Reporting motion without a held button"
  :description "After positioning the pointer, the terminal is asked for all motion events. Moving one cell right with no button held reports the new cell, column 5, row 2."
  :plain-title "Reporting motion without a held button"
  :explain "After positioning the pointer, the terminal is asked for all motion events. Moving one cell right with no button held reports the new cell, column 5, row 2."
  :you-should-see "Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation."
  :exemplar (:system :xterm :caveat "Owned xterm on a virtual X display with pinned US layout; GUI input, not physical hardware.")
  :sequences ((:csi "?1003" #\h :name "?1003"))
  :area :modes :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Mouse Tracking, Any-event tracking"))
  :status :verified-provisional
  :notes "Independent V6 source audit and two cold xterm scored/demo runs pass. The declared xterm-420 profile fails capture stabilization, while subject xterm is not yet in the shared reference plan. Current policy permits emulator-agreement provisional status. Complete evidence remains in V6 scratch pending M3c import. "
  :tests ((test :slug :scored :kind :input
            :steps ((:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))
                    (:input (:mouse :move :at (:cell 2 4)) (:expect-input (:bytes )))
                    (:send (:csi "?1003" #\h))
                    (:input (:mouse :move :at (:cell 2 5)) (:expect-input (:bytes 27 91 77 67 37 34))))
            :restore ((:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))))
          (test :slug :demo :kind :input
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:text "Reporting motion without a held button"))
                    (:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))
                    (:input (:mouse :move :at (:cell 2 4)) (:expect-input (:bytes )))
                    (:send (:csi "?1003" #\h))
                    (:send (:csi "3;1" #\H) (:text "Gesture: Move to row 2 column 5, no button") (:csi "4;1" #\H) (:text "Expected escaped bytes: ESC [ M C % \""))
                    (:input (:mouse :move :at (:cell 2 5)) (:expect-input (:bytes 27 91 77 67 37 34)))
                    (:show-observation :at (6 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))))))

(behaviour :id xterm-mouse/events/utf8-encodes-coordinates :origin :xterm
  :title "Encoding a distant mouse column as UTF-8"
  :description "The window is widened to 120 columns. Clicking column 100, row 2 reports its column plus 32 as the two UTF-8 bytes 0xC2 0x84, for both press and release."
  :plain-title "Encoding a distant mouse column as UTF-8"
  :explain "The window is widened to 120 columns. Clicking column 100, row 2 reports its column plus 32 as the two UTF-8 bytes 0xC2 0x84, for both press and release."
  :you-should-see "Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation."
  :exemplar (:system :xterm :caveat "Owned xterm on a virtual X display with pinned US layout; GUI input, not physical hardware.")
  :sequences ((:csi "?1000" #\h :name "?1000") (:csi "?1005" #\h :name "?1005"))
  :area :modes :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Mouse Tracking, Extended coordinates, UTF-8 (1005)"))
  :status :verified-provisional
  :notes "Independent V6 source audit and two cold xterm scored/demo runs pass. The declared xterm-420 profile fails capture stabilization, while subject xterm is not yet in the shared reference plan. Current policy permits emulator-agreement provisional status. Complete evidence remains in V6 scratch pending M3c import. "
  :tests ((test :slug :scored :kind :input
            :steps ((:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))
                    (:input (:resize 24 120) (:expect-input (:bytes )))
                    (:send (:csi "?1000" #\h) (:csi "?1005" #\h))
                    (:input (:mouse :down :button :left :at (:cell 2 100)) (:mouse :up :button :left :at (:cell 2 100)) (:expect-input (:bytes 27 91 77 32 194 132 34 27 91 77 35 194 132 34))))
            :restore ((:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))))
          (test :slug :demo :kind :input
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:text "Encoding a distant mouse column as UTF-8"))
                    (:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))
                    (:input (:resize 24 120) (:expect-input (:bytes )))
                    (:send (:csi "?1000" #\h) (:csi "?1005" #\h))
                    (:send (:csi "3;1" #\H) (:text "Gesture: Left click at row 2 column 100") (:csi "4;1" #\H) (:text "Expected escaped bytes: ESC [ M 0x20 0xC2 0x84 \" + ESC [ M # 0xC2 0x84 \""))
                    (:input (:mouse :down :button :left :at (:cell 2 100)) (:mouse :up :button :left :at (:cell 2 100)) (:expect-input (:bytes 27 91 77 32 194 132 34 27 91 77 35 194 132 34)))
                    (:show-observation :at (6 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))))))

(behaviour :id xterm-mouse/events/sgr-encodes-press-release :origin :xterm
  :title "Distinguishing mouse press from release"
  :description "A left click at column 4, row 2 uses decimal coordinates. The press ends with uppercase M and the release with lowercase m, both identifying the left button as zero."
  :plain-title "Distinguishing mouse press from release"
  :explain "A left click at column 4, row 2 uses decimal coordinates. The press ends with uppercase M and the release with lowercase m, both identifying the left button as zero."
  :you-should-see "Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation."
  :exemplar (:system :xterm :caveat "Owned xterm on a virtual X display with pinned US layout; GUI input, not physical hardware.")
  :sequences ((:csi "?1000" #\h :name "?1000") (:csi "?1006" #\h :name "?1006"))
  :area :modes :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Mouse Tracking, Extended coordinates, SGR (1006)"))
  :status :verified-provisional
  :notes "Independent V6 source audit and two cold xterm scored/demo runs pass. The declared xterm-420 profile fails capture stabilization, while subject xterm is not yet in the shared reference plan. Current policy permits emulator-agreement provisional status. Complete evidence remains in V6 scratch pending M3c import. "
  :tests ((test :slug :scored :kind :input
            :steps ((:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))
                    (:send (:csi "?1000" #\h) (:csi "?1006" #\h))
                    (:input (:mouse :down :button :left :at (:cell 2 4)) (:mouse :up :button :left :at (:cell 2 4)) (:expect-input (:bytes 27 91 60 48 59 52 59 50 77 27 91 60 48 59 52 59 50 109))))
            :restore ((:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))))
          (test :slug :demo :kind :input
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:text "Distinguishing mouse press from release"))
                    (:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))
                    (:send (:csi "?1000" #\h) (:csi "?1006" #\h))
                    (:send (:csi "3;1" #\H) (:text "Gesture: Left click at row 2 column 4") (:csi "4;1" #\H) (:text "Expected escaped bytes: ESC [ < 0 ; 4 ; 2 M + ESC [ < 0 ; 4 ; 2 m"))
                    (:input (:mouse :down :button :left :at (:cell 2 4)) (:mouse :up :button :left :at (:cell 2 4)) (:expect-input (:bytes 27 91 60 48 59 52 59 50 77 27 91 60 48 59 52 59 50 109)))
                    (:show-observation :at (6 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))))))

(behaviour :id xterm-mouse/events/urxvt-encodes-coordinates :origin :rxvt-unicode
  :title "Writing mouse coordinates as decimal numbers"
  :description "A left click at column 4, row 2 produces decimal button values 32 for press and 35 for release, followed by the column and row. This spelling originated in rxvt-unicode; xterm is an adoption cross-check."
  :plain-title "Writing mouse coordinates as decimal numbers"
  :explain "A left click at column 4, row 2 produces decimal button values 32 for press and 35 for release, followed by the column and row. This spelling originated in rxvt-unicode; xterm is an adoption cross-check."
  :you-should-see "Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation."
  :exemplar (:system :urxvt :caveat "Owned urxvt (rxvt-unicode) on a virtual X display with pinned US layout; two cold GUI captures of the originating implementation. Xterm captures are adoption cross-checks, not originals.")
  :sequences ((:csi "?1000" #\h :name "?1000") (:csi "?1015" #\h :name "?1015"))
  :area :modes :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Mouse Tracking, Extended coordinates, URXVT (1015)")
            (:doc :rxvt-unicode-doc :where "Mouse Reporting, Mode 1015: decimal fields, button offset 32 only"))
  :status :verified-provisional
  :notes "Independent V6 source audit and two cold xterm scored/demo runs pass. The declared xterm-420 profile fails capture stabilization, while subject xterm is not yet in the shared reference plan. Current policy permits emulator-agreement provisional status. The originating urxvt implementation also passes both scored/demo cold pairs; the shared reference plan still names only xterm-420. Complete evidence remains in V6 scratch pending M3c import. "
  :tests ((test :slug :scored :kind :input
            :steps ((:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))
                    (:send (:csi "?1000" #\h) (:csi "?1015" #\h))
                    (:input (:mouse :down :button :left :at (:cell 2 4)) (:mouse :up :button :left :at (:cell 2 4)) (:expect-input (:bytes 27 91 51 50 59 52 59 50 77 27 91 51 53 59 52 59 50 77))))
            :restore ((:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))))
          (test :slug :demo :kind :input
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:text "Writing mouse coordinates as decimal numbers"))
                    (:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))
                    (:send (:csi "?1000" #\h) (:csi "?1015" #\h))
                    (:send (:csi "3;1" #\H) (:text "Gesture: Left click at row 2 column 4") (:csi "4;1" #\H) (:text "Expected escaped bytes: ESC [ 3 2 ; 4 ; 2 M + ESC [ 3 5 ; 4 ; 2 M"))
                    (:input (:mouse :down :button :left :at (:cell 2 4)) (:mouse :up :button :left :at (:cell 2 4)) (:expect-input (:bytes 27 91 51 50 59 52 59 50 77 27 91 51 53 59 52 59 50 77)))
                    (:show-observation :at (6 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))))))

(behaviour :id xterm-mouse/events/sgr-pixel-uses-text-pixels :origin :xterm
  :title "Reporting mouse position in pixels"
  :description "The left button is clicked at pixel x=20, y=12 relative to the text area. The reports use one-based pixel coordinates 21 and 13, rather than character cell positions."
  :plain-title "Reporting mouse position in pixels"
  :explain "The left button is clicked at pixel x=20, y=12 relative to the text area. The reports use one-based pixel coordinates 21 and 13, rather than character cell positions."
  :you-should-see "Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation."
  :exemplar (:system :xterm :caveat "Owned xterm on a virtual X display with pinned US layout; GUI input, not physical hardware.")
  :sequences ((:csi "?1000" #\h :name "?1000") (:csi "?1016" #\h :name "?1016"))
  :area :modes :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Mouse Tracking, Extended coordinates, SGR-Pixels (1016)")
            (:doc :xterm-button-source :where "EmitMousePosition: SET_PIXEL_POSITION_MOUSE emits the zero-based text position plus one"))
  :status :draft
  :notes "Independent V6 source audit and two cold xterm scored/demo runs pass. The declared xterm-420 profile fails capture stabilization, while subject xterm is not yet in the shared reference plan. The library cross-check fails, so current policy leaves this draft. Complete evidence remains in V6 scratch pending M3c import. "
  :tests ((test :slug :scored :kind :input
            :steps ((:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))
                    (:send (:csi "?1000" #\h) (:csi "?1016" #\h))
                    (:input (:mouse :down :button :left :at (:pixel 20 12)) (:mouse :up :button :left :at (:pixel 20 12)) (:expect-input (:bytes 27 91 60 48 59 50 49 59 49 51 77 27 91 60 48 59 50 49 59 49 51 109))))
            :restore ((:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))))
          (test :slug :demo :kind :input
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:text "Reporting mouse position in pixels"))
                    (:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))
                    (:send (:csi "?1000" #\h) (:csi "?1016" #\h))
                    (:send (:csi "3;1" #\H) (:text "Gesture: Left click at text pixel x=20 y=12") (:csi "4;1" #\H) (:text "Expected escaped bytes: ESC [ < 0 ; 2 1 ; 1 3 M + ESC [ < 0 ; 2 1 ; 1 3 m"))
                    (:input (:mouse :down :button :left :at (:pixel 20 12)) (:mouse :up :button :left :at (:pixel 20 12)) (:expect-input (:bytes 27 91 60 48 59 50 49 59 49 51 77 27 91 60 48 59 50 49 59 49 51 109)))
                    (:show-observation :at (6 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))))))

(behaviour :id xterm-mouse/events/focus-reports-transitions :origin :xterm
  :title "Reporting when the window loses and regains focus"
  :description "With mouse tracking disabled and focus notifications enabled independently, moving focus away reports ESC [ O and bringing it back reports ESC [ I."
  :plain-title "Reporting when the window loses and regains focus"
  :explain "With mouse tracking disabled and focus notifications enabled independently, moving focus away reports ESC [ O and bringing it back reports ESC [ I."
  :you-should-see "Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation."
  :exemplar (:system :xterm :caveat "Owned xterm on a virtual X display with pinned US layout; GUI input, not physical hardware.")
  :sequences ((:csi "?1004" #\h :name "?1004"))
  :area :modes :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Mouse Tracking, FocusIn/FocusOut"))
  :status :verified-provisional
  :notes "Independent V6 source audit and two cold xterm scored/demo runs pass. The declared xterm-420 profile fails capture stabilization, while subject xterm is not yet in the shared reference plan. Current policy permits emulator-agreement provisional status. Complete evidence remains in V6 scratch pending M3c import. "
  :tests ((test :slug :scored :kind :input
            :steps ((:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))
                    (:send (:csi "?1004" #\h))
                    (:input (:focus :out) (:expect-input (:bytes 27 91 79)))
                    (:input (:focus :in) (:expect-input (:bytes 27 91 73))))
            :restore ((:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))))
          (test :slug :demo :kind :input
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:text "Reporting when the window loses and regains focus"))
                    (:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))
                    (:send (:csi "?1004" #\h))
                    (:send (:csi "3;1" #\H) (:text "Gesture: Move focus away") (:csi "4;1" #\H) (:text "Expected escaped bytes: ESC [ O"))
                    (:input (:focus :out) (:expect-input (:bytes 27 91 79)))
                    (:show-observation :at (6 1) :label "Observed escaped bytes: ")
                    (:send (:csi "9;1" #\H) (:text "Gesture: Bring focus back") (:csi "10;1" #\H) (:text "Expected escaped bytes: ESC [ I"))
                    (:input (:focus :in) (:expect-input (:bytes 27 91 73)))
                    (:show-observation :at (12 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "?1000;1001;1002;1003;1004;1005;1006;1015;1016" #\l))))))
