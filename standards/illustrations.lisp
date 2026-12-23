;; Authored screen and wire-exchange illustrations for behaviours without a
;; passing terminal capture. :screen lists numbered rows of a display transcript
;; and :exchange lists actor, bytes, and explanation triples. :caption explains
;; what to look for, and :see overrides :you-should-see when the catalogue text
;; refers to a live recording. A :legend also accompanies a passing capture.

(illustration "kitty-graphics-protocol/graphics/opaque-rgb-placement"
  :legend t
  :screen ("        Column 10 Column 20 Column 30"
           "        ↓         ↓         ↓"
           ("Row 12  " (:red "Red") "       " (:green "Green") "     " (:blue "Blue")))
  :caption "Each arrow marks the top left corner of a square. Only the squares appear on the terminal."
  :see "Three solid squares, each 16 pixels across and 16 pixels high, start on row 12. Red starts in column 10, green in column 20 and blue in column 30. The rest of the screen stays blank.")

(illustration "osc8-hyperlinks/cells/close-already-closed"
  :legend t
  :screen ("X → no link")
  :caption "The test reads the destination stored with X, even when the terminal draws all letters in the same style."
  :see "The first cell on row 6 contains X and has no destination.")

(illustration "osc8-hyperlinks/cells/direct-switch-changes-target"
  :legend t
  :screen ("A → https://example.invalid/a"
           "B → https://example.invalid/b")
  :caption "The letters can look alike on screen. The test reads the address attached to each cell without opening either link."
  :see "Row 6 reads AB. The first cell keeps its original address and the second gets the new one.")

(illustration "osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor"
  :legend t
  :screen ("A → https://example.invalid/a"
           "B → no link")
  :caption "The arrow shows where the link leads. The test reads the two cells separately."
  :see "Row 6 reads AB. Only A carries a link.")

(illustration "osc8-hyperlinks/cells/overwrite-clears-link"
  :legend t
  :screen ("X → no link"
           "B → https://example.invalid/a")
  :caption "Both letters started with the same destination. Replacing A clears the link in that cell alone."
  :see "Row 6 now reads XB. B still leads to the original address.")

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
  :caption "The numbers on the left count from the top of the screen. The terminal counts from the top of the scrolling region, so it reports row 6 for screen row 10."
  :see "Rows 5 to 10 still form a scrolling region after the soft reset. A jump to row 24 stops at the bottom of that region. The program writes A there and the cursor moves one column to the right.")

(illustration "dec-vt220/rendering/decdld-loads-custom-glyph"
  :screen ((6 "ASCII: !!!")
           (8 "Custom: ▯▯▯")
           (10 "Back to ASCII: !!!")
           ""
           "    Row 8 enlarged"
           ""
           "    █▀▀▀▀▀█  █▀▀▀▀▀█  █▀▀▀▀▀█"
           "    █     █  █     █  █     █"
           "    █     █  █     █  █     █"
           "    █     █  █     █  █     █"
           "    █▄▄▄▄▄█  █▄▄▄▄▄█  █▄▄▄▄▄█")
  :caption "The program sends the same three exclamation marks on all three rows. Only row 8 uses the downloaded font."
  :see "Three hollow boxes appear between two rows of exclamation marks. Each box starts as a pattern of seven dots across and ten dots high.")

(illustration "dec-vt220/reset/decstr-turns-autowrap-off"
  :screen ((1 "A soft reset turns automatic wrapping off")
           (3 "Wrapping was on; after a soft reset ABCDE was written from column 77.")
           (5 "With wrapping off this row ends ABCE, at the far right ->                   ABCE")
           (6 ". <- this dot stays: E must not wrap onto this row"))
  :caption "D and E both land in column 80. If wrapping were still on, E would replace the dot on row 6."
  :see "The program writes ABCDE starting in column 77. Row 5 ends with ABCE and the dot at the start of the next row stays visible.")

