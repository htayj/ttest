# Remembering the screen-update switch

Programs can briefly hold visible updates while drawing. This example turns that switch on and off, then displays the reported off state.

## What you should see

The terminal answer should say the switch is reset (2), matching Correct answer. The scored check also asks while the switch is set.

## The original

No exemplar has been captured yet; it will come from **Ghostty GUI in an isolated X11 window**.

*Caveat:* Ghostty diagnostic cross-check only, not an originating implementation or original exemplar. Contour is unavailable; origin remains disputed with iTerm2.

## How scored terminals did

No whole-standard score is shown for this behaviour.

Selected cold-run evidence: [alacritty--synchronized-output-2026](../../../../results/matrix/alacritty--synchronized-output-2026.md), [foot--synchronized-output-2026](../../../../results/matrix/foot--synchronized-output-2026.md), [ghostty--synchronized-output-2026](../../../../results/matrix/ghostty--synchronized-output-2026.md), [kitty--synchronized-output-2026](../../../../results/matrix/kitty--synchronized-output-2026.md), [st--synchronized-output-2026](../../../../results/matrix/st--synchronized-output-2026.md), [urxvt--synchronized-output-2026](../../../../results/matrix/urxvt--synchronized-output-2026.md), [wezterm--synchronized-output-2026](../../../../results/matrix/wezterm--synchronized-output-2026.md), [xterm--synchronized-output-2026](../../../../results/matrix/xterm--synchronized-output-2026.md), [xterm-102--synchronized-output-2026](../../../../results/matrix/xterm-102--synchronized-output-2026.md), [xterm-220--synchronized-output-2026](../../../../results/matrix/xterm-220--synchronized-output-2026.md), [xterm-220-8bit--synchronized-output-2026](../../../../results/matrix/xterm-220-8bit--synchronized-output-2026.md), [xterm-220-udk--synchronized-output-2026](../../../../results/matrix/xterm-220-udk--synchronized-output-2026.md), [xterm-320--synchronized-output-2026](../../../../results/matrix/xterm-320--synchronized-output-2026.md), [xterm-420--synchronized-output-2026](../../../../results/matrix/xterm-420--synchronized-output-2026.md), [xterm-520--synchronized-output-2026](../../../../results/matrix/xterm-520--synchronized-output-2026.md), [xterm-525--synchronized-output-2026](../../../../results/matrix/xterm-525--synchronized-output-2026.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [Terminal Spec: Synchronized Output](https://github.com/contour-terminal/vt-extensions/blob/f8a5ee15e272a825261d72c19715790d529901b1/synchronized-output.md), f8a5ee15e272a825261d72c19715790d529901b1; moved from gist; redistribution licence unconfirmed — Feature detection; Using the feature

A verification status is the catalog's recorded assessment, not a freshness check. A historical run can still be linked even when its source has changed or the case needs to be tested again.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`synchronized-output-2026/modes/sync-mode-is-stored` · status draft · origin disputed between iterm2, contour · home `synchronized-output-2026` · sequences `?2026: CSI ?2026 h`</sub>
