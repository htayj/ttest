(behaviour :id dec-vt420/edit/decic-inserts-columns :origin :dec-vt420
  :title "DECIC inserts blank columns at the cursor column on every line of the scrolling region"
  :description "CSI Pn ' } inserts Pn blank columns at the cursor column: on every line between the top and bottom margins, the characters from the cursor column to the right margin move right by Pn and those pushed past the right margin are lost. Lines outside the margins are untouched, the cursor does not move, and with the cursor outside the margins nothing happens."
  :plain-title "Inserting blank columns"
  :explain "A program can open a blank column, or several, down the whole height of the scrolling area in one request: everything to the right of the cursor column shifts right on every line at once. Spreadsheets and tables use it to add a column without redrawing every row."
  :you-should-see "Seven rows of the alphabet, one under another. On the five middle rows, which lie inside the top and bottom margins, a three-column gap has opened between J and K, so the letters from K onwards sit three columns further right. The top and bottom rows of the alphabet lie outside the margins and are unchanged, with no gap. If no gap appears, the request was ignored; if the gap shows on every row, the margins were ignored."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.")
  :sequences ((:csi "Pn'" #\} :name "DECIC"))
  :area :edit :observability (:grid :checksum) :encoding-axis :any :detection :none :level 4
  :sources ((:doc :dec-vt420-doc :where "Chapter 8, Insert Column (DECIC), p. 150")
            (:doc :dec-std-070 :where "Chapter 5, 5.11, INSERT COLUMN DECIC, p. 5-150")
            (:doc :dec-std-070 :where "Chapter 5, 5.4.3, Margins And Scrolling, table of controls affected by the margins, p. 5-24")
            (:doc :dec-vt510-doc :where "DECIC—Insert Column"))
  :status :verified-provisional
  :tests ((test :slug :insert :kind :grid
            :steps ((:send (:csi "3;1" #\H) (:text "ABCDEFGHIJ") (:csi "4;1" #\H) (:text "ABCDEFGHIJ")
                           (:csi "5;1" #\H) (:text "ABCDEFGHIJ") (:csi "4;3" #\H))
                    (:send (:csi "2'" #\}))
                    (:expect-grid (:row 3 "AB  CDEFGHIJ") (:row 4 "AB  CDEFGHIJ") (:row 5 "AB  CDEFGHIJ")
                                  (:cursor 4 3))))
          (test :slug :within-top-bottom-margins :kind :grid
            :steps ((:send (:csi "3;1" #\H) (:text "ABCDEFGHIJ") (:csi "4;1" #\H) (:text "ABCDEFGHIJ")
                           (:csi "5;1" #\H) (:text "ABCDEFGHIJ"))
                    (:send (:csi "3;4" #\r) (:csi "4;3" #\H) (:csi "2'" #\}) (:csi "" #\r))
                    (:expect-grid (:row 3 "AB  CDEFGHIJ") (:row 4 "AB  CDEFGHIJ") (:row 5 "ABCDEFGHIJ"))))
          (test :slug :outside-margins-ignored :kind :grid
            :steps ((:send (:csi "3;1" #\H) (:text "ABCDEFGHIJ") (:csi "4;1" #\H) (:text "ABCDEFGHIJ")
                           (:csi "5;1" #\H) (:text "ABCDEFGHIJ"))
                    (:send (:csi "3;4" #\r) (:csi "5;3" #\H) (:csi "2'" #\}) (:csi "" #\r))
                    (:expect-grid (:row 3 "ABCDEFGHIJ") (:row 4 "ABCDEFGHIJ") (:row 5 "ABCDEFGHIJ"))))
          (test :slug :demo :kind :grid :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Inserting blank columns")
                           (:csi "3;1" #\H)
                           (:text "The top and bottom margins were set to the five middle rows, and three")
                           (:csi "4;1" #\H)
                           (:text "columns were inserted at the K of the middle row.")
                           (:csi "6;10" #\H) (:text "ABCDEFGHIJKLMNOPQRSTUVWXYZ")
                           (:csi "7;10" #\H) (:text "ABCDEFGHIJKLMNOPQRSTUVWXYZ")
                           (:csi "8;10" #\H) (:text "ABCDEFGHIJKLMNOPQRSTUVWXYZ")
                           (:csi "9;10" #\H) (:text "ABCDEFGHIJKLMNOPQRSTUVWXYZ")
                           (:csi "10;10" #\H) (:text "ABCDEFGHIJKLMNOPQRSTUVWXYZ")
                           (:csi "11;10" #\H) (:text "ABCDEFGHIJKLMNOPQRSTUVWXYZ")
                           (:csi "12;10" #\H) (:text "ABCDEFGHIJKLMNOPQRSTUVWXYZ")
                           (:csi "14;1" #\H)
                           (:text "The five middle rows should show a gap between J and K; the top and")
                           (:csi "15;1" #\H)
                           (:text "bottom rows lie outside the margins and keep their letters together."))
                    (:send (:csi "7;11" #\r) (:csi "9;20" #\H) (:csi "3'" #\}) (:csi "" #\r))
                    (:expect-grid (:row 6 "         ABCDEFGHIJKLMNOPQRSTUVWXYZ")
                                  (:row 7 "         ABCDEFGHIJ   KLMNOPQRSTUVWXYZ")
                                  (:row 11 "         ABCDEFGHIJ   KLMNOPQRSTUVWXYZ")
                                  (:row 12 "         ABCDEFGHIJKLMNOPQRSTUVWXYZ"))
                    (:send (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt420/edit/decdc-deletes-columns :origin :dec-vt420
  :title "DECDC deletes columns at the cursor column on every line of the scrolling region"
  :description "CSI Pn ' ~ deletes Pn columns starting at the cursor column: on every line between the top and bottom margins, the characters right of the deleted columns move left by Pn up to the right margin, and blank columns appear at the right margin. Lines outside the margins are untouched, the cursor does not move, and with the cursor outside the margins nothing happens."
  :plain-title "Deleting columns"
  :explain "A program can remove a column, or several, down the whole height of the scrolling area in one request: everything to the right closes up on every line at once. Spreadsheets and tables use it to remove a column without redrawing every row."
  :you-should-see "Seven rows of the alphabet, one under another. On the five middle rows, which lie inside the top and bottom margins, the letters K, L and M have been removed, so N follows J directly. The top and bottom rows lie outside the margins and still show the whole alphabet. If K, L and M are still on the middle rows, the request was ignored; if they are missing from every row, the margins were ignored."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.")
  :sequences ((:csi "Pn'" #\~ :name "DECDC"))
  :area :edit :observability (:grid :checksum) :encoding-axis :any :detection :none :level 4
  :sources ((:doc :dec-vt420-doc :where "Chapter 8, Delete Column (DECDC), p. 149 to 150")
            (:doc :dec-std-070 :where "Chapter 5, 5.11, DELETE COLUMN DECDC, p. 5-151")
            (:doc :dec-std-070 :where "Chapter 5, 5.4.3, Margins And Scrolling, table of controls affected by the margins, p. 5-24")
            (:doc :dec-vt510-doc :where "DECDC—Delete Column"))
  :status :verified-provisional
  :tests ((test :slug :delete :kind :grid
            :steps ((:send (:csi "3;1" #\H) (:text "ABCDEFGHIJ") (:csi "4;1" #\H) (:text "ABCDEFGHIJ")
                           (:csi "5;1" #\H) (:text "ABCDEFGHIJ") (:csi "4;3" #\H))
                    (:send (:csi "2'" #\~))
                    (:expect-grid (:row 3 "ABEFGHIJ") (:row 4 "ABEFGHIJ") (:row 5 "ABEFGHIJ") (:cursor 4 3))))
          (test :slug :within-top-bottom-margins :kind :grid
            :steps ((:send (:csi "3;1" #\H) (:text "ABCDEFGHIJ") (:csi "4;1" #\H) (:text "ABCDEFGHIJ")
                           (:csi "5;1" #\H) (:text "ABCDEFGHIJ"))
                    (:send (:csi "3;4" #\r) (:csi "4;3" #\H) (:csi "2'" #\~) (:csi "" #\r))
                    (:expect-grid (:row 3 "ABEFGHIJ") (:row 4 "ABEFGHIJ") (:row 5 "ABCDEFGHIJ"))))
          (test :slug :outside-margins-ignored :kind :grid
            :steps ((:send (:csi "3;1" #\H) (:text "ABCDEFGHIJ") (:csi "4;1" #\H) (:text "ABCDEFGHIJ")
                           (:csi "5;1" #\H) (:text "ABCDEFGHIJ"))
                    (:send (:csi "3;4" #\r) (:csi "5;3" #\H) (:csi "2'" #\~) (:csi "" #\r))
                    (:expect-grid (:row 3 "ABCDEFGHIJ") (:row 4 "ABCDEFGHIJ") (:row 5 "ABCDEFGHIJ"))))
          (test :slug :demo :kind :grid :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Deleting columns")
                           (:csi "3;1" #\H)
                           (:text "The top and bottom margins were set to the five middle rows, and three")
                           (:csi "4;1" #\H)
                           (:text "columns were deleted at the K of the middle row.")
                           (:csi "6;10" #\H) (:text "ABCDEFGHIJKLMNOPQRSTUVWXYZ")
                           (:csi "7;10" #\H) (:text "ABCDEFGHIJKLMNOPQRSTUVWXYZ")
                           (:csi "8;10" #\H) (:text "ABCDEFGHIJKLMNOPQRSTUVWXYZ")
                           (:csi "9;10" #\H) (:text "ABCDEFGHIJKLMNOPQRSTUVWXYZ")
                           (:csi "10;10" #\H) (:text "ABCDEFGHIJKLMNOPQRSTUVWXYZ")
                           (:csi "11;10" #\H) (:text "ABCDEFGHIJKLMNOPQRSTUVWXYZ")
                           (:csi "12;10" #\H) (:text "ABCDEFGHIJKLMNOPQRSTUVWXYZ")
                           (:csi "14;1" #\H)
                           (:text "The five middle rows should go straight from J to N; the top and bottom")
                           (:csi "15;1" #\H)
                           (:text "rows lie outside the margins and keep the whole alphabet."))
                    (:send (:csi "7;11" #\r) (:csi "9;20" #\H) (:csi "3'" #\~) (:csi "" #\r))
                    (:expect-grid (:row 6 "         ABCDEFGHIJKLMNOPQRSTUVWXYZ")
                                  (:row 7 "         ABCDEFGHIJNOPQRSTUVWXYZ")
                                  (:row 11 "         ABCDEFGHIJNOPQRSTUVWXYZ")
                                  (:row 12 "         ABCDEFGHIJKLMNOPQRSTUVWXYZ"))
                    (:send (:csi "22;1" #\H))
                    (:snapshot)))))
