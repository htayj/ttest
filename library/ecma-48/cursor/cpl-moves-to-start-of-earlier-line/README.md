# Moving the cursor to the start of an earlier row

A program can move the cursor up a given number of rows and back to the left edge in one step. Programs that redraw a few lines of status output use it to go back to the start of the first of those lines.

## What you should see

A was written after moving 3 rows up from row 11, column 40 and covers the dot at the start of row 8. B was written after the same move with no number given (meaning 1 row) from row 14, column 40, and covers the dot at the start of row 13. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 1". When the move goes wrong, a dot stays visible and its letter lands elsewhere, often in column 40.

## The original

![Moving the cursor to the start of an earlier row as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T220435Z-1a8c`, 2026-11-15T22:04:35Z, test `ecma-48/cursor/cpl-moves-to-start-of-earlier-line#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* No emulator of the DEC VT510, the first DEC terminal to offer this ECMA-48 function, is available, so xterm set up to identify as a VT420 stands in for it: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T010748Z.lisp.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line)<br><sub>Earlier runs: [2026-11-16T010749Z-b094](../../../../results/ghostty-vt/run-2026-11-16T010748Z.lisp.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line), [2026-11-15T220431Z-e867](../../../../results/ghostty-vt/run-2026-11-15T220430Z.lisp.card.md)</sub> | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | <a href="../../../../results/ghostty-vt/references/2026-11-19T004342Z-8b35/ecma-48.lisp.evidence/ecma-48/cursor/cpl-moves-to-start-of-earlier-line--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004342Z-8b35/ecma-48.lisp.evidence/ecma-48/cursor/cpl-moves-to-start-of-earlier-line--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004342Z-8b35/ecma-48.lisp.evidence/ecma-48/cursor/cpl-moves-to-start-of-earlier-line--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/ecma-48/cursor/cpl-moves-to-start-of-earlier-line--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/ecma-48/cursor/cpl-moves-to-start-of-earlier-line--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/ecma-48/cursor/cpl-moves-to-start-of-earlier-line--demo.txt) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-2026-11-15T235152Z.lisp.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line)<br><sub>Earlier runs: [2026-11-15T220308Z-7f0d](../../../../results/terminal-simulator-vt100/run-2026-11-15T220303Z.lisp.card.md)</sub> | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ❌ fail | <a href="../../../../results/terminal-simulator-vt100/run-2026-11-15T235152Z.lisp.evidence/ecma-48/cursor/cpl-moves-to-start-of-earlier-line--demo.png"><img src="../../../../results/terminal-simulator-vt100/run-2026-11-15T235152Z.lisp.evidence/ecma-48/cursor/cpl-moves-to-start-of-earlier-line--demo.png" alt="screenshot demo" width="240"></a> |
| [tmux inside xterm](../../../../results/tmux-in-xterm/run-2026-11-16T011021Z.lisp.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | <a href="../../../../results/tmux-in-xterm/run-2026-11-16T011021Z.lisp.evidence/ecma-48/cursor/cpl-moves-to-start-of-earlier-line--demo.png"><img src="../../../../results/tmux-in-xterm/run-2026-11-16T011021Z.lisp.evidence/ecma-48/cursor/cpl-moves-to-start-of-earlier-line--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-16T010647Z.lisp.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | <a href="../../../../results/xterm-102/run-2026-11-16T010647Z.lisp.evidence/ecma-48/cursor/cpl-moves-to-start-of-earlier-line--demo.png"><img src="../../../../results/xterm-102/run-2026-11-16T010647Z.lisp.evidence/ecma-48/cursor/cpl-moves-to-start-of-earlier-line--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT220](../../../../results/xterm-220/run-2026-11-16T011127Z.lisp.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | <a href="../../../../results/xterm-220/run-2026-11-16T011127Z.lisp.evidence/ecma-48/cursor/cpl-moves-to-start-of-earlier-line--demo.png"><img src="../../../../results/xterm-220/run-2026-11-16T011127Z.lisp.evidence/ecma-48/cursor/cpl-moves-to-start-of-earlier-line--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-16T013407Z.lisp.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | <a href="../../../../results/xterm-320/run-2026-11-16T013407Z.lisp.evidence/ecma-48/cursor/cpl-moves-to-start-of-earlier-line--demo.png"><img src="../../../../results/xterm-320/run-2026-11-16T013407Z.lisp.evidence/ecma-48/cursor/cpl-moves-to-start-of-earlier-line--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T011327Z.lisp.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line)<br><sub>Earlier runs: [2026-11-16T011328Z-39f5](../../../../results/xterm-420/run-2026-11-16T011327Z.lisp.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line), [2026-11-15T220435Z-1a8c](../../../../results/xterm-420/run-2026-11-15T220434Z.lisp.card.md)</sub> | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | <a href="../../../../results/xterm-420/pairs/2026-11-21T124028Z-8a39/run.lisp.evidence/2026-11-21T124028Z-8a39/1/53/captures/ecma-48-cursor-cpl-moves-to-start-of-earlier-line--demo.png"><img src="../../../../results/xterm-420/pairs/2026-11-21T124028Z-8a39/run.lisp.evidence/2026-11-21T124028Z-8a39/1/53/captures/ecma-48-cursor-cpl-moves-to-start-of-earlier-line--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011656Z.lisp.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | <a href="../../../../results/xterm-520/run-2026-11-16T011656Z.lisp.evidence/ecma-48/cursor/cpl-moves-to-start-of-earlier-line--demo.png"><img src="../../../../results/xterm-520/run-2026-11-16T011656Z.lisp.evidence/ecma-48/cursor/cpl-moves-to-start-of-earlier-line--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.evidence/ecma-48/cursor/cpl-moves-to-start-of-earlier-line--demo.png"><img src="../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.evidence/ecma-48/cursor/cpl-moves-to-start-of-earlier-line--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/ecma-48/cursor/cpl-moves-to-start-of-earlier-line--demo.png"><img src="../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/ecma-48/cursor/cpl-moves-to-start-of-earlier-line--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm-420--ecma-48](../../../../results/matrix/xterm-420--ecma-48.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [ECMA-48 Control Functions for Coded Character Sets](https://ecma-international.org/wp-content/uploads/ECMA-48_5th_edition_june_1991.pdf), 5th edition, June 1991 — 8.3.13 CPL, p. 35
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — CPL—Cursor Previous Line
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI Ps F

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`ecma-48/cursor/cpl-moves-to-start-of-earlier-line` · status verified-provisional · origin ecma-48 · home `ecma-48` · sequences `CPL: CSI Pn F`</sub>
