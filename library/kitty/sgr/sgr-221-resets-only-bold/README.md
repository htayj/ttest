# Turning off bold without turning off faint

Bold makes text heavier and faint makes it dimmer. A program can combine the two. This kitty extension lets it remove just bold while keeping faint, instead of removing both styles together.

## What you should see

Row 5 shows a directly selected FAINT sample. Row 7 shows the same word after both styles were selected and only bold was removed. Both samples should look alike: dim but not heavy. Row 9 is a plain sample for comparison. The small coded reply near the bottom reports style state; it is not proof of the pixels.

## The original

![Turning off bold without turning off faint as the original showed it](exemplar.png)

Captured on **kitty in an isolated X11 window**.

<details><summary>About this capture</summary>

- `kitty 0.50.0` · run `2026-11-16T172317Z-ebf9`, 2026-11-16T17:23:17Z, test `kitty/sgr/sgr-221-resets-only-bold#demo`
- Capture environment recorded; paired-acquisition metadata is retained when available.

</details>

*Caveat:* Native kitty on an owned virtual X display. This is kitty's own extension; a state reply and an unreviewed image remain separate observations, not automatic appearance verification.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold)<br><sub>Earlier runs: [2026-11-20T203001Z-b65d](../../../../results/ghostty-vt/references/2026-11-20T203001Z-b65d.tar.zst), [2026-11-16T172228Z-cc77](../../../../results/ghostty-vt/references/2026-11-16T172228Z-cc77.tar.zst), [2026-11-16T172228Z-62fe](../../../../results/ghostty-vt/references/2026-11-16T172228Z-62fe.tar.zst)</sub> | kitty terminal protocol extensions | ❌ fail | <a href="../../../../results/ghostty-vt/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold"><img src="../../../../results/media/ea/eae9e7b5ef9ce6568a1496e3bb9faee4fbb6dc913e95c0aa6fa6deb735ef7180.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/ce/cefa1ddbd371090b3bbeddc3ed55f65bb9f1638605909e5c7dc8969fc4f30852.txt) |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold)<br><sub>Earlier runs: [2026-11-18T235038Z-e6e3](../../../../results/kitty/pairs/2026-11-18T235038Z-e6e3.tar.zst), [2026-11-17T100542Z-2de7](../../../../results/kitty/pairs/2026-11-17T100542Z-2de7.tar.zst), [2026-11-16T172317Z-ebf9](../../../../results/kitty/references/2026-11-16T172317Z-ebf9.tar.zst), [2026-11-16T171853Z-8e30](../../../../results/kitty/references/2026-11-16T171853Z-8e30.tar.zst)</sub> | kitty terminal protocol extensions | ✅ pass | <a href="../../../../results/kitty/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold"><img src="../../../../results/media/3c/3cc312bcc62a7b863bf116bab781cfedcd8fdb137e945dea8064b002792061d9.png" alt="screenshot demo" width="240"></a> |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-terminal.card.md#kitty-sgr-sgr-221-resets-only-bold) | kitty, the terminal | ✅ pass | <a href="../../../../results/kitty/kitty-terminal.card.md#kitty-sgr-sgr-221-resets-only-bold"><img src="../../../../results/media/3c/3cc312bcc62a7b863bf116bab781cfedcd8fdb137e945dea8064b002792061d9.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [kitty--kitty](../../../../results/matrix/kitty--kitty.md), [kitty--kitty-terminal](../../../../results/matrix/kitty--kitty-terminal.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Documented: a cited passage states the rule.

- [kitty miscellaneous protocol extensions](https://sw.kovidgoyal.net/kitty/misc-protocol/), Unversioned upstream page, retrieved 2026-11-16; Independent control of bold and faint SGR properties — Independent control of bold and faint SGR properties: “SGR 221 cancels bold independently of faint, unlike SGR 22 which cancels both.”

<sub>Audited 2026-11-27</sub>

## Sources

- [kitty miscellaneous protocol extensions](https://sw.kovidgoyal.net/kitty/misc-protocol/), Unversioned upstream page, retrieved 2026-11-16; Independent control of bold and faint SGR properties — Independent control of bold and faint SGR properties; SGR 221 and 222

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`kitty/sgr/sgr-221-resets-only-bold` · status verified · origin kitty · home `kitty` · sequences `SGR: CSI 221 m`</sub>
