(basis :of dec-vt52/cursor/cursor-moves-stop-at-edges
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Appendix A, Cursor Up, Cursor Down, Cursor Right and Cursor Left, descriptions and notes" :states "The four VT52 controls move the cursor one position in their direction, leaving it at the corresponding edge if it cannot move farther. The vertical controls do not scroll."))
  :notes "The later DEC STD 070 Video Systems Reference Manual spells out these movements for VT52 emulation."
  :audit (:date "2026-11-27" :by "V5 Sol draft; Astra review"))

(basis :of dec-vt52/cursor/esc-h-homes-cursor
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Appendix A, Cursor Home, description and algorithm" :states "ESC H in VT52 emulation sets the active position to line one, column one."))
  :notes "The later DEC STD 070 Video Systems Reference Manual gives the precise home coordinates for VT52 emulation."
  :audit (:date "2026-11-27" :by "V5 Sol draft; Astra review"))

(basis :of dec-vt52/cursor/esc-i-moves-cursor-up
  :basis :documented
  :evidence ((:doc :vt100-ug :where "§3.3.5, Reverse Line Feed" :states "Away from the top margin, ESC I in VT52 mode moves the cursor up one line without changing its column."))
  :notes "The later VT100 User Guide describes the VT52 compatibility mode exercised here."
  :audit (:date "2026-11-27" :by "V5 Sol draft; Astra review"))

(basis :of dec-vt52/cursor/esc-y-addresses-line-and-column
  :basis :documented
  :evidence ((:doc :vt100-ug :where "§3.3.5, Direct Cursor Address" :states "The two characters following ESC Y encode the line and column by adding decimal 31, so a space represents position one."))
  :notes "The later VT100 User Guide describes the VT52 compatibility mode exercised here."
  :audit (:date "2026-11-27" :by "V5 Sol draft; Astra review"))

(basis :of dec-vt52/cursor/esc-y-ignores-out-of-range-values
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Appendix A, Direct Cursor Address, p. A-28, note 1 and algorithm" :states "An invalid coordinate leaves that dimension unchanged; a valid coordinate in the other dimension still takes effect."))
  :notes "The later DEC STD 070 Video Systems Reference Manual states this for VT52 emulation; the VT100 User Guide does not spell out the invalid-coordinate rule."
  :audit (:date "2026-11-27" :by "V5 Sol draft; Astra review"))

(basis :of dec-vt52/erase/esc-j-erases-to-end-of-screen
  :basis :documented
  :evidence ((:doc :vt100-ug :where "§3.3.5, Erase to End of Screen" :states "ESC J erases from the cursor through the end of the display without moving the cursor."))
  :notes "The later VT100 User Guide describes the VT52 compatibility mode exercised here."
  :audit (:date "2026-11-27" :by "V5 Sol draft; Astra review"))

(basis :of dec-vt52/erase/esc-k-erases-to-end-of-line
  :basis :documented
  :evidence ((:doc :vt100-ug :where "§3.3.5, Erase to End of Line" :states "ESC K erases from the cursor through the end of its line without moving the cursor."))
  :notes "The later VT100 User Guide describes the VT52 compatibility mode exercised here."
  :audit (:date "2026-11-27" :by "V5 Sol draft; Astra review"))

(basis :of dec-vt52/modes/esc-less-than-returns-to-ansi-mode
  :basis :documented
  :evidence ((:doc :vt100-ug :where "§3.3.5, Enter ANSI Mode; §3.3.3, CUF and DSR" :states "After ESC < the VT100 again interprets ANSI controls, including cursor-forward and the cursor position request."))
  :notes "The later VT100 User Guide describes leaving the VT52 compatibility mode, not changing modes on a physical VT52."
  :audit (:date "2026-11-27" :by "V5 Sol draft; Astra review"))

(basis :of dec-vt52/reports/esc-z-identifies-as-vt52
  :basis :documented
  :evidence ((:doc :vt100-ug :where "§3.3.5, Identify" :states "In the VT100's VT52 compatibility mode the ESC Z request returns ESC / Z."))
  :notes "The later VT100 User Guide documents the VT100's compatibility-mode reply, not a physical VT52 identification."
  :audit (:date "2026-11-27" :by "V5 Sol draft; Astra review"))

(basis :of dec-vt52/scroll/esc-i-at-top-scrolls-down
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Appendix A, Reverse Line Feed, p. A-33, description and algorithm" :states "At the first line, ESC I shifts the screen contents down, discards the bottom line, blanks the first line and leaves the cursor in place."))
  :notes "The later DEC STD 070 Video Systems Reference Manual spells out the scroll for VT52 emulation."
  :audit (:date "2026-11-27" :by "V5 Sol draft; Astra review"))

(basis :of dec-vt52/native/identify :basis :documented
  :evidence ((:doc :dec-vt52-doc :where "Printed p. 22, item 15" :states "A VT52 answers ESC Z with ESC / K or ESC / L according to copier configuration."))
  :audit (:date "2026-11-30" :by "CF-F manual review"))

(basis :of dec-vt52/native/address-and-erase-line :basis :documented
  :evidence ((:doc :dec-vt52-doc :where "Printed pp. 20–21, items 11 and 12" :states "The two address bytes select line then column, starting at octal 040. Erase to end of line includes that cell and stops at the line boundary."))
  :audit (:date "2026-11-30" :by "CF-F manual review"))
