;; Drawings of the correct result for behaviours that have no picture of a
;; terminal passing the test. :screen gives the rows of a screen, where a row
;; can start with its row number and mix text with (:class TEXT). :exchange gives who acts and what is sent.
;; :caption says what to notice. :see replaces the catalog's description when
;; that describes a recording. Keyboard tests are drawn from the tests
;; themselves and need no entry here.

(illustration "synchronized-output-2026/rendering/sync-holds-until-explicit-release"
  :screen (("Before     " (:sync-wait "WAIT"))
           ("On hold    " (:sync-wait "WAIT"))
           ("Released   " (:sync-done "DONE")))
  :caption "Three views of the same four cells on row 5. The program writes DONE during the hold. You see the change when it releases the screen."
  :see "The red WAIT stays visible until the program clears mode 2026. The whole word changes to green DONE at once.")

(illustration "dec-vt220/level/decstr-ignored-at-level-one"
  :screen ((1 "In VT100 mode the soft reset is ignored")
           (3 "VT100 mode on; rows 5-10 became a scrolling region counted from its")
           (4 "top; a soft reset was sent; the cursor was sent to \"row 24\".")
           (10 "A <- A covers this dot: row 24 inside the region is row 10")
           (15 "Correct answer:      row 6, column 2")
           (16 "Terminal answered:   row 6, column 2"))
  :caption "The numbers on the left are screen rows, with empty rows left out. The A is on row 10 because the region and its relative positions are still in force.")

(illustration "dec-vt220/rendering/decdld-loads-custom-glyph"
  :screen ((1 "Drawing a small downloaded hollow box")
           (6 "ASCII: !!!")
           (8 "Custom: ▯▯▯")
           (10 "Back to ASCII: !!!"))
  :caption "The numbers on the left are screen rows, with empty rows left out. The program sends !!! each time, and row 8 uses the downloaded set in which that character is a hollow box.")

(illustration "dec-vt220/reset/decstr-turns-autowrap-off"
  :screen ((1 "A soft reset turns automatic wrapping off")
           (3 "Wrapping was on; after a soft reset ABCDE was written from column 77.")
           (5 "With wrapping off this row ends ABCE, at the far right ->                   ABCE")
           (6 ". <- this dot stays: E must not wrap onto this row"))
  :caption "The numbers on the left are screen rows, with empty rows left out. D was written in column 80 and E then replaced it there.")

(illustration "dec-vt320/reports/decrpss-valid-flag-is-zero"
  :exchange (("Program sends" "ESC P $ q m ESC \\" "Asks for the text style")
             ("Terminal answers" "ESC P 0 $ r 0 m ESC \\" "0 means the question was understood")
             ("Program sends" "ESC P $ q z ESC \\" "Asks for a setting that does not exist")
             ("Terminal answers" "ESC P 1 $ r ESC \\" "1 means it was not understood"))
  :caption "These are the digits the VT320 manuals give. Later DEC documents and xterm swap them."
  :see "The first answer starts with ESC P 0 and the second is exactly ESC P 1 $ r ESC \\.")

(illustration "dec-vt520/colour/decac-assigns-normal-text-colours"
  :screen ((1 "Changing the colours of ordinary text (VT525)")
           (3 "Normal text was set to colour 3 (yellow) on colour 4 (blue), then the terminal")
           (4 "was asked for that setting.")
           (6 "Correct answer:      DECRQSS \"1,|\" answered \"1;3;4,|\"")
           (7 "Terminal answered:   DECRQSS \"1,|\" answered \"1;3;4,|\"")
           (9 (:yellow-on-blue "This line was written after the change and should be yellow on blue.")))
  :caption "The numbers on the left are screen rows, with empty rows left out. The exact shades vary between terminals.")

(illustration "dumb/output/auto-margin-wraps"
  :screen ((1 "A0123456789012345678901234567890123456789012345678901234567890123456789012345678")
           (2 "9012345678901234567890123456789012345678901234567890123456789"))
  :caption "The program sent one line of 141 characters with no line break. An 80-column display continues it on the next row."
  :see "Text that reaches the right edge carries on at the start of the next row.")

(illustration "dumb/output/unknown-controls-have-no-effect"
  :exchange (("Program sends" "A ESC [ 1 D B" "A, a request to move the cursor left, then B")
             ("Expected" nil "The cursor does not move back, so B does not replace A"))
  :caption "A terminal that obeyed the request would show only B. How the ignored bytes themselves appear is not defined."
  :see "A stays on the screen and B comes after it.")

(illustration "telnet-nvt/negotiation/refuses-unsupported-option"
  :exchange (("Server sends" "FF FD 63" "DO 99 asks the client to use option 99")
             ("Client answers" "FF FC 63" "WONT 99 declines the same option"))
  :caption "Bytes are in hexadecimal. FF starts every Telnet command and 63 is the number 99.")

