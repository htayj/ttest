# Deleting more characters than the line has left

A program can ask the terminal to delete characters at the cursor and pull the rest of the line left. When it asks for more characters than the line still holds, the terminal deletes only up to the end of the line, leaving the rest of that line blank. Editors rely on this to clear the tail of a line with one large delete without disturbing the line below.

## What you should see

Row 6 first held ABCD followed by a long run of x's reaching the right edge. The cursor went to the first x and the terminal was told to delete 99 characters, more than the row had left. Row 6 now reads only ABCD, every x is gone, and row 7 underneath is unchanged. A terminal that ignores an oversized count leaves the x's in place; one that carries the deletion onto the next row eats the start of row 7.

## The original

![Deleting more characters than the line has left as the original showed it](exemplar.png)

Captured on **xterm acting as a VT102 (stand-in)** <sub>`xterm-102 412` · run `2026-11-15T221101Z-aaa6`, 2026-11-15T22:11:01Z, test `dec-vt102/edit/dch-clamps-at-line-end#demo`</sub>

*Caveat:* Stand-in: no VT102 emulator is available, so this is xterm configured to identify as a VT102 (decTerminalID 102), not DEC VT102 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-m2c5-dec-vt102.lisp.card.md#dec-vt102-edit-dch-clamps-at-line-end) | DEC VT102 (DEC Level 1) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-m2c5-dec-vt102.lisp.evidence/dec-vt102/edit/dch-clamps-at-line-end--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-m2c5-dec-vt102.lisp.evidence/dec-vt102/edit/dch-clamps-at-line-end--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.card.md#dec-vt102-edit-dch-clamps-at-line-end) | DEC VT220 (DEC Level 2) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt102/edit/dch-clamps-at-line-end--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt102/edit/dch-clamps-at-line-end--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt102-edit-dch-clamps-at-line-end) | DEC VT320 (DEC Level 3) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt102/edit/dch-clamps-at-line-end--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt102/edit/dch-clamps-at-line-end--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt102-edit-dch-clamps-at-line-end) | DEC VT420 (DEC Level 4) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt102/edit/dch-clamps-at-line-end--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt102/edit/dch-clamps-at-line-end--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt102-edit-dch-clamps-at-line-end) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt102/edit/dch-clamps-at-line-end--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt102/edit/dch-clamps-at-line-end--demo.txt) |
| [tmux inside xterm](../../../../results/tmux-in-xterm/run-2026-11-16T010844Z.lisp.card.md#dec-vt102-edit-dch-clamps-at-line-end) | DEC VT102 (DEC Level 1) | ❔ unobservable | [screenshot demo](../../../../results/tmux-in-xterm/run-2026-11-16T010844Z.lisp.evidence/dec-vt102/edit/dch-clamps-at-line-end--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-16T010513Z.lisp.card.md#dec-vt102-edit-dch-clamps-at-line-end) | DEC VT102 (DEC Level 1) | ❔ unobservable | [screenshot demo](../../../../results/xterm-102/run-2026-11-16T010513Z.lisp.evidence/dec-vt102/edit/dch-clamps-at-line-end--demo.png) |
| [xterm acting as a VT220](../../../../results/xterm-220/run-2026-11-16T010951Z.lisp.card.md#dec-vt102-edit-dch-clamps-at-line-end) | DEC VT102 (DEC Level 1) | ❔ unobservable | [screenshot demo](../../../../results/xterm-220/run-2026-11-16T010951Z.lisp.evidence/dec-vt102/edit/dch-clamps-at-line-end--demo.png) |
| [xterm acting as a VT220](../../../../results/xterm-220/run-2026-11-16T010752Z.lisp.card.md#dec-vt102-edit-dch-clamps-at-line-end) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screenshot demo](../../../../results/xterm-220/run-2026-11-16T010752Z.lisp.evidence/dec-vt102/edit/dch-clamps-at-line-end--demo.png) |
| [xterm acting as an eight-bit VT220](../../../../results/xterm-220-8bit/run-2026-11-16T011852Z.lisp.card.md#dec-vt102-edit-dch-clamps-at-line-end) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screenshot demo](../../../../results/xterm-220-8bit/run-2026-11-16T011852Z.lisp.evidence/dec-vt102/edit/dch-clamps-at-line-end--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-16T013236Z.lisp.card.md#dec-vt102-edit-dch-clamps-at-line-end) | DEC VT102 (DEC Level 1) | ❔ unobservable | [screenshot demo](../../../../results/xterm-320/run-2026-11-16T013236Z.lisp.evidence/dec-vt102/edit/dch-clamps-at-line-end--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-16T013044Z.lisp.card.md#dec-vt102-edit-dch-clamps-at-line-end) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screenshot demo](../../../../results/xterm-320/run-2026-11-16T013044Z.lisp.evidence/dec-vt102/edit/dch-clamps-at-line-end--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-16T012843Z.lisp.card.md#dec-vt102-edit-dch-clamps-at-line-end) | DEC VT320 (DEC Level 3) | ❔ unobservable | [screenshot demo](../../../../results/xterm-320/run-2026-11-16T012843Z.lisp.evidence/dec-vt102/edit/dch-clamps-at-line-end--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T011154Z.lisp.card.md#dec-vt102-edit-dch-clamps-at-line-end) | DEC VT102 (DEC Level 1) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T011154Z.lisp.evidence/dec-vt102/edit/dch-clamps-at-line-end--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010955Z.lisp.card.md#dec-vt102-edit-dch-clamps-at-line-end) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T010955Z.lisp.evidence/dec-vt102/edit/dch-clamps-at-line-end--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010753Z.lisp.card.md#dec-vt102-edit-dch-clamps-at-line-end) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T010753Z.lisp.evidence/dec-vt102/edit/dch-clamps-at-line-end--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#dec-vt102-edit-dch-clamps-at-line-end) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.evidence/dec-vt102/edit/dch-clamps-at-line-end--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011525Z.lisp.card.md#dec-vt102-edit-dch-clamps-at-line-end) | DEC VT102 (DEC Level 1) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T011525Z.lisp.evidence/dec-vt102/edit/dch-clamps-at-line-end--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011330Z.lisp.card.md#dec-vt102-edit-dch-clamps-at-line-end) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T011330Z.lisp.evidence/dec-vt102/edit/dch-clamps-at-line-end--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011131Z.lisp.card.md#dec-vt102-edit-dch-clamps-at-line-end) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T011131Z.lisp.evidence/dec-vt102/edit/dch-clamps-at-line-end--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.card.md#dec-vt102-edit-dch-clamps-at-line-end) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.evidence/dec-vt102/edit/dch-clamps-at-line-end--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt102-edit-dch-clamps-at-line-end) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.evidence/dec-vt102/edit/dch-clamps-at-line-end--demo.png) |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt102-edit-dch-clamps-at-line-end) | DEC VT520 / VT525 (DEC Level 5) | 🔒 refused-by-policy | [screenshot demo](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt102/edit/dch-clamps-at-line-end--demo.png) |

## Sources

- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, 5.11 Editing Functions, DELETE CHARACTER (DCH), Levels 1X, 2-4, p. 5-144 and algorithm p. 5-145
- [VT102 Video Terminal User Guide](https://vt100.net/docs/vt102-ug/), EK-VT102-UG-003 — Chapter 5, 5.5.2.21 Computer Editing, Delete Character (DCH)
- [VT220 Programmer Reference Manual EK-VT220-RM-002](https://vt100.net/docs/vt220-rm/contents.html), EK-VT220-RM-002 — Chapter 4, 4.11 Editing, Delete Character (DCH)

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt102/edit/dch-clamps-at-line-end` · status verified-provisional · origin dec-vt102 · home `dec-vt102` · sequences `DCH: CSI Pn P`</sub>
