# Clearing scrollback without clearing the screen

One line scrolls off the top of the screen. Before clearing scrollback, scrolling up shows it again. After clearing scrollback, the same scroll leaves the current page in place.

## What you should see

LIVE and GUARD stay on the screen after the clear. The caption shows the text pasted from the first row after scrolling up: LIVE, not the OLD line that was there before the clear.

## The original

No exemplar has been captured yet; it will come from **xterm acting as a VT420**.

*Caveat:* xterm on an owned virtual X display; the scrollback observer uses the window's scrolling and text selection bindings.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) | xterm, the terminal (default VT420 personality plus its own extensions) | ✅ pass | <a href="../../../../results/xterm/xterm-terminal.card.md#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines"><img src="../../../../results/xterm/pairs/2026-11-28T173431Z-7f5b/run.lisp.evidence/2026-11-28T173431Z-7f5b/1/22/captures/xterm-alt-screen-alt-screen-ed-three-erases-saved-lines--saved-line-cleared-viewport-after-clear.png" alt="screenshot saved-line-cleared" width="240"></a><br><a href="../../../../results/xterm/xterm-terminal.card.md#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines"><img src="../../../../results/xterm/pairs/2026-11-28T173431Z-7f5b/run.lisp.evidence/2026-11-28T173431Z-7f5b/1/23/captures/xterm-alt-screen-alt-screen-ed-three-erases-saved-lines--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI: ED, Ps = 3, Erase Saved Lines
- [xterm(1) manual page](https://invisible-island.net/xterm/manpage/xterm.html), XTerm Patch #412 source snapshot (2026-10-11) — Default Key Bindings: scroll-back, scroll-forw, select-start, select-end and insert-selection

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm-alt-screen/alt-screen/ed-three-erases-saved-lines` · status draft · origin xterm · home `xterm-alt-screen` · sequences `ED3: CSI 3 J`</sub>
