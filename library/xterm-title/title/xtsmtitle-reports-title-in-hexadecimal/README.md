# Getting the window title back as hexadecimal digits

A window title can contain characters that would confuse a program reading the terminal's reply, or that a shell script cannot handle. A program can therefore ask the terminal to spell the title as hexadecimal digits when it reports it, and switch that off again afterwards.

## What you should see

The title was set to abc. With the hexadecimal setting on, asking for the title must give ESC \] l 6 1 6 2 6 3 ESC \\ (61, 62 and 63 are the codes of a, b and c); with it off again, ESC \] l a b c ESC \\. Each "Terminal answered:" line must match the "Correct answer:" line above it. Plain abc in the first answer means the setting was ignored; "(no answer)" means the terminal does not report its title.

## The original

![Getting the window title back as hexadecimal digits as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T222105Z-2399`, 2026-11-15T22:21:05Z, test `xterm-title/title/xtsmtitle-reports-title-in-hexadecimal#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where the title modes come from, so it is the reference itself; the picture shows xterm's text area only, so the titles appear only as the terminal's answers.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal)<br><sub>Earlier runs: [2026-11-15T222055Z-ee70](../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal), [2026-11-15T200418Z-1f4e](../../../../results/ghostty-vt/run-2026-11-15T200417Z.lisp.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | 🚫 unsupported | <a href="../../../../results/ghostty-vt/xterm.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal"><img src="../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/xterm-title/title/xtsmtitle-reports-title-in-hexadecimal--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/xterm-title/title/xtsmtitle-reports-title-in-hexadecimal--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal)<br><sub>Earlier runs: [2026-11-15T222107Z-2d04](../../../../results/ghostty-vt/run-2026-11-15T222106Z.lisp.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal)</sub> | XTerm window and icon titles (OSC 0/1/2, title stack, title modes) | 🚫 unsupported | <a href="../../../../results/ghostty-vt/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal"><img src="../../../../results/ghostty-vt/references/2026-11-19T004403Z-cb07/xterm-title.lisp.evidence/xterm-title/title/xtsmtitle-reports-title-in-hexadecimal--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004403Z-cb07/xterm-title.lisp.evidence/xterm-title/title/xtsmtitle-reports-title-in-hexadecimal--demo.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal)<br><sub>Earlier runs: [2026-11-20T225630Z-0b22](../../../../results/xterm/pairs/2026-11-20T225630Z-0b22/run.lisp.card.md), [2026-11-18T224619Z-d5a8](../../../../results/xterm/pairs/2026-11-18T224619Z-d5a8/run.lisp.card.md), [2026-11-17T003617Z-ac90](../../../../results/xterm/pairs/2026-11-17T003617Z-ac90/xterm-lowmem-ratchet.lisp.card.md), [2026-11-16T232723Z-5bc6](../../../../results/xterm/pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.card.md)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm/xterm.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal"><img src="../../../../results/xterm/pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/111/captures/xterm-title-title-xtsmtitle-reports-title-in-hexadecimal--demo.png" alt="screenshot demo" width="240"></a> |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) | xterm, the terminal (default VT420 personality plus its own extensions) | ✅ pass | <a href="../../../../results/xterm/xterm-terminal.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal"><img src="../../../../results/xterm/pairs/2026-11-28T173431Z-7f5b/run.lisp.evidence/2026-11-28T173431Z-7f5b/1/33/captures/xterm-title-title-xtsmtitle-reports-title-in-hexadecimal--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal)<br><sub>Earlier runs: [2026-11-16T011432Z-47b7](../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal), [2026-11-15T222042Z-aef4](../../../../results/xterm-420/run-2026-11-15T222042Z.lisp.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal), [2026-11-15T200405Z-a330](../../../../results/xterm-420/run-2026-11-15T200405Z.lisp.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-420/xterm.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal"><img src="../../../../results/xterm-420/pairs/2026-11-21T131619Z-5e6f/run.lisp.evidence/2026-11-21T131619Z-5e6f/1/111/captures/xterm-title-title-xtsmtitle-reports-title-in-hexadecimal--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal)<br><sub>Earlier runs: [2026-11-15T222105Z-2399](../../../../results/xterm-420/run-2026-11-15T222105Z.lisp.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal)</sub> | XTerm window and icon titles (OSC 0/1/2, title stack, title modes) | ✅ pass | <a href="../../../../results/xterm-420/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal"><img src="../../../../results/xterm-420/pairs/2026-11-21T140054Z-13ea/run.lisp.evidence/2026-11-21T140054Z-13ea/1/10/captures/xterm-title-title-xtsmtitle-reports-title-in-hexadecimal--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/xterm.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-520/xterm.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal"><img src="../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.evidence/xterm-title/title/xtsmtitle-reports-title-in-hexadecimal--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-420--xterm-title](../../../../results/matrix/xterm-420--xterm-title.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI, CSI &gt; Pm t, Set one or more features of the title modes (XTSMTITLE), Ps = 1, Query window/icon labels using hexadecimal
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI, CSI &gt; Pm T, Reset title mode features to default value (XTRMTITLE)
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Device-Control functions, DCS $ q Pt ST, Request Status String (DECRQSS), &gt; Pm t -&gt; XTSMTITLE (xterm)
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Title Modes

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm-title/title/xtsmtitle-reports-title-in-hexadecimal` · status Awaiting re-verification (recorded: verified) · origin xterm · home `xterm-title` · sequences `XTSMTITLE: CSI >1 t`, `XTRMTITLE: CSI >1 T`, `XTWINOPS: CSI 21 t`</sub>
