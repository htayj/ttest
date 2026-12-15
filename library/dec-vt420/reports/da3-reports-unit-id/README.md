# Asking for the terminal's unit number

Each VT420 carries a factory-set identification number, and a program can ask for it to tell terminals on a system apart. The answer is a short message holding eight hexadecimal digits.

## What you should see

The terminal was asked for its unit number. The line "Terminal answered:" shows ESC P ! | followed by eight hexadecimal digits (0 to 9 and A to F) and ESC \\, like the example in the line "Correct answer:" above it; the digits themselves differ from terminal to terminal (xterm reports zeros). "(no answer)" means the terminal does not support the request.

## The original

![Asking for the terminal's unit number as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T220018Z-2a5d`, 2026-11-15T22:00:18Z, test `dec-vt420/reports/da3-reports-unit-id#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt420-reports-da3-reports-unit-id)<br><sub>Earlier runs: [2026-11-16T173314Z-0951](../../../../results/ghostty-vt/references/2026-11-16T173314Z-0951.tar.zst), [2026-11-16T001526Z-a5a0](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt420-reports-da3-reports-unit-id), [2026-11-16T000824Z-f3df](../../../../results/ghostty-vt/run-2026-11-16T000824Z.lisp.card.md#dec-vt420-reports-da3-reports-unit-id), [2026-11-15T220109Z-862f](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.card.md#dec-vt420-reports-da3-reports-unit-id)</sub> | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt420-reports-da3-reports-unit-id"><img src="../../../../results/media/4b/4bfebcd9cf351ae94847be84179195a745b161f5a2371eff00742859c2c99129.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/9c/9cd9ac7077617600809fc3fd74817cefcb4c8f97605ee1580541783dd234a863.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt420-reports-da3-reports-unit-id)<br><sub>Earlier runs: [2026-11-16T173321Z-6927](../../../../results/ghostty-vt/references/2026-11-16T173321Z-6927.tar.zst), [2026-11-16T002257Z-2db1](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt420-reports-da3-reports-unit-id), [2026-11-16T001548Z-4d60](../../../../results/ghostty-vt/run-2026-11-16T001548Z.lisp.card.md#dec-vt420-reports-da3-reports-unit-id), [2026-11-15T222038Z-4f40](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt420-reports-da3-reports-unit-id)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt420-reports-da3-reports-unit-id"><img src="../../../../results/media/4b/4bfebcd9cf351ae94847be84179195a745b161f5a2371eff00742859c2c99129.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/9c/9cd9ac7077617600809fc3fd74817cefcb4c8f97605ee1580541783dd234a863.txt) |
| [xterm acting as a VT420](../../../../results/xterm-420/dec-vt420.card.md#dec-vt420-reports-da3-reports-unit-id)<br><sub>Earlier runs: [2026-11-22T032414Z-44f2](../../../../results/xterm-420/pairs/2026-11-22T032414Z-44f2.tar.zst), [2026-11-16T010513Z-efb6](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#dec-vt420-reports-da3-reports-unit-id), [2026-11-16T001237Z-9dd1](../../../../results/xterm-420/run-2026-11-16T001237Z.lisp.card.md#dec-vt420-reports-da3-reports-unit-id), [2026-11-16T000534Z-d98e](../../../../results/xterm-420/run-2026-11-16T000534Z.lisp.card.md#dec-vt420-reports-da3-reports-unit-id), [2026-11-15T220018Z-2a5d](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.card.md#dec-vt420-reports-da3-reports-unit-id)</sub> | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/xterm-420/dec-vt420.card.md#dec-vt420-reports-da3-reports-unit-id"><img src="../../../../results/media/9d/9db6e2d1925dec4f44696ddced24aac7fe73119a3a59d703bcd6b1ef099eb08a.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt420.card.md#dec-vt420-reports-da3-reports-unit-id) | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt420.card.md#dec-vt420-reports-da3-reports-unit-id"><img src="../../../../results/media/59/59cf25e840e4c6eaee31e760528119de3521269e29195af5351b3455e033a413.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt520.card.md#dec-vt420-reports-da3-reports-unit-id)<br><sub>Earlier runs: [2026-11-22T211236Z-b63d](../../../../results/xterm-520/pairs/2026-11-22T211236Z-b63d.tar.zst), [2026-11-16T011025Z-2859](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt420-reports-da3-reports-unit-id), [2026-11-16T001530Z-0040](../../../../results/xterm-520/run-2026-11-16T001530Z.lisp.card.md#dec-vt420-reports-da3-reports-unit-id), [2026-11-16T000828Z-c5c4](../../../../results/xterm-520/run-2026-11-16T000828Z.lisp.card.md#dec-vt420-reports-da3-reports-unit-id), [2026-11-15T221843Z-5be0](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt420-reports-da3-reports-unit-id)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt520.card.md#dec-vt420-reports-da3-reports-unit-id"><img src="../../../../results/media/9d/9db6e2d1925dec4f44696ddced24aac7fe73119a3a59d703bcd6b1ef099eb08a.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/dec-vt520.card.md#dec-vt420-reports-da3-reports-unit-id)<br><sub>Earlier runs: [2026-11-16T001917Z-a7db](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt420-reports-da3-reports-unit-id), [2026-11-16T001211Z-c888](../../../../results/xterm-525/run-2026-11-16T001210Z.lisp.card.md#dec-vt420-reports-da3-reports-unit-id), [2026-11-15T221942Z-ea3b](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt420-reports-da3-reports-unit-id)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-525/dec-vt520.card.md#dec-vt420-reports-da3-reports-unit-id"><img src="../../../../results/media/9d/9db6e2d1925dec4f44696ddced24aac7fe73119a3a59d703bcd6b1ef099eb08a.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Documented: a cited passage states the rule.

- [VT420 Programmer Reference Manual EK-VT420-RM.002](https://vt100.net/mirror/mds-199909/cd3/term/vt420rm2.pdf), EK-VT420-RM.002, second edition, February 1992 — Chapter 12 Tertiary DA, pp. 233–234: “The tertiary request with omitted parameter or zero returns the terminal unit identifier: one site byte and three terminal-number bytes expressed in hexadecimal pairs.”

<sub>Audited 2026-11-27</sub>

## Sources

- [VT420 Programmer Reference Manual EK-VT420-RM.002](https://vt100.net/mirror/mds-199909/cd3/term/vt420rm2.pdf), EK-VT420-RM.002, second edition, February 1992 — Chapter 12, Tertiary DA (VT400 Mode Only), p. 233 to 234
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DA3—Tertiary Device Attributes
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI = Ps c, Send Device Attributes (Tertiary DA)

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt420/reports/da3-reports-unit-id` · status Awaiting re-verification (recorded: verified-provisional) · origin dec-vt420 · home `dec-vt420` · sequences `DA3: CSI = c`</sub>
