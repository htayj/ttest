(behaviour :id dec-vt102/printer/mc-zero-prints-screen :origin :dec-vt102 :level 1
  :title "Printing the displayed page"
  :description "The program writes SCREEN at the top of an otherwise blank 24-row page and requests a screen print. The printer sink should receive the displayed text and line endings."
  :plain-title "Printing the displayed page"
  :explain "The program writes SCREEN at the top of an otherwise blank 24-row page and requests a screen print. The printer sink should receive the displayed text and line endings."
  :you-should-see "SCREEN stays at the top of the page. Below the explanation, Observed escaped bytes shows what the xterm sink received: a single-width line marker and an attribute reset, SCREEN, another attribute reset and a carriage return with line feed, then a bare carriage return and line feed for each of the 23 empty rows. On a terminal whose print carries plain text only, the expected bytes are SCREEN, a carriage return and a line feed, then a carriage return and line feed for each empty row; a terminal that ends its lines with a line feed alone shows only line feeds there."
  :exemplar (:system :xterm-102 :stand-in t
             :caveat "Xterm stand-in on an owned display, not DEC firmware. Diagnostic evidence does not establish hardware conformance.")
  :sequences ((:csi "0" #\i :name "MC"))
  :area :printer :observability (:printer) :encoding-axis :any :detection :none
  :sources ((:doc :vt102-ug :where "Chapter 5, §§5.5.2.23 Printing, 5.5.2.24 Printer Extent, 5.5.2.25 Print Termination Character") (:doc :dec-std-070 :where "Chapter 7, DECPEX p. 7-38; DECPFF p. 7-37") (:doc :xterm-man :where "VT100 Widget Resources: printAttributes, printerExtent, printerFormFeed and printerNewLine"))
  :status :draft
  :notes "Optional private printer sink (the xterm, st and rxvt-unicode adapters); missing sink elsewhere is unobservable. Base MC is ECMA-48; concrete DEC printer routing/extent rules are homed here. Two readings of the bytes disagree. The VT102 User Guide (Printing) sends the printable text of each line, drops trailing spaces and ends every line with CR LF, with no control sequences. The xterm stand-in is launched with printAttributes=1 so the same print can serve as the screen print readback route: every row that holds drawn cells starts with ESC # 5 (or the row's line size) and ESC [ 0 m, cells with attributes get their own SGR, and the row ends with ESC [ 0 m then CR LF; rows with no drawn cells are a bare CR LF. With printAttributes=0 (the earlier adapter) the same page was LF-only text. This fixture checks the stand-in's attributed bytes exactly, DECPEX set and DECPFF reset; it is not DEC firmware evidence. Each byte check names its form: the attributed check applies only where this instance's calibrated screen print carries attribute codes (xterm), the :text check only where it carries plain text (st, rxvt-unicode), and an instance whose print was not calibrated skips both. The :text check is the VT102 User Guide reading: printable text, trailing spaces dropped, CR LF after every line, no control sequences. Diagnostic prints on the pinned st 0.9.3 and rxvt-unicode 9.31 ended every line with LF alone, and st also dropped typed trailing spaces."
  :tests ((test :slug :scored :kind :printer :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:csi "?18" #\l) (:csi "?19" #\h) (:csi "1;1" #\H) (:text "SCREEN"))
                    (:printer-mark :start)
                    (:send (:csi "0" #\i))
                    (:expect-printer (:bytes 27 35 53 27 91 48 109 83 67 82 69 69 78 27 91 48 109 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10) :since :start :timeout-ms 1000 :form :attributed)
                    (:expect-printer (:bytes 83 67 82 69 69 78 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10) :since :start :timeout-ms 1000 :form :text))
            :restore ((:send (:csi "4" #\i) (:csi "?18" #\l) (:csi "?19" #\h) (:csi "" #\r))))
          (test :slug :demo :kind :printer :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:csi "?18" #\l) (:csi "?19" #\h) (:csi "1;1" #\H) (:text "SCREEN"))
                    (:printer-mark :start)
                    (:send (:csi "0" #\i))
                    (:expect-printer (:bytes 27 35 53 27 91 48 109 83 67 82 69 69 78 27 91 48 109 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10) :since :start :timeout-ms 1000 :form :attributed)
                    (:expect-printer (:bytes 83 67 82 69 69 78 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10) :since :start :timeout-ms 1000 :form :text)
                    (:send (:csi "" #\r) (:csi "10;1" #\H) (:text "Printing the displayed page") (:csi "12;1" #\H) (:text "Printer sink bytes are captured separately; this is not printer hardware."))
                    (:show-observation :at (14 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "4" #\i) (:csi "?18" #\l) (:csi "?19" #\h) (:csi "" #\r))))))

(behaviour :id dec-vt102/printer/mc-five-routes-to-printer :origin :dec-vt102 :level 1
  :title "Sending raw text to the printer"
  :description "Printer-controller mode routes RAW and a carriage-return/line-feed pair to the printer sink instead of treating it as ordinary screen text."
  :plain-title "Sending raw text to the printer"
  :explain "Printer-controller mode routes RAW and a carriage-return/line-feed pair to the printer sink instead of treating it as ordinary screen text."
  :you-should-see "The printer sink line shows RAW then 0x0D 0x0A, not just a line feed. The explanatory text is drawn only after printer-controller mode is turned off."
  :exemplar (:system :xterm-102 :stand-in t
             :caveat "Xterm stand-in on an owned display, not DEC firmware. Diagnostic evidence does not establish hardware conformance.")
  :sequences ((:csi "5" #\i :name "MC"))
  :area :printer :observability (:printer) :encoding-axis :any :detection :none
  :sources ((:doc :vt102-ug :where "Chapter 5, §§5.5.2.23 Printing, 5.5.2.24 Printer Extent, 5.5.2.25 Print Termination Character") (:doc :dec-std-070 :where "Chapter 7, DECPEX p. 7-38; DECPFF p. 7-37") (:doc :xterm-man :where "VT100 Widget Resources: printAttributes, printerExtent, printerFormFeed and printerNewLine"))
  :status :draft
  :notes "Optional private printer sink (the xterm, st and rxvt-unicode adapters); missing sink elsewhere is unobservable. Base MC is ECMA-48; concrete DEC printer routing/extent rules are homed here. Exact raw bytes; MC4 is sent before any query. In a diagnostic print the pinned st 0.9.3 copied the ESC [ 4 i terminator into its print file after RAW CR LF and also drew RAW on the screen; rxvt-unicode 9.31 passed RAW CR LF to its print pipe without the terminator and did not draw it. Sink assertion does not by itself prove the text was absent from the screen; no extra absence claim is scored."
  :tests ((test :slug :scored :kind :printer :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H))
                    (:printer-mark :start)
                    (:send (:csi "5" #\i) (:bytes 82 65 87 13 10) (:csi "4" #\i))
                    (:expect-printer (:bytes 82 65 87 13 10) :since :start :timeout-ms 1000))
            :restore ((:send (:csi "4" #\i) (:csi "?18" #\l) (:csi "?19" #\h) (:csi "" #\r))))
          (test :slug :demo :kind :printer :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H))
                    (:printer-mark :start)
                    (:send (:csi "5" #\i) (:bytes 82 65 87 13 10) (:csi "4" #\i))
                    (:expect-printer (:bytes 82 65 87 13 10) :since :start :timeout-ms 1000)
                    (:send (:csi "" #\r) (:csi "10;1" #\H) (:text "Sending raw text to the printer") (:csi "12;1" #\H) (:text "Printer sink bytes are captured separately; this is not printer hardware."))
                    (:show-observation :at (14 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "4" #\i) (:csi "?18" #\l) (:csi "?19" #\h) (:csi "" #\r))))))

(behaviour :id dec-vt102/printer/mc-four-resumes-display :origin :dec-vt102 :level 1
  :title "Returning from the printer to the screen"
  :description "The screen starts with EARLIER. Printer-controller mode sends RAW to the printer without changing that line. After printer-controller mode is turned off, DISPLAY replaces EARLIER on screen and does not go to the printer."
  :plain-title "Returning from the printer to the screen"
  :explain "The screen starts with EARLIER. Printer-controller mode sends RAW to the printer without changing that line. After printer-controller mode is turned off, DISPLAY replaces EARLIER on screen and does not go to the printer."
  :you-should-see "DISPLAY replaces EARLIER at the top left. The observed printer bytes contain RAW and its carriage-return/line-feed pair, with no DISPLAY text."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Xterm stand-in on an owned display, not DEC firmware. Diagnostic evidence does not establish hardware conformance.")
  :sequences ((:csi "4" #\i :name "MC"))
  :area :printer :observability (:printer :grid) :encoding-axis :any :detection :none
  :sources ((:doc :vt102-ug :where "Chapter 5, §§5.5.2.23 Printing, 5.5.2.24 Printer Extent, 5.5.2.25 Print Termination Character") (:doc :dec-std-070 :where "Chapter 7, DECPEX p. 7-38; DECPFF p. 7-37") (:doc :xterm-man :where "VT100 Widget Resources: printAttributes, printerExtent, printerFormFeed and printerNewLine"))
  :status :draft
  :notes "Optional private printer sink (the xterm, st and rxvt-unicode adapters); missing sink elsewhere is unobservable. Base MC is ECMA-48; concrete DEC printer routing/extent rules are homed here. Printer process can persist across MC4; offset-based exact suffix excludes DISPLAY. An independent grid or checksum route must read EARLIER both before and immediately after the raw print, and then DISPLAY after the display write. On the checksum route, each read also checks the blank immediately after the word and the first cell of the next row. On xterm this requires a checksum-capable stand-in; a sink-only result is not enough."
  :tests ((test :slug :scored :kind :printer :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "EARLIER") (:csi "1;1" #\H))
                    (:via (:grid (:expect-grid (:row 1 "EARLIER") (:row 2 "")))
                          (:checksum (:expect-grid (:row 1 "EARLIER") (:row 2 ""))))
                    (:printer-mark :start)
                    (:send (:csi "5" #\i) (:bytes 82 65 87 13 10) (:csi "4" #\i))
                    (:via (:grid (:expect-grid (:row 1 "EARLIER") (:row 2 "")))
                          (:checksum (:expect-grid (:row 1 "EARLIER") (:row 2 ""))))
                    (:send (:csi "1;1" #\H) (:text "DISPLAY"))
                    (:expect-printer (:bytes 82 65 87 13 10) :since :start :timeout-ms 1000)
                    (:via (:grid (:expect-grid (:row 1 "DISPLAY") (:row 2 "")))
                          (:checksum (:expect-grid (:row 1 "DISPLAY") (:row 2 "")))))
            :restore ((:send (:csi "4" #\i) (:csi "?18" #\l) (:csi "?19" #\h) (:csi "" #\r))))
          (test :slug :demo :kind :printer :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "EARLIER") (:csi "1;1" #\H))
                    (:via (:grid (:expect-grid (:row 1 "EARLIER") (:row 2 "")))
                          (:checksum (:expect-grid (:row 1 "EARLIER") (:row 2 ""))))
                    (:printer-mark :start)
                    (:send (:csi "5" #\i) (:bytes 82 65 87 13 10) (:csi "4" #\i))
                    (:via (:grid (:expect-grid (:row 1 "EARLIER") (:row 2 "")))
                          (:checksum (:expect-grid (:row 1 "EARLIER") (:row 2 ""))))
                    (:send (:csi "1;1" #\H) (:text "DISPLAY"))
                    (:expect-printer (:bytes 82 65 87 13 10) :since :start :timeout-ms 1000)
                    (:show-observation :at (14 1) :label "Observed escaped bytes: ")
                    (:via (:grid (:expect-grid (:row 1 "DISPLAY") (:row 2 "")))
                          (:checksum (:expect-grid (:row 1 "DISPLAY") (:row 2 ""))))
                    (:send (:csi "" #\r) (:csi "10;1" #\H) (:text "Returning from the printer to the screen") (:csi "12;1" #\H) (:text "Printer sink bytes are captured separately; this is not printer hardware."))
                    (:snapshot))
            :restore ((:send (:csi "4" #\i) (:csi "?18" #\l) (:csi "?19" #\h) (:csi "" #\r))))))

(behaviour :id dec-vt102/printer/decpex-selects-print-extent :origin :dec-vt102 :level 1
  :title "Printing the margin region or the whole page"
  :description "OUT is outside a two-row margin region and IN is inside. One print selects only the region; the next selects the full page."
  :plain-title "Printing the margin region or the whole page"
  :explain "OUT is outside a two-row margin region and IN is inside. One print selects only the region; the next selects the full page."
  :you-should-see "OUT and IN remain on rows 1 and 2. The final sink observation contains both words for the full-page print; the separately scored first print contains only IN."
  :exemplar (:system :xterm-102 :stand-in t
             :caveat "Xterm stand-in on an owned display, not DEC firmware. Diagnostic evidence does not establish hardware conformance.")
  :sequences ((:csi "?19" #\h :name "DECPEX"))
  :area :printer :observability (:printer) :encoding-axis :any :detection :none
  :sources ((:doc :vt102-ug :where "Chapter 5, §§5.5.2.23 Printing, 5.5.2.24 Printer Extent, 5.5.2.25 Print Termination Character") (:doc :dec-std-070 :where "Chapter 7, DECPEX p. 7-38; DECPFF p. 7-37") (:doc :xterm-man :where "VT100 Widget Resources: printAttributes, printerExtent, printerFormFeed and printerNewLine"))
  :status :draft
  :notes "Optional private printer sink (the xterm, st and rxvt-unicode adapters); missing sink elsewhere is unobservable. Base MC is ECMA-48; concrete DEC printer routing/extent rules are homed here. Paired reset/set effects. The bytes are the xterm stand-in's attributed screen-copy form (printAttributes=1: ESC # 5 and ESC [ 0 m around each drawn row, CR LF line ends, bare CR LF for empty rows); the VT102 User Guide sends plain text and CR LF only. If xterm ignores the mode or margins the draft remains failed/unobservable. Margins are rows 2–3, with IN on row 2 and row 3 blank. The adapter launches xterm with printerExtent=true, so the restore sets DECPEX back to that launched state. On terminals whose calibrated print is plain text (st, rxvt-unicode) the :text checks apply the VT102 User Guide bytes instead: IN CR LF and CR LF for the region, OUT CR LF, IN CR LF and 22 CR LF for the page. In diagnostic prints the pinned st and rxvt-unicode printed the whole page whatever the margins and DECPEX said."
  :tests ((test :slug :scored :kind :printer :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:csi "?18" #\l) (:csi "1;1" #\H) (:text "OUT") (:csi "2;1" #\H) (:text "IN") (:csi "2;3" #\r) (:csi "?19" #\l))
                    (:printer-mark :region)
                    (:send (:csi "0" #\i))
                    (:expect-printer (:bytes 27 35 53 27 91 48 109 73 78 27 91 48 109 13 10 13 10) :since :region :timeout-ms 1000 :form :attributed)
                    (:expect-printer (:bytes 73 78 13 10 13 10) :since :region :timeout-ms 1000 :form :text)
                    (:send (:csi "?19" #\h))
                    (:printer-mark :page)
                    (:send (:csi "0" #\i))
                    (:expect-printer (:bytes 27 35 53 27 91 48 109 79 85 84 27 91 48 109 13 10 27 35 53 27 91 48 109 73 78 27 91 48 109 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10) :since :page :timeout-ms 1000 :form :attributed)
                    (:expect-printer (:bytes 79 85 84 13 10 73 78 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10) :since :page :timeout-ms 1000 :form :text))
            :restore ((:send (:csi "4" #\i) (:csi "?18" #\l) (:csi "?19" #\h) (:csi "" #\r))))
          (test :slug :demo :kind :printer :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:csi "?18" #\l) (:csi "1;1" #\H) (:text "OUT") (:csi "2;1" #\H) (:text "IN") (:csi "2;3" #\r) (:csi "?19" #\l))
                    (:printer-mark :region)
                    (:send (:csi "0" #\i))
                    (:expect-printer (:bytes 27 35 53 27 91 48 109 73 78 27 91 48 109 13 10 13 10) :since :region :timeout-ms 1000 :form :attributed)
                    (:expect-printer (:bytes 73 78 13 10 13 10) :since :region :timeout-ms 1000 :form :text)
                    (:send (:csi "?19" #\h))
                    (:printer-mark :page)
                    (:send (:csi "0" #\i))
                    (:expect-printer (:bytes 27 35 53 27 91 48 109 79 85 84 27 91 48 109 13 10 27 35 53 27 91 48 109 73 78 27 91 48 109 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10) :since :page :timeout-ms 1000 :form :attributed)
                    (:expect-printer (:bytes 79 85 84 13 10 73 78 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10) :since :page :timeout-ms 1000 :form :text)
                    (:send (:csi "" #\r) (:csi "10;1" #\H) (:text "Printing the margin region or the whole page") (:csi "12;1" #\H) (:text "Printer sink bytes are captured separately; this is not printer hardware."))
                    (:show-observation :at (14 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "4" #\i) (:csi "?18" #\l) (:csi "?19" #\h) (:csi "" #\r))))))

(behaviour :id dec-vt102/printer/decpff-controls-form-feed :origin :dec-vt102 :level 1
  :title "Ending a printed page with form feed"
  :description "The same page is printed twice. Form-feed mode is off for the first print and on for the second. Only the second print should end with byte 12."
  :plain-title "Ending a printed page with form feed"
  :explain "The same page is printed twice. Form-feed mode is off for the first print and on for the second. Only the second print should end with byte 12."
  :you-should-see "FORM remains at the top of the screen. The final printer observation ends in 0x0C after the carriage-return and line-feed pairs; the earlier scored print has no 0x0C."
  :exemplar (:system :xterm-102 :stand-in t
             :caveat "Xterm stand-in on an owned display, not DEC firmware. Diagnostic evidence does not establish hardware conformance.")
  :sequences ((:csi "?18" #\h :name "DECPFF"))
  :area :printer :observability (:printer) :encoding-axis :any :detection :none
  :sources ((:doc :vt102-ug :where "Chapter 5, §§5.5.2.23 Printing, 5.5.2.24 Printer Extent, 5.5.2.25 Print Termination Character") (:doc :dec-std-070 :where "Chapter 7, DECPEX p. 7-38; DECPFF p. 7-37") (:doc :xterm-man :where "VT100 Widget Resources: printAttributes, printerExtent, printerFormFeed and printerNewLine"))
  :status :draft
  :notes "Optional private printer sink (the xterm, st and rxvt-unicode adapters); missing sink elsewhere is unobservable. Base MC is ECMA-48; concrete DEC printer routing/extent rules are homed here. Xterm documents printerFormFeed, default false; the adapter pins printerFormFeed=false and printAttributes=1, so each print is the attributed screen-copy form (ESC # 5 and ESC [ 0 m around the drawn row, CR LF line ends). This tests whether DEC mode 18 changes the actual sink, not whether a mode-report bit is stored. Failure or missing observation cannot be replaced by a mode report. On terminals whose calibrated print is plain text (st, rxvt-unicode) the :text checks apply the VT102 User Guide bytes instead: FORM CR LF and 23 CR LF, then the same followed by FF once DECPFF is set."
  :tests ((test :slug :scored :kind :printer :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:csi "?19" #\h) (:csi "?18" #\l) (:csi "1;1" #\H) (:text "FORM"))
                    (:printer-mark :noff)
                    (:send (:csi "0" #\i))
                    (:expect-printer (:bytes 27 35 53 27 91 48 109 70 79 82 77 27 91 48 109 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10) :since :noff :timeout-ms 1000 :form :attributed)
                    (:expect-printer (:bytes 70 79 82 77 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10) :since :noff :timeout-ms 1000 :form :text)
                    (:send (:csi "?18" #\h))
                    (:printer-mark :ff)
                    (:send (:csi "0" #\i))
                    (:expect-printer (:bytes 27 35 53 27 91 48 109 70 79 82 77 27 91 48 109 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 12) :since :ff :timeout-ms 1000 :form :attributed)
                    (:expect-printer (:bytes 70 79 82 77 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 12) :since :ff :timeout-ms 1000 :form :text))
            :restore ((:send (:csi "4" #\i) (:csi "?18" #\l) (:csi "?19" #\h) (:csi "" #\r))))
          (test :slug :demo :kind :printer :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:csi "?19" #\h) (:csi "?18" #\l) (:csi "1;1" #\H) (:text "FORM"))
                    (:printer-mark :noff)
                    (:send (:csi "0" #\i))
                    (:expect-printer (:bytes 27 35 53 27 91 48 109 70 79 82 77 27 91 48 109 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10) :since :noff :timeout-ms 1000 :form :attributed)
                    (:expect-printer (:bytes 70 79 82 77 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10) :since :noff :timeout-ms 1000 :form :text)
                    (:send (:csi "?18" #\h))
                    (:printer-mark :ff)
                    (:send (:csi "0" #\i))
                    (:expect-printer (:bytes 27 35 53 27 91 48 109 70 79 82 77 27 91 48 109 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 12) :since :ff :timeout-ms 1000 :form :attributed)
                    (:expect-printer (:bytes 70 79 82 77 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 13 10 12) :since :ff :timeout-ms 1000 :form :text)
                    (:send (:csi "" #\r) (:csi "10;1" #\H) (:text "Ending a printed page with form feed") (:csi "12;1" #\H) (:text "Printer sink bytes are captured separately; this is not printer hardware."))
                    (:show-observation :at (14 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "4" #\i) (:csi "?18" #\l) (:csi "?19" #\h) (:csi "" #\r))))))
