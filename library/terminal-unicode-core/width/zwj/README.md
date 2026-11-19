# A joined emoji stays two cells wide

With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. Expected advance is the number of occupied cells; Observed advance reports how many cells the complete sample moved the cursor. The codepoint line identifies invisible selectors and joiners.

## What you should see

The sample begins under 0 on the ruler. Observed advance should equal Expected advance. Missing emoji artwork is not an advance failure.

## The original

No exemplar has been captured yet; it will come from **Ghostty GUI in an isolated X11 window**.

*Caveat:* Ghostty diagnostic cross-check only, not a Contour original. Mode 2027 must report set before on-mode semantics are measured. Glyph availability is not measured.

## How scored terminals did

No whole-standard score is shown for this behaviour.

Selected cold-run evidence: [alacritty--terminal-unicode-core](../../../../results/matrix/alacritty--terminal-unicode-core.md), [foot--terminal-unicode-core](../../../../results/matrix/foot--terminal-unicode-core.md), [ghostty--terminal-unicode-core](../../../../results/matrix/ghostty--terminal-unicode-core.md), [kitty--terminal-unicode-core](../../../../results/matrix/kitty--terminal-unicode-core.md), [st--terminal-unicode-core](../../../../results/matrix/st--terminal-unicode-core.md), [urxvt--terminal-unicode-core](../../../../results/matrix/urxvt--terminal-unicode-core.md), [wezterm--terminal-unicode-core](../../../../results/matrix/wezterm--terminal-unicode-core.md), [xterm--terminal-unicode-core](../../../../results/matrix/xterm--terminal-unicode-core.md), [xterm-102--terminal-unicode-core](../../../../results/matrix/xterm-102--terminal-unicode-core.md), [xterm-220--terminal-unicode-core](../../../../results/matrix/xterm-220--terminal-unicode-core.md), [xterm-220-udk--terminal-unicode-core](../../../../results/matrix/xterm-220-udk--terminal-unicode-core.md), [xterm-320--terminal-unicode-core](../../../../results/matrix/xterm-320--terminal-unicode-core.md), [xterm-420--terminal-unicode-core](../../../../results/matrix/xterm-420--terminal-unicode-core.md), [xterm-520--terminal-unicode-core](../../../../results/matrix/xterm-520--terminal-unicode-core.md), [xterm-525--terminal-unicode-core](../../../../results/matrix/xterm-525--terminal-unicode-core.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [terminal-unicode-core repository](https://github.com/contour-terminal/terminal-unicode-core/blob/64f53851ceab9a3cf08db4939bcaef75a0899573/spec/terminal-unicode-core.tex), 0.1.0 unreleased alpha; 64f53851ceab9a3cf08db4939bcaef75a0899573; redistribution licence unconfirmed — Semantics / Emoji, ZWJ single-image width and cursor movement

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`terminal-unicode-core/width/zwj` · status draft · origin contour · home `terminal-unicode-core` · sequences `?2027: CSI ?2027 h`</sub>
