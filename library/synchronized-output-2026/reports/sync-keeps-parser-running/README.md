# Drawing commands still run while updates are held

Holding the visible picture must not stop the terminal reading drawing instructions or answering questions. Three letters advance the cursor three places before updates are released.

## What you should see

ABC appears on row 5 after release. Terminal answered should report row 5, column 13; that answer was collected before the hold was released.

## The original

No exemplar has been captured yet; it will come from **Ghostty GUI in an isolated X11 window**.

*Caveat:* Ghostty diagnostic cross-check only, not an originating implementation or original exemplar. Contour is unavailable; origin remains disputed with iTerm2.

## How scored terminals did

No whole-standard score is shown for this behaviour.

Selected cold-run evidence: [alacritty--synchronized-output-2026](../../../../results/matrix/alacritty--synchronized-output-2026.md), [foot--synchronized-output-2026](../../../../results/matrix/foot--synchronized-output-2026.md), [ghostty--synchronized-output-2026](../../../../results/matrix/ghostty--synchronized-output-2026.md), [kitty--synchronized-output-2026](../../../../results/matrix/kitty--synchronized-output-2026.md), [st--synchronized-output-2026](../../../../results/matrix/st--synchronized-output-2026.md), [urxvt--synchronized-output-2026](../../../../results/matrix/urxvt--synchronized-output-2026.md), [wezterm--synchronized-output-2026](../../../../results/matrix/wezterm--synchronized-output-2026.md), [xterm--synchronized-output-2026](../../../../results/matrix/xterm--synchronized-output-2026.md), [xterm-102--synchronized-output-2026](../../../../results/matrix/xterm-102--synchronized-output-2026.md), [xterm-220--synchronized-output-2026](../../../../results/matrix/xterm-220--synchronized-output-2026.md), [xterm-220-8bit--synchronized-output-2026](../../../../results/matrix/xterm-220-8bit--synchronized-output-2026.md), [xterm-220-udk--synchronized-output-2026](../../../../results/matrix/xterm-220-udk--synchronized-output-2026.md), [xterm-320--synchronized-output-2026](../../../../results/matrix/xterm-320--synchronized-output-2026.md), [xterm-420--synchronized-output-2026](../../../../results/matrix/xterm-420--synchronized-output-2026.md), [xterm-520--synchronized-output-2026](../../../../results/matrix/xterm-520--synchronized-output-2026.md), [xterm-525--synchronized-output-2026](../../../../results/matrix/xterm-525--synchronized-output-2026.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [Terminal Spec: Synchronized Output](https://github.com/contour-terminal/vt-extensions/blob/f8a5ee15e272a825261d72c19715790d529901b1/synchronized-output.md), f8a5ee15e272a825261d72c19715790d529901b1; moved from gist; redistribution licence unconfirmed — Semantics, processing incoming text and sequences

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`synchronized-output-2026/reports/sync-keeps-parser-running` · status draft · origin disputed between iterm2, contour · home `synchronized-output-2026` · sequences `?2026: CSI ?2026 h`</sub>
