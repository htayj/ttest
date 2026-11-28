(basis :of dec-vt100/reports/da1-vt100-parameters :in dec-vt102
  :basis :documented
  :evidence ((:doc :vt102-ug :where "§5.5.2.26 Reports, Device Attributes" :states "On the VT102 a primary device-attributes request returns private parameter 6."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt102/edit/dch-il-dl-zero-means-one
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Chapter 5, DCH, IL and DL, pp. 5-144, 5-146 and 5-148" :states "For Level 1 editing, zero deletes one character with DCH, inserts one line with IL or deletes one line with DL."))
  :notes "The later DEC STD 070 states the zero rule separately for each editing operation."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt102/edit/dl-stays-inside-scrolling-region
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Chapter 5, DL description and algorithm, pp. 5-148–149" :states "Deletion scrolls from the active line through the bottom margin, filling the freed lines with blanks. The count is capped by the remaining region height; data outside is left alone."))
  :notes "The VT102 User Guide §5.5.2.21 describes deletion; the later DEC STD 070 gives the region bound and count limit."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt102/edit/il-dl-move-cursor-to-column-one
  :finding :disputed
  :owner "M5 C9"
  :ref "The VT102 User Guide §5.5.2.21 says insert/delete line leaves the cursor in place; DEC STD 070 Chapter 5 IL and DL note 2 instead puts it at the left margin. The verification source audit is contradicted."
  :audit (:date "2026-11-27" :by "V5 Sol draft; Astra review"))

(basis :of dec-vt102/printer/decpex-selects-print-extent
  :finding :disputed
  :owner "M5 C10"
  :ref "The VT102 User Guide §5.5.2.24 states the tested extent switch, but both exact sink comparisons additionally require LF-only lines. Section 5.5.2.23 specifies CR LF. The extent rule does not document the whole byte assertion."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt102/printer/decpff-controls-form-feed
  :finding :disputed
  :owner "M5 C10"
  :ref "The VT102 User Guide §5.5.2.25 documents the optional final form feed. Both exact comparisons also require LF-only printed lines, whereas §5.5.2.23 specifies CR LF before the optional terminator."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt102/printer/mc-five-routes-to-printer
  :basis :documented
  :evidence ((:doc :vt102-ug :where "§5.5.2.23 Printing, Media Copy (Printer Controller On)" :states "In printer-controller mode incoming data, including line delimiters supplied by the host, goes to the printer instead of the display."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt102/printer/mc-four-resumes-display
  :basis :documented
  :evidence ((:doc :vt102-ug :where "§5.5.2.23 Printing, Media Copy (Printer Controller On/Off)" :states "Parameter 5 redirects received text to the printer. Parameter 4 ends redirection, so subsequent ordinary characters again affect the display."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt102/printer/mc-zero-prints-screen
  :finding :disputed
  :owner "M5 C10"
  :ref "The VT102 User Guide §5.5.2.23 specifies CR LF after a printed line. The exact MC0 sink assertion accepts SCREEN followed by bare LFs, the pinned xterm setting, not those VT102 bytes."
  :audit (:date "2026-11-27" :by "V5 Astra review"))
