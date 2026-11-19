# Turning off faint without turning off bold

Bold makes text heavier and faint makes it dimmer. A program can combine the two. This kitty extension lets it remove just faint while keeping bold, instead of removing both styles together.

## What you should see

Row 5 shows a directly selected BOLD sample. Row 7 shows the same word after both styles were selected and only faint was removed. Both samples should look alike: heavy but not dim. Row 9 is a plain sample for comparison. The small coded reply near the bottom reports style state; it is not proof of the pixels.

## The original

![Turning off faint without turning off bold as the original showed it](exemplar.png)

Capture environment recorded; paired-acquisition metadata is retained when available.

Captured on **kitty in an isolated X11 window** <sub>`kitty 0.50.0` · run `2026-11-16T172048Z-c666`, 2026-11-16T17:20:48Z, test `kitty/sgr/sgr-222-resets-only-faint#demo`</sub>

*Caveat:* Native kitty on an owned virtual X display. This is kitty's own extension; a state reply and an unreviewed image remain separate observations, not automatic appearance verification.

## How scored terminals did

No whole-standard score is shown for this behaviour.

Selected cold-run evidence: [kitty--kitty](../../../../results/matrix/kitty--kitty.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [kitty miscellaneous protocol extensions](https://sw.kovidgoyal.net/kitty/misc-protocol/), Unversioned upstream page, retrieved 2026-11-16; Independent control of bold and faint SGR properties — Independent control of bold and faint SGR properties; SGR 221 and 222

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`kitty/sgr/sgr-222-resets-only-faint` · status Awaiting re-verification (recorded: verified) · origin kitty · home `kitty` · sequences `SGR: CSI 222 m`</sub>
