# Turning off faint without turning off bold

Bold makes text heavier and faint makes it dimmer. A program can combine the two. This kitty extension lets it remove just faint while keeping bold, instead of removing both styles together.

## What you should see

Row 5 shows a directly selected BOLD sample. Row 7 shows the same word after both styles were selected and only faint was removed. Both samples should look alike: heavy but not dim. Row 9 is a plain sample for comparison. The small coded reply near the bottom reports style state; it is not proof of the pixels.

## The original

![Turning off faint without turning off bold as the original showed it](exemplar.png)

Captured on **kitty in an isolated X11 window**.

<details><summary>About this capture</summary>

- `kitty 0.50.0` · run `2026-11-16T172048Z-c666`, 2026-11-16T17:20:48Z, test `kitty/sgr/sgr-222-resets-only-faint#demo`
- Capture environment recorded; paired-acquisition metadata is retained when available.

</details>

*Caveat:* Native kitty on an owned virtual X display. This is kitty's own extension; a state reply and an unreviewed image remain separate observations, not automatic appearance verification.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint)<br><sub>Earlier runs: [2026-11-20T203001Z-b65d](../../../../results/ghostty-vt/references/2026-11-20T203001Z-b65d/run.lisp.card.md), [2026-11-16T172228Z-c3b2](../../../../results/ghostty-vt/references/2026-11-16T172228Z-c3b2/selected-library-kitty-sgr-sgr-222-resets-only-faint-demo.lisp), [2026-11-16T172228Z-470d](../../../../results/ghostty-vt/references/2026-11-16T172228Z-470d/selected-library-kitty-sgr-sgr-222-resets-only-faint-scored.lisp)</sub> | kitty terminal protocol extensions | ❌ fail | <a href="../../../../results/ghostty-vt/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint"><img src="../../../../results/ghostty-vt/references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty/sgr/sgr-222-resets-only-faint--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty/sgr/sgr-222-resets-only-faint--demo.txt) |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint)<br><sub>Earlier runs: [2026-11-18T235038Z-e6e3](../../../../results/kitty/pairs/2026-11-18T235038Z-e6e3/run.lisp.card.md), [2026-11-17T100542Z-2de7](../../../../results/kitty/pairs/2026-11-17T100542Z-2de7/run.lisp.card.md), [2026-11-16T172048Z-c666](../../../../results/kitty/references/2026-11-16T172048Z-c666/kitty-sgr-222-resets-only-faint-demo.lisp.card.md), [2026-11-16T172025Z-dad5](../../../../results/kitty/references/2026-11-16T172025Z-dad5/kitty-sgr-222-resets-only-faint-scored.lisp.card.md)</sub> | kitty terminal protocol extensions | ✅ pass | <a href="../../../../results/kitty/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint"><img src="../../../../results/kitty/pairs/2026-11-20T214055Z-a7e5/run.lisp.evidence/2026-11-20T214055Z-a7e5/1/4/captures/kitty-sgr-sgr-222-resets-only-faint--demo.png" alt="screenshot demo" width="240"></a> |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-terminal.card.md#kitty-sgr-sgr-222-resets-only-faint) | kitty, the terminal | ✅ pass | <a href="../../../../results/kitty/kitty-terminal.card.md#kitty-sgr-sgr-222-resets-only-faint"><img src="../../../../results/kitty/pairs/2026-11-28T143752Z-1993/run.lisp.evidence/2026-11-28T143752Z-1993/1/4/captures/kitty-sgr-sgr-222-resets-only-faint--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [kitty--kitty](../../../../results/matrix/kitty--kitty.md), [kitty--kitty-terminal](../../../../results/matrix/kitty--kitty-terminal.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Documented: a cited passage states the rule.

- [kitty miscellaneous protocol extensions](https://sw.kovidgoyal.net/kitty/misc-protocol/), Unversioned upstream page, retrieved 2026-11-16; Independent control of bold and faint SGR properties — Independent control of bold and faint SGR properties: “SGR 222 cancels faint independently of bold; it is not the shared SGR 22 reset.”

<sub>Audited 2026-11-27</sub>

## Sources

- [kitty miscellaneous protocol extensions](https://sw.kovidgoyal.net/kitty/misc-protocol/), Unversioned upstream page, retrieved 2026-11-16; Independent control of bold and faint SGR properties — Independent control of bold and faint SGR properties; SGR 221 and 222

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`kitty/sgr/sgr-222-resets-only-faint` · status verified · origin kitty · home `kitty` · sequences `SGR: CSI 222 m`</sub>