(illustration "dec-vt320/reports/decrpss-valid-flag-is-zero"
  :exchange (("Program sends" "ESC P $ q m ESC \\" "Queries the active SGR text rendition")
             ("Terminal answers" "ESC P 0 $ r 0 m ESC \\" "Leading 0 marks a recognised request on a VT320")
             ("Program sends" "ESC P $ q z ESC \\" "Queries an unassigned setting descriptor z")
             ("Terminal answers" "ESC P 1 $ r ESC \\" "Leading 1 with no payload marks an unrecognised request"))
  :caption "The VT320 and VT510 manuals assign 0 to valid requests and 1 to invalid ones, while DEC STD 070, the VT420 hardware, and xterm swap those two digits."
  :see "The SGR reply starts with ESC P 0 $ r and the unknown-descriptor reply is ESC P 1 $ r ESC \\.")

(illustration "dec-vt520/colour/decac-assigns-normal-text-colours"
  :screen ((1 "Changing the colours of ordinary text (VT525)")
           (3 "Normal text was set to colour 3 (yellow) on colour 4 (blue), then the terminal")
           (4 "was asked for that setting.")
           (6 "Correct answer:      DECRQSS \"1,|\" answered \"1;3;4,|\"")
           (7 "Terminal answered:   DECRQSS \"1,|\" answered \"1;3;4,|\"")
           (9 (:yellow-on-blue "This line was written after the change and should be yellow on blue.")))
  :caption "The two numbers after the first 1 select the text and background colours. The shades depend on the terminal’s palette."
  :see "The terminal reports colour 3 for the letters and colour 4 for the background. The text on row 9 should appear in yellow on blue.")

(illustration "dumb/output/auto-margin-wraps"
  :screen ((1 "A0123456789012345678901234567890123456789012345678901234567890123456789012345678")
           (2 "9012345678901234567890123456789012345678901234567890123456789"))
  :caption "One 141-byte ruler arrives without a newline, and an 80-column display folds column 81 onto row 2."
  :see "Characters past column 80 continue at column 1 of row 2 with no line feed added to the byte stream.")

(illustration "dumb/output/unknown-controls-have-no-effect"
  :exchange (("Program sends" "A ESC [ 1 D B" "Prints A, sends a CSI cursor-left escape, then prints B")
             ("Expected" nil "Cursor-left leaves the cursor unmoved, keeping A visible ahead of B"))
  :caption "A VT terminal would step back and overwrite A with B. How a dumb display renders the uninterpreted escape bytes themselves is left open."
  :see "A remains on the row and B appears after it.")

(illustration "telnet-nvt/negotiation/refuses-unsupported-option"
  :exchange (("Server sends" "FF FD 63" "IAC DO 99 asks the client to enable option 99")
             ("Client answers" "FF FC 63" "IAC WONT 99 declines the unsupported option"))
  :caption "The bytes are in hexadecimal. FF introduces a command. Both messages end in 63, the number for option 99.")

(illustration "telnet-nvt/input/return-sends-nvt-newline"
  :exchange (("Person types" nil "Some text, Return, then more text")
             ("Client sends" "text 0D 0A text" "One press of Return sends two bytes"))
  :caption "In hexadecimal, 0D is a carriage return and 0A is a line feed.")

(illustration "telnet-nvt/input/doubles-iac-in-binary-data"
  :exchange (("Client receives as input" "text FF text" "The input contains a single byte with value 255")
             ("Client sends" "text FF FF text" "The client repeats that byte")
             ("Server reads" "text FF text" "The server converts the pair back into one byte"))
  :caption "FF is hexadecimal for 255. Telnet reserves that byte for commands, so it takes two copies to send it as data.")

(illustration "kitty-keyboard-protocol/keyboard/lock-modifier-bits"
  :screen ("Locks       Report for A"
           "Neither     ESC[97u"
           "Caps Lock   ESC[97;65u"
           "Num Lock    ESC[97;129u"
           "Both        ESC[97;193u")
  :caption "ESC stands for one escape byte. Each row shows just the A key. The test also checks what the terminal sends when you press the lock keys themselves."
  :see "When every key sends a report, 97 identifies the A key. The second number starts at one. Caps Lock adds 64 and Num Lock adds 128. With both locks off, the terminal leaves out the second number.")

