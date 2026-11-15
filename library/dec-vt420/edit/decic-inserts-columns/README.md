# Inserting blank columns

A program can open a blank column, or several, down the whole height of the scrolling area in one request: everything to the right of the cursor column shifts right on every line at once. Spreadsheets and tables use it to add a column without redrawing every row.

## What you should see

Seven rows of the alphabet, one under another. On the five middle rows, which lie inside the top and bottom margins, a three-column gap has opened between J and K, so the letters from K onwards sit three columns further right. The top and bottom rows of the alphabet lie outside the margins and are unchanged, with no gap. If no gap appears, the request was ignored; if the gap shows on every row, the margins were ignored.

## The original

No exemplar has been captured yet; it will come from **xterm acting as a VT420**.

*Caveat:* Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.card.md#dec-vt420-edit-decic-inserts-columns) | DEC VT420 (DEC Level 4) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/dec-vt420/edit/decic-inserts-columns--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/dec-vt420/edit/decic-inserts-columns--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.card.md#dec-vt420-edit-decic-inserts-columns) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/dec-vt420/edit/decic-inserts-columns--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/dec-vt420/edit/decic-inserts-columns--demo.txt) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.card.md#dec-vt420-edit-decic-inserts-columns) | DEC VT420 (DEC Level 4) | ❌ fail | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.evidence/dec-vt420/edit/decic-inserts-columns--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.card.md#dec-vt420-edit-decic-inserts-columns) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | [screenshot demo](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.evidence/dec-vt420/edit/decic-inserts-columns--demo.png) |

## Sources

- [VT420 Programmer Reference Manual EK-VT420-RM.002](https://vt100.net/mirror/mds-199909/cd3/term/vt420rm2.pdf), EK-VT420-RM.002, second edition, February 1992 — Chapter 8, Insert Column (DECIC), p. 150
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, 5.11, INSERT COLUMN DECIC, p. 5-150
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, 5.4.3, Margins And Scrolling, table of controls affected by the margins, p. 5-24
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECIC—Insert Column

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt420/edit/decic-inserts-columns` · status draft · origin dec-vt420 · home `dec-vt420` · sequences `DECIC: CSI Pn' }`</sub>
