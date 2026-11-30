# Leaving unfamiliar controls uninterpreted

These three probes use commands that would move a cursor, erase text or change colour on a VT. A retained control byte on its own does not prove that none of those effects occurred. A Plan 9 label sequence is not part of the probe.

## What you should see

The comparison records the bytes from each probe. An independent display observation and a matched positive control are needed for each effect before it can be scored.

## The original

No origin exemplar identified for the terminfo dumb profile.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [ncurses terminfo.src](https://invisible-island.net/ncurses/terminfo.src.html), unversioned; content as retrieved — dumb; no cursor-addressing, erase or colour capability

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dumb/output/unknown-controls-have-no-effect` · status draft · origin dumb · home `dumb`</sub>