(illustration "kitty-keyboard-protocol/keyboard/detect-before-da1"
  :exchange (("Program sends" "ESC [ ? u" "Queries active kitty keyboard flags")
             ("Program sends" "ESC [ c" "Follows immediately with a universal DA1 identity query")
             ("Terminal answers" "ESC [ ? 0 u" "Keyboard report arrives first, confirming support")
             ("Terminal answers" "ESC [ ? 6 2 c" "Trailing DA1 reply ends the probe"))
  :caption "DA1 parameter digits vary across terminals. A terminal without kitty keyboard support answers DA1 alone, ending detection immediately without a timeout."
  :see "A CSI ? flags u reply arrives ahead of the DA1 identity report, with 0 indicating all enhancement flags currently off.")

(illustration "dec-vt320/reports/decrqss-unknown-request-has-no-data"
  :exchange (("Program sends" "ESC P $ q z ESC \\" "Queries an unassigned DECRQSS descriptor z")
             ("Terminal answers" "ESC P n $ r ESC \\" "Answers with status digit n and an empty data field"))
  :caption "DEC manuals and xterm disagree on whether an unrecognised descriptor sets status digit n to 1 or 0, and this behaviour accepts either digit provided the payload stays empty."
  :see "The DECRPSS reply carries no setting text between $ r and ESC \\.")

(illustration "dec-vt420/checksum/decrqcra-echoes-request-id"
  :exchange (("Program sends" "ESC [ 1 1 ; 1 ; 8 ; 1 ; 8 ; 1 2 * y" "Tags a page 1, row 8, columns 1-to-12 checksum query with ID 11")
             ("Terminal answers" "ESC P 1 1 ! ~ N N N N ESC \\" "Echoes request ID 11 ahead of the four-digit hex checksum"))
  :caption "N N N N stands for four hexadecimal checksum digits. Any four hexadecimal digits satisfy this request-tag check."
  :see "The DECCKSR reply echoes request identifier 11 immediately before ! ~.")

(illustration "dec-vt420/checksum/decrqcra-same-text-same-sum"
  :exchange (("Program sends" "ESC [ 1 ; 1 ; 8 ; 1 ; 8 ; 1 2 * y" "Queries row 8, columns 1 to 12, containing Hello, world")
             ("Terminal answers" "ESC P 1 ! ~ N N N N ESC \\" nil)
             ("Program sends" "ESC [ 2 ; 1 ; 1 0 ; 1 ; 1 0 ; 1 2 * y" "Queries row 10, columns 1 to 12, containing identical text")
             ("Terminal answers" "ESC P 2 ! ~ N N N N ESC \\" "Returns the matching four-digit hex checksum"))
  :caption "N N N N stands for the four-digit hexadecimal checksum, and request IDs 1 and 2 distinguish the two queries."
  :see "Two rows holding identical characters and attributes produce equal four-digit hexadecimal checksums.")

(illustration "dec-vt420/checksum/decrqcra-one-cell-changes-sum"
  :exchange (("Program sends" "ESC [ 1 ; 1 ; 8 ; 1 ; 8 ; 1 2 * y" "Queries row 8, columns 1 to 12, containing Hello, world")
             ("Terminal answers" "ESC P 1 ! ~ N N N N ESC \\" nil)
             ("Program sends" "ESC [ 2 ; 1 ; 1 0 ; 1 ; 1 0 ; 1 2 * y" "Queries row 10, columns 1 to 12, containing Hello, World")
             ("Terminal answers" "ESC P 2 ! ~ M M M M ESC \\" "Returns a distinct four-digit hex checksum"))
  :caption "N N N N and M M M M stand for two unequal four-digit hexadecimal checksums."
  :see "Changing lowercase w to uppercase W on row 10 yields a different checksum from row 8.")
