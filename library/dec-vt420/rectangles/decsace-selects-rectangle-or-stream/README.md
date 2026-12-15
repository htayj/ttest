# Highlighting a rectangle or a run of text

When a program highlights a block of text that is already on the screen, it can choose between an exact rectangle, as for a table column, and a run of text from one position to another that wraps from line to line, as for a selected passage of prose.

## What you should see

Two blocks of three rows of letters, the left one higher up than the right one. In the left block a rectangle in the middle, the same width on all three rows, is in reverse video. In the right block the reverse video starts in the middle of the first row, covers the whole second row, and stops in the middle of the third row, like a selected passage. If both blocks show a rectangle, or both a passage, the choice was ignored.

## The original

![Highlighting a rectangle or a run of text as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T220018Z-2a5d`, 2026-11-15T22:00:18Z, test `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream)<br><sub>Earlier runs: [2026-11-28T213734Z-792e](../../../../results/ghostty-vt/pairs/2026-11-28T213734Z-792e.tar.zst), [2026-11-19T004326Z-c3a7](../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7.tar.zst), [2026-11-16T173314Z-0951](../../../../results/ghostty-vt/references/2026-11-16T173314Z-0951.tar.zst), [2026-11-16T001526Z-a5a0](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream), [2026-11-16T000824Z-f3df](../../../../results/ghostty-vt/run-2026-11-16T000824Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream), [2026-11-15T220109Z-862f](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream)</sub> | DEC VT420 (DEC Level 4) | ❌ fail | <a href="../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream"><img src="../../../../results/media/47/4724f3e9aead7e6c2e553ba1d93b7d347da1fd85ae7203b9c2b52b0ec2f33e5f.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/8e/8e5e99e5a3b61ff717f6e695415fb8d960b1d12c2aa625393f3a2e430eaf8d9f.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream)<br><sub>Earlier runs: [2026-11-28T214012Z-7ed4](../../../../results/ghostty-vt/pairs/2026-11-28T214012Z-7ed4.tar.zst), [2026-11-19T004334Z-19fd](../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd.tar.zst), [2026-11-16T173321Z-6927](../../../../results/ghostty-vt/references/2026-11-16T173321Z-6927.tar.zst), [2026-11-16T002257Z-2db1](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream), [2026-11-16T001548Z-4d60](../../../../results/ghostty-vt/run-2026-11-16T001548Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream), [2026-11-15T222038Z-4f40](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream)</sub> | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | <a href="../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream"><img src="../../../../results/media/47/4724f3e9aead7e6c2e553ba1d93b7d347da1fd85ae7203b9c2b52b0ec2f33e5f.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/8e/8e5e99e5a3b61ff717f6e695415fb8d960b1d12c2aa625393f3a2e430eaf8d9f.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream)<br><sub>Earlier runs: [2026-11-28T155715Z-d404](../../../../results/xterm/pairs/2026-11-28T155715Z-d404.tar.zst)</sub> | xterm, the terminal (default VT420 personality plus its own extensions) | ✅ pass | <a href="../../../../results/xterm/xterm-terminal.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream"><img src="../../../../results/media/d6/d658c3bde80c2041b34fd0636fe5aa3b43bc999c79ae91e1b109bb53bf18a163.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/dec-vt420.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream)<br><sub>Earlier runs: [2026-11-22T042740Z-865a](../../../../results/xterm-420/pairs/2026-11-22T042740Z-865a.tar.zst), [2026-11-22T032414Z-44f2](../../../../results/xterm-420/pairs/2026-11-22T032414Z-44f2.tar.zst), [2026-11-16T010513Z-efb6](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream), [2026-11-16T001237Z-9dd1](../../../../results/xterm-420/run-2026-11-16T001237Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream), [2026-11-16T000534Z-d98e](../../../../results/xterm-420/run-2026-11-16T000534Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream), [2026-11-15T220018Z-2a5d](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream)</sub> | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/xterm-420/dec-vt420.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream"><img src="../../../../results/media/d6/d658c3bde80c2041b34fd0636fe5aa3b43bc999c79ae91e1b109bb53bf18a163.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt420.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream) | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt420.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream"><img src="../../../../results/media/87/87f0e38206b5ae5b3ed44439687b3c68ac5c0e5d9cda1c5c9defac5c85e323cd.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt520.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream)<br><sub>Earlier runs: [2026-11-22T222500Z-479a](../../../../results/xterm-520/pairs/2026-11-22T222500Z-479a.tar.zst), [2026-11-22T211236Z-b63d](../../../../results/xterm-520/pairs/2026-11-22T211236Z-b63d.tar.zst), [2026-11-16T011025Z-2859](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream), [2026-11-16T001530Z-0040](../../../../results/xterm-520/run-2026-11-16T001530Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream), [2026-11-16T000828Z-c5c4](../../../../results/xterm-520/run-2026-11-16T000828Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream), [2026-11-15T221843Z-5be0](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt520.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream"><img src="../../../../results/media/d6/d658c3bde80c2041b34fd0636fe5aa3b43bc999c79ae91e1b109bb53bf18a163.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/dec-vt520.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream)<br><sub>Earlier runs: [2026-11-22T233538Z-edf7](../../../../results/xterm-525/pairs/2026-11-22T233538Z-edf7.tar.zst), [2026-11-16T001917Z-a7db](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream), [2026-11-16T001211Z-c888](../../../../results/xterm-525/run-2026-11-16T001210Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream), [2026-11-15T221942Z-ea3b](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-525/dec-vt520.card.md#dec-vt420-rectangles-decsace-selects-rectangle-or-stream"><img src="../../../../results/media/d6/d658c3bde80c2041b34fd0636fe5aa3b43bc999c79ae91e1b109bb53bf18a163.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [ghostty-vt--dec-vt420](../../../../results/matrix/ghostty-vt--dec-vt420.md), [ghostty-vt--dec-vt520](../../../../results/matrix/ghostty-vt--dec-vt520.md), [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Documented: a cited passage states the rule.

- [VT420 Programmer Reference Manual EK-VT420-RM.002](https://vt100.net/mirror/mds-199909/cd3/term/vt420rm2.pdf), EK-VT420-RM.002, second edition, February 1992 — Chapter 9 DECSACE, DECCARA and DECRARA, pp. 166–167 and notes: “For attribute changes, 2 selects the whole rectangle; 0 or 1 selects occupied character positions in the stream between its endpoints.”

<sub>Audited 2026-11-27</sub>

## Sources

- [VT420 Programmer Reference Manual EK-VT420-RM.002](https://vt100.net/mirror/mds-199909/cd3/term/vt420rm2.pdf), EK-VT420-RM.002, second edition, February 1992 — Chapter 9, Select Attribute Change Extent (DECSACE), p. 166 to 167
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, DECSACE, p. 5-177 to 5-178
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECSACE—Select Attribute Change Extent
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI Ps \* x, Select Attribute Change Extent (DECSACE)

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt420/rectangles/decsace-selects-rectangle-or-stream` · status verified-provisional · origin dec-vt420 · home `dec-vt420` · sequences `DECSACE: CSI Ps* x`, `DECCARA: CSI Pt;Pl;Pb;Pr;Ps$ r`</sub>