(illustration "telnet-nvt/input/return-sends-nvt-newline"
  :exchange (("Person types" nil "Some text, Return, then more text")
             ("Client sends" "text 0D 0A text" "Carriage return and line feed stand between the two pieces"))
  :caption "The two bytes of the line break are shown in hexadecimal.")

(illustration "telnet-nvt/input/doubles-iac-in-binary-data"
  :exchange (("Client receives as input" "text FF text" "One data byte with the value 255")
             ("Client sends" "text FF FF text" "The byte is doubled")
             ("Server reads" "text FF text" "The pair is turned back into one byte"))
  :caption "Bytes are in hexadecimal. A single FF would start a Telnet command.")

(illustration "wcwidth-spec/width/vs15"
  :screen ((1 "Text-style selectors can narrow eligible symbols")
           (3 "U+231A U+FE0E")
           (5 "Expected advance: 1 cells; expected cursor: row 10 col 11")
           (9 "         0123456789ABCDEF")
           (10 "         " (:one-cell "⌚︎") (:cursor " ")))
  :caption "The numbers on the left are screen rows, with empty rows left out. The light block is the cursor. It stands under the 1 of the ruler because the watch symbol took one cell."
  :see "The cursor stands one cell to the right of where the sample started. The symbol itself may be drawn wider than its cell or as a box.")

(illustration "kitty-keyboard-protocol/keyboard/detect-before-da1"
  :exchange (("Program sends" "ESC [ ? u" "Asks for the keyboard settings")
             ("Program sends" "ESC [ c" "Asks what the terminal is, which nearly every terminal answers")
             ("Terminal answers" "ESC [ ? 0 u" "The keyboard answer comes first, so the protocol is available")
             ("Terminal answers" "ESC [ ? 6 2 c" "The second answer ends the wait"))
  :caption "The numbers in the last answer differ between terminals. A terminal without the protocol sends only that answer."
  :see "The keyboard answer arrives before the terminal's identity. Zero is a valid keyboard answer.")

(illustration "dec-vt320/reports/decrqss-unknown-request-has-no-data"
  :exchange (("Program sends" "ESC P $ q z ESC \\" "Asks for a setting named z, which does not exist")
             ("Terminal answers" "ESC P n $ r ESC \\" "The report is empty"))
  :caption "The digit n says whether the request was understood. Manuals disagree about which digit means that, and this check accepts either."
  :see "The terminal answers with a report that holds no setting.")

(illustration "dec-vt420/checksum/decrqcra-echoes-request-id"
  :exchange (("Program sends" "ESC [ 1 1 ; 1 ; 8 ; 1 ; 8 ; 1 2 * y" "Request 11 asks about row 8, columns 1 to 12, on page 1")
             ("Terminal answers" "ESC P 1 1 ! ~ N N N N ESC \\" "The answer carries the same number 11"))
  :caption "N N N N stands for the checksum in four hexadecimal digits. Any value passes this check."
  :see "The terminal's answer carries the number 11 from the request.")

(illustration "dec-vt420/checksum/decrqcra-same-text-same-sum"
  :exchange (("Program sends" "ESC [ 1 ; 1 ; 8 ; 1 ; 8 ; 1 2 * y" "Asks about row 8, which reads Hello, world")
             ("Terminal answers" "ESC P 1 ! ~ N N N N ESC \\" nil)
             ("Program sends" "ESC [ 2 ; 1 ; 1 0 ; 1 ; 1 0 ; 1 2 * y" "Asks about row 10, which has the same text")
             ("Terminal answers" "ESC P 2 ! ~ N N N N ESC \\" "The same value comes back"))
  :caption "N N N N stands for the checksum in four hexadecimal digits. The request numbers 1 and 2 are examples."
  :see "The checksums of two rows with the same text are equal.")

(illustration "dec-vt420/checksum/decrqcra-one-cell-changes-sum"
  :exchange (("Program sends" "ESC [ 1 ; 1 ; 8 ; 1 ; 8 ; 1 2 * y" "Asks about row 8, which reads Hello, world")
             ("Terminal answers" "ESC P 1 ! ~ N N N N ESC \\" nil)
             ("Program sends" "ESC [ 2 ; 1 ; 1 0 ; 1 ; 1 0 ; 1 2 * y" "Asks about row 10, which reads Hello, World")
             ("Terminal answers" "ESC P 2 ! ~ M M M M ESC \\" "A different value comes back"))
  :caption "N N N N and M M M M stand for two different checksums. The request numbers 1 and 2 are examples."
  :see "The capital W in row 10 gives it a different checksum from row 8.")
