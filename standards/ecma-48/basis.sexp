(basis :of ecma-48/controls/bs-moves-back-one-position
  :basis :documented
  :evidence ((:doc :ecma-48-5 :where "§8.3.5 BS" :states "With forward implicit movement, backspace moves the active data position backward by one character position."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of ecma-48/controls/cr-moves-to-line-home
  :basis :documented
  :evidence ((:doc :ecma-48-5 :where "§8.3.15 CR and §8.3.122 SLH" :states "With forward implicit movement, carriage return selects line home without advancing to a new line. Default line home is position one."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of ecma-48/controls/crlf-retained-text-comparison
  :finding :unsupported
  :owner "M5 B3"
  :ref "ECMA-48 §8.3.15 defines a change of active position, not two retained newline bytes separated by read boundaries. The plan9port output routines explain the host-only comparison, not an ECMA rule."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of ecma-48/controls/ff-preserves-character-position
  :basis :documented
  :evidence ((:doc :ecma-48-5 :where "§8.3.51 FF" :states "Form feed selects the corresponding character position at the next page or form's home line. The probe checks the position across the line, not the page advance."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of ecma-48/controls/lf-moves-to-following-line
  :basis :documented
  :evidence ((:doc :ecma-48-5 :where "§8.3.74 LF" :states "Line feed selects the corresponding character position of the following line in the selected component."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of ecma-48/controls/vt-preserves-character-position
  :basis :documented
  :evidence ((:doc :ecma-48-5 :where "§8.3.161 VT" :states "Line tabulation keeps the corresponding character position when moving to the following line stop. The probe does not assert where that stop lies."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of ecma-48/cursor/cht-moves-to-later-tab-stop
  :basis :documented
  :evidence ((:doc :ecma-48-5 :where "§8.3.10, Cursor Forward Tabulation" :states "CHT moves to the indexed following character tab stop in the presentation component, with the parameter defaulting to one."))
  :audit (:date "2026-11-27" :by "V5 Sol draft; Astra review"))

(basis :of ecma-48/cursor/cub-moves-cursor-left
  :basis :documented
  :evidence ((:doc :ecma-48-5 :where "§8.3.18 CUB" :states "On a horizontal character path CUB moves left by the requested number of character positions on the active line; the default distance is one."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of ecma-48/cursor/cud-moves-cursor-down
  :basis :documented
  :evidence ((:doc :ecma-48-5 :where "§8.3.19 CUD" :states "On a horizontal character path CUD moves downward by the specified number of lines, one by default, without changing column."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of ecma-48/cursor/cuf-moves-cursor-right
  :basis :documented
  :evidence ((:doc :ecma-48-5 :where "§8.3.20 CUF" :states "On a horizontal character path CUF moves right by the requested number of character positions, with a default distance of one."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of ecma-48/cursor/cup
  :basis :documented
  :evidence ((:doc :ecma-48-5 :where "§8.3.21 CUP" :states "The first coordinate selects the line and the second the character along it, counted from one in the test's ordinary page orientation."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of ecma-48/cursor/cup-default-parameters
  :basis :documented
  :evidence ((:doc :ecma-48-5 :where "§8.3.21 CUP, parameter defaults" :states "Both CUP coordinates default independently to one, so a row given alone selects the first column of that row."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of ecma-48/cursor/cuu-moves-cursor-up
  :basis :documented
  :evidence ((:doc :ecma-48-5 :where "§8.3.22 CUU" :states "On a horizontal character path CUU moves upward by the specified line count, default one, preserving character position across the line."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of ecma-48/cursor/hvp-moves-cursor-to-line-and-column
  :basis :documented
  :evidence ((:doc :ecma-48-5 :where "§8.3.63 HVP" :states "HVP selects the indicated line and character position in the data component. The coordinates independently default to one."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of ecma-48/reports/cpr-reply
  :basis :documented
  :evidence ((:doc :ecma-48-5 :where "§8.3.35 DSR parameter 6 and §8.3.14 CPR" :states "Request 6 solicits a CPR giving line and character position, each defaulting to one. The standard specifies omitted defaults; treating explicit zero as one is DEC-specific."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of ecma-48/reports/da-request-answered
  :finding :disputed
  :owner "M5 C9"
  :ref "ECMA-48 §8.3.24 assigns zero to the request and nonzero to the identifying reply. The assertion accepts any numeric first parameter, including a request echoed back as its own reply. A valid DEC private example does not justify that wider acceptance."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of ecma-48/reports/dsr-five-answered-with-status
  :basis :documented
  :evidence ((:doc :ecma-48-5 :where "§8.3.35 DSR" :states "Parameter 5 requests a status report. Values 0 through 4 are the corresponding ready, busy or malfunction reports."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of ecma-48/scroll/nel-moves-to-start-of-next-line
  :basis :documented
  :evidence ((:doc :ecma-48-5 :where "§8.3.86 NEL; §8.3.122 SLH" :states "With ordinary forward movement, NEL moves to line home on the next line. The default line home is position one; reversed implicit movement is a different case."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of ecma-48/scroll/ri-moves-cursor-up-one-line
  :basis :documented
  :evidence ((:doc :ecma-48-5 :where "§8.3.104, Reverse Line Feed" :states "RI moves the active position to the corresponding character position on the preceding line of the selected component. The assertion does not test at the top edge."))
  :audit (:date "2026-11-27" :by "V5 Sol draft; Astra review"))

(basis :of ecma-48/scroll/su-moves-content-up
  :basis :convention
  :evidence ((:suite :esctest2 :source :esctest2-src :where "esctest/tests/su.py, test_SU_DefaultParam and test_SU_ExplicitParam" :asserts "On a finite test screen SU shifts by the requested number of lines (one by default) and leaves empty cells in the newly exposed rows."))
  :notes "ECMA-48 §8.3.147 specifies the movement but not the filling of newly exposed cells. The suite supplies that part of this assertion."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of ecma-48/tabs/hts-sets-tab-stop
  :basis :documented
  :evidence ((:doc :ecma-48-5 :where "§8.3.62 HTS and §7.2.17 TSM" :states "HTS establishes a character stop at the active position. In the reset MULTIPLE mode the stop is available on other lines, not just the line on which it was set."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of ecma-48/tabs/tbc-no-parameter-means-zero
  :basis :documented
  :evidence ((:doc :ecma-48-5 :where "§8.3.154 TBC, default parameter" :states "With no parameter TBC uses zero and clears the current character stop rather than all stops."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of ecma-48/tabs/tbc-three-clears-all-stops
  :basis :documented
  :evidence ((:doc :ecma-48-5 :where "§8.3.154 TBC, parameter 3" :states "Parameter three clears all character stops. A subsequently installed stop is not affected by the earlier clear."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of ecma-48/tabs/tbc-zero-clears-stop-at-cursor
  :basis :documented
  :evidence ((:doc :ecma-48-5 :where "§8.3.154 TBC, parameter 0" :states "Parameter zero removes the character stop at the active position without clearing the stops at other columns."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))
