# Choosing an underline cursor, blinking or steady

Instead of a solid block, a program can ask for the cursor to be a thin line under the character position, blinking or steady. Editors commonly switch to it while text is being typed, so a terminal that ignores the request leaves the user unsure which mode they are in.

## What you should see

The cursor is a thin underline flashing on and off in the gap between the brackets on row 10. The terminal was switched from a block to a blinking underline, and "Terminal answered:" should report "3 q", matching "Correct answer:". A steady line or a block is not the requested blinking underline.

## The original

![Choosing an underline cursor, blinking or steady as the original showed it](exemplar.gif)

*Change seen during 4.0 seconds (target region).*

Captured on **xterm acting as a VT520 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-520 412` · run `2026-11-16T001530Z-0040`, 2026-11-16T00:15:30Z, test `dec-vt520/cursor/decscusr-selects-underline-styles#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* Stand-in: no VT520 emulator is available, so this is xterm 412 configured to identify as a VT520 (decTerminalID 520), not DEC VT520 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt520-cursor-decscusr-selects-underline-styles)<br><sub>Earlier runs: [2026-11-16T173321Z-6927](../../../../results/ghostty-vt/references/2026-11-16T173321Z-6927/v7-ghostty-vt520.lisp), [2026-11-16T002257Z-2db1](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt520-cursor-decscusr-selects-underline-styles), [2026-11-16T001548Z-4d60](../../../../results/ghostty-vt/run-2026-11-16T001548Z.lisp.card.md#dec-vt520-cursor-decscusr-selects-underline-styles), [2026-11-15T222038Z-4f40](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt520-cursor-decscusr-selects-underline-styles)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt520-cursor-decscusr-selects-underline-styles"><img src="../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt520/cursor/decscusr-selects-underline-styles--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt520/cursor/decscusr-selects-underline-styles--demo.txt) |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt520.card.md#dec-vt520-cursor-decscusr-selects-underline-styles)<br><sub>Earlier runs: [2026-11-22T211236Z-b63d](../../../../results/xterm-520/pairs/2026-11-22T211236Z-b63d/run.lisp.card.md), [2026-11-18T171520Z-8e3e](../../../../results/xterm-520/pairs/2026-11-18T171520Z-8e3e/run.lisp.card.md), [2026-11-18T171457Z-76a7](../../../../results/xterm-520/pairs/2026-11-18T171457Z-76a7/run.lisp.card.md), [2026-11-18T171434Z-5d57](../../../../results/xterm-520/pairs/2026-11-18T171434Z-5d57/run.lisp.card.md), [2026-11-16T191212Z-55b8](../../../../results/xterm-520/references/2026-11-16T191212Z-55b8/decscusr-selects-underline-styles.lisp.card.md), [2026-11-16T011025Z-2859](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt520-cursor-decscusr-selects-underline-styles), [2026-11-16T001530Z-0040](../../../../results/xterm-520/run-2026-11-16T001530Z.lisp.card.md#dec-vt520-cursor-decscusr-selects-underline-styles), [2026-11-16T000828Z-c5c4](../../../../results/xterm-520/run-2026-11-16T000828Z.lisp.card.md#dec-vt520-cursor-decscusr-selects-underline-styles), [2026-11-15T221843Z-5be0](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt520-cursor-decscusr-selects-underline-styles)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass (animation not verified) | <a href="../../../../results/xterm-520/dec-vt520.card.md#dec-vt520-cursor-decscusr-selects-underline-styles"><img src="../../../../results/xterm-520/pairs/2026-11-22T222500Z-479a/run.lisp.evidence/2026-11-22T222500Z-479a/1/13/captures/dec-vt520-cursor-decscusr-selects-underline-styles--demo.gif" alt="animation demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/dec-vt520.card.md#dec-vt520-cursor-decscusr-selects-underline-styles)<br><sub>Earlier runs: [2026-11-18T191444Z-6cf4](../../../../results/xterm-525/pairs/2026-11-18T191444Z-6cf4/run.lisp.card.md), [2026-11-18T191420Z-d60e](../../../../results/xterm-525/pairs/2026-11-18T191420Z-d60e/run.lisp.card.md), [2026-11-18T191356Z-365f](../../../../results/xterm-525/pairs/2026-11-18T191356Z-365f/run.lisp.card.md), [2026-11-16T001917Z-a7db](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt520-cursor-decscusr-selects-underline-styles), [2026-11-16T001211Z-c888](../../../../results/xterm-525/run-2026-11-16T001210Z.lisp.card.md#dec-vt520-cursor-decscusr-selects-underline-styles), [2026-11-15T221942Z-ea3b](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt520-cursor-decscusr-selects-underline-styles)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass (animation not verified) | <a href="../../../../results/xterm-525/dec-vt520.card.md#dec-vt520-cursor-decscusr-selects-underline-styles"><img src="../../../../results/xterm-525/pairs/2026-11-22T233538Z-edf7/run.lisp.evidence/2026-11-22T233538Z-edf7/1/13/captures/dec-vt520-cursor-decscusr-selects-underline-styles--demo.gif" alt="animation demo" width="240"></a> |

Selected cold-run evidence: [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Documented: a cited passage states the rule.

- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 5 DECSCUSR, p. 5-127, and DECRQSS/DECRPSS setting tables: “Styles 3 and 4 select blinking and steady underline respectively. Reporting the setting returns the parameters that select it.”

<sub>Audited 2026-11-27</sub>

## Sources

- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECSCUSR—Set Cursor Style
- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 5, DECSCUSR—Set Cursor Style, p. 5-127
- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 5, DECRQSS—Request Selection or Setting, p. 5-113 (Set Cursor Style, SP q)
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI Ps SP q, Set cursor style (DECSCUSR)

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt520/cursor/decscusr-selects-underline-styles` · status Awaiting re-verification (recorded: verified-provisional) · origin dec-vt510 · home `dec-vt520` · sequences `DECSCUSR: CSI Ps  q`</sub>
