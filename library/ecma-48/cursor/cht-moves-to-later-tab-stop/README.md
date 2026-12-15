# Jumping forward several tab stops at once

Tab stops are columns the terminal remembers, like the stops on a typewriter. This code jumps the cursor forward over a given number of them in one step, which helps programs that lay text out in tab-aligned columns skip empty columns.

## What you should see

Tab stops were set at columns 10, 20, 30, 40 and 50, marked with | on row 6. On row 8, A was written after jumping 3 stops forward from column 1 and covers the dot under the stop at column 30. On row 12, B was written after a jump with no number given (meaning 1 stop) from column 1 and covers the dot under the stop at column 10. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the jump goes wrong, a dot stays visible and its letter lands under another stop or at the left edge.

## The original

![Jumping forward several tab stops at once as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T220435Z-1a8c`, 2026-11-15T22:04:35Z, test `ecma-48/cursor/cht-moves-to-later-tab-stop#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* No emulator of the DEC VT510, the first DEC terminal to offer this ECMA-48 function, is available, so xterm set up to identify as a VT420 stands in for it: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop)<br><sub>Earlier runs: [2026-11-16T173635Z-2759](../../../../results/ghostty-vt/references/2026-11-16T173635Z-2759.tar.zst), [2026-11-16T010749Z-b094](../../../../results/ghostty-vt/run-2026-11-16T010748Z.lisp.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop), [2026-11-15T235434Z-b97b](../../../../results/ghostty-vt/run-2026-11-15T235433Z.lisp.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop), [2026-11-15T221439Z-061f](../../../../results/ghostty-vt/run-2026-11-15T221439Z.lisp.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop), [2026-11-15T220431Z-e867](../../../../results/ghostty-vt/run-2026-11-15T220430Z.lisp.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop)</sub> | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | <a href="../../../../results/ghostty-vt/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop"><img src="../../../../results/media/0a/0aca4dcfc205c298a1c139e2a94ae88ba19bc53757724c0a8f4ae6eaef99c5d3.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/bf/bfef3ad5cd24d0d7a79b8cdf336c4b2efb6300346dcae64c3217e7f8edc539f2.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt520.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop)<br><sub>Earlier runs: [2026-11-16T173321Z-6927](../../../../results/ghostty-vt/references/2026-11-16T173321Z-6927.tar.zst), [2026-11-16T002257Z-2db1](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop), [2026-11-16T001548Z-4d60](../../../../results/ghostty-vt/run-2026-11-16T001548Z.lisp.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop), [2026-11-15T222038Z-4f40](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/ghostty-vt/dec-vt520.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop"><img src="../../../../results/media/0a/0aca4dcfc205c298a1c139e2a94ae88ba19bc53757724c0a8f4ae6eaef99c5d3.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/bf/bfef3ad5cd24d0d7a79b8cdf336c4b2efb6300346dcae64c3217e7f8edc539f2.txt) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop)<br><sub>Earlier runs: [2026-11-15T221320Z-7865](../../../../results/terminal-simulator-vt100/run-2026-11-15T221315Z.lisp.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop), [2026-11-15T220308Z-7f0d](../../../../results/terminal-simulator-vt100/run-2026-11-15T220303Z.lisp.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop)</sub> | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ❌ fail | <a href="../../../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop"><img src="../../../../results/media/fd/fddcdd240e3ff9f0a3a2681d1df50ff99ad2f507f2ac7f9ac0b27fde5b9f1257.png" alt="screenshot demo" width="240"></a> |
| [tmux inside xterm](../../../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ❌ fail | <a href="../../../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop"><img src="../../../../results/media/da/da5c5f334cdb2eead6303fa6e091648b859e1ca8a413dda4babedff6c1d9f86a.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT102](../../../../results/xterm-102/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | <a href="../../../../results/xterm-102/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop"><img src="../../../../results/media/f5/f5d5e23d645cb03d2ab1eee5a643b1ddd083d386fb25bd11380a030332747701.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT220](../../../../results/xterm-220/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | <a href="../../../../results/xterm-220/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop"><img src="../../../../results/media/f5/f5d5e23d645cb03d2ab1eee5a643b1ddd083d386fb25bd11380a030332747701.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT320](../../../../results/xterm-320/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | <a href="../../../../results/xterm-320/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop"><img src="../../../../results/media/fb/fb1b93795a02633b1d12345b91a85bfd0b3d2610dcedc3918e50ff9151e70833.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop)<br><sub>Earlier runs: [2026-11-16T011328Z-39f5](../../../../results/xterm-420/run-2026-11-16T011327Z.lisp.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop), [2026-11-15T235437Z-1484](../../../../results/xterm-420/run-2026-11-15T235437Z.lisp.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop), [2026-11-15T221443Z-9b26](../../../../results/xterm-420/run-2026-11-15T221443Z.lisp.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop), [2026-11-15T220435Z-1a8c](../../../../results/xterm-420/run-2026-11-15T220434Z.lisp.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop)</sub> | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | <a href="../../../../results/xterm-420/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop"><img src="../../../../results/media/cc/cca43a288fed6717885cf18de4b7d2f5f356b21eadea7ebaf67f9f53658566c8.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | <a href="../../../../results/xterm-520/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop"><img src="../../../../results/media/f5/f5d5e23d645cb03d2ab1eee5a643b1ddd083d386fb25bd11380a030332747701.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt520.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop)<br><sub>Earlier runs: [2026-11-22T211236Z-b63d](../../../../results/xterm-520/pairs/2026-11-22T211236Z-b63d.tar.zst), [2026-11-16T011025Z-2859](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop), [2026-11-16T001530Z-0040](../../../../results/xterm-520/run-2026-11-16T001530Z.lisp.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop), [2026-11-16T000828Z-c5c4](../../../../results/xterm-520/run-2026-11-16T000828Z.lisp.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop), [2026-11-15T221843Z-5be0](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt520.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop"><img src="../../../../results/media/cc/cca43a288fed6717885cf18de4b7d2f5f356b21eadea7ebaf67f9f53658566c8.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/dec-vt520.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop)<br><sub>Earlier runs: [2026-11-16T001917Z-a7db](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop), [2026-11-16T001211Z-c888](../../../../results/xterm-525/run-2026-11-16T001210Z.lisp.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop), [2026-11-15T221942Z-ea3b](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-525/dec-vt520.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop"><img src="../../../../results/media/cc/cca43a288fed6717885cf18de4b7d2f5f356b21eadea7ebaf67f9f53658566c8.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm-420--ecma-48](../../../../results/matrix/xterm-420--ecma-48.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Documented: a cited passage states the rule.

- [ECMA-48 Control Functions for Coded Character Sets](https://ecma-international.org/wp-content/uploads/ECMA-48_5th_edition_june_1991.pdf), 5th edition, June 1991 — §8.3.10, Cursor Forward Tabulation: “CHT moves to the indexed following character tab stop in the presentation component, with the parameter defaulting to one.”

<sub>Audited 2026-11-27</sub>

## Sources

- [ECMA-48 Control Functions for Coded Character Sets](https://ecma-international.org/wp-content/uploads/ECMA-48_5th_edition_june_1991.pdf), 5th edition, June 1991 — 8.3.10 CHT, p. 34
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — CHT—Cursor Horizontal Forward Tabulation
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI Ps I

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`ecma-48/cursor/cht-moves-to-later-tab-stop` · status Awaiting re-verification (recorded: verified-provisional) · origin ecma-48 · home `ecma-48` · sequences `CHT: CSI Pn I`</sub>
