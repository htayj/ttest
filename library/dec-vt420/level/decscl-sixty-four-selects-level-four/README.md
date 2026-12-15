# Choosing to work as a VT420

A VT420 can imitate older DEC terminals. A program chooses the level it wants; asking for level 4 turns on everything a VT420 can do. The terminal can then be asked which level it is working at, and must name level 4.

## What you should see

The terminal was told to work at level 4, as a VT420, sending 7-bit replies, and was then asked which level it is working at. The line "Terminal answered:" must match the line "Correct answer:" above it, apart from a flag the terminal may add at the end: the important part is 64;1, meaning level 4 (the VT420 level) with 7-bit replies. A different first number means another level; "answered nothing" or "(no answer)" means the terminal does not report its level.

## The original

![Choosing to work as a VT420 as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T220018Z-2a5d`, 2026-11-15T22:00:18Z, test `dec-vt420/level/decscl-sixty-four-selects-level-four#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four)<br><sub>Earlier runs: [2026-11-16T173314Z-0951](../../../../results/ghostty-vt/references/2026-11-16T173314Z-0951.tar.zst), [2026-11-16T001526Z-a5a0](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four), [2026-11-16T000824Z-f3df](../../../../results/ghostty-vt/run-2026-11-16T000824Z.lisp.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four), [2026-11-15T220109Z-862f](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four)</sub> | DEC VT420 (DEC Level 4) | ⏸️ blocked by another check | <a href="../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four"><img src="../../../../results/media/3b/3bdf937d4c1935ff60cc65be4937ec640b49215ce1b56f1f93dc23d95716c939.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/dd/dd520e757f8fafca106e117df863f7f558004bcc347d9f670cae0d5193e25bdb.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four)<br><sub>Earlier runs: [2026-11-16T173321Z-6927](../../../../results/ghostty-vt/references/2026-11-16T173321Z-6927.tar.zst), [2026-11-16T002257Z-2db1](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four), [2026-11-16T001548Z-4d60](../../../../results/ghostty-vt/run-2026-11-16T001548Z.lisp.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four), [2026-11-15T222038Z-4f40](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four)</sub> | DEC VT520 / VT525 (DEC Level 5) | ⏸️ blocked by another check | <a href="../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four"><img src="../../../../results/media/3b/3bdf937d4c1935ff60cc65be4937ec640b49215ce1b56f1f93dc23d95716c939.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/dd/dd520e757f8fafca106e117df863f7f558004bcc347d9f670cae0d5193e25bdb.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four) | xterm, the terminal (default VT420 personality plus its own extensions) | ✅ pass | <a href="../../../../results/xterm/xterm-terminal.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four"><img src="../../../../results/media/f1/f168369934599e53d88b27ec48fd4a94709e6594427de9c1c4887d85975e1d62.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/dec-vt420.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four)<br><sub>Earlier runs: [2026-11-22T032414Z-44f2](../../../../results/xterm-420/pairs/2026-11-22T032414Z-44f2.tar.zst), [2026-11-16T010513Z-efb6](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four), [2026-11-16T001237Z-9dd1](../../../../results/xterm-420/run-2026-11-16T001237Z.lisp.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four), [2026-11-16T000534Z-d98e](../../../../results/xterm-420/run-2026-11-16T000534Z.lisp.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four), [2026-11-15T220018Z-2a5d](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four)</sub> | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/xterm-420/dec-vt420.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four"><img src="../../../../results/media/f1/f168369934599e53d88b27ec48fd4a94709e6594427de9c1c4887d85975e1d62.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt420.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four) | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt420.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four"><img src="../../../../results/media/53/536bf4ec7271d9011072a0edf0290e734ac5325f21ec2d7b2b394d04959acc72.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt520.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four)<br><sub>Earlier runs: [2026-11-22T211236Z-b63d](../../../../results/xterm-520/pairs/2026-11-22T211236Z-b63d.tar.zst), [2026-11-16T011025Z-2859](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four), [2026-11-16T001530Z-0040](../../../../results/xterm-520/run-2026-11-16T001530Z.lisp.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four), [2026-11-16T000828Z-c5c4](../../../../results/xterm-520/run-2026-11-16T000828Z.lisp.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four), [2026-11-15T221843Z-5be0](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt520.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four"><img src="../../../../results/media/f1/f168369934599e53d88b27ec48fd4a94709e6594427de9c1c4887d85975e1d62.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/dec-vt520.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four)<br><sub>Earlier runs: [2026-11-16T001917Z-a7db](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four), [2026-11-16T001211Z-c888](../../../../results/xterm-525/run-2026-11-16T001210Z.lisp.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four), [2026-11-15T221942Z-ea3b](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-525/dec-vt520.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four"><img src="../../../../results/media/f1/f168369934599e53d88b27ec48fd4a94709e6594427de9c1c4887d85975e1d62.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [VT420 Programmer Reference Manual EK-VT420-RM.002](https://vt100.net/mirror/mds-199909/cd3/term/vt420rm2.pdf), EK-VT420-RM.002, second edition, February 1992 — Chapter 4, Selecting an Operating Level (DECSCL), p. 87
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECSCL—Select Conformance Level
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECRQSS—Request Selection or Setting, DECSCL selector "p

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt420/level/decscl-sixty-four-selects-level-four` · status Awaiting re-verification (recorded: verified-provisional) · origin dec-vt420 · home `dec-vt420` · sequences `DECSCL: CSI Pl;Pc" p`</sub>
