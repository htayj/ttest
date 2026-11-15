# Insert mode moves the cursor along as it writes

In insert mode the terminal makes room for each new character, but the cursor still steps one column to the right after every character, just as when typing over text. Programs rely on this to know where the cursor is after inserting a word, so they can carry on writing without asking.

## What you should see

Row 8 read "In insert mode: \[\] &lt;- ..." and the cursor went to the \] before the word "inserted" was written in insert mode. The word now sits between the brackets, the \] and the rest of the sentence moved right, and the line "Terminal answered:" matches "Correct answer: row 8, column 26", the column of the \]. A terminal that does not move the cursor while inserting answers column 18; one without insert mode writes over the \] and the text after it.

## The original

![Insert mode moves the cursor along as it writes as the original showed it](exemplar.png)

Captured on **xterm acting as a VT102 (stand-in)** <sub>`xterm-102 412` · run `2026-11-15T221101Z-aaa6`, 2026-11-15T22:11:01Z, test `dec-vt102/edit/irm-cursor-advances-as-in-replace#demo`</sub>

*Caveat:* Stand-in: no VT102 emulator is available, so this is xterm configured to identify as a VT102 (decTerminalID 102), not DEC VT102 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-m2c-integration-vt102.lisp.card.md#dec-vt102-edit-irm-cursor-advances-as-in-replace) | DEC VT102 (DEC Level 1) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-m2c-integration-vt102.lisp.evidence/dec-vt102/edit/irm-cursor-advances-as-in-replace--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-m2c-integration-vt102.lisp.evidence/dec-vt102/edit/irm-cursor-advances-as-in-replace--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.card.md#dec-vt102-edit-irm-cursor-advances-as-in-replace) | DEC VT220 (DEC Level 2) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.evidence/dec-vt102/edit/irm-cursor-advances-as-in-replace--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.evidence/dec-vt102/edit/irm-cursor-advances-as-in-replace--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt102-edit-irm-cursor-advances-as-in-replace) | DEC VT320 (DEC Level 3) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt102/edit/irm-cursor-advances-as-in-replace--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt102/edit/irm-cursor-advances-as-in-replace--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.card.md#dec-vt102-edit-irm-cursor-advances-as-in-replace) | DEC VT420 (DEC Level 4) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.evidence/dec-vt102/edit/irm-cursor-advances-as-in-replace--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.evidence/dec-vt102/edit/irm-cursor-advances-as-in-replace--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt102-edit-irm-cursor-advances-as-in-replace) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.evidence/dec-vt102/edit/irm-cursor-advances-as-in-replace--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.evidence/dec-vt102/edit/irm-cursor-advances-as-in-replace--demo.txt) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T221101Z.lisp.card.md#dec-vt102-edit-irm-cursor-advances-as-in-replace) | DEC VT102 (DEC Level 1) | ✅ pass | [screenshot demo](../../../../results/xterm-102/run-2026-11-15T221101Z.lisp.evidence/dec-vt102/edit/irm-cursor-advances-as-in-replace--demo.png) |
| [xterm acting as a VT220](../../../../results/xterm-220/run-2026-11-15T221135Z.lisp.card.md#dec-vt102-edit-irm-cursor-advances-as-in-replace) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-220/run-2026-11-15T221135Z.lisp.evidence/dec-vt102/edit/irm-cursor-advances-as-in-replace--demo.png) |
| [xterm acting as an eight-bit VT220](../../../../results/xterm-220-8bit/run-2026-11-15T221217Z.lisp.card.md#dec-vt102-edit-irm-cursor-advances-as-in-replace) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-220-8bit/run-2026-11-15T221217Z.lisp.evidence/dec-vt102/edit/irm-cursor-advances-as-in-replace--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.card.md#dec-vt102-edit-irm-cursor-advances-as-in-replace) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.evidence/dec-vt102/edit/irm-cursor-advances-as-in-replace--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T221107Z.lisp.card.md#dec-vt102-edit-irm-cursor-advances-as-in-replace) | DEC VT102 (DEC Level 1) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T221107Z.lisp.evidence/dec-vt102/edit/irm-cursor-advances-as-in-replace--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T221141Z.lisp.card.md#dec-vt102-edit-irm-cursor-advances-as-in-replace) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T221141Z.lisp.evidence/dec-vt102/edit/irm-cursor-advances-as-in-replace--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.card.md#dec-vt102-edit-irm-cursor-advances-as-in-replace) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.evidence/dec-vt102/edit/irm-cursor-advances-as-in-replace--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt102-edit-irm-cursor-advances-as-in-replace) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.evidence/dec-vt102/edit/irm-cursor-advances-as-in-replace--demo.png) |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt102-edit-irm-cursor-advances-as-in-replace) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.evidence/dec-vt102/edit/irm-cursor-advances-as-in-replace--demo.png) |

## Sources

- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, 5.11 Editing Functions, INSERT OR REPLACE GRAPHIC CHARACTER, p. 5-139 and algorithm p. 5-141
- [VT102 Video Terminal User Guide](https://vt100.net/docs/vt102-ug/), EK-VT102-UG-003 — Chapter 5, 5.5.2.22 Inserting and Replacing Characters, Insertion-Replacement Mode (IRM)
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Appendix D, D.6 Auto Wrap Mode, D.6.1 Description (the Last Column Flag), p. D-13

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt102/edit/irm-cursor-advances-as-in-replace` · status verified-provisional · origin dec-vt102 · home `dec-vt102` · sequences `IRM: CSI 4 h`</sub>
