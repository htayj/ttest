(basis :of dec-vt100/reports/da1-vt100-parameters :in dec-vt520
  :basis :documented
  :evidence ((:doc :dec-vt520-doc :where "Chapter 5 DA1, p. 5-9" :states "The VT520's native architectural class is 65 and precedes the supported extensions in its primary reply."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt320/level/da1-keeps-level-three-after-decscl :in dec-vt520
  :basis :documented
  :evidence ((:doc :dec-vt520-doc :where "Chapter 2 Terminal Mode, discussion of DECSCL; chapter 5 DA1, p. 5-9" :states "Changing conformance level changes how extensions are reported, not the VT520 level identifier: the primary service class remains 65."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt520/colour/decac-assigns-normal-text-colours
  :basis :documented
  :evidence ((:doc :dec-vt520-doc :where "Chapter 5 DECAC, p. 5-16, and DECRQSS/DECRPSS" :states "On the color terminal, item 1 assigns the normal foreground and background palette entries in ANSI SGR color mode. Querying that item returns its number and both indices."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt520/colour/decatc-assigns-attribute-colours
  :basis :documented
  :evidence ((:doc :dec-vt520-doc :where "Chapter 2 Alternate Text Colors; chapter 5 DECATC, p. 5-22 and DECRQSS" :states "On the color terminal the attribute combination selects which foreground/background pair is assigned. That selector also identifies the pair to report."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt520/cursor/decscusr-selects-block-styles
  :basis :documented
  :evidence ((:doc :dec-vt520-doc :where "Chapter 5 DECSCUSR, p. 5-127, and DECRQSS/DECRPSS setting tables" :states "For explicit styles 1 and 2 the cursor is a blinking or steady block respectively. Cursor style is a reportable setting; the payload recreates the selected style."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt520/cursor/decscusr-selects-underline-styles
  :basis :documented
  :evidence ((:doc :dec-vt520-doc :where "Chapter 5 DECSCUSR, p. 5-127, and DECRQSS/DECRPSS setting tables" :states "Styles 3 and 4 select blinking and steady underline respectively. Reporting the setting returns the parameters that select it."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt520/cursor/decscusr-zero-selects-blinking-block
  :finding :unsupported
  :owner "M5b hardware reference"
  :ref "The VT520 manual p. 5-127 equates omitted, 0 and 1 visually, not their serialized reply. vttest 2.7 vt520.c rpt_DECSCUSR expects 1 after explicit 0 but does not send the omitted form. Neither proves the whole readback assertion."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt520/level/decscl-sixty-five-selects-level-five
  :basis :documented
  :evidence ((:doc :dec-vt520-doc :where "Chapter 5 DECSCL, p. 5-122, and DECRQSS/DECRPSS setting tables" :states "65 selects Level 5 and 1 selects seven-bit C1 transmission. The setting report gives the level and control encoding that would select the current state."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt520/modes/decncsm-keeps-screen-on-column-change
  :basis :documented
  :evidence ((:doc :dec-vt520-doc :where "Chapter 5 DECNCSM, p. 5-74; DECCOLM notes" :states "Setting private mode 95 suppresses the usual page-memory erase when column mode changes."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt520/rendering/decscusr-selects-visible-shape
  :basis :documented
  :evidence ((:doc :dec-vt520-doc :where "Chapter 5 DECSCUSR, p. 5-127" :states "When the cursor is enabled, explicit styles 2 and 4 display a steady block and a steady underline at the cursor position."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt520/reports/da2-identifies-vt520
  :basis :documented
  :evidence ((:doc :dec-vt520-doc :where "Chapter 5 DA2, p. 5-11" :states "Secondary identification distinguishes 64 (VT520) from 65 (color model), then reports firmware and keyboard type, 0 for VT and 1 for PC."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt520/tabs/decst8c-sets-stops-every-eight-columns
  :basis :documented
  :evidence ((:doc :dec-vt520-doc :where "Chapter 5 DECST8C, p. 5-149" :states "The command replaces earlier tab settings with a stop at column 9 and at every eighth column thereafter."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))
