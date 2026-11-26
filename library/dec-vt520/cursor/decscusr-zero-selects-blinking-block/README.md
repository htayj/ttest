# Asking for the standard cursor shape

A program can choose how the cursor looks: a block or an underline, blinking or steady. Asking for style 0, or leaving the number out, must give the standard look of these terminals, a blinking block, so a program that changed the cursor can put it back the way it was when it exits.

## What you should see

The cursor style was first set to a steady underline and then reset with the number 0. The terminal was asked which style is now in force: the line "Terminal answered:" must end like the "Correct answer:" line above it, with answered "1 q", where 1 means a blinking block (a "flag" number after it does not matter). The cursor sits as a block on the gap between the brackets at the end of the last text line; it flashes on and off in the animation. A terminal that treats 0 as something else answers another number, such as "2 q" for a steady block, and one that ignores the change still shows "4 q" and an underline cursor.

## The original

![Asking for the standard cursor shape as the original showed it](exemplar.gif)

*Change seen during 4.0 seconds (target region).*

Captured on **xterm acting as a VT520 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-520 412` · run `2026-11-16T001530Z-0040`, 2026-11-16T00:15:30Z, test `dec-vt520/cursor/decscusr-zero-selects-blinking-block#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* Stand-in: no VT520 emulator is available, so this is xterm 412 configured to identify as a VT520 (decTerminalID 520), not DEC VT520 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt520-cursor-decscusr-zero-selects-blinking-block)<br><sub>Earlier runs: [2026-11-16T173321Z-6927](../../../../results/ghostty-vt/references/2026-11-16T173321Z-6927/v7-ghostty-vt520.lisp), [2026-11-16T002257Z-2db1](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt520-cursor-decscusr-zero-selects-blinking-block), [2026-11-16T001548Z-4d60](../../../../results/ghostty-vt/run-2026-11-16T001548Z.lisp.card.md#dec-vt520-cursor-decscusr-zero-selects-blinking-block), [2026-11-15T222038Z-4f40](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt520-cursor-decscusr-zero-selects-blinking-block)</sub> | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | <a href="../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt520-cursor-decscusr-zero-selects-blinking-block"><img src="../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt520/cursor/decscusr-zero-selects-blinking-block--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt520/cursor/decscusr-zero-selects-blinking-block--demo.txt) |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt520.card.md#dec-vt520-cursor-decscusr-zero-selects-blinking-block)<br><sub>Earlier runs: [2026-11-22T211236Z-b63d](../../../../results/xterm-520/pairs/2026-11-22T211236Z-b63d/run.lisp.card.md), [2026-11-18T171234Z-cf16](../../../../results/xterm-520/pairs/2026-11-18T171234Z-cf16/run.lisp.card.md), [2026-11-18T171211Z-f811](../../../../results/xterm-520/pairs/2026-11-18T171211Z-f811/run.lisp.card.md), [2026-11-17T144530Z-da26](../../../../results/xterm-520/pairs/2026-11-17T144530Z-da26/run.lisp.card.md), [2026-11-16T191057Z-8052](../../../../results/xterm-520/references/2026-11-16T191057Z-8052/decscusr-zero-selects-blinking-block.lisp.card.md), [2026-11-16T190710Z-59d8](../../../../results/xterm-520/references/2026-11-16T190710Z-59d8/cursor-before.lisp.card.md), [2026-11-16T011025Z-2859](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt520-cursor-decscusr-zero-selects-blinking-block), [2026-11-16T001530Z-0040](../../../../results/xterm-520/run-2026-11-16T001530Z.lisp.card.md#dec-vt520-cursor-decscusr-zero-selects-blinking-block), [2026-11-16T000828Z-c5c4](../../../../results/xterm-520/run-2026-11-16T000828Z.lisp.card.md#dec-vt520-cursor-decscusr-zero-selects-blinking-block), [2026-11-15T221843Z-5be0](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt520-cursor-decscusr-zero-selects-blinking-block)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass (animation not verified) | <a href="../../../../results/xterm-520/dec-vt520.card.md#dec-vt520-cursor-decscusr-zero-selects-blinking-block"><img src="../../../../results/xterm-520/pairs/2026-11-22T222500Z-479a/run.lisp.evidence/2026-11-22T222500Z-479a/1/7/captures/dec-vt520-cursor-decscusr-zero-selects-blinking-block--demo.gif" alt="animation demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/dec-vt520.card.md#dec-vt520-cursor-decscusr-zero-selects-blinking-block)<br><sub>Earlier runs: [2026-11-18T191153Z-afc1](../../../../results/xterm-525/pairs/2026-11-18T191153Z-afc1/run.lisp.card.md), [2026-11-18T191130Z-8650](../../../../results/xterm-525/pairs/2026-11-18T191130Z-8650/run.lisp.card.md), [2026-11-17T144553Z-ca67](../../../../results/xterm-525/pairs/2026-11-17T144553Z-ca67/run.lisp.card.md), [2026-11-16T001917Z-a7db](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt520-cursor-decscusr-zero-selects-blinking-block), [2026-11-16T001211Z-c888](../../../../results/xterm-525/run-2026-11-16T001210Z.lisp.card.md#dec-vt520-cursor-decscusr-zero-selects-blinking-block), [2026-11-15T221942Z-ea3b](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt520-cursor-decscusr-zero-selects-blinking-block)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass (animation not verified) | <a href="../../../../results/xterm-525/dec-vt520.card.md#dec-vt520-cursor-decscusr-zero-selects-blinking-block"><img src="../../../../results/xterm-525/pairs/2026-11-22T233538Z-edf7/run.lisp.evidence/2026-11-22T233538Z-edf7/1/7/captures/dec-vt520-cursor-decscusr-zero-selects-blinking-block--demo.gif" alt="animation demo" width="240"></a> |

Selected cold-run evidence: [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECSCUSR—Set Cursor Style
- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 5, DECSCUSR—Set Cursor Style, p. 5-127
- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 5, DECRQSS—Request Selection or Setting, p. 5-113 (Set Cursor Style, SP q)
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI Ps SP q, Set cursor style (DECSCUSR)

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt520/cursor/decscusr-zero-selects-blinking-block` · status Awaiting re-verification (recorded: verified-provisional) · origin dec-vt510 · home `dec-vt520` · sequences `DECSCUSR: CSI 0  q`</sub>
