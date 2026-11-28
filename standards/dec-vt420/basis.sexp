(basis :of dec-vt100/reports/da1-vt100-parameters :in dec-vt420
  :basis :documented
  :evidence ((:doc :dec-vt420-doc :where "Chapter 12 Primary DA, pp. 229–230, native response example" :states "The native VT420 response example starts with architectural class 64. This does not settle the reply after lowering the operating level."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt320/level/da1-keeps-level-three-after-decscl :in dec-vt420
  :finding :disputed
  :owner "M5b hardware reference"
  :ref "VT420 Reference Manual p. 229 assigns class 61 to Level 1 operation. DEC STD 070 chapter 4 p. 18 says to retain the highest supported class. The native Level 4 example does not resolve the lower-mode reply."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt420/checksum/decrqcra-echoes-request-id
  :basis :documented
  :evidence ((:doc :dec-vt420-doc :where "Chapter 12 DECRQCRA and Checksum Report, pp. 243–244" :states "The response returns the numeric label supplied in the request, followed by a four-digit hexadecimal checksum of the selected rectangle."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt420/geometry/decscpp-selects-132-columns
  :basis :documented
  :evidence ((:doc :dec-vt420-doc :where "Chapter 6 DECSCPP, pp. 130–131" :states "The page-width command selects 132 columns with 132. Omission, 0 and 80 select an 80-column page, limiting cursor addressing to the corresponding width."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt420/geometry/decslpp-sets-lines-per-page
  :basis :documented
  :evidence ((:doc :dec-vt420-doc :where "Chapter 6 DECSLPP, p. 132" :states "A 36-line page is selectable; the supported page lengths are 24, 25, 36, 48, 72 and, for a single session, 144 lines."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt420/geometry/decsnls-sets-lines-per-screen
  :basis :documented
  :evidence ((:doc :dec-vt420-doc :where "Chapter 11 DECSNLS, p. 218; chapter 12 DECRPDE, p. 272" :states "Screen height rounds up to a supported font size (24, 39 or 49 lines), capped at the largest. A 36-line page limits the reported extent to 36 even with the 39-line font."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt420/rectangles/decsace-selects-rectangle-or-stream
  :basis :documented
  :evidence ((:doc :dec-vt420-doc :where "Chapter 9 DECSACE, DECCARA and DECRARA, pp. 166–167 and notes" :states "For attribute changes, 2 selects the whole rectangle; 0 or 1 selects occupied character positions in the stream between its endpoints."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt420/reports/da3-reports-unit-id
  :basis :documented
  :evidence ((:doc :dec-vt420-doc :where "Chapter 12 Tertiary DA, pp. 233–234" :states "The tertiary request with omitted parameter or zero returns the terminal unit identifier: one site byte and three terminal-number bytes expressed in hexadecimal pairs."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt420/reports/decrqde-reports-displayed-extent
  :basis :documented
  :evidence ((:doc :dec-vt420-doc :where "Chapter 12 DECRQDE and DECRPDE, pp. 271–272" :states "The displayed-extent reply gives window height and width, left column, top row and page number in that order, excluding the status line."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt420/reports/decxcpr-reports-page
  :basis :documented
  :evidence ((:doc :dec-vt420-doc :where "Chapter 12 DSR—Extended Cursor Position Report, pp. 236–237" :states "Private status request 6 returns the line, column and page as a private cursor-position report."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))
