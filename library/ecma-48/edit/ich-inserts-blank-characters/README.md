# Opening a gap in a row

A program can open a gap of blank characters at the cursor, pushing the rest of the row to the right. Editors use it when you type in the middle of a line, so that only the shifted part of the line has to move instead of being redrawn.

## What you should see

The alphabet was written on the "Terminal's result" row and five blanks were inserted in front of the letter J. That row now reads ABCDEFGHI, a five-character gap, then JKLMNOPQRSTUVWXYZ, exactly like the "Correct result" row above it. When insertion fails the alphabet is unbroken; when the gap opens in the wrong place or has the wrong width, the two rows no longer line up.

## The original

![Opening a gap in a row as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420 (stand-in)** <sub>`xterm-420 412` · run `2026-11-15T221141Z-5742`, 2026-11-15T22:11:41Z, test `ecma-48/edit/ich-inserts-blank-characters#demo`</sub>

*Caveat:* No emulator of the DEC VT220, the first DEC terminal to offer this ECMA-48 function, is available, so xterm set up to identify as a VT420 stands in for it: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221439Z.lisp.card.md#ecma-48-edit-ich-inserts-blank-characters) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221439Z.lisp.evidence/ecma-48/edit/ich-inserts-blank-characters--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221439Z.lisp.evidence/ecma-48/edit/ich-inserts-blank-characters--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.card.md#ecma-48-edit-ich-inserts-blank-characters) | DEC VT220 (DEC Level 2) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.evidence/ecma-48/edit/ich-inserts-blank-characters--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.evidence/ecma-48/edit/ich-inserts-blank-characters--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#ecma-48-edit-ich-inserts-blank-characters) | DEC VT320 (DEC Level 3) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/ecma-48/edit/ich-inserts-blank-characters--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/ecma-48/edit/ich-inserts-blank-characters--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.card.md#ecma-48-edit-ich-inserts-blank-characters) | DEC VT420 (DEC Level 4) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.evidence/ecma-48/edit/ich-inserts-blank-characters--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.evidence/ecma-48/edit/ich-inserts-blank-characters--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#ecma-48-edit-ich-inserts-blank-characters) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.evidence/ecma-48/edit/ich-inserts-blank-characters--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.evidence/ecma-48/edit/ich-inserts-blank-characters--demo.txt) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-2026-11-15T221315Z.lisp.card.md#ecma-48-edit-ich-inserts-blank-characters) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ❔ unobservable | [screenshot demo](../../../../results/terminal-simulator-vt100/run-2026-11-15T221315Z.lisp.evidence/ecma-48/edit/ich-inserts-blank-characters--demo.png) |
| [xterm acting as a VT220](../../../../results/xterm-220/run-2026-11-15T221135Z.lisp.card.md#ecma-48-edit-ich-inserts-blank-characters) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screenshot demo](../../../../results/xterm-220/run-2026-11-15T221135Z.lisp.evidence/ecma-48/edit/ich-inserts-blank-characters--demo.png) |
| [xterm acting as an eight-bit VT220](../../../../results/xterm-220-8bit/run-2026-11-15T221217Z.lisp.card.md#ecma-48-edit-ich-inserts-blank-characters) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screenshot demo](../../../../results/xterm-220-8bit/run-2026-11-15T221217Z.lisp.evidence/ecma-48/edit/ich-inserts-blank-characters--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.card.md#ecma-48-edit-ich-inserts-blank-characters) | DEC VT320 (DEC Level 3) | ❔ unobservable | [screenshot demo](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.evidence/ecma-48/edit/ich-inserts-blank-characters--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T221443Z.lisp.card.md#ecma-48-edit-ich-inserts-blank-characters) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T221443Z.lisp.evidence/ecma-48/edit/ich-inserts-blank-characters--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T221141Z.lisp.card.md#ecma-48-edit-ich-inserts-blank-characters) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T221141Z.lisp.evidence/ecma-48/edit/ich-inserts-blank-characters--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.card.md#ecma-48-edit-ich-inserts-blank-characters) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.evidence/ecma-48/edit/ich-inserts-blank-characters--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#ecma-48-edit-ich-inserts-blank-characters) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.evidence/ecma-48/edit/ich-inserts-blank-characters--demo.png) |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#ecma-48-edit-ich-inserts-blank-characters) | DEC VT520 / VT525 (DEC Level 5) | 🔒 refused-by-policy | [screenshot demo](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.evidence/ecma-48/edit/ich-inserts-blank-characters--demo.png) |

## Sources

- [ECMA-48 Control Functions for Coded Character Sets](https://ecma-international.org/wp-content/uploads/ECMA-48_5th_edition_june_1991.pdf), 5th edition, June 1991 — 8.3.64 ICH, p. 46
- [ECMA-48 Control Functions for Coded Character Sets](https://ecma-international.org/wp-content/uploads/ECMA-48_5th_edition_june_1991.pdf), 5th edition, June 1991 — 7.2.9 HEM, p. 23
- [ECMA-48 Control Functions for Coded Character Sets](https://ecma-international.org/wp-content/uploads/ECMA-48_5th_edition_june_1991.pdf), 5th edition, June 1991 — 8.3.115 SEE, p. 60
- [VT220 Programmer Reference Manual EK-VT220-RM-002](https://vt100.net/docs/vt220-rm/contents.html), EK-VT220-RM-002 — Chapter 4, 4.11 Editing, Insert Characters (ICH)
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — ICH—Insert Character

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`ecma-48/edit/ich-inserts-blank-characters` · status verified-provisional · origin ecma-48 · home `ecma-48` · sequences `ICH: CSI Pn @`</sub>
