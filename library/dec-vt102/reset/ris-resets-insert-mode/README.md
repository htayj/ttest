# A full reset turns insert mode off

A full reset puts the terminal back to how it was when it was switched on. Insert mode cannot be chosen in the VT102's set-up screen, so after a reset it is always off and new characters type over old ones. A program that resets the terminal before it starts relies on this; if insert mode survived, everything it wrote over old text would push that text along instead.

## What you should see

Insert mode was switched on, the terminal was fully reset (which also clears the screen), and then this explanation was drawn. Row 8 first read "XXXXX &lt;- HELLO must replace these five X's"; then HELLO was written at the start of row 8. Row 8 now reads "HELLO &lt;- HELLO must replace these five X's" with no X left. If insert mode survived the reset, the X's are pushed right and row 8 reads "HELLOXXXXX &lt;- ...".

## The original

![A full reset turns insert mode off as the original showed it](exemplar.png)

Captured on **xterm acting as a VT102 (stand-in)** <sub>`xterm-102 412` · run `2026-11-15T221101Z-aaa6`, 2026-11-15T22:11:01Z, test `dec-vt102/reset/ris-resets-insert-mode#demo`</sub>

*Caveat:* Stand-in: no VT102 emulator is available, so this is xterm configured to identify as a VT102 (decTerminalID 102), not DEC VT102 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-m2c5-dec-vt102.lisp.card.md#dec-vt102-reset-ris-resets-insert-mode) | DEC VT102 (DEC Level 1) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-m2c5-dec-vt102.lisp.evidence/dec-vt102/reset/ris-resets-insert-mode--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-m2c5-dec-vt102.lisp.evidence/dec-vt102/reset/ris-resets-insert-mode--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.card.md#dec-vt102-reset-ris-resets-insert-mode) | DEC VT220 (DEC Level 2) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt102/reset/ris-resets-insert-mode--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt102/reset/ris-resets-insert-mode--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt102-reset-ris-resets-insert-mode) | DEC VT320 (DEC Level 3) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt102/reset/ris-resets-insert-mode--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt102/reset/ris-resets-insert-mode--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt102-reset-ris-resets-insert-mode) | DEC VT420 (DEC Level 4) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt102/reset/ris-resets-insert-mode--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt102/reset/ris-resets-insert-mode--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt102-reset-ris-resets-insert-mode) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt102/reset/ris-resets-insert-mode--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt102/reset/ris-resets-insert-mode--demo.txt) |
| [tmux inside xterm](../../../../results/tmux-in-xterm/run-2026-11-16T010844Z.lisp.card.md#dec-vt102-reset-ris-resets-insert-mode) | DEC VT102 (DEC Level 1) | ✅ pass | [screenshot demo](../../../../results/tmux-in-xterm/run-2026-11-16T010844Z.lisp.evidence/dec-vt102/reset/ris-resets-insert-mode--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-16T010513Z.lisp.card.md#dec-vt102-reset-ris-resets-insert-mode) | DEC VT102 (DEC Level 1) | ❔ unobservable | [screenshot demo](../../../../results/xterm-102/run-2026-11-16T010513Z.lisp.evidence/dec-vt102/reset/ris-resets-insert-mode--demo.png) |
| [xterm acting as a VT220](../../../../results/xterm-220/run-2026-11-16T010951Z.lisp.card.md#dec-vt102-reset-ris-resets-insert-mode) | DEC VT102 (DEC Level 1) | ❔ unobservable | [screenshot demo](../../../../results/xterm-220/run-2026-11-16T010951Z.lisp.evidence/dec-vt102/reset/ris-resets-insert-mode--demo.png) |
| [xterm acting as a VT220](../../../../results/xterm-220/run-2026-11-16T010752Z.lisp.card.md#dec-vt102-reset-ris-resets-insert-mode) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screenshot demo](../../../../results/xterm-220/run-2026-11-16T010752Z.lisp.evidence/dec-vt102/reset/ris-resets-insert-mode--demo.png) |
| [xterm acting as an eight-bit VT220](../../../../results/xterm-220-8bit/run-2026-11-16T011852Z.lisp.card.md#dec-vt102-reset-ris-resets-insert-mode) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screenshot demo](../../../../results/xterm-220-8bit/run-2026-11-16T011852Z.lisp.evidence/dec-vt102/reset/ris-resets-insert-mode--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-16T013236Z.lisp.card.md#dec-vt102-reset-ris-resets-insert-mode) | DEC VT102 (DEC Level 1) | ✅ pass | [screenshot demo](../../../../results/xterm-320/run-2026-11-16T013236Z.lisp.evidence/dec-vt102/reset/ris-resets-insert-mode--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-16T013044Z.lisp.card.md#dec-vt102-reset-ris-resets-insert-mode) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-320/run-2026-11-16T013044Z.lisp.evidence/dec-vt102/reset/ris-resets-insert-mode--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-16T012843Z.lisp.card.md#dec-vt102-reset-ris-resets-insert-mode) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-320/run-2026-11-16T012843Z.lisp.evidence/dec-vt102/reset/ris-resets-insert-mode--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T011154Z.lisp.card.md#dec-vt102-reset-ris-resets-insert-mode) | DEC VT102 (DEC Level 1) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T011154Z.lisp.evidence/dec-vt102/reset/ris-resets-insert-mode--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010955Z.lisp.card.md#dec-vt102-reset-ris-resets-insert-mode) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T010955Z.lisp.evidence/dec-vt102/reset/ris-resets-insert-mode--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010753Z.lisp.card.md#dec-vt102-reset-ris-resets-insert-mode) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T010753Z.lisp.evidence/dec-vt102/reset/ris-resets-insert-mode--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#dec-vt102-reset-ris-resets-insert-mode) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.evidence/dec-vt102/reset/ris-resets-insert-mode--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011525Z.lisp.card.md#dec-vt102-reset-ris-resets-insert-mode) | DEC VT102 (DEC Level 1) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T011525Z.lisp.evidence/dec-vt102/reset/ris-resets-insert-mode--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011330Z.lisp.card.md#dec-vt102-reset-ris-resets-insert-mode) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T011330Z.lisp.evidence/dec-vt102/reset/ris-resets-insert-mode--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011131Z.lisp.card.md#dec-vt102-reset-ris-resets-insert-mode) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T011131Z.lisp.evidence/dec-vt102/reset/ris-resets-insert-mode--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.card.md#dec-vt102-reset-ris-resets-insert-mode) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.evidence/dec-vt102/reset/ris-resets-insert-mode--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt102-reset-ris-resets-insert-mode) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.evidence/dec-vt102/reset/ris-resets-insert-mode--demo.png) |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt102-reset-ris-resets-insert-mode) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt102/reset/ris-resets-insert-mode--demo.png) |

## Sources

- [VT102 Video Terminal User Guide](https://vt100.net/docs/vt102-ug/), EK-VT102-UG-003 — Chapter 5, 5.5.2.27 Reset, Reset to Initial State (RIS)
- [VT102 Video Terminal User Guide](https://vt100.net/docs/vt102-ug/), EK-VT102-UG-003 — Chapter 5, 5.5.2.1 SET-UP Feature and Mode Selection, Table 5-4 SET-UP Features and Modes
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Appendix D, D.2 Reset to Initial State (RIS), p. D-5 Note 2 and algorithm p. D-8 (INSERT\_REPLACEMENT\_MODE := REPLACE)

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt102/reset/ris-resets-insert-mode` · status verified-provisional · origin dec-vt102 · home `dec-vt102` · sequences `ESC cNAMERIS`, `IRM: CSI 4 h`</sub>
