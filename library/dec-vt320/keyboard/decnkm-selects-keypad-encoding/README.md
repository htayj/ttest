# Two ways to switch the keypad

The numeric-keypad mode selects the same application and numeric reports as the older keypad commands. Four trials compare the mode commands and the older commands using actual keypad keys.

## What you should see

The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

## The original

No exemplar has been captured yet; it will come from **xterm acting as a VT320**.

*Caveat:* Xterm stand-in on an owned display, not DEC firmware. Diagnostic evidence does not establish hardware conformance.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt320-keyboard-decnkm-selects-keypad-encoding)<br><sub>Earlier runs: [2026-11-16T173309Z-2432](../../../../results/ghostty-vt/references/2026-11-16T173309Z-2432/v7-ghostty-vt320.lisp)</sub> | DEC VT320 (DEC Level 3) | ❌ fail | <a href="../../../../results/ghostty-vt/references/2026-11-19T004320Z-ea33/dec-vt320.lisp.evidence/dec-vt320/keyboard/decnkm-selects-keypad-encoding--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004320Z-ea33/dec-vt320.lisp.evidence/dec-vt320/keyboard/decnkm-selects-keypad-encoding--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004320Z-ea33/dec-vt320.lisp.evidence/dec-vt320/keyboard/decnkm-selects-keypad-encoding--demo.txt) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-16T012843Z.lisp.card.md#dec-vt320-keyboard-decnkm-selects-keypad-encoding)<br><sub>Earlier runs: [2026-11-16T173454Z-bb24](../../../../results/xterm-320/references/2026-11-16T173454Z-bb24/dec-vt320_keyboard_decnkm-selects-keypad-encoding_scored.lisp.card.md)</sub> | DEC VT320 (DEC Level 3) | ✅ pass | <a href="../../../../results/xterm-320/references/2026-11-16T173521Z-991d/dec-vt320_keyboard_decnkm-selects-keypad-encoding_demo.lisp.evidence/2026-11-16T173521Z-991d/1/1/captures/dec-vt320-keyboard-decnkm-selects-keypad-encoding--demo.png"><img src="../../../../results/xterm-320/references/2026-11-16T173521Z-991d/dec-vt320_keyboard_decnkm-selects-keypad-encoding_demo.lisp.evidence/2026-11-16T173521Z-991d/1/1/captures/dec-vt320-keyboard-decnkm-selects-keypad-encoding--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm-320--dec-vt320](../../../../results/matrix/xterm-320--dec-vt320.md), [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 6, DECNKM, Levels 2x, 3, printed p. 6-68
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECNKM—Numeric Keypad Mode, Available in VT Level 4 mode only

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt320/keyboard/decnkm-selects-keypad-encoding` · status draft · origin dec-vt320 · home `dec-vt320` · sequences `DECNKM: CSI ?66 h`, `ESC =NAMEDECKPAM`, `ESC >NAMEDECKPNM`</sub>
