# The cluster switch reports off after disabling

The program changes the cluster switch, asks the terminal for its state, and displays the answer. This tests the switch report, not any text-rendering promise while the switch is off.

## What you should see

The Observed state line should say ?2027 is reset (2).

## The original

No exemplar has been captured yet; it will come from **Ghostty GUI in an isolated X11 window**.

*Caveat:* Ghostty diagnostic cross-check only, not a Contour original. This illustration checks mode-state reporting, not the wcwidth numerical algorithm.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [Ghostty GUI in an isolated X11 window](../../../../results/ghostty/terminal-unicode-core.card.md#terminal-unicode-core-width-disable) | Terminal Unicode Core (DEC mode 2027 grapheme clustering) | ✅ pass | <a href="../../../../results/ghostty/references/2026-11-16T172157Z-beac/ghostty-core-final.lisp.evidence/2026-11-16T172157Z-beac/1/4/captures/terminal-unicode-core-width-disable--demo.png"><img src="../../../../results/ghostty/references/2026-11-16T172157Z-beac/ghostty-core-final.lisp.evidence/2026-11-16T172157Z-beac/1/4/captures/terminal-unicode-core-width-disable--demo.png" alt="screenshot demo" width="240"></a> |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/terminal-unicode-core.card.md#terminal-unicode-core-width-disable)<br><sub>Earlier runs: [2026-11-16T172357Z-71f7](../../../../results/ghostty-vt/references/2026-11-16T172357Z-71f7/ghostty-vt-core-final.lisp)</sub> | Terminal Unicode Core (DEC mode 2027 grapheme clustering) | ✅ pass | <a href="../../../../results/ghostty-vt/references/2026-11-20T204953Z-ca65/run.lisp.evidence/terminal-unicode-core/width/disable--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-20T204953Z-ca65/run.lisp.evidence/terminal-unicode-core/width/disable--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-20T204953Z-ca65/run.lisp.evidence/terminal-unicode-core/width/disable--demo.txt) |
| [kitty in an isolated X11 window](../../../../results/kitty/terminal-unicode-core.card.md#terminal-unicode-core-width-disable) | Terminal Unicode Core (DEC mode 2027 grapheme clustering) | ❌ fail | <a href="../../../../results/kitty/references/2026-11-16T172615Z-6ce9/kitty-core-final.lisp.evidence/2026-11-16T172615Z-6ce9/1/4/captures/terminal-unicode-core-width-disable--demo.png"><img src="../../../../results/kitty/references/2026-11-16T172615Z-6ce9/kitty-core-final.lisp.evidence/2026-11-16T172615Z-6ce9/1/4/captures/terminal-unicode-core-width-disable--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [alacritty--terminal-unicode-core](../../../../results/matrix/alacritty--terminal-unicode-core.md), [foot--terminal-unicode-core](../../../../results/matrix/foot--terminal-unicode-core.md), [ghostty--terminal-unicode-core](../../../../results/matrix/ghostty--terminal-unicode-core.md), [kitty--terminal-unicode-core](../../../../results/matrix/kitty--terminal-unicode-core.md), [st--terminal-unicode-core](../../../../results/matrix/st--terminal-unicode-core.md), [urxvt--terminal-unicode-core](../../../../results/matrix/urxvt--terminal-unicode-core.md), [wezterm--terminal-unicode-core](../../../../results/matrix/wezterm--terminal-unicode-core.md), [xterm--terminal-unicode-core](../../../../results/matrix/xterm--terminal-unicode-core.md), [xterm-102--terminal-unicode-core](../../../../results/matrix/xterm-102--terminal-unicode-core.md), [xterm-220--terminal-unicode-core](../../../../results/matrix/xterm-220--terminal-unicode-core.md), [xterm-220-udk--terminal-unicode-core](../../../../results/matrix/xterm-220-udk--terminal-unicode-core.md), [xterm-320--terminal-unicode-core](../../../../results/matrix/xterm-320--terminal-unicode-core.md), [xterm-420--terminal-unicode-core](../../../../results/matrix/xterm-420--terminal-unicode-core.md), [xterm-520--terminal-unicode-core](../../../../results/matrix/xterm-520--terminal-unicode-core.md), [xterm-525--terminal-unicode-core](../../../../results/matrix/xterm-525--terminal-unicode-core.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [terminal-unicode-core repository](https://github.com/contour-terminal/terminal-unicode-core/blob/64f53851ceab9a3cf08db4939bcaef75a0899573/spec/terminal-unicode-core.tex), 0.1.0 unreleased alpha; 64f53851ceab9a3cf08db4939bcaef75a0899573; redistribution licence unconfirmed — Mode Switching; Feature and Mode State Detection

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`terminal-unicode-core/width/disable` · status draft · origin contour · home `terminal-unicode-core` · sequences `?2027: CSI ?2027 h`, `?2027: CSI ?2027 l`</sub>
