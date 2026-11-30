# Wrapping at the right edge

Compare a continuous ruler with the same ruler broken by an explicit line feed. Retained bytes tell which break was actually written. Only the picture can show where the continuous ruler wrapped.

## What you should see

The continuous ruler wraps on screen but contains no line feed. The matching control has an explicit, earlier break after the first 71 characters.

## The original

No origin exemplar identified for the terminfo dumb profile.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [ncurses terminfo.src](https://invisible-island.net/ncurses/terminfo.src.html), unversioned; content as retrieved — dumb, am

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dumb/output/auto-margin-wraps` · status draft · origin dumb · home `dumb`</sub>
