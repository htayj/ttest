# Adding accents does not advance the cursor

With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. Expected advance is the number of occupied cells; Observed advance reports how many cells the complete sample moved the cursor. The codepoint line identifies invisible selectors and joiners.

## What you should see

The sample begins under 0 on the ruler. Observed advance should equal Expected advance. Missing emoji artwork is not an advance failure.

## The original

No exemplar has been captured yet; it will come from **Ghostty GUI in an isolated X11 window**.

*Caveat:* Ghostty diagnostic cross-check only, not a Contour original. Mode 2027 must report set before on-mode semantics are measured. Glyph availability is not measured.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [Ghostty GUI in an isolated X11 window](../../../../results/ghostty/terminal-unicode-core.card.md#terminal-unicode-core-width-clusters)<br><sub>Earlier runs: [2026-11-16T172157Z-beac](../../../../results/ghostty/references/2026-11-16T172157Z-beac/ghostty-core-final.lisp.card.md)</sub> | Terminal Unicode Core (DEC mode 2027 grapheme clustering) | ✅ pass | <a href="../../../../results/ghostty/pairs/2026-11-20T191011Z-358f/run.lisp.evidence/2026-11-20T191011Z-358f/1/2/captures/terminal-unicode-core-width-clusters--demo.png"><img src="../../../../results/ghostty/pairs/2026-11-20T191011Z-358f/run.lisp.evidence/2026-11-20T191011Z-358f/1/2/captures/terminal-unicode-core-width-clusters--demo.png" alt="screenshot demo" width="240"></a> |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/terminal-unicode-core.card.md#terminal-unicode-core-width-clusters)<br><sub>Earlier runs: [2026-11-16T172357Z-71f7](../../../../results/ghostty-vt/references/2026-11-16T172357Z-71f7/ghostty-vt-core-final.lisp)</sub> | Terminal Unicode Core (DEC mode 2027 grapheme clustering) | ✅ pass | <a href="../../../../results/ghostty-vt/references/2026-11-20T204953Z-ca65/run.lisp.evidence/terminal-unicode-core/width/clusters--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-20T204953Z-ca65/run.lisp.evidence/terminal-unicode-core/width/clusters--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-20T204953Z-ca65/run.lisp.evidence/terminal-unicode-core/width/clusters--demo.txt) |
| [kitty in an isolated X11 window](../../../../results/kitty/terminal-unicode-core.card.md#terminal-unicode-core-width-clusters) | Terminal Unicode Core (DEC mode 2027 grapheme clustering) | 🚫 unsupported |  |

Selected cold-run evidence: [alacritty--terminal-unicode-core](../../../../results/matrix/alacritty--terminal-unicode-core.md), [foot--terminal-unicode-core](../../../../results/matrix/foot--terminal-unicode-core.md), [ghostty--terminal-unicode-core](../../../../results/matrix/ghostty--terminal-unicode-core.md), [kitty--terminal-unicode-core](../../../../results/matrix/kitty--terminal-unicode-core.md), [st--terminal-unicode-core](../../../../results/matrix/st--terminal-unicode-core.md), [urxvt--terminal-unicode-core](../../../../results/matrix/urxvt--terminal-unicode-core.md), [wezterm--terminal-unicode-core](../../../../results/matrix/wezterm--terminal-unicode-core.md), [xterm--terminal-unicode-core](../../../../results/matrix/xterm--terminal-unicode-core.md), [xterm-102--terminal-unicode-core](../../../../results/matrix/xterm-102--terminal-unicode-core.md), [xterm-220--terminal-unicode-core](../../../../results/matrix/xterm-220--terminal-unicode-core.md), [xterm-220-udk--terminal-unicode-core](../../../../results/matrix/xterm-220-udk--terminal-unicode-core.md), [xterm-320--terminal-unicode-core](../../../../results/matrix/xterm-320--terminal-unicode-core.md), [xterm-420--terminal-unicode-core](../../../../results/matrix/xterm-420--terminal-unicode-core.md), [xterm-520--terminal-unicode-core](../../../../results/matrix/xterm-520--terminal-unicode-core.md), [xterm-525--terminal-unicode-core](../../../../results/matrix/xterm-525--terminal-unicode-core.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [terminal-unicode-core repository](https://github.com/contour-terminal/terminal-unicode-core/blob/64f53851ceab9a3cf08db4939bcaef75a0899573/spec/terminal-unicode-core.tex), 0.1.0 unreleased alpha; 64f53851ceab9a3cf08db4939bcaef75a0899573; redistribution licence unconfirmed — Semantics / Grapheme Cluster, paragraphs 1-3

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`terminal-unicode-core/width/clusters` · status draft · origin contour · home `terminal-unicode-core` · sequences `?2027: CSI ?2027 h`</sub>
