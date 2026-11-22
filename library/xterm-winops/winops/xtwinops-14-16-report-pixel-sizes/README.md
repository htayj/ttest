# Asking how big the text area and one character are in pixels

A program can ask how many pixels high and wide the text area is, and how big one character cell is. Programs that draw pictures in the terminal need these numbers to make an image line up with the text around it.

## What you should see

The terminal was asked two questions. For the size of the text area the line "Terminal answered:" must have the shape ESC \[ 4 ; height ; width t, and for the size of one character ESC \[ 6 ; height ; width t, as on the "Correct answer:" lines. The numbers depend on the font; for the 6 by 13 pixel font xterm uses on ttest's virtual display they are 312 by 480 and 13 by 6, and the text area is 24 rows times the character height and 80 columns times its width. A reply starting with another number, or "(no answer)", is a failure.

## The original

![Asking how big the text area and one character are in pixels as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T222042Z-aef4`, 2026-11-15T22:20:42Z, test `xterm-winops/winops/xtwinops-14-16-report-pixel-sizes#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. The pixel-size report began in Sun's SunView shelltool (14) and xterm added the character-cell report (16); xterm is the reference implementation here and the picture is xterm's own window.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes)<br><sub>Earlier runs: [2026-11-15T222055Z-ee70](../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes), [2026-11-15T200418Z-1f4e](../../../../results/ghostty-vt/run-2026-11-15T200417Z.lisp.card.md)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | 🚫 unsupported | <a href="../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/xterm-winops/winops/xtwinops-14-16-report-pixel-sizes--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/xterm-winops/winops/xtwinops-14-16-report-pixel-sizes--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/xterm-winops/winops/xtwinops-14-16-report-pixel-sizes--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T194420Z.lisp.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes) | XTWINOPS window manipulation (CSI Ps;Ps;Ps t) | 🚫 unsupported | <a href="../../../../results/ghostty-vt/run-2026-11-15T194420Z.lisp.evidence/xterm-winops/winops/xtwinops-14-16-report-pixel-sizes--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-15T194420Z.lisp.evidence/xterm-winops/winops/xtwinops-14-16-report-pixel-sizes--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T194420Z.lisp.evidence/xterm-winops/winops/xtwinops-14-16-report-pixel-sizes--demo.txt) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes)<br><sub>Earlier runs: [2026-11-16T011432Z-47b7](../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes), [2026-11-15T200405Z-a330](../../../../results/xterm-420/run-2026-11-15T200405Z.lisp.card.md)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-420/pairs/2026-11-21T131619Z-5e6f/run.lisp.evidence/2026-11-21T131619Z-5e6f/1/131/captures/xterm-winops-winops-xtwinops-14-16-report-pixel-sizes--demo.png"><img src="../../../../results/xterm-420/pairs/2026-11-21T131619Z-5e6f/run.lisp.evidence/2026-11-21T131619Z-5e6f/1/131/captures/xterm-winops-winops-xtwinops-14-16-report-pixel-sizes--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T194419Z.lisp.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes) | XTWINOPS window manipulation (CSI Ps;Ps;Ps t) | ✅ pass | <a href="../../../../results/xterm-420/run-2026-11-15T194419Z.lisp.evidence/xterm-winops/winops/xtwinops-14-16-report-pixel-sizes--demo.png"><img src="../../../../results/xterm-420/run-2026-11-15T194419Z.lisp.evidence/xterm-winops/winops/xtwinops-14-16-report-pixel-sizes--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes) | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.evidence/xterm-winops/winops/xtwinops-14-16-report-pixel-sizes--demo.png"><img src="../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.evidence/xterm-winops/winops/xtwinops-14-16-report-pixel-sizes--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI, CSI Ps ; Ps ; Ps t, Window manipulation (XTWINOPS), Ps = 1 4, Report xterm text area size in pixels
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI, CSI Ps ; Ps ; Ps t, Window manipulation (XTWINOPS), Ps = 1 6, Report xterm character cell size in pixels

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm-winops/winops/xtwinops-14-16-report-pixel-sizes` · status verified-provisional · origin sunview-shelltool · home `xterm-winops` · sequences `XTWINOPS: CSI 14 t`, `XTWINOPS: CSI 16 t`</sub>
