# A single changed letter changes the checksum

A checksum is only useful if it notices changes. Asked for checksums of two places on the screen whose text differs in just one letter, the terminal must report different values.

## What you should see

Row 8 reads "Hello, world" and row 10 "Hello, World", with a capital W. Below the line "Terminal answered:" the terminal's checksum for row 8 is shown as "value" and its checksum for row 10 as "other-value": the two numbers must differ. Equal numbers mean the checksum missed the change; "(no answer)" means the terminal does not report checksums.

## The original

![A single changed letter changes the checksum as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T220018Z-2a5d`, 2026-11-15T22:00:18Z, test `dec-vt420/checksum/decrqcra-one-cell-changes-sum#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware. xterm answers checksum requests only at level 4 and with window operations allowed.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt420-checksum-decrqcra-one-cell-changes-sum)<br><sub>Earlier runs: [2026-11-16T173314Z-0951](../../../../results/ghostty-vt/references/2026-11-16T173314Z-0951.tar.zst), [2026-11-16T001526Z-a5a0](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt420-checksum-decrqcra-one-cell-changes-sum), [2026-11-16T000824Z-f3df](../../../../results/ghostty-vt/run-2026-11-16T000824Z.lisp.card.md#dec-vt420-checksum-decrqcra-one-cell-changes-sum), [2026-11-15T220109Z-862f](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.card.md#dec-vt420-checksum-decrqcra-one-cell-changes-sum)</sub> | DEC VT420 (DEC Level 4) | ❔ not checked yet | <a href="../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt420-checksum-decrqcra-one-cell-changes-sum"><img src="../../../../results/media/c6/c69f3aa50e6a9df09ef0adb0f3ea202cf095d01c418d6409607fa844aadea7cf.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/00/003f2f1efa4b8e58dedcb1fe0b90b93e0d4060fcf4a2da27256d1e27003b5397.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt420-checksum-decrqcra-one-cell-changes-sum)<br><sub>Earlier runs: [2026-11-16T173321Z-6927](../../../../results/ghostty-vt/references/2026-11-16T173321Z-6927.tar.zst), [2026-11-16T002257Z-2db1](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt420-checksum-decrqcra-one-cell-changes-sum), [2026-11-16T001548Z-4d60](../../../../results/ghostty-vt/run-2026-11-16T001548Z.lisp.card.md#dec-vt420-checksum-decrqcra-one-cell-changes-sum), [2026-11-15T222038Z-4f40](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt420-checksum-decrqcra-one-cell-changes-sum)</sub> | DEC VT520 / VT525 (DEC Level 5) | ❔ not checked yet | <a href="../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt420-checksum-decrqcra-one-cell-changes-sum"><img src="../../../../results/media/c6/c69f3aa50e6a9df09ef0adb0f3ea202cf095d01c418d6409607fa844aadea7cf.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/00/003f2f1efa4b8e58dedcb1fe0b90b93e0d4060fcf4a2da27256d1e27003b5397.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#dec-vt420-checksum-decrqcra-one-cell-changes-sum) | xterm, the terminal (default VT420 personality plus its own extensions) | ✅ pass | <a href="../../../../results/xterm/xterm-terminal.card.md#dec-vt420-checksum-decrqcra-one-cell-changes-sum"><img src="../../../../results/media/88/881e442b89b37cd5148f5665f4c37a63e7f7e21290d387a8b449a5fb274b8cce.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/dec-vt420.card.md#dec-vt420-checksum-decrqcra-one-cell-changes-sum)<br><sub>Earlier runs: [2026-11-22T032414Z-44f2](../../../../results/xterm-420/pairs/2026-11-22T032414Z-44f2.tar.zst), [2026-11-16T010513Z-efb6](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#dec-vt420-checksum-decrqcra-one-cell-changes-sum), [2026-11-16T001237Z-9dd1](../../../../results/xterm-420/run-2026-11-16T001237Z.lisp.card.md#dec-vt420-checksum-decrqcra-one-cell-changes-sum), [2026-11-16T000534Z-d98e](../../../../results/xterm-420/run-2026-11-16T000534Z.lisp.card.md#dec-vt420-checksum-decrqcra-one-cell-changes-sum), [2026-11-15T220018Z-2a5d](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.card.md#dec-vt420-checksum-decrqcra-one-cell-changes-sum)</sub> | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/xterm-420/dec-vt420.card.md#dec-vt420-checksum-decrqcra-one-cell-changes-sum"><img src="../../../../results/media/88/881e442b89b37cd5148f5665f4c37a63e7f7e21290d387a8b449a5fb274b8cce.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt420.card.md#dec-vt420-checksum-decrqcra-one-cell-changes-sum) | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt420.card.md#dec-vt420-checksum-decrqcra-one-cell-changes-sum"><img src="../../../../results/media/ae/ae41549bdc25484d9ec19d0a8d525db933d7d9e9bec3214e22ede7198c3fd41c.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt520.card.md#dec-vt420-checksum-decrqcra-one-cell-changes-sum)<br><sub>Earlier runs: [2026-11-22T211236Z-b63d](../../../../results/xterm-520/pairs/2026-11-22T211236Z-b63d.tar.zst), [2026-11-16T011025Z-2859](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt420-checksum-decrqcra-one-cell-changes-sum), [2026-11-16T001530Z-0040](../../../../results/xterm-520/run-2026-11-16T001530Z.lisp.card.md#dec-vt420-checksum-decrqcra-one-cell-changes-sum), [2026-11-16T000828Z-c5c4](../../../../results/xterm-520/run-2026-11-16T000828Z.lisp.card.md#dec-vt420-checksum-decrqcra-one-cell-changes-sum), [2026-11-15T221843Z-5be0](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt420-checksum-decrqcra-one-cell-changes-sum)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt520.card.md#dec-vt420-checksum-decrqcra-one-cell-changes-sum"><img src="../../../../results/media/88/881e442b89b37cd5148f5665f4c37a63e7f7e21290d387a8b449a5fb274b8cce.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/dec-vt520.card.md#dec-vt420-checksum-decrqcra-one-cell-changes-sum)<br><sub>Earlier runs: [2026-11-16T001917Z-a7db](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt420-checksum-decrqcra-one-cell-changes-sum), [2026-11-16T001211Z-c888](../../../../results/xterm-525/run-2026-11-16T001210Z.lisp.card.md#dec-vt420-checksum-decrqcra-one-cell-changes-sum), [2026-11-15T221942Z-ea3b](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt420-checksum-decrqcra-one-cell-changes-sum)</sub> | DEC VT520 / VT525 (DEC Level 5) | 🔒 refused-by-policy | <a href="../../../../results/xterm-525/dec-vt520.card.md#dec-vt420-checksum-decrqcra-one-cell-changes-sum"><img src="../../../../results/media/37/37c2b1a82b4074ecfd9b4b347c905a0ad75550a5e9e90906dfea464473bad5c5.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [VT420 Programmer Reference Manual EK-VT420-RM.002](https://vt100.net/mirror/mds-199909/cd3/term/vt420rm2.pdf), EK-VT420-RM.002, second edition, February 1992 — Chapter 12, Request Checksum of Rectangular Area (DECRQCRA), p. 243, and Checksum Report, p. 244
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, DECRQCRA, p. 5-179
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECRQCRA—Request Checksum of Rectangular Area

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt420/checksum/decrqcra-one-cell-changes-sum` · status Awaiting re-verification (recorded: verified-provisional) · origin dec-vt420 · home `dec-vt420` · sequences `DECRQCRA: CSI Pid;Pp;Pt;Pl;Pb;Pr* y`</sub>
