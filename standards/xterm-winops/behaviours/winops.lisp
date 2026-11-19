(behaviour :id xterm-winops/winops/xtwinops-18-reports-text-area-in-characters :origin :sunview-shelltool
  :title "XTWINOPS 18 reports the size of the text area in characters as CSI 8 ; rows ; columns t"
  :description "CSI 18 t asks for the size of the text area in character cells; the terminal answers CSI 8 ; height ; width t, with the height in lines and the width in columns."
  :plain-title "Asking how many rows and columns the screen has"
  :explain "A program can ask the terminal how many rows and columns of text fit on the screen, and the terminal answers with the two numbers. Full-screen programs need the size to lay out their display, and this question works even where the operating system cannot tell them, for example over a serial line."
  :you-should-see "The terminal, whose screen is 24 rows by 80 columns, was asked for its size. The line \"Terminal answered:\" must read ESC [ 8 ; 2 4 ; 8 0 t, like the line \"Correct answer:\" above it: 8 marks the kind of answer, then 24 rows and 80 columns. Other numbers mean the terminal reported the wrong size; \"(no answer)\" means it does not answer the question."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. The window operations began in Sun's SunView shelltool and were extended by dtterm and xterm; xterm is the reference implementation here and the picture is xterm's own window.")
  :sequences ((:csi "18" #\t :name "XTWINOPS"))
  :area :winops :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Functions using CSI, CSI Ps ; Ps ; Ps t, Window manipulation (XTWINOPS), Ps = 1 8, Report the size of the text area in characters")
            (:doc :xterm-man :where "RESOURCES, VT100 Widget Resources, allowWindowOps"))
  :status :verified-provisional
  :notes "Window operations may be switched off by the user (xterm's allowWindowOps and disallowedWindowOps resources); xterm-420 allows them. The test expects the 24 by 80 geometry every ttest harness starts its terminals with."
  :tests ((test :slug :size :kind :reply :geometry (24 80)
            :steps ((:send (:csi "18" #\t))
                    (:expect-reply (:csi :params (8 24 80) :final #\t))))
          (test :slug :demo :kind :reply :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking how many rows and columns the screen has")
                           (:csi "3;1" #\H)
                           (:text "The terminal, 24 rows by 80 columns, was asked for the size of its screen.")
                           (:csi "5;1" #\H)
                           (:text "Correct answer:      ESC [ 8 ; 2 4 ; 8 0 t   (24 rows, 80 columns)")
                           (:csi "8;1" #\H)
                           (:text "8 marks the kind of answer. Other numbers, or no answer, are a failure."))
                    (:send (:csi "18" #\t))
                    (:expect-reply (:csi :params (8 24 80) :final #\t))
                    (:show-observation :at (6 1) :label "Terminal answered:   ")
                    (:snapshot)))))

(behaviour :id xterm-winops/winops/xtwinops-19-reports-screen-in-characters :origin :xterm
  :title "XTWINOPS 19 reports the size of the display in characters as CSI 9 ; rows ; columns t"
  :description "CSI 19 t asks how many character cells of the current font would fit on the whole display (the screen the window is on, not the window); the terminal answers CSI 9 ; height ; width t."
  :plain-title "Asking how much text would fit on the whole display"
  :explain "A program can ask how many rows and columns of text would fit if the terminal window filled the whole display. Programs use it to decide how far they may grow the window, or to pick a layout before resizing."
  :you-should-see "The terminal was asked how much text would fit on its whole display. The line \"Terminal answered:\" must have the shape of the line \"Correct answer:\" above it: ESC [ 9 ;, a number of rows, ;, a number of columns, and t. The numbers depend on the display and font (xterm on the 1280 by 1024 virtual display of ttest's reference runs answers 78 rows and 213 columns) and describe the display, not the window; a window can extend beyond the display. A reply that does not start with 9, or \"(no answer)\", is a failure."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm added this report to the SunView and dtterm window operations, so it is the reference itself; the picture is xterm's own window.")
  :sequences ((:csi "19" #\t :name "XTWINOPS"))
  :area :winops :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Functions using CSI, CSI Ps ; Ps ; Ps t, Window manipulation (XTWINOPS), Ps = 1 9, Report the size of the screen in characters"))
  :status :verified
  :notes "The size depends on the display and font, so the scored test checks the reply's form (CSI 9 ; Ps ; Ps t). ctlseqs does not require these dimensions to be at least the window's dimensions; windows may extend beyond the display."
  :tests ((test :slug :reply-form :kind :reply
            :steps ((:send (:csi "19" #\t))
                    (:expect-reply (:csi :params (9 :int :int) :final #\t))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking how much text would fit on the whole display")
                           (:csi "3;1" #\H)
                           (:text "The terminal was asked how many rows and columns would fit on its display.")
                           (:csi "5;1" #\H)
                           (:text "Correct answer:      ESC [ 9 ; rows ; columns t")
                           (:csi "8;1" #\H)
                           (:text "The numbers describe the display, not the window, and depend on the font.")
                           (:csi "9;1" #\H)
                           (:text "A reply without 9 first, or no answer, is a failure."))
                    (:send (:csi "19" #\t))
                    (:expect-reply (:csi :params (9 :int :int) :final #\t))
                    (:show-observation :at (6 1) :label "Terminal answered:   ")
                    (:snapshot)))))

(behaviour :id xterm-winops/winops/xtwinops-14-16-report-pixel-sizes :origin :sunview-shelltool
  :title "XTWINOPS 14 and 16 report the text area and the character cell in pixels"
  :description "CSI 14 t asks for the size of the text area in pixels and is answered CSI 4 ; height ; width t; CSI 16 t asks for the size of one character cell in pixels and is answered CSI 6 ; height ; width t."
  :plain-title "Asking how big the text area and one character are in pixels"
  :explain "A program can ask how many pixels high and wide the text area is, and how big one character cell is. Programs that draw pictures in the terminal need these numbers to make an image line up with the text around it."
  :you-should-see "The terminal was asked two questions. For the size of the text area the line \"Terminal answered:\" must have the shape ESC [ 4 ; height ; width t, and for the size of one character ESC [ 6 ; height ; width t, as on the \"Correct answer:\" lines. The numbers depend on the font; for the 6 by 13 pixel font xterm uses on ttest's virtual display they are 312 by 480 and 13 by 6, and the text area is 24 rows times the character height and 80 columns times its width. A reply starting with another number, or \"(no answer)\", is a failure."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. The pixel-size report began in Sun's SunView shelltool (14) and xterm added the character-cell report (16); xterm is the reference implementation here and the picture is xterm's own window.")
  :sequences ((:csi "14" #\t :name "XTWINOPS")
              (:csi "16" #\t :name "XTWINOPS"))
  :area :winops :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Functions using CSI, CSI Ps ; Ps ; Ps t, Window manipulation (XTWINOPS), Ps = 1 4, Report xterm text area size in pixels")
            (:doc :ctlseqs :where "Functions using CSI, CSI Ps ; Ps ; Ps t, Window manipulation (XTWINOPS), Ps = 1 6, Report xterm character cell size in pixels"))
  :status :verified-provisional
  :notes "Op 14 is SunView's, op 16 xterm's (ctlseqs history); they are one behaviour because both answer with pixel sizes and fail together on terminals that have no pixel geometry. Pixel sizes depend on the font, so the scored tests check the reply's form."
  :tests ((test :slug :text-area :kind :reply
            :steps ((:send (:csi "14" #\t))
                    (:expect-reply (:csi :params (4 :int :int) :final #\t))))
          (test :slug :character-cell :kind :reply
            :steps ((:send (:csi "16" #\t))
                    (:expect-reply (:csi :params (6 :int :int) :final #\t))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking how big the text area and one character are in pixels")
                           (:csi "3;1" #\H) (:text "Size of the whole text area in pixels:")
                           (:csi "4;1" #\H) (:text "Correct answer:      ESC [ 4 ; height ; width t")
                           (:csi "7;1" #\H) (:text "Size of one character cell in pixels:")
                           (:csi "8;1" #\H) (:text "Correct answer:      ESC [ 6 ; height ; width t")
                           (:csi "11;1" #\H)
                           (:text "The text area should be 24 times the character height and 80 times its")
                           (:csi "12;1" #\H)
                           (:text "width. A reply starting with another number, or no answer, is a failure."))
                    (:send (:csi "14" #\t))
                    (:expect-reply (:csi :params (4 :int :int) :final #\t))
                    (:show-observation :at (5 1) :label "Terminal answered:   ")
                    (:send (:csi "16" #\t))
                    (:expect-reply (:csi :params (6 :int :int) :final #\t))
                    (:show-observation :at (9 1) :label "Terminal answered:   ")
                    (:snapshot)))))

(behaviour :id xterm-winops/winops/xtwinops-11-reports-window-state :origin :sunview-shelltool
  :title "XTWINOPS 11 reports whether the window is iconified: CSI 1 t when it is not"
  :description "CSI 11 t asks for the state of the window; the terminal answers CSI 1 t when the window is open (not iconified) and CSI 2 t when it is iconified."
  :plain-title "Asking whether the terminal window is open or minimised"
  :explain "A program can ask whether the terminal's window is open on the screen or shrunk to an icon. A program can use the answer to avoid redrawing, or to stop showing animations, while nobody can see the window."
  :you-should-see "The terminal, whose window is open on the screen, was asked whether it is open or minimised. The line \"Terminal answered:\" must read ESC [ 1 t, like the line \"Correct answer:\" above it; 1 means open. ESC [ 2 t would claim the window is minimised, and \"(no answer)\" means the terminal does not answer the question."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. The window-state report began in Sun's SunView shelltool; xterm is the reference implementation here and the picture is xterm's own window.")
  :sequences ((:csi "11" #\t :name "XTWINOPS"))
  :area :winops :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Functions using CSI, CSI Ps ; Ps ; Ps t, Window manipulation (XTWINOPS), Ps = 1 1, Report xterm window state"))
  :status :verified-provisional
  :notes "ttest's harnesses run every terminal in an open window, so the expected answer is 1. A terminal without a window of its own (a library backend, a console) has nothing to report and may leave the question unanswered, which scores as unsupported."
  :tests ((test :slug :open-window :kind :reply
            :steps ((:send (:csi "11" #\t))
                    (:expect-reply (:csi :params (1) :final #\t))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking whether the terminal window is open or minimised")
                           (:csi "3;1" #\H)
                           (:text "The terminal's window is open on the screen, and it was asked about that.")
                           (:csi "5;1" #\H)
                           (:text "Correct answer:      ESC [ 1 t   (1 means open)")
                           (:csi "8;1" #\H)
                           (:text "ESC [ 2 t would mean minimised. No answer at all is a failure."))
                    (:send (:csi "11" #\t))
                    (:expect-reply (:csi :params (1) :final #\t))
                    (:show-observation :at (6 1) :label "Terminal answered:   ")
                    (:snapshot)))))
