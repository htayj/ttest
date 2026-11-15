(behaviour :id dec-vt420/pages/np-moves-to-home-of-next-page :origin :dec-vt420
  :title "NP moves the cursor to the home position of the next page in page memory"
  :description "With more than one page in page memory, CSI Pn U moves the cursor to line 1, column 1 of the page Pn pages forward (0 or omitted meaning 1), stopping at the last page; DECXCPR then reports the new page number."
  :plain-title "Turning to the next page of the terminal's memory"
  :explain "A VT420 keeps several screens' worth of text, called pages, in its memory, and a program can turn to the next page much like turning the page of a book: the cursor goes to the top-left corner of a fresh page and the previous page is kept for later. Only terminals with page memory can do this, so it is optional."
  :you-should-see "The screen shows a page with just the line \"Page 2: the terminal turned to a new, empty page.\" at the top. The explanation written on page 1 is no longer on the screen. If the terminal has no pages, that line is written over the top of the explanation instead, which stays visible."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this would be xterm configured to identify as a VT420 (decTerminalID 420). xterm has a single page and answers DECRQM ?64 with permanently reset, so detection marks the behaviour not applicable and no picture is captured; a terminal with page memory is needed for one.")
  :sequences ((:csi "Pn" #\U :name "NP") (:csi "?6" #\n :name "DECXCPR"))
  :area :pages :observability (:cursor :reply) :encoding-axis :any :detection (:decrqm 64) :required nil :level 4
  :assumes (ecma-48/reports/cpr-reply dec-vt420/reports/decxcpr-reports-page)
  :sources ((:doc :dec-vt420-doc :where "Chapter 6, Next Page (NP), p. 136 to 137, and Table 6-2, p. 141")
            (:doc :dec-vt420-doc :where "Chapter 12, DSR—Extended Cursor Position Report (DECXCPR), p. 236 to 237")
            (:doc :ecma-48-5 :where "8.3.87 NP")
            (:doc :dec-std-070 :where "Chapter 5, NP, p. 5-77")
            (:doc :dec-vt420-doc :where "Chapter 10, Page Cursor-Coupling Mode (DECPCCM), p. 184")
            (:doc :dec-vt510-doc :where "NP—Next Page"))
  :notes "ECMA-48 leaves the effect of NP on the active position undefined; the VT420 manual fixes it as the home position of the new page. Only terminals with page memory are expected to pass, so the behaviour is optional and detected through DECRQM ?64 (DECPCCM, page cursor-coupling mode), which a terminal without pages does not recognise. Observable only on a terminal with page memory (a real VT420, VT510 or VT520); neither xterm nor libghostty-vt has one."
  :status :draft
  :tests ((test :slug :home-of-next-page :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:csi "" #\U))
                    (:expect-cursor 1 1)
                    (:send (:csi "?6" #\n))
                    (:expect-reply (:csi :private "?" :params (1 1 2) :final #\R)))
            :restore ((:send (:csi "1 " #\P))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Turning to the next page of the terminal's memory")
                           (:csi "3;1" #\H)
                           (:text "This explanation is on page 1. The terminal was then asked to turn to the")
                           (:csi "4;1" #\H)
                           (:text "next page and write one line at its top. If you can read this, the page")
                           (:csi "5;1" #\H)
                           (:text "did not turn and that line was written over the title above.")
                           (:csi "12;30" #\H))
                    (:send (:csi "" #\U))
                    (:expect-cursor 1 1)
                    (:send (:text "Page 2: the terminal turned to a new, empty page.") (:csi "22;1" #\H))
                    (:snapshot))
            :restore ((:send (:csi "2" #\J) (:csi "1 " #\P))))))

(behaviour :id dec-vt420/pages/pp-moves-to-home-of-preceding-page :origin :dec-vt420
  :title "PP moves the cursor to the home position of the preceding page in page memory"
  :description "With more than one page in page memory, CSI Pn V moves the cursor to line 1, column 1 of the page Pn pages back (0 or omitted meaning 1), stopping at the first page; DECXCPR then reports the new page number."
  :plain-title "Turning back to the previous page of the terminal's memory"
  :explain "A VT420 keeps several pages of text in its memory. After turning forward, a program can turn back to the previous page, finding its text as it left it, with the cursor in the top-left corner. Only terminals with page memory can do this, so it is optional."
  :you-should-see "The screen shows page 1 again: the title and the explanation written there, with the line \"Back on page 1\" on row 10. Page 2 was used in between and its text, \"This is page 2\", is not on the screen. If the terminal has no pages, both texts are mixed on one screen."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this would be xterm configured to identify as a VT420 (decTerminalID 420). xterm has a single page and answers DECRQM ?64 with permanently reset, so detection marks the behaviour not applicable and no picture is captured; a terminal with page memory is needed for one.")
  :sequences ((:csi "Pn" #\V :name "PP") (:csi "Pn" #\U :name "NP") (:csi "?6" #\n :name "DECXCPR"))
  :area :pages :observability (:cursor :reply) :encoding-axis :any :detection (:decrqm 64) :required nil :level 4
  :assumes (ecma-48/reports/cpr-reply dec-vt420/reports/decxcpr-reports-page)
  :sources ((:doc :dec-vt420-doc :where "Chapter 6, Preceding Page (PP), p. 137, and Table 6-2, p. 141")
            (:doc :dec-vt420-doc :where "Chapter 12, DSR—Extended Cursor Position Report (DECXCPR), p. 236 to 237")
            (:doc :ecma-48-5 :where "8.3.95 PP")
            (:doc :dec-std-070 :where "Chapter 5, PP, p. 5-79")
            (:doc :dec-vt510-doc :where "PP—Preceding Page"))
  :notes "As dec-vt420/pages/np-moves-to-home-of-next-page: optional, detected through DECRQM ?64, observable only on a terminal with page memory (a real VT420, VT510 or VT520)."
  :status :draft
  :tests ((test :slug :home-of-preceding-page :kind :cursor
            :steps ((:send (:csi "" #\U) (:csi "5;10" #\H) (:csi "" #\V))
                    (:expect-cursor 1 1)
                    (:send (:csi "?6" #\n))
                    (:expect-reply (:csi :private "?" :params (1 1 1) :final #\R)))
            :restore ((:send (:csi "1 " #\P))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Turning back to the previous page of the terminal's memory")
                           (:csi "3;1" #\H)
                           (:text "This explanation is on page 1. The terminal then turned to page 2, wrote")
                           (:csi "4;1" #\H)
                           (:text "\"This is page 2\" on its row 7, and turned back here to write on row 10.")
                           (:csi "5;1" #\H)
                           (:text "Only page 1's text should be visible."))
                    (:send (:csi "" #\U) (:csi "2" #\J) (:csi "7;1" #\H) (:text "This is page 2") (:csi "" #\V))
                    (:expect-cursor 1 1)
                    (:send (:csi "10;1" #\H) (:text "Back on page 1") (:csi "22;1" #\H))
                    (:snapshot))
            :restore ((:send (:csi "1 " #\P))))))
