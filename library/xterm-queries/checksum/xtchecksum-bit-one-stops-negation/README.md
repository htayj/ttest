# Switching how the screen checksum is worked out

A terminal can add up the character codes in a rectangle of the screen and report the total, a checksum that test programs use to check what is on the screen. By default xterm reports the total turned negative, as DEC's VT420 did; a program can ask for the plain total instead and switch back afterwards. Programs that compare checksums across terminals need to know which way the total is reported.

## What you should see

An A was written on row 15 and the terminal was asked three times for the checksum of that one cell. First the default, which must read ESC P 1 ! ~ F F B F ESC \\ (the negative total); then, after switching to the plain total, ESC P 2 ! ~ 0 0 4 1 ESC \\ (41 is the code of A); then, after switching back, ESC P 3 ! ~ F F B F ESC \\ again. Each "Terminal answered:" line must match the "Correct answer:" line above it. The same number in all three answers means the switch did nothing; "(no answer)" means the terminal does not report checksums at all.

## The original

![Switching how the screen checksum is worked out as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T222059Z-6ba1`, 2026-11-15T22:20:59Z, test `xterm-queries/checksum/xtchecksum-bit-one-stops-negation#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed, which xterm needs before it answers checksum requests. xterm is where this feature comes from, so it is the reference itself, not a stand-in; the picture is xterm's own window.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation)<br><sub>Earlier runs: [2026-11-15T222055Z-ee70](../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation), [2026-11-15T200418Z-1f4e](../../../../results/ghostty-vt/run-2026-11-15T200417Z.lisp.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | 🚫 unsupported | <a href="../../../../results/ghostty-vt/xterm.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation"><img src="../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/xterm-queries/checksum/xtchecksum-bit-one-stops-negation--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/xterm-queries/checksum/xtchecksum-bit-one-stops-negation--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm-queries.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation)<br><sub>Earlier runs: [2026-11-20T212655Z-e987](../../../../results/ghostty-vt/references/2026-11-20T212655Z-e987/run.lisp.card.md), [2026-11-15T222101Z-de55](../../../../results/ghostty-vt/run-2026-11-15T222101Z.lisp.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation)</sub> | XTerm identification and state queries (XTGETTCAP, XTVERSION, XTREPORTSGR, XTCHECKSUM) | 🚫 unsupported | <a href="../../../../results/ghostty-vt/xterm-queries.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation"><img src="../../../../results/ghostty-vt/references/2026-11-20T212707Z-ad6c/run.lisp.evidence/xterm-queries/checksum/xtchecksum-bit-one-stops-negation--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-20T212707Z-ad6c/run.lisp.evidence/xterm-queries/checksum/xtchecksum-bit-one-stops-negation--demo.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation)<br><sub>Earlier runs: [2026-11-20T225630Z-0b22](../../../../results/xterm/pairs/2026-11-20T225630Z-0b22/run.lisp.card.md), [2026-11-18T224619Z-d5a8](../../../../results/xterm/pairs/2026-11-18T224619Z-d5a8/run.lisp.card.md), [2026-11-17T003617Z-ac90](../../../../results/xterm/pairs/2026-11-17T003617Z-ac90/xterm-lowmem-ratchet.lisp.card.md), [2026-11-16T232723Z-5bc6](../../../../results/xterm/pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.card.md)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm/xterm.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation"><img src="../../../../results/xterm/pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/113/captures/xterm-queries-checksum-xtchecksum-bit-one-stops-negation--demo.png" alt="screenshot demo" width="240"></a> |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) | xterm, the terminal (default VT420 personality plus its own extensions) | ✅ pass | <a href="../../../../results/xterm/xterm-terminal.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation"><img src="../../../../results/xterm/pairs/2026-11-28T173431Z-7f5b/run.lisp.evidence/2026-11-28T173431Z-7f5b/1/35/captures/xterm-queries-checksum-xtchecksum-bit-one-stops-negation--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation)<br><sub>Earlier runs: [2026-11-16T011432Z-47b7](../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation), [2026-11-15T222042Z-aef4](../../../../results/xterm-420/run-2026-11-15T222042Z.lisp.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation), [2026-11-15T200405Z-a330](../../../../results/xterm-420/run-2026-11-15T200405Z.lisp.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-420/xterm.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation"><img src="../../../../results/xterm-420/pairs/2026-11-21T131619Z-5e6f/run.lisp.evidence/2026-11-21T131619Z-5e6f/1/113/captures/xterm-queries-checksum-xtchecksum-bit-one-stops-negation--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm-queries.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation)<br><sub>Earlier runs: [2026-11-15T222059Z-6ba1](../../../../results/xterm-420/run-2026-11-15T222059Z.lisp.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation)</sub> | XTerm identification and state queries (XTGETTCAP, XTVERSION, XTREPORTSGR, XTCHECKSUM) | ✅ pass | <a href="../../../../results/xterm-420/xterm-queries.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation"><img src="../../../../results/xterm-420/pairs/2026-11-21T135653Z-63eb/run.lisp.evidence/2026-11-21T135653Z-63eb/1/2/captures/xterm-queries-checksum-xtchecksum-bit-one-stops-negation--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/xterm.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-520/xterm.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation"><img src="../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.evidence/xterm-queries/checksum/xtchecksum-bit-one-stops-negation--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-420--xterm-queries](../../../../results/matrix/xterm-420--xterm-queries.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI, CSI Ps # y, Select checksum extension (XTCHECKSUM), bit 0 "do not negate the result"
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI, CSI Pi ; Pg ; Pt ; Pl ; Pb ; Pr \* y, Request Checksum of Rectangular Area (DECRQCRA)
- [xterm(1) manual page](https://invisible-island.net/xterm/manpage/xterm.html), XTerm Patch #412 source snapshot (2026-10-11) — RESOURCES, VT100 Widget Resources, checksumExtension

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm-queries/checksum/xtchecksum-bit-one-stops-negation` · status Awaiting re-verification (recorded: verified) · origin xterm · home `xterm-queries` · sequences `XTCHECKSUM: CSI Ps# y`</sub>
