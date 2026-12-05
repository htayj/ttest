# Imitating a VT100 does not change what the terminal says it is

A VT320 can be told to behave like the older VT100, so that old programs work on it. When asked what kind of terminal it is, it should still give its own identity, Level 3, because the answer describes what the terminal can do, not the mode it happens to be in; a program that wants the current mode asks a different question.

## What you should see

The terminal was told to behave like a VT100 and then asked what kind of device it is. The line "Terminal answered:" must start ESC \[ ? 6 3, like the correct answer above it; the numbers after 63 list optional features and may differ. An answer starting ESC \[ ? 1 ; or ESC \[ ? 6 1 means the terminal changed its identity with the mode; "(no answer)" means it did not reply.

## The original

![Imitating a VT100 does not change what the terminal says it is as the original showed it](exemplar.png)

Captured on **xterm acting as a VT320 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-320 412` · run `2026-11-15T221758Z-21b6`, 2026-11-15T22:17:58Z, test `dec-vt320/level/da1-keeps-level-three-after-decscl#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* Stand-in: no VT320 emulator is available, so this is xterm configured to identify as a VT320 (decTerminalID 320), not DEC VT320 firmware.

<a id="in-dec-vt420"></a>

## In DEC VT420 (DEC Level 4) <sub>`dec-vt420`</sub>

`dec-vt420` replaces this behaviour's tests and description for this standard.<sub> Status: Awaiting re-verification (recorded: verified-provisional)</sub>

**An older operating mode does not change the VT420's identity**

A VT420 can run programs written for older terminals without concealing which terminal it really is. Its identity answer should still start with 64 after selecting an older mode.

**What you should see:** After selecting VT100 mode, the terminal's answer starts with ESC \[ ? 6 4, like the correct answer above it. Numbers after 64 describe optional features and may differ.

![An older operating mode does not change the VT420's identity as the original showed it](in-dec-vt420/exemplar.png)

Captured on **xterm acting as a VT420 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-16T010513Z-efb6`, 2026-11-16T01:05:13Z, test `dec-vt320/level/da1-keeps-level-three-after-decscl#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* xterm configured as a VT420, not DEC firmware or hardware.

### How we know

Reviewed; the sources disagree.

### Sources

- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 4, DA, p. 18: device code is the highest supported level, not current operation
- [VT420 Programmer Reference Manual EK-VT420-RM.002](https://vt100.net/mirror/mds-199909/cd3/term/vt420rm2.pdf), EK-VT420-RM.002, second edition, February 1992 — Chapter 12, Primary DA, pp. 229-230
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI Ps c, response depends on decTerminalID

<a id="in-dec-vt520"></a>

## In DEC VT520 / VT525 (DEC Level 5) <sub>`dec-vt520`</sub>

`dec-vt520` replaces this behaviour's tests and description for this standard.<sub> Status: Awaiting re-verification (recorded: verified-provisional)</sub>

**Still identifying as a VT520 after switching to an older mode**

When a VT520 is told to behave like an older terminal, it still tells programs that ask what it is that it is a level 5 terminal. A program can therefore find out what the terminal really is, even after some other program has switched it into a compatibility mode.

**What you should see:** The terminal was switched to its level 1 (VT100) mode and then asked what kind of device it is. The line "Terminal answered:" must start with ESC \[ ? 6 5, as the "Correct answer:" line above it does; the numbers after 65 list optional features and may differ, and a long answer continues on the next line. A terminal that changes its identity with the level answers something else, for example ESC \[ ? 1 ; 2 c, the answer of a VT100.

![Still identifying as a VT520 after switching to an older mode as the original showed it](in-dec-vt520/exemplar.png)

Captured on **xterm acting as a VT520 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-520 412` · run `2026-11-15T221843Z-5be0`, 2026-11-15T22:18:43Z, test `dec-vt320/level/da1-keeps-level-three-after-decscl#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* Stand-in: no VT520 emulator is available, so this is xterm 412 configured to identify as a VT520 (decTerminalID 520), not DEC VT520 firmware.

### How we know

Documented: a cited passage states the rule.

- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 2 Terminal Mode, discussion of DECSCL; chapter 5 DA1, p. 5-9: “Changing conformance level changes how extensions are reported, not the VT520 level identifier: the primary service class remains 65.”

<sub>Audited 2026-11-27</sub>

### Sources

- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 2, 2.10.1 Emulation Mode, p. 2-33
- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 5, DA1—Primary Device Attributes, p. 5-9
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI Ps c, Send Device Attributes (Primary DA): the response depends on the decTerminalID resource setting

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt320.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)<br><sub>Earlier runs: [2026-11-16T173309Z-2432](../../../../results/ghostty-vt/references/2026-11-16T173309Z-2432/v7-ghostty-vt320.lisp), [2026-11-15T221839Z-690b](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl), [2026-11-15T221456Z-d481](../../../../results/ghostty-vt/run-2026-11-15T221456Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)</sub> | DEC VT320 (DEC Level 3) | ⏸️ blocked by another check | <a href="../../../../results/ghostty-vt/dec-vt320.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl"><img src="../../../../results/ghostty-vt/references/2026-11-19T004320Z-ea33/dec-vt320.lisp.evidence/dec-vt320/level/da1-keeps-level-three-after-decscl--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004320Z-ea33/dec-vt320.lisp.evidence/dec-vt320/level/da1-keeps-level-three-after-decscl--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)<br><sub>Earlier runs: [2026-11-16T173314Z-0951](../../../../results/ghostty-vt/references/2026-11-16T173314Z-0951/v7-ghostty-vt420.lisp), [2026-11-16T001526Z-a5a0](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl), [2026-11-16T000824Z-f3df](../../../../results/ghostty-vt/run-2026-11-16T000824Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl), [2026-11-15T220109Z-862f](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)</sub> | DEC VT420 (DEC Level 4) (scored by [its own version](#in-dec-vt420) above) | ⏸️ blocked by another check | <a href="../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl"><img src="../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7/dec-vt420.lisp.evidence/dec-vt320/level/da1-keeps-level-three-after-decscl--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7/dec-vt420.lisp.evidence/dec-vt320/level/da1-keeps-level-three-after-decscl--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)<br><sub>Earlier runs: [2026-11-16T173321Z-6927](../../../../results/ghostty-vt/references/2026-11-16T173321Z-6927/v7-ghostty-vt520.lisp), [2026-11-16T002257Z-2db1](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl), [2026-11-16T001548Z-4d60](../../../../results/ghostty-vt/run-2026-11-16T001548Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl), [2026-11-15T222038Z-4f40](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)</sub> | DEC VT520 / VT525 (DEC Level 5) (scored by [its own version](#in-dec-vt520) above) | ⏸️ blocked by another check | <a href="../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl"><img src="../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt320/level/da1-keeps-level-three-after-decscl--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt320/level/da1-keeps-level-three-after-decscl--demo.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | xterm, the terminal (default VT420 personality plus its own extensions) (scored by the [DEC VT420 (DEC Level 4) version](#in-dec-vt420) above) | ✅ pass | <a href="../../../../results/xterm/xterm-terminal.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl"><img src="../../../../results/xterm/pairs/2026-11-28T155715Z-d404/run.lisp.evidence/2026-11-28T155715Z-d404/1/41/captures/dec-vt320-level-da1-keeps-level-three-after-decscl--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT320](../../../../results/xterm-320/dec-vt320.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)<br><sub>Earlier runs: [2026-11-21T225858Z-1110](../../../../results/xterm-320/pairs/2026-11-21T225858Z-1110/run.lisp.card.md), [2026-11-16T012845Z-e80b](../../../../results/xterm-320/run-2026-11-16T012843Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl), [2026-11-15T221758Z-21b6](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)</sub> | DEC VT320 (DEC Level 3) | ✅ pass | <a href="../../../../results/xterm-320/dec-vt320.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl"><img src="../../../../results/xterm-320/pairs/2026-11-21T235138Z-7aed/run.lisp.evidence/2026-11-21T235138Z-7aed/1/19/captures/dec-vt320-level-da1-keeps-level-three-after-decscl--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/dec-vt320.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT320 (DEC Level 3) | ➖ not-applicable |  |
| [xterm acting as a VT420](../../../../results/xterm-420/dec-vt420.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)<br><sub>Earlier runs: [2026-11-22T032414Z-44f2](../../../../results/xterm-420/pairs/2026-11-22T032414Z-44f2/run.lisp.card.md), [2026-11-18T153357Z-f2fe](../../../../results/xterm-420/pairs/2026-11-18T153357Z-f2fe/run.lisp.card.md), [2026-11-18T152846Z-7186](../../../../results/xterm-420/pairs/2026-11-18T152846Z-7186/run.lisp.card.md), [2026-11-18T152339Z-36d3](../../../../results/xterm-420/pairs/2026-11-18T152339Z-36d3/run.lisp.card.md), [2026-11-16T010513Z-efb6](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl), [2026-11-16T001237Z-9dd1](../../../../results/xterm-420/run-2026-11-16T001237Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl), [2026-11-16T000534Z-d98e](../../../../results/xterm-420/run-2026-11-16T000534Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl), [2026-11-15T220018Z-2a5d](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)</sub> | DEC VT420 (DEC Level 4) (scored by [its own version](#in-dec-vt420) above) | ✅ pass | <a href="../../../../results/xterm-420/dec-vt420.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl"><img src="../../../../results/xterm-420/pairs/2026-11-22T042740Z-865a/run.lisp.evidence/2026-11-22T042740Z-865a/1/148/captures/dec-vt320-level-da1-keeps-level-three-after-decscl--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt320.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT320 (DEC Level 3) | ➖ not-applicable |  |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt420.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)<br><sub>Earlier runs: [2026-11-16T010846Z-62bc](../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)</sub> | DEC VT420 (DEC Level 4) (scored by [its own version](#in-dec-vt420) above) | ➖ not-applicable |  |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt520.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)<br><sub>Earlier runs: [2026-11-22T211236Z-b63d](../../../../results/xterm-520/pairs/2026-11-22T211236Z-b63d/run.lisp.card.md), [2026-11-18T172828Z-fc95](../../../../results/xterm-520/pairs/2026-11-18T172828Z-fc95/run.lisp.card.md), [2026-11-18T172327Z-bc79](../../../../results/xterm-520/pairs/2026-11-18T172327Z-bc79/run.lisp.card.md), [2026-11-18T171831Z-5209](../../../../results/xterm-520/pairs/2026-11-18T171831Z-5209/run.lisp.card.md), [2026-11-16T011025Z-2859](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl), [2026-11-16T001530Z-0040](../../../../results/xterm-520/run-2026-11-16T001530Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl), [2026-11-16T000828Z-c5c4](../../../../results/xterm-520/run-2026-11-16T000828Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl), [2026-11-15T221843Z-5be0](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)</sub> | DEC VT520 / VT525 (DEC Level 5) (scored by [its own version](#in-dec-vt520) above) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt520.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl"><img src="../../../../results/xterm-520/pairs/2026-11-22T222500Z-479a/run.lisp.evidence/2026-11-22T222500Z-479a/1/179/captures/dec-vt320-level-da1-keeps-level-three-after-decscl--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/dec-vt420.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT420 (DEC Level 4) (scored by [its own version](#in-dec-vt420) above) | ➖ not-applicable |  |
| [xterm acting as a colour VT525](../../../../results/xterm-525/dec-vt520.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)<br><sub>Earlier runs: [2026-11-18T192838Z-0123](../../../../results/xterm-525/pairs/2026-11-18T192838Z-0123/run.lisp.card.md), [2026-11-18T192317Z-a15f](../../../../results/xterm-525/pairs/2026-11-18T192317Z-a15f/run.lisp.card.md), [2026-11-18T191802Z-ff08](../../../../results/xterm-525/pairs/2026-11-18T191802Z-ff08/run.lisp.card.md), [2026-11-16T001917Z-a7db](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl), [2026-11-16T001211Z-c888](../../../../results/xterm-525/run-2026-11-16T001210Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl), [2026-11-15T221942Z-ea3b](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)</sub> | DEC VT520 / VT525 (DEC Level 5) (scored by [its own version](#in-dec-vt520) above) | ✅ pass | <a href="../../../../results/xterm-525/dec-vt520.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl"><img src="../../../../results/xterm-525/pairs/2026-11-22T233538Z-edf7/run.lisp.evidence/2026-11-22T233538Z-edf7/1/179/captures/dec-vt320-level-da1-keeps-level-three-after-decscl--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-320--dec-vt320](../../../../results/matrix/xterm-320--dec-vt320.md), [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt420](../../../../results/matrix/xterm-520--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt420](../../../../results/matrix/xterm-525--dec-vt420.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Reviewed; the sources disagree.

## Sources

- [VT330/VT340 Text Programming EK-VT3XX-TP-002](https://bitsavers.org/pdf/dec/terminal/vt340/EK-VT3XX-TP-002_VT330_VT340_Text_Programming_198805.pdf), EK-VT3XX-TP-002, May 1988 — Chapter 12, VT300 Reports, Primary DA, Terminal Response, p. 197 (Psc is the maximum operating level, regardless of the current one)
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 4 (EL-00070-04), DEVICE ATTRIBUTES (Primary) DA, pp. 17-18 (a Level 3 device operating at a lower level still responds 63)
- [Installing and Using the VT320 Video Terminal EK-VT320-UU-001](https://vt100.net/docs/vt320-uu/), EK-VT320-UU-001 — Appendix E, VT320 Programming Summary, 4 Emulating VT Series Terminals, Selecting an Operating Level (DECSCL)
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI Ps c

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt320/level/da1-keeps-level-three-after-decscl` · status Awaiting re-verification (recorded: verified-provisional) · origin dec-vt320 · home `dec-vt320` · sequences `DECSCL: CSI 61" p`, `DA: CSI c`</sub>
