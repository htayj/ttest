(basis :of dec-vt100/charset/scs-uk-set-shows-pound
  :basis :documented
  :evidence ((:doc :vt100-ug :where "Chapter 3, character-code table (# or £) and §3.3.3 SCS" :states "The UK designation selects the ASCII repertoire with the pound sign in the number-sign position. Returning to the US designation restores the number sign."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/charset/special-graphics-draws-lines
  :basis :documented
  :evidence ((:doc :vt100-ug :where "§3.1 table 3-9 and §3.3.3 SCS" :states "Selecting DEC special graphics replaces the tested lowercase ASCII positions with the listed corners, junctions and horizontal and vertical strokes. It does not change the ASCII designation."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/cursor/bs-stops-at-left-margin
  :basis :documented
  :evidence ((:doc :vt100-ug :where "§3.3.1 table 3-10, BS" :states "Backspace moves one column left except at the left margin, where it has no effect rather than visiting the previous line."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/cursor/cub-stops-at-left-margin
  :basis :documented
  :evidence ((:doc :vt100-ug :where "§3.3.3 CUB" :states "Backward motion preserves the line and stops at the leftmost column when the requested distance is too great."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/cursor/cud-stops-at-bottom-margin
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Chapter 5 CUD notes 1–3" :states "Downward cursor motion stops at the bottom margin when starting inside, but at the page edge when already below the region. Neither case scrolls."))
  :notes "The later DEC STD 070 states the outside-region rule explicitly."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/cursor/cuf-stops-at-right-margin
  :basis :documented
  :evidence ((:doc :vt100-ug :where "§3.3.3 CUF" :states "Forward motion preserves the line and stops at the rightmost column even if the requested distance is greater."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/cursor/cup-clamps-to-screen
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Chapter 5 CUP note 2" :states "With absolute origin, a request beyond the addressable page stops at its boundary on each axis instead of being ignored."))
  :notes "The VT100 Technical Manual Appendix D illustrates the right edge; the later DEC STD 070 states the rule for the whole area."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/cursor/cup-honours-origin-mode
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Chapter 5 CUP notes 1–2" :states "With origin mode set, the cursor address is relative to the scrolling region and the region's boundary limits an excessive address."))
  :notes "The later DEC STD 070 makes the VT100 User Guide's origin and boundary rules explicit together."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/cursor/cup-zero-parameter-means-one
  :basis :documented
  :evidence ((:doc :vt100-ug :where "§3.3.3 CUP" :states "Each zero coordinate is interpreted as one independently, including when only one coordinate is zero."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/cursor/cursor-moves-treat-zero-as-one
  :basis :documented
  :evidence ((:doc :vt100-ug :where "§3.3.3 CUU, CUD, CUF and CUB" :states "Each of the four relative cursor controls interprets an explicit zero as a single step, as for its default parameter."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/cursor/cuu-stops-at-top-margin
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Chapter 5 CUU notes 1–3" :states "Upward cursor motion stops at the top margin when starting inside, but at the page edge when already above the region. It does not scroll."))
  :notes "The later DEC STD 070 distinguishes the outside-region case from the VT100 User Guide's ordinary top-margin case."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/cursor/decsc-saves-character-set
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Chapter 5 DECSC/DECRC, saved G-set designations" :states "Cursor save and restore preserve the G0 designation, not just the cursor coordinates; the restored G0 supplies the subsequent glyphs."))
  :notes "The VT100 User Guide describes saving the character set; the later DEC STD 070 names the individual saved designations."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/cursor/decsc-saves-cursor-position
  :basis :documented
  :evidence ((:doc :vt100-ug :where "§3.3.3 DECSC and DECRC" :states "Saving the cursor records its position; restoring it returns to the saved row and column."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/cursor/decsc-saves-origin-mode
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Chapter 5, Save Cursor (DECSC) and Restore Cursor (DECRC), descriptions" :states "At Level 1, saving the cursor saves origin mode too, and restoring the cursor reinstates that saved mode."))
  :notes "This citation is to the later DEC STD 070 Video Systems Reference Manual."
  :audit (:date "2026-11-27" :by "V5 Sol draft; Astra review"))

(basis :of dec-vt100/cursor/vt-and-ff-act-as-line-feed
  :basis :documented
  :evidence ((:doc :vt100-ug :where "§3.3.1 table 3-10, VT and FF; §3.3.3 LNM" :states "VT and FF both perform the LF operation. With newline mode reset that is a vertical step without a carriage return."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/erase/ed-leaves-cursor-in-place
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Chapter 5 ED, description and State Affected" :states "Erasing from the cursor forward or from the start through the cursor changes display data, not the active row or column."))
  :notes "The later DEC STD 070 supplies the affected state for both partial erase ranges."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/erase/ed-two-leaves-cursor-in-place
  :basis :documented
  :evidence ((:doc :vt100-ug :where "§3.3.3 ED, parameter 2" :states "A whole-display erase leaves the cursor in place instead of moving it home."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/erase/el-leaves-cursor-in-place
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Chapter 5 EL, description and State Affected" :states "Erasing either part of the active line or the whole line does not change the active position."))
  :notes "The later DEC STD 070 lists the affected state for all three ranges."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/lines/decdhl-halves-line-width
  :basis :documented
  :evidence ((:doc :vt100-ug :where "§3.3.3 DECDHL, top and bottom halves" :states "Both halves of a double-height pair use double-width characters, so each addresses only forty character positions on an eighty-column page."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/lines/decdwl-halves-line-width
  :basis :documented
  :evidence ((:doc :vt100-ug :where "§3.3.3 DECDWL and DECSWL" :states "A double-width line has half as many positions and a cursor beyond the new edge moves to it. Returning the line to single width restores its full number of positions."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/lines/erase-restores-single-width
  :basis :documented
  :evidence ((:doc :vt100-ug :where "§3.3.3 ED" :states "Erasing a complete line with ED returns it to single width, including complete lines reached by a partial-page erase."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/modes/decanm-reset-enters-vt52-mode
  :basis :documented
  :evidence ((:doc :vt100-ug :where "§3.3.3 DECANM and §3.3.5 Cursor Up, Enter ANSI Mode" :states "Resetting private mode 2 selects the VT52 interpretation, in which ESC A moves up and ESC < returns to ANSI interpretation."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/modes/deccolm-clears-screen-and-homes
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Chapter 5, Set/Reset Column Mode (DECCOLM), description" :states "Selecting either column count clears the display, removes the scrolling region and homes the cursor, even when that count is already selected."))
  :notes "This citation is to the later DEC STD 070 Video Systems Reference Manual."
  :audit (:date "2026-11-27" :by "V5 Sol draft; Astra review"))

(basis :of dec-vt100/modes/deccolm-selects-column-count
  :basis :documented
  :evidence ((:doc :vt100-ug :where "§3.3.3 DECCOLM" :states "Setting column mode selects a maximum width of 132, and resetting it selects 80. This concerns terminals equipped for the wider mode."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/modes/lnm-applies-to-vt-and-ff
  :basis :documented
  :evidence ((:doc :vt100-ug :where "§3.3.1 table 3-10, VT/FF; §3.3.3 LNM" :states "Since VT and FF are interpreted as LF, both perform the newline action when LNM is set, arriving at the first position on the next line."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/reports/cpr-honours-origin-mode
  :basis :documented
  :evidence ((:doc :vt100-ug :where "§3.3.3 CPR and DECOM" :states "Origin mode makes CPR count rows relative to the scrolling region, with the region's first row numbered one."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/reports/da1-vt100-parameters
  :basis :documented
  :evidence ((:doc :vt100-ug :where "§3.3.3 DA, option table" :states "A base VT100 reports class 1 and option mask 0. With only AVO installed the mask is 2."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/reports/decreqtparm-reply-shape
  :basis :documented
  :evidence ((:doc :vt100-ug :where "§3.3.3 DECREQTPARM and DECREPTPARM, parameter table" :states "No parameter or 0 requests report type 2; 1 requests type 3. Both carry parity, character length, transmit and receive speeds, multiplier 1 and the switch flags in that order."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/reset/decaln-resets-margins-and-origin-mode
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Appendix D §8 DECALN, state and algorithm" :states "Alignment cancels origin-relative addressing and resets the top and bottom margins to the page limits."))
  :notes "The later DEC STD 070 supplies the mode and margin effects; the VT100 User Guide §3.3.3 DECALN identifies the VT100 pattern as uppercase E."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/reset/ris-reply-timing
  :basis :documented
  :evidence ((:doc :vt100-ug :where "Chapter 3, 3.2 Communications Protocols" :states "Reset and Self-Test reinitialize the terminal and clear its input buffer, so characters that arrive meanwhile are lost unprocessed. The host either treats the reset as an XOFF and waits for XON, or waits at least 10 seconds.")
             (:doc :vt100-ug :where "§3.3.3 RIS" :states "RIS returns the terminal to its power-on state and runs the power-up self-test."))
  :notes "The guide gives the host's wait but not how long a particular terminal stays unresponsive; this draft diagnostic measures that and is not coverage of dec-vt100/reset/ris-resets-margins-and-origin-mode."
  :audit (:date "2026-11-30" :by "W13 f3-code (Opus)"))

(basis :of dec-vt100/scroll/decstbm-defaults-to-full-screen
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Chapter 5 DECSTBM, format and default parameters" :states "An omitted top coordinate selects the first line and an omitted bottom coordinate selects the last; omitting both therefore restores full-page margins."))
  :notes "The later DEC STD 070 gives the defaults separately."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/scroll/decstbm-homes-cursor
  :basis :documented
  :evidence ((:doc :vt100-ug :where "§3.3.3 DECSTBM and DECOM" :states "Changing the scrolling margins homes the cursor. Home is the page origin in absolute mode and the region origin in displaced mode."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/scroll/decstbm-rejects-single-line-region
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Chapter 5 DECSTBM, note 2" :states "An equal or inverted pair of margins is ignored altogether, so it neither installs a region nor performs the homing action of an accepted request."))
  :notes "The later DEC STD 070 states the rejection, not just the minimum region size given in the VT100 User Guide."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/scroll/ind-moves-down-one-line
  :basis :documented
  :evidence ((:doc :vt100-ug :where "§3.3.3 IND" :states "Away from the lower margin index advances by one line without changing column or scrolling the page."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/scroll/ind-stays-on-bottom-margin
  :basis :documented
  :evidence ((:doc :vt100-ug :where "§3.3.3 IND, NEL and LNM; table 3-10 LF" :states "At the bottom margin a line advance scrolls upward rather than moving the cursor below it. IND and ordinary LF keep the column, whereas NEL selects the first column."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/scroll/index-outside-region-never-scrolls
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Chapter 5, LF note 2, IND note 1 and RI note 1" :states "Below the bottom margin LF and IND advance no farther than the last display line without scrolling. Above the top margin RI advances no farther than the first display line without scrolling."))
  :notes "This citation is to the later DEC STD 070 Video Systems Reference Manual."
  :audit (:date "2026-11-27" :by "V5 Sol draft; Astra review"))

(basis :of dec-vt100/scroll/ri-stays-on-top-margin
  :basis :documented
  :evidence ((:doc :vt100-ug :where "§3.3.3 RI" :states "Reverse index normally moves upward in the same column; at the top margin it scrolls the region down instead."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/sgr/erase-leaves-cells-unattributed
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Chapter 5, Erase in Line (EL) and Erase in Display (ED), descriptions" :states "Both controls assign a space and the empty rendition and character attribute to every erased position, not the current rendition."))
  :notes "The VT100 User Guide does not specify this rendition rule; the later DEC STD 070 Video Systems Reference Manual states it for Level 1."
  :audit (:date "2026-11-27" :by "V5 Sol draft; Astra review"))

(basis :of dec-vt100/tabs/ht-stops-at-last-column
  :basis :documented
  :evidence ((:doc :vt100-ug :where "§3.3.1 table 3-10, HT" :states "A horizontal tab with no remaining stop goes to the right margin. Repeating it there does not start another line."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/wrap/decawm-pending-wrap
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Appendix D §6.1 Auto Wrap Mode, Last Column Flag" :states "With wrapping enabled, writing at the right edge leaves the cursor there and sets a flag; the next graphic advances to the following line before it is written."))
  :notes "The later DEC STD 070 specifies the deferred timing."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/wrap/decawm-reset-overwrites-last-column
  :basis :documented
  :evidence ((:doc :vt100-ug :where "§3.3.3 DECAWM, reset state" :states "With autowrap disabled, successive displayable characters at the right margin overwrite the character there instead of advancing to the next line."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Appendix D §6.1 Auto Wrap Mode, list of flag-resetting controls" :states "CR, cursor back and cursor positioning cancel the delayed wrap when moving away from the end of line."))
  :notes "The later DEC STD 070 names these cursor operations explicitly."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of dec-vt100/wrap/pending-wrap-survives-sgr
  :basis :documented
  :evidence ((:doc :dec-std-070 :where "Appendix D §6.1 Last Column Flag; chapter 5 SGR, affected state" :states "Selecting a rendition changes the write attributes without moving the cursor or clearing the pending-wrap flag. A following graphic still triggers the wrap."))
  :notes "The later DEC STD 070 specifies the flag operations and the state changed by SGR."
  :audit (:date "2026-11-27" :by "V5 Astra review"))
