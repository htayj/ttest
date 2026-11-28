(basis :of dec-vt100/reports/da1-vt100-parameters :in dec-vt220
  :basis :documented
  :evidence ((:doc :dec-vt220-doc :where "§4.17.1.1 Primary DA, VT220 response" :states "In its own identity the VT220 reports service class 62 followed by its extensions."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt220/erase/decsed-skips-protected-cells
  :basis :documented
  :evidence ((:doc :dec-vt220-doc :where "§§4.9.2 and 4.12, DECSCA and DECSED" :states "Selective display erase uses the requested range (through end, through cursor, or whole display), leaving characters marked nonerasable in place."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt220/erase/decsel-skips-protected-cells
  :basis :documented
  :evidence ((:doc :dec-vt220-doc :where "§§4.9.2 and 4.12, DECSCA and DECSEL" :states "Selective line erase uses only the requested part of the active line and skips characters marked nonerasable there."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt220/erase/ed-and-el-ignore-protection
  :basis :documented
  :evidence ((:doc :dec-vt220-doc :where "§§4.9.2 and 4.12, DECSCA and Erasing" :states "The protected attribute distinguishes what selective erase can remove; ordinary ED and EL erase all characters in their range."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt220/level/decscl-ignores-unsupported-level
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Chapter 4, DECSCL notes 3–4" :states "Choosing a supported level resets terminal state. An attempt to select an unsupported level is ignored rather than applying that reset."))
  :notes "The later DEC STD 070 explicitly distinguishes the unsupported request."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt220/level/decscl-performs-soft-reset
  :basis :documented
  :evidence ((:doc :dec-vt220-doc :where "§4.5 Select C1 Controls; §4.18.1 table 4-10" :states "On a VT220, choosing a supported compatibility level performs a soft reset, returning origin to absolute and the margins to the screen limits."))
  :notes "This is the VT220 effect; later models need not use the same kind of reset."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt220/modes/decnrcm-is-a-mode
  :basis :documented
  :evidence ((:doc :dec-vt220-doc :where "§4.6.19 Character Set Mode" :states "Private mode 42 selects national replacement sets when set and the multinational set when reset."))
  :notes "The VT320 Programming Summary, Appendix E §11 table 3, supplies the later query, not a VT220 reply. DEC STD 070 DECNRCM note 3 allows keyboard-dependent exceptions."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt220/modes/dectcem-is-a-mode
  :basis :documented
  :evidence ((:doc :dec-vt220-doc :where "§4.6.7 Text Cursor Enable Mode" :states "Private mode 25 switches the text cursor between visible and hidden."))
  :notes "DECRQM is a later witness, not a VT220 command: the VT320 Programming Summary, Appendix E §11 table 3, lists mode 25 for that query."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt220/rendering/decdld-loads-custom-glyph
  :basis :documented
  :evidence ((:doc :dec-vt220-doc :where "§4.16.2 Down-Line Loading, table 4-9; §4.4.2 designating a soft set" :states "The host can define a seven-by-ten character in a selected soft-set slot, then designate that set and display the new shape by writing that slot. ASCII remains a separate set."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt220/reports/da2-reply-shape
  :basis :documented
  :evidence ((:doc :dec-vt220-doc :where "§4.17.1.2 Secondary DA" :states "Both secondary requests elicit the VT220 identifier 1 followed by the firmware and option fields. This documents the VT220 response, not a fixed option count for every later model."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt220/reports/dsr-keyboard-language-answered
  :basis :documented
  :evidence ((:doc :dec-vt220-doc :where "§4.17.2 DSR – Keyboard Language" :states "Private request 26 returns report 27 followed by the keyboard language parameter. The VT220 lists languages 1–15 and does not send the unknown code."))
  :notes "The check concerns structure, not validation of every language on later keyboards."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt220/reports/dsr-printer-status-answered
  :basis :documented
  :evidence ((:doc :dec-vt220-doc :where "§4.17.2 DSR – Printer Port" :states "The printer query 15 distinguishes ready (10), not ready (11) and no printer (13)."))
  :notes "The later VT420 Reference Manual, chapter 12 DSR—Printer Port, additionally documents 18 and 19 for a busy or other-session printer."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt220/reports/dsr-udk-status-answered
  :basis :documented
  :evidence ((:doc :dec-vt220-doc :where "§4.17.2 DSR – User Defined Keys" :states "Private DSR 25 reports 20 for unlocked keys and 21 for locked keys in VT220 mode."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt220/reset/decstr-keeps-cursor-position
  :basis :documented
  :evidence ((:doc :dec-vt220-doc :where "§4.18.1 DECSTR, table 4-10 and Save Cursor State footnote" :states "Soft reset resets the saved position for a future restore. Home is not an instruction to move the active cursor during reset."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))
