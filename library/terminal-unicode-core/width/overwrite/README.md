# Moving back replaces a cluster instead of extending it

With the cluster switch on, an accented a is drawn and the cursor is moved back to its start. Printing B must replace that cluster rather than adding B to the old cluster. The scored check reads the stored cell, not just the cursor advance.

## What you should see

A single B should appear at row 10 column 10, below ruler position 0, without the old accent. The cursor should end at row 10 column 11.

## The original

No exemplar has been captured yet; it will come from **Ghostty GUI in an isolated X11 window**.

*Caveat:* Ghostty diagnostic cross-check only, not a Contour original. Mode 2027 must report set before on-mode semantics are measured. Glyph availability is not measured.

## How scored terminals did

No whole-standard score is shown for this behaviour.

Selected cold-run evidence: [alacritty--terminal-unicode-core](../../../../results/matrix/alacritty--terminal-unicode-core.md), [foot--terminal-unicode-core](../../../../results/matrix/foot--terminal-unicode-core.md), [ghostty--terminal-unicode-core](../../../../results/matrix/ghostty--terminal-unicode-core.md), [kitty--terminal-unicode-core](../../../../results/matrix/kitty--terminal-unicode-core.md), [st--terminal-unicode-core](../../../../results/matrix/st--terminal-unicode-core.md), [urxvt--terminal-unicode-core](../../../../results/matrix/urxvt--terminal-unicode-core.md), [wezterm--terminal-unicode-core](../../../../results/matrix/wezterm--terminal-unicode-core.md), [xterm--terminal-unicode-core](../../../../results/matrix/xterm--terminal-unicode-core.md), [xterm-102--terminal-unicode-core](../../../../results/matrix/xterm-102--terminal-unicode-core.md), [xterm-220--terminal-unicode-core](../../../../results/matrix/xterm-220--terminal-unicode-core.md), [xterm-220-udk--terminal-unicode-core](../../../../results/matrix/xterm-220-udk--terminal-unicode-core.md), [xterm-320--terminal-unicode-core](../../../../results/matrix/xterm-320--terminal-unicode-core.md), [xterm-420--terminal-unicode-core](../../../../results/matrix/xterm-420--terminal-unicode-core.md), [xterm-520--terminal-unicode-core](../../../../results/matrix/xterm-520--terminal-unicode-core.md), [xterm-525--terminal-unicode-core](../../../../results/matrix/xterm-525--terminal-unicode-core.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [terminal-unicode-core repository](https://github.com/contour-terminal/terminal-unicode-core/blob/64f53851ceab9a3cf08db4939bcaef75a0899573/spec/terminal-unicode-core.tex), 0.1.0 unreleased alpha; 64f53851ceab9a3cf08db4939bcaef75a0899573; redistribution licence unconfirmed — Semantics / Grapheme Cluster, overwrite after cursor movement

A verification status is the catalog's recorded assessment, not a freshness check. A historical run can still be linked even when its source has changed or the case needs to be tested again.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`terminal-unicode-core/width/overwrite` · status draft · origin contour · home `terminal-unicode-core` · sequences `?2027: CSI ?2027 h`</sub>
