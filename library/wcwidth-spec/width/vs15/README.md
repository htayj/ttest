# Text-style selectors can narrow eligible symbols

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

## What you should see

Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

## The original

No exemplar has been captured yet; it will come from **Ghostty GUI in an isolated X11 window**.

*Caveat:* Ghostty is a diagnostic illustration only. Numerical reference is the pinned wcwidth algorithm, not this terminal illustration. Compared against Unicode 18.0.0; terminal Unicode version unknown. Missing glyphs are not advance failures.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [Ghostty GUI in an isolated X11 window](../../../../results/ghostty/pairs/2026-11-20T191542Z-0119/run.lisp.card.md)<br><sub>Earlier runs: [2026-11-16T173356Z-12f7](../../../../results/ghostty/references/2026-11-16T173356Z-12f7/ghostty-demo-vs15.lisp.card.md)</sub> | wcwidth specification (python-wcwidth, measured by ucs-detect) | ❌ fail | <a href="../../../../results/ghostty/pairs/2026-11-20T191542Z-0119/run.lisp.evidence/2026-11-20T191542Z-0119/1/9/captures/wcwidth-spec-width-vs15--demo.png"><img src="../../../../results/ghostty/pairs/2026-11-20T191542Z-0119/run.lisp.evidence/2026-11-20T191542Z-0119/1/9/captures/wcwidth-spec-width-vs15--demo.png" alt="screenshot demo" width="240"></a> |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/references/2026-11-19T004349Z-0c11/wcwidth-spec.lisp.card.md)<br><sub>Earlier runs: [2026-11-16T171604Z-4132](../../../../results/ghostty-vt/references/2026-11-16T171604Z-4132/ghostty-vt-wcwidth-spec.lisp)</sub> | wcwidth specification (python-wcwidth, measured by ucs-detect) | ❌ fail | <a href="../../../../results/ghostty-vt/references/2026-11-19T004349Z-0c11/wcwidth-spec.lisp.evidence/wcwidth-spec/width/vs15--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004349Z-0c11/wcwidth-spec.lisp.evidence/wcwidth-spec/width/vs15--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004349Z-0c11/wcwidth-spec.lisp.evidence/wcwidth-spec/width/vs15--demo.txt) |

Selected cold-run evidence: [alacritty--wcwidth-spec](../../../../results/matrix/alacritty--wcwidth-spec.md), [foot--wcwidth-spec](../../../../results/matrix/foot--wcwidth-spec.md), [ghostty--wcwidth-spec](../../../../results/matrix/ghostty--wcwidth-spec.md), [kitty--wcwidth-spec](../../../../results/matrix/kitty--wcwidth-spec.md), [st--wcwidth-spec](../../../../results/matrix/st--wcwidth-spec.md), [urxvt--wcwidth-spec](../../../../results/matrix/urxvt--wcwidth-spec.md), [wezterm--wcwidth-spec](../../../../results/matrix/wezterm--wcwidth-spec.md), [xterm--wcwidth-spec](../../../../results/matrix/xterm--wcwidth-spec.md), [xterm-102--wcwidth-spec](../../../../results/matrix/xterm-102--wcwidth-spec.md), [xterm-220--wcwidth-spec](../../../../results/matrix/xterm-220--wcwidth-spec.md), [xterm-220-8bit--wcwidth-spec](../../../../results/matrix/xterm-220-8bit--wcwidth-spec.md), [xterm-220-udk--wcwidth-spec](../../../../results/matrix/xterm-220-udk--wcwidth-spec.md), [xterm-320--wcwidth-spec](../../../../results/matrix/xterm-320--wcwidth-spec.md), [xterm-420--wcwidth-spec](../../../../results/matrix/xterm-420--wcwidth-spec.md), [xterm-520--wcwidth-spec](../../../../results/matrix/xterm-520--wcwidth-spec.md), [xterm-525--wcwidth-spec](../../../../results/matrix/xterm-525--wcwidth-spec.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [wcwidth Specification](https://github.com/jquast/wcwidth/blob/cd984fb579b2dc07a1c0a72d1aabd74291263c90/docs/specs.rst), cd984fb579b2dc07a1c0a72d1aabd74291263c90; Unicode 18.0.0; MIT and Kuhn notices — Width of 1: Variation Selector 15; contested-width note

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`wcwidth-spec/width/vs15` · status draft · origin wcwidth-spec · home `wcwidth-spec` · sequences `?2027: CSI ?2027 l`</sub>
