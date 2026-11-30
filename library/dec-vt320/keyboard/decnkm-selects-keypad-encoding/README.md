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
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt320.card.md#dec-vt320-keyboard-decnkm-selects-keypad-encoding)<br><sub>Earlier runs: [2026-11-16T173309Z-2432](../../../../results/ghostty-vt/references/2026-11-16T173309Z-2432/v7-ghostty-vt320.lisp)</sub> | DEC VT320 (DEC Level 3) | ❌ fail | <a href="../../../../results/ghostty-vt/dec-vt320.card.md#dec-vt320-keyboard-decnkm-selects-keypad-encoding"><img src="../../../../results/ghostty-vt/references/2026-11-19T004320Z-ea33/dec-vt320.lisp.evidence/dec-vt320/keyboard/decnkm-selects-keypad-encoding--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004320Z-ea33/dec-vt320.lisp.evidence/dec-vt320/keyboard/decnkm-selects-keypad-encoding--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt320-keyboard-decnkm-selects-keypad-encoding)<br><sub>Earlier runs: [2026-11-16T173314Z-0951](../../../../results/ghostty-vt/references/2026-11-16T173314Z-0951/v7-ghostty-vt420.lisp)</sub> | DEC VT420 (DEC Level 4) | ❌ fail | <a href="../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt320-keyboard-decnkm-selects-keypad-encoding"><img src="../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7/dec-vt420.lisp.evidence/dec-vt320/keyboard/decnkm-selects-keypad-encoding--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7/dec-vt420.lisp.evidence/dec-vt320/keyboard/decnkm-selects-keypad-encoding--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt320-keyboard-decnkm-selects-keypad-encoding)<br><sub>Earlier runs: [2026-11-16T173321Z-6927](../../../../results/ghostty-vt/references/2026-11-16T173321Z-6927/v7-ghostty-vt520.lisp)</sub> | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | <a href="../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt320-keyboard-decnkm-selects-keypad-encoding"><img src="../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt320/keyboard/decnkm-selects-keypad-encoding--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt320/keyboard/decnkm-selects-keypad-encoding--demo.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#dec-vt320-keyboard-decnkm-selects-keypad-encoding) | xterm, the terminal (default VT420 personality plus its own extensions) | ❌ fail | <a href="../../../../results/xterm/xterm-terminal.card.md#dec-vt320-keyboard-decnkm-selects-keypad-encoding"><img src="../../../../results/xterm/pairs/2026-11-28T155715Z-d404/run.lisp.evidence/2026-11-28T155715Z-d404/1/28/captures/dec-vt320-keyboard-decnkm-selects-keypad-encoding--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT320](../../../../results/xterm-320/dec-vt320.card.md#dec-vt320-keyboard-decnkm-selects-keypad-encoding)<br><sub>Earlier runs: [2026-11-21T225858Z-1110](../../../../results/xterm-320/pairs/2026-11-21T225858Z-1110/run.lisp.card.md), [2026-11-18T140539Z-f9dd](../../../../results/xterm-320/pairs/2026-11-18T140539Z-f9dd/run.lisp.card.md), [2026-11-17T144439Z-2f96](../../../../results/xterm-320/pairs/2026-11-17T144439Z-2f96/run.lisp.card.md), [2026-11-16T173521Z-991d](../../../../results/xterm-320/references/2026-11-16T173521Z-991d/dec-vt320_keyboard_decnkm-selects-keypad-encoding_demo.lisp.card.md), [2026-11-16T173454Z-bb24](../../../../results/xterm-320/references/2026-11-16T173454Z-bb24/dec-vt320_keyboard_decnkm-selects-keypad-encoding_scored.lisp.card.md)</sub> | DEC VT320 (DEC Level 3) | ❌ fail | <a href="../../../../results/xterm-320/dec-vt320.card.md#dec-vt320-keyboard-decnkm-selects-keypad-encoding"><img src="../../../../results/xterm-320/pairs/2026-11-21T235138Z-7aed/run.lisp.evidence/2026-11-21T235138Z-7aed/1/2/captures/dec-vt320-keyboard-decnkm-selects-keypad-encoding--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/dec-vt420.card.md#dec-vt320-keyboard-decnkm-selects-keypad-encoding)<br><sub>Earlier runs: [2026-11-22T032414Z-44f2](../../../../results/xterm-420/pairs/2026-11-22T032414Z-44f2/run.lisp.card.md), [2026-11-18T152313Z-fc1d](../../../../results/xterm-420/pairs/2026-11-18T152313Z-fc1d/run.lisp.card.md), [2026-11-18T152248Z-3c7a](../../../../results/xterm-420/pairs/2026-11-18T152248Z-3c7a/run.lisp.card.md)</sub> | DEC VT420 (DEC Level 4) | ❌ fail | <a href="../../../../results/xterm-420/dec-vt420.card.md#dec-vt320-keyboard-decnkm-selects-keypad-encoding"><img src="../../../../results/xterm-420/pairs/2026-11-22T042740Z-865a/run.lisp.evidence/2026-11-22T042740Z-865a/1/145/captures/dec-vt320-keyboard-decnkm-selects-keypad-encoding--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt520.card.md#dec-vt320-keyboard-decnkm-selects-keypad-encoding)<br><sub>Earlier runs: [2026-11-22T211236Z-b63d](../../../../results/xterm-520/pairs/2026-11-22T211236Z-b63d/run.lisp.card.md), [2026-11-18T171806Z-94ab](../../../../results/xterm-520/pairs/2026-11-18T171806Z-94ab/run.lisp.card.md), [2026-11-18T171741Z-8455](../../../../results/xterm-520/pairs/2026-11-18T171741Z-8455/run.lisp.card.md)</sub> | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | <a href="../../../../results/xterm-520/dec-vt520.card.md#dec-vt320-keyboard-decnkm-selects-keypad-encoding"><img src="../../../../results/xterm-520/pairs/2026-11-22T222500Z-479a/run.lisp.evidence/2026-11-22T222500Z-479a/1/176/captures/dec-vt320-keyboard-decnkm-selects-keypad-encoding--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/dec-vt520.card.md#dec-vt320-keyboard-decnkm-selects-keypad-encoding)<br><sub>Earlier runs: [2026-11-18T191736Z-0d09](../../../../results/xterm-525/pairs/2026-11-18T191736Z-0d09/run.lisp.card.md), [2026-11-18T191711Z-4407](../../../../results/xterm-525/pairs/2026-11-18T191711Z-4407/run.lisp.card.md)</sub> | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | <a href="../../../../results/xterm-525/dec-vt520.card.md#dec-vt320-keyboard-decnkm-selects-keypad-encoding"><img src="../../../../results/xterm-525/pairs/2026-11-22T233538Z-edf7/run.lisp.evidence/2026-11-22T233538Z-edf7/1/176/captures/dec-vt320-keyboard-decnkm-selects-keypad-encoding--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-320--dec-vt320](../../../../results/matrix/xterm-320--dec-vt320.md), [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Documented: a cited passage states the rule.

- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 6 DECNKM, p. 6-68; keypad application and numeric modes: “At Level 3 setting private mode 66 selects the same application key encodings as DECKPAM; resetting it selects the same numeric encodings as DECKPNM.”

The later DEC STD 070 explicitly covers Level 3. This does not make the Level 2 extension mandatory.

<sub>Audited 2026-11-27</sub>

## Sources

- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 6, DECNKM, Levels 2x, 3, printed p. 6-68
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECNKM—Numeric Keypad Mode, Available in VT Level 4 mode only

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt320/keyboard/decnkm-selects-keypad-encoding` · status draft · origin dec-vt320 · home `dec-vt320` · sequences `DECNKM: CSI ?66 h`, `ESC =NAMEDECKPAM`, `ESC >NAMEDECKPNM`</sub>
