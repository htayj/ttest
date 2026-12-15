# Moving the cursor down (second form)

The standard has a second code for moving the cursor down a given number of rows in the same column. Some programs send it instead of the usual one, so a terminal has to understand both.

## What you should see

Two letters were written after moving down from row 8 with the second form: A, moved down 7 rows, covers the dot in row 15, and B, moved down with no number given (meaning 1 row), covers the dot in row 9. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the move goes wrong, a dot stays visible and its letter lands in another row.

## The original

![Moving the cursor down (second form) as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T220435Z-1a8c`, 2026-11-15T22:04:35Z, test `ecma-48/cursor/vpr-moves-cursor-down#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* No emulator of the DEC VT510, the first DEC terminal to offer this ECMA-48 function, is available, so xterm set up to identify as a VT420 stands in for it: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down)<br><sub>Earlier runs: [2026-11-16T173635Z-2759](../../../../results/ghostty-vt/references/2026-11-16T173635Z-2759.tar.zst), [2026-11-16T010749Z-b094](../../../../results/ghostty-vt/run-2026-11-16T010748Z.lisp.card.md#ecma-48-cursor-vpr-moves-cursor-down), [2026-11-15T235434Z-b97b](../../../../results/ghostty-vt/run-2026-11-15T235433Z.lisp.card.md#ecma-48-cursor-vpr-moves-cursor-down), [2026-11-15T221439Z-061f](../../../../results/ghostty-vt/run-2026-11-15T221439Z.lisp.card.md#ecma-48-cursor-vpr-moves-cursor-down), [2026-11-15T220431Z-e867](../../../../results/ghostty-vt/run-2026-11-15T220430Z.lisp.card.md#ecma-48-cursor-vpr-moves-cursor-down)</sub> | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | <a href="../../../../results/ghostty-vt/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down"><img src="../../../../results/media/9a/9a5adbdc1f0735dbdfa7af4f7de3e1c582efcadbb02082e993e3e8ff225211f0.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/05/05c47d5ad532362401703293f267d39113c69e724860a5b197d27dbc66fd97c8.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt520.card.md#ecma-48-cursor-vpr-moves-cursor-down)<br><sub>Earlier runs: [2026-11-16T173321Z-6927](../../../../results/ghostty-vt/references/2026-11-16T173321Z-6927.tar.zst), [2026-11-16T002257Z-2db1](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#ecma-48-cursor-vpr-moves-cursor-down), [2026-11-16T001548Z-4d60](../../../../results/ghostty-vt/run-2026-11-16T001548Z.lisp.card.md#ecma-48-cursor-vpr-moves-cursor-down), [2026-11-15T222038Z-4f40](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#ecma-48-cursor-vpr-moves-cursor-down)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/ghostty-vt/dec-vt520.card.md#ecma-48-cursor-vpr-moves-cursor-down"><img src="../../../../results/media/9a/9a5adbdc1f0735dbdfa7af4f7de3e1c582efcadbb02082e993e3e8ff225211f0.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/05/05c47d5ad532362401703293f267d39113c69e724860a5b197d27dbc66fd97c8.txt) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down)<br><sub>Earlier runs: [2026-11-15T221320Z-7865](../../../../results/terminal-simulator-vt100/run-2026-11-15T221315Z.lisp.card.md#ecma-48-cursor-vpr-moves-cursor-down), [2026-11-15T220308Z-7f0d](../../../../results/terminal-simulator-vt100/run-2026-11-15T220303Z.lisp.card.md#ecma-48-cursor-vpr-moves-cursor-down)</sub> | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ❌ fail | <a href="../../../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down"><img src="../../../../results/media/58/589154a04d7f558a138a1e27bc3ec2c20918dfabfaf10dba9d31e01f50c1efa1.png" alt="screenshot demo" width="240"></a> |
| [tmux inside xterm](../../../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ❌ fail | <a href="../../../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down"><img src="../../../../results/media/f3/f360cdcd80ec9e6e4ade87be091155fc1eac4d7769100788b6ed0d482b3d31a9.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT102](../../../../results/xterm-102/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | <a href="../../../../results/xterm-102/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down"><img src="../../../../results/media/ee/ee04f6b0a67fc45ad9f14d9fbaa31cc12bc3f0a705c862133b1f47a106e8b564.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT220](../../../../results/xterm-220/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | <a href="../../../../results/xterm-220/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down"><img src="../../../../results/media/ee/ee04f6b0a67fc45ad9f14d9fbaa31cc12bc3f0a705c862133b1f47a106e8b564.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT320](../../../../results/xterm-320/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | <a href="../../../../results/xterm-320/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down"><img src="../../../../results/media/ee/ee04f6b0a67fc45ad9f14d9fbaa31cc12bc3f0a705c862133b1f47a106e8b564.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down)<br><sub>Earlier runs: [2026-11-16T011328Z-39f5](../../../../results/xterm-420/run-2026-11-16T011327Z.lisp.card.md#ecma-48-cursor-vpr-moves-cursor-down), [2026-11-15T235437Z-1484](../../../../results/xterm-420/run-2026-11-15T235437Z.lisp.card.md#ecma-48-cursor-vpr-moves-cursor-down), [2026-11-15T221443Z-9b26](../../../../results/xterm-420/run-2026-11-15T221443Z.lisp.card.md#ecma-48-cursor-vpr-moves-cursor-down), [2026-11-15T220435Z-1a8c](../../../../results/xterm-420/run-2026-11-15T220434Z.lisp.card.md#ecma-48-cursor-vpr-moves-cursor-down)</sub> | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | <a href="../../../../results/xterm-420/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down"><img src="../../../../results/media/d6/d63290e658f845db0f6556e4d0261bfbbc2ccd16fffa7ee556f36203b7221dca.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | <a href="../../../../results/xterm-520/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down"><img src="../../../../results/media/64/640655ca5a3a81fe4e4b23fb71369583f11c321fc45a18914b7abbf5d3b64bba.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt520.card.md#ecma-48-cursor-vpr-moves-cursor-down)<br><sub>Earlier runs: [2026-11-22T211236Z-b63d](../../../../results/xterm-520/pairs/2026-11-22T211236Z-b63d.tar.zst), [2026-11-16T011025Z-2859](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#ecma-48-cursor-vpr-moves-cursor-down), [2026-11-16T001530Z-0040](../../../../results/xterm-520/run-2026-11-16T001530Z.lisp.card.md#ecma-48-cursor-vpr-moves-cursor-down), [2026-11-16T000828Z-c5c4](../../../../results/xterm-520/run-2026-11-16T000828Z.lisp.card.md#ecma-48-cursor-vpr-moves-cursor-down), [2026-11-15T221843Z-5be0](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#ecma-48-cursor-vpr-moves-cursor-down)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt520.card.md#ecma-48-cursor-vpr-moves-cursor-down"><img src="../../../../results/media/d6/d63290e658f845db0f6556e4d0261bfbbc2ccd16fffa7ee556f36203b7221dca.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/dec-vt520.card.md#ecma-48-cursor-vpr-moves-cursor-down)<br><sub>Earlier runs: [2026-11-16T001917Z-a7db](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#ecma-48-cursor-vpr-moves-cursor-down), [2026-11-16T001211Z-c888](../../../../results/xterm-525/run-2026-11-16T001210Z.lisp.card.md#ecma-48-cursor-vpr-moves-cursor-down), [2026-11-15T221942Z-ea3b](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#ecma-48-cursor-vpr-moves-cursor-down)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-525/dec-vt520.card.md#ecma-48-cursor-vpr-moves-cursor-down"><img src="../../../../results/media/d6/d63290e658f845db0f6556e4d0261bfbbc2ccd16fffa7ee556f36203b7221dca.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm-420--ecma-48](../../../../results/matrix/xterm-420--ecma-48.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [ECMA-48 Control Functions for Coded Character Sets](https://ecma-international.org/wp-content/uploads/ECMA-48_5th_edition_june_1991.pdf), 5th edition, June 1991 — 8.3.160 VPR, p. 74
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — VPR—Vertical Position Relative
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI Pm e

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`ecma-48/cursor/vpr-moves-cursor-down` · status Awaiting re-verification (recorded: verified-provisional) · origin ecma-48 · home `ecma-48` · sequences `VPR: CSI Pn e`</sub>
