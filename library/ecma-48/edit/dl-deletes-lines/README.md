# Deleting rows

A program can delete a given number of rows starting at the cursor's row, pulling the rows below it up and leaving empty rows at the bottom. Editors and mail readers use it to remove lines from the middle of the screen without redrawing everything below.

## What you should see

Seven numbered lines were written on rows 8 to 14 and two rows were deleted at row 10. Lines 1 and 2 stay on rows 8 and 9, lines 3 and 4 are gone, and lines 5, 6 and 7 now sit on rows 10, 11 and 12, each still saying the row it was written on; rows 13 and 14 are empty. When deletion fails, lines 3 and 4 are still there; when the wrong number of rows goes, a different line follows line 2.

## The original

![Deleting rows as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420 (stand-in)** <sub>`xterm-420 412` · run `2026-11-15T221141Z-5742`, 2026-11-15T22:11:41Z, test `ecma-48/edit/dl-deletes-lines#demo`</sub>

*Caveat:* No emulator of the DEC VT102, the first DEC terminal to offer this ECMA-48 function, is available, so xterm set up to identify as a VT420 stands in for it: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221439Z.lisp.card.md#ecma-48-edit-dl-deletes-lines) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221439Z.lisp.evidence/ecma-48/edit/dl-deletes-lines--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221439Z.lisp.evidence/ecma-48/edit/dl-deletes-lines--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-m2c-integration-vt102.lisp.card.md#ecma-48-edit-dl-deletes-lines) | DEC VT102 (DEC Level 1) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-m2c-integration-vt102.lisp.evidence/ecma-48/edit/dl-deletes-lines--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-m2c-integration-vt102.lisp.evidence/ecma-48/edit/dl-deletes-lines--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.card.md#ecma-48-edit-dl-deletes-lines) | DEC VT220 (DEC Level 2) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.evidence/ecma-48/edit/dl-deletes-lines--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.evidence/ecma-48/edit/dl-deletes-lines--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#ecma-48-edit-dl-deletes-lines) | DEC VT320 (DEC Level 3) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/ecma-48/edit/dl-deletes-lines--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/ecma-48/edit/dl-deletes-lines--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.card.md#ecma-48-edit-dl-deletes-lines) | DEC VT420 (DEC Level 4) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.evidence/ecma-48/edit/dl-deletes-lines--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.evidence/ecma-48/edit/dl-deletes-lines--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#ecma-48-edit-dl-deletes-lines) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.evidence/ecma-48/edit/dl-deletes-lines--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.evidence/ecma-48/edit/dl-deletes-lines--demo.txt) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-2026-11-15T221315Z.lisp.card.md#ecma-48-edit-dl-deletes-lines) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ❔ unobservable | [screenshot demo](../../../../results/terminal-simulator-vt100/run-2026-11-15T221315Z.lisp.evidence/ecma-48/edit/dl-deletes-lines--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T221101Z.lisp.card.md#ecma-48-edit-dl-deletes-lines) | DEC VT102 (DEC Level 1) | ❔ unobservable | [screenshot demo](../../../../results/xterm-102/run-2026-11-15T221101Z.lisp.evidence/ecma-48/edit/dl-deletes-lines--demo.png) |
| [xterm acting as a VT220](../../../../results/xterm-220/run-2026-11-15T221135Z.lisp.card.md#ecma-48-edit-dl-deletes-lines) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screenshot demo](../../../../results/xterm-220/run-2026-11-15T221135Z.lisp.evidence/ecma-48/edit/dl-deletes-lines--demo.png) |
| [xterm acting as an eight-bit VT220](../../../../results/xterm-220-8bit/run-2026-11-15T221217Z.lisp.card.md#ecma-48-edit-dl-deletes-lines) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screenshot demo](../../../../results/xterm-220-8bit/run-2026-11-15T221217Z.lisp.evidence/ecma-48/edit/dl-deletes-lines--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.card.md#ecma-48-edit-dl-deletes-lines) | DEC VT320 (DEC Level 3) | ❔ unobservable | [screenshot demo](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.evidence/ecma-48/edit/dl-deletes-lines--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T221443Z.lisp.card.md#ecma-48-edit-dl-deletes-lines) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T221443Z.lisp.evidence/ecma-48/edit/dl-deletes-lines--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T221107Z.lisp.card.md#ecma-48-edit-dl-deletes-lines) | DEC VT102 (DEC Level 1) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T221107Z.lisp.evidence/ecma-48/edit/dl-deletes-lines--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T221141Z.lisp.card.md#ecma-48-edit-dl-deletes-lines) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T221141Z.lisp.evidence/ecma-48/edit/dl-deletes-lines--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.card.md#ecma-48-edit-dl-deletes-lines) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.evidence/ecma-48/edit/dl-deletes-lines--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#ecma-48-edit-dl-deletes-lines) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.evidence/ecma-48/edit/dl-deletes-lines--demo.png) |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#ecma-48-edit-dl-deletes-lines) | DEC VT520 / VT525 (DEC Level 5) | 🔒 refused-by-policy | [screenshot demo](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.evidence/ecma-48/edit/dl-deletes-lines--demo.png) |

## Sources

- [ECMA-48 Control Functions for Coded Character Sets](https://ecma-international.org/wp-content/uploads/ECMA-48_5th_edition_june_1991.pdf), 5th edition, June 1991 — 8.3.32 DL, p. 39
- [ECMA-48 Control Functions for Coded Character Sets](https://ecma-international.org/wp-content/uploads/ECMA-48_5th_edition_june_1991.pdf), 5th edition, June 1991 — 7.2.19 VEM, p. 25
- [ECMA-48 Control Functions for Coded Character Sets](https://ecma-international.org/wp-content/uploads/ECMA-48_5th_edition_june_1991.pdf), 5th edition, June 1991 — 8.3.115 SEE, p. 60
- [VT102 Video Terminal User Guide](https://vt100.net/docs/vt102-ug/), EK-VT102-UG-003 — Chapter 5, 5.5.2.21 Computer Editing, Delete Line (DL)
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DL—Delete Line

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`ecma-48/edit/dl-deletes-lines` · status verified-provisional · origin ecma-48 · home `ecma-48` · sequences `DL: CSI Pn M`</sub>
