# Writing mouse coordinates as decimal numbers

A left click at column 4, row 2 produces decimal button values 32 for press and 35 for release, followed by the column and row. This spelling originated in rxvt-unicode; xterm is an adoption cross-check.

## What you should see

Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

## The original

![Writing mouse coordinates as decimal numbers as the original showed it](exemplar.png)

Captured on **rxvt-unicode in an isolated X11 window**.

<details><summary>About this capture</summary>

- `urxvt 9.31` · run `2026-11-16T174014Z-f5e2`, 2026-11-16T17:40:14Z, test `xterm-mouse/events/urxvt-encodes-coordinates#demo`
- Capture environment recorded; paired-acquisition metadata is retained when available.

</details>

*Caveat:* Owned urxvt (rxvt-unicode) on a virtual X display with pinned US layout; two cold GUI captures of the originating implementation. Xterm captures are adoption cross-checks, not originals.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T194439Z.lisp.card.md#xterm-mouse-events-urxvt-encodes-coordinates)<br><sub>Earlier runs: [2026-11-16T171913Z-b42a](../../../../results/ghostty-vt/references/2026-11-16T171913Z-b42a/xterm-mouse-events-urxvt-encodes-coordinates-demo.lisp), [2026-11-16T171913Z-5318](../../../../results/ghostty-vt/references/2026-11-16T171913Z-5318/xterm-mouse-events-urxvt-encodes-coordinates-scored.lisp)</sub> | XTerm mouse tracking (9, 1000-1007, 1015, 1016, alternate scroll) | ✅ pass | <a href="../../../../results/ghostty-vt/references/2026-11-20T211735Z-293a/run.lisp.evidence/xterm-mouse/events/urxvt-encodes-coordinates--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-20T211735Z-293a/run.lisp.evidence/xterm-mouse/events/urxvt-encodes-coordinates--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-20T211735Z-293a/run.lisp.evidence/xterm-mouse/events/urxvt-encodes-coordinates--demo.txt) |
| [rxvt-unicode in an isolated X11 window](../../../../results/urxvt/xterm-mouse.card.md#xterm-mouse-events-urxvt-encodes-coordinates)<br><sub>Earlier runs: [2026-11-17T084805Z-a1a5](../../../../results/urxvt/pairs/2026-11-17T084805Z-a1a5/urxvt-lowmem-xterm-mouse.lisp.card.md), [2026-11-16T174014Z-f5e2](../../../../results/urxvt/references/2026-11-16T174014Z-f5e2/urxvt-origin-demo-serial.lisp.card.md), [2026-11-16T173949Z-8171](../../../../results/urxvt/references/2026-11-16T173949Z-8171/urxvt-origin-scored-serial.lisp.card.md)</sub> | XTerm mouse tracking (9, 1000-1007, 1015, 1016, alternate scroll) | ✅ pass | <a href="../../../../results/urxvt/pairs/2026-11-20T222900Z-2d95/run.lisp.evidence/2026-11-20T222900Z-2d95/1/14/captures/xterm-mouse-events-urxvt-encodes-coordinates--demo.png"><img src="../../../../results/urxvt/pairs/2026-11-20T222900Z-2d95/run.lisp.evidence/2026-11-20T222900Z-2d95/1/14/captures/xterm-mouse-events-urxvt-encodes-coordinates--demo.png" alt="screenshot demo" width="240"></a> |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm.card.md#xterm-mouse-events-urxvt-encodes-coordinates)<br><sub>Earlier runs: [2026-11-20T225630Z-0b22](../../../../results/xterm/pairs/2026-11-20T225630Z-0b22/run.lisp.card.md), [2026-11-17T003617Z-ac90](../../../../results/xterm/pairs/2026-11-17T003617Z-ac90/xterm-lowmem-ratchet.lisp.card.md), [2026-11-16T232723Z-5bc6](../../../../results/xterm/pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.card.md)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm/pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/34/captures/xterm-mouse-events-urxvt-encodes-coordinates--demo.png"><img src="../../../../results/xterm/pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/34/captures/xterm-mouse-events-urxvt-encodes-coordinates--demo.png" alt="screenshot demo" width="240"></a> |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-mouse.card.md#xterm-mouse-events-urxvt-encodes-coordinates)<br><sub>Earlier runs: [2026-11-17T035027Z-c4bd](../../../../results/xterm/pairs/2026-11-17T035027Z-c4bd/xterm-lowmem-xterm-mouse.lisp.card.md), [2026-11-16T172207Z-c3ba](../../../../results/xterm/references/2026-11-16T172207Z-c3ba/xterm-xterm-mouse-serial.lisp.card.md)</sub> | XTerm mouse tracking (9, 1000-1007, 1015, 1016, alternate scroll) | ✅ pass | <a href="../../../../results/xterm/pairs/2026-11-21T000500Z-6519/run.lisp.evidence/2026-11-21T000500Z-6519/1/14/captures/xterm-mouse-events-urxvt-encodes-coordinates--demo.png"><img src="../../../../results/xterm/pairs/2026-11-21T000500Z-6519/run.lisp.evidence/2026-11-21T000500Z-6519/1/14/captures/xterm-mouse-events-urxvt-encodes-coordinates--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.card.md#xterm-mouse-events-urxvt-encodes-coordinates)<br><sub>Earlier runs: [2026-11-18T164059Z-d0ba](../../../../results/xterm-420/pairs/2026-11-18T164059Z-d0ba/run.lisp.card.md), [2026-11-18T164034Z-b0f6](../../../../results/xterm-420/pairs/2026-11-18T164034Z-b0f6/run.lisp.card.md)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-420/pairs/2026-11-21T130222Z-dc73/run.lisp.evidence/2026-11-21T130222Z-dc73/1/12/captures/xterm-mouse-events-urxvt-encodes-coordinates--demo.png"><img src="../../../../results/xterm-420/pairs/2026-11-21T130222Z-dc73/run.lisp.evidence/2026-11-21T130222Z-dc73/1/12/captures/xterm-mouse-events-urxvt-encodes-coordinates--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [alacritty--xterm-mouse](../../../../results/matrix/alacritty--xterm-mouse.md), [foot--xterm-mouse](../../../../results/matrix/foot--xterm-mouse.md), [ghostty--xterm-mouse](../../../../results/matrix/ghostty--xterm-mouse.md), [kitty--xterm-mouse](../../../../results/matrix/kitty--xterm-mouse.md), [st--xterm-mouse](../../../../results/matrix/st--xterm-mouse.md), [urxvt--xterm-mouse](../../../../results/matrix/urxvt--xterm-mouse.md), [wezterm--xterm-mouse](../../../../results/matrix/wezterm--xterm-mouse.md), [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm--xterm-mouse](../../../../results/matrix/xterm--xterm-mouse.md), [xterm-102--xterm-mouse](../../../../results/matrix/xterm-102--xterm-mouse.md), [xterm-220--xterm-mouse](../../../../results/matrix/xterm-220--xterm-mouse.md), [xterm-220-8bit--xterm-mouse](../../../../results/matrix/xterm-220-8bit--xterm-mouse.md), [xterm-220-udk--xterm-mouse](../../../../results/matrix/xterm-220-udk--xterm-mouse.md), [xterm-320--xterm-mouse](../../../../results/matrix/xterm-320--xterm-mouse.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-420--xterm-mouse](../../../../results/matrix/xterm-420--xterm-mouse.md), [xterm-520--xterm](../../../../results/matrix/xterm-520--xterm.md), [xterm-525--xterm](../../../../results/matrix/xterm-525--xterm.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Mouse Tracking, Extended coordinates, URXVT (1015)
- [rxvt(7) RXVT-UNICODE TECHNICAL REFERENCE](https://github.com/exg/rxvt-unicode/blob/master/doc/rxvt.7.pod), exg/rxvt-unicode mirror, last commit 2024-12-02 — Mouse Reporting, Mode 1015: decimal fields, button offset 32 only

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm-mouse/events/urxvt-encodes-coordinates` · status verified · origin rxvt-unicode · home `xterm-mouse` · sequences `?1000: CSI ?1000 h`, `?1015: CSI ?1015 h`</sub>
