# Setting the window title and the icon name together

Besides the window title, a terminal keeps a second, shorter name for when the window is shown as an icon or in a task list. The most common way programs set a title sets both names at once, and shells use it on every prompt, so a terminal that sets only one of them shows stale text in the other place.

## What you should see

Both names were set to ttest-both in one go, then the terminal was asked for each. For the icon name the line "Terminal answered:" must read ESC \] L t t e s t - b o t h ESC \\ (capital L), and for the window title ESC \] l t t e s t - b o t h ESC \\ (small l), each matching the "Correct answer:" line above it. A different name on either line means only one of the two was set; "(no answer)" means the terminal does not report the name.

## The original

![Setting the window title and the icon name together as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T222105Z-2399`, 2026-11-15T22:21:05Z, test `xterm-title/title/osc-zero-sets-title-and-icon-label#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed, which xterm needs before it reports its titles. Setting both names at once began in CDE dtterm; xterm is the reference implementation here. The picture shows xterm's text area only, so the names appear only as the terminal's answers.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) | XTerm extensions (xterm-originated control functions, modes and protocols) | 🚫 unsupported | <a href="../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.evidence/xterm-title/title/osc-zero-sets-title-and-icon-label--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.evidence/xterm-title/title/osc-zero-sets-title-and-icon-label--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.evidence/xterm-title/title/osc-zero-sets-title-and-icon-label--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T222106Z.lisp.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label)<br><sub>Earlier runs: [2026-11-15T222107Z-2d04](../../../../results/ghostty-vt/run-2026-11-15T222106Z.lisp.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label)</sub> | XTerm window and icon titles (OSC 0/1/2, title stack, title modes) | 🚫 unsupported | <a href="../../../../results/ghostty-vt/references/2026-11-19T004403Z-cb07/xterm-title.lisp.evidence/xterm-title/title/osc-zero-sets-title-and-icon-label--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004403Z-cb07/xterm-title.lisp.evidence/xterm-title/title/osc-zero-sets-title-and-icon-label--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004403Z-cb07/xterm-title.lisp.evidence/xterm-title/title/osc-zero-sets-title-and-icon-label--demo.txt) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.evidence/xterm-title/title/osc-zero-sets-title-and-icon-label--demo.png"><img src="../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.evidence/xterm-title/title/osc-zero-sets-title-and-icon-label--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T222105Z.lisp.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label)<br><sub>Earlier runs: [2026-11-15T222105Z-2399](../../../../results/xterm-420/run-2026-11-15T222105Z.lisp.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label)</sub> | XTerm window and icon titles (OSC 0/1/2, title stack, title modes) | ✅ pass | <a href="../../../../results/xterm-420/pairs/2026-11-21T140054Z-13ea/run.lisp.evidence/2026-11-21T140054Z-13ea/1/5/captures/xterm-title-title-osc-zero-sets-title-and-icon-label--demo.png"><img src="../../../../results/xterm-420/pairs/2026-11-21T140054Z-13ea/run.lisp.evidence/2026-11-21T140054Z-13ea/1/5/captures/xterm-title-title-osc-zero-sets-title-and-icon-label--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.evidence/xterm-title/title/osc-zero-sets-title-and-icon-label--demo.png"><img src="../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.evidence/xterm-title/title/osc-zero-sets-title-and-icon-label--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-420--xterm-title](../../../../results/matrix/xterm-420--xterm-title.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Operating System Commands, OSC Ps ; Pt ST, Ps = 0, Change Icon Name and Window Title to Pt
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI, CSI Ps ; Ps ; Ps t, Window manipulation (XTWINOPS), Ps = 2 0, Report xterm window's icon label; Ps = 2 1, Report xterm window's title

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm-title/title/osc-zero-sets-title-and-icon-label` · status verified-provisional · origin dtterm · home `xterm-title` · sequences `OSC 0;Pt ST`, `XTWINOPS: CSI 20 t`, `XTWINOPS: CSI 21 t`</sub>
