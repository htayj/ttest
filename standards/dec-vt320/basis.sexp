(basis :of dec-vt100/reports/da1-vt100-parameters :in dec-vt320
  :basis :documented
  :evidence ((:doc :dec-vt320-doc :where "Appendix E §11, Primary Device Attributes" :states "With the native Level 3 identity selected the VT320 reports class 63 and its extension parameters. An alias selected in setup is a different case."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt320/keyboard/decnkm-selects-keypad-encoding
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Chapter 6 DECNKM, p. 6-68; keypad application and numeric modes" :states "At Level 3 setting private mode 66 selects the same application key encodings as DECKPAM; resetting it selects the same numeric encodings as DECKPNM."))
  :notes "The later DEC STD 070 explicitly covers Level 3. This does not make the Level 2 extension mandatory."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt320/level/da1-keeps-level-three-after-decscl
  :finding :disputed
  :owner "M5b hardware reference"
  :ref "VT320 Appendix E lists a Level 1 service class for VT100 mode. VT300 Text Programming p. 197 instead describes the maximum supported level, as does DEC STD 070 chapter 4. A configured xterm answer does not settle what VT320 firmware sends."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt320/reports/deccir-reports-character-protection
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Chapter 5 §5.13.2 DECCIR, Satt field, p. 5-200" :states "The low bit of the attribute byte reports whether selective-erase protection is enabled for writing."))
  :notes "The later DEC STD 070 and the sibling VT300 Text Programming manual p. 213 give this field."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt320/reports/deccir-reports-character-sets
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Chapter 5 §5.13.2 DECCIR, Pgl and Sdesig" :states "The report identifies the G-set in GL and lists designators from G0 through G3. With ASCII in G0 and special graphics invoked from G1, GL is 1 and the first two designators are B and 0."))
  :notes "The later DEC STD 070 and VT300 Text Programming pp. 213–215 describe the designation fields."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt320/reports/deccir-reports-cursor-position
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Chapter 5 §5.13.2 DECCIR, cursor position fields" :states "Requesting cursor information returns row, column and current page as the first three data fields of the type-1 report."))
  :notes "The later DEC STD 070 describes the fields; the sibling VT300 Text Programming manual pp. 211–212 gives their order."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt320/reports/deccir-reports-graphic-rendition
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Chapter 5 §5.13.2 DECCIR, Srend field" :states "In the initial rendition byte the base value is 64; bold, underline, blink and reverse add 1, 2, 4 and 8 respectively."))
  :notes "The later DEC STD 070 and VT300 Text Programming p. 212 describe the bit encoding."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt320/reports/deccir-reports-origin-and-wrap-flags
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Chapter 5 §5.13.2 DECCIR, Sflag field" :states "The low flag bit records origin mode. The bit of value eight records a pending wrap, not merely that autowrap is enabled."))
  :notes "The later DEC STD 070 and VT300 Text Programming pp. 213–214 describe these state bits."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt320/reports/decrpss-valid-flag-is-zero
  :finding :disputed
  :owner "M5b hardware reference"
  :ref "VT320 Programming Summary Appendix E and VT300 Text Programming p. 228 assign 0 to success. DEC STD 070 p. 5-197 assigns 1 to success. A VT420 observation cannot decide the VT320 case."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset
  :basis :documented
  :evidence ((:doc :dec-vt320-doc :where "Appendix E §11, Mode Settings and table 2" :states "For a query naming an ANSI mode, DECRPM repeats the mode number and reports 1 for set or 2 for reset."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset
  :basis :documented
  :evidence ((:doc :dec-vt330-vt340-doc :where "Chapter 12, DECRQM and DECRPM, pp. 218–221" :states "For a DEC private mode query the reply retains the private marker and mode number and reports 1 or 2 for set or reset."))
  :notes "The VT320 Programming Summary Appendix E identifies the query and private modes; the sibling VT300 Text Programming manual gives the private reply format."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt320/reports/decrqm-hem-answers-permanently-reset
  :basis :documented
  :evidence ((:doc :dec-vt320-doc :where "Appendix E §11 Mode Settings and table 2, HEM footnote" :states "ANSI mode 10 is permanently reset; its status is 4, not a switchable state."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt320/reports/decrqm-unknown-mode-answers-zero
  :basis :documented
  :evidence ((:doc :dec-vt320-doc :where "Appendix E §11 Mode Settings, DECRPM" :states "An unknown mode is answered with state 0, not a set or reset indication or an absent reply."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt320/reports/decrqss-reports-character-protection
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Chapter 5 DECSCA and DECRPSS, returned parameters" :states "The setting reply for DECSCA gives the argument that recreates the active write-protection setting: 1 protected, 0 or 2 erasable."))
  :notes "The later DEC STD 070 gives the setting-report rule; VT320 Appendix E table 4 lists DECSCA."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt320/reports/decrqss-reports-conformance-level
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Chapter 4 DECSCL; chapter 5 DECRPSS, returned parameters" :states "The selection report supplies the complete command for the current level and control transmission mode; Level 3 with seven-bit transmission is 63;1 followed by the DECSCL intermediate and final."))
  :notes "The later DEC STD 070 describes explicit returned parameters; VT320 Appendix E table 4 lists DECSCL."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt320/reports/decrqss-reports-graphic-rendition
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Chapter 5, DECRPSS description and SGR example, p. 5-197" :states "The returned SGR parameters can replace the previous rendition. The example starts from normal and adds each active attribute before m."))
  :notes "The later DEC STD 070 explains the replacement semantics; VT320 Appendix E table 4 lists SGR as queryable. This does not settle the reply's validity flag."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt320/reports/decrqss-reports-top-and-bottom-margins
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Chapter 5, DECRPSS description, p. 5-197; VT320 Appendix E table 4 (DECSTBM)" :states "A setting reply contains the command without CSI, with no omitted parameters. For the margin query that means both current margins followed by r."))
  :notes "The later DEC STD 070 specifies how default parameters are written; the VT300 Text Programming manual p. 228 illustrates a full-screen report."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt320/reports/decrqss-unknown-request-has-no-data
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Chapter 5 DECRPSS, unknown request, p. 5-197" :states "The response to a selection the terminal does not recognize has no setting data after the final r."))
  :notes "The later DEC STD 070 and the VT300 Text Programming manual pp. 228–229 agree on the empty payload, not the validity digit."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt320/reports/decrqupss-reports-supplemental-set
  :basis :documented
  :evidence ((:doc :dec-vt320-doc :where "Chapter 4 General Set-Up (UPSS); Appendix E §11 User-Preferred Supplemental Set" :states "DECRQUPSS returns a designation identifying DEC Supplemental Graphic by default or ISO Latin-1 if selected, using respectively size indicator 0 with %5 or 1 with A."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt320/reports/decrsps-restores-tab-stops
  :finding :disputed
  :owner "M5b hardware reference"
  :ref "VT300 Text Programming pp. 217–218 says to restore the identical tab-stop data, but its example changes both the separator and the final byte. DEC STD 070 p. 5-205 supports the identical-data interpretation; the published example does not."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt320/reports/dectabsr-lists-tab-stops
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Chapter 5 §5.13.2 Tabulation Stop Report, p. 5-204" :states "The data lists currently set tab columns separated by slashes. With no columns there are no numbers or separators to return; the example in the manual uses nonempty stops."))
  :notes "The later DEC STD 070 defines the list format; the empty example is a consequence of the format, not a quoted hardware observation."
  :audit (:date "2026-11-27" :by "V5 Astra review"))
