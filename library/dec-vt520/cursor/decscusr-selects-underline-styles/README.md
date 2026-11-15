# Choosing an underline cursor, blinking or steady

Instead of a solid block, a program can ask for the cursor to be a thin line under the character position, blinking or steady. Editors commonly switch to it while text is being typed, so a terminal that ignores the request leaves the user unsure which mode they are in.

## What you should see

The cursor style was set to a steady underline (style 4) after being a block. The line "Terminal answered:" must end like the "Correct answer:" line above it, with answered "4 q" (a "flag" number after it does not matter), and the cursor is a thin steady line under the gap between the brackets at the end of the last text line. A terminal that ignores the change still shows a block cursor and answers "1 q"; one that cannot tell blinking from steady answers "3 q".

## The original

![Choosing an underline cursor, blinking or steady as the original showed it](exemplar.png)

Captured on **xterm acting as a VT520 (stand-in)** <sub>`xterm-520 412` · run `2026-11-15T221843Z-5be0`, 2026-11-15T22:18:43Z, test `dec-vt520/cursor/decscusr-selects-underline-styles#demo`</sub>

*Caveat:* Stand-in: no VT520 emulator is available, so this is xterm 412 configured to identify as a VT520 (decTerminalID 520), not DEC VT520 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt520-cursor-decscusr-selects-underline-styles) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.evidence/dec-vt520/cursor/decscusr-selects-underline-styles--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.evidence/dec-vt520/cursor/decscusr-selects-underline-styles--demo.txt) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt520-cursor-decscusr-selects-underline-styles) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.evidence/dec-vt520/cursor/decscusr-selects-underline-styles--demo.png) |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt520-cursor-decscusr-selects-underline-styles) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.evidence/dec-vt520/cursor/decscusr-selects-underline-styles--demo.png) |

## Sources

- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECSCUSR—Set Cursor Style
- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 5, DECSCUSR—Set Cursor Style, p. 5-127
- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 5, DECRQSS—Request Selection or Setting, p. 5-113 (Set Cursor Style, SP q)
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI Ps SP q, Set cursor style (DECSCUSR)

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt520/cursor/decscusr-selects-underline-styles` · status verified-provisional · origin dec-vt510 · home `dec-vt520` · sequences `DECSCUSR: CSI Ps  q`</sub>
