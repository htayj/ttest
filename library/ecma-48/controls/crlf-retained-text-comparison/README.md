# How a text window stores a carriage return next to a line feed

The fixture writes A and a carriage return, then waits to see A and a line break before sending a line feed and B. Without that witness it cannot tell how separate reads were handled. This is not a cursor test.

## What you should see

A line break is already present before the line feed is written. The final bytes show A, two line breaks and B; this casts no vote on cursor motion.

## The original

Non-equivalent host comparison, not an origin exemplar.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [ECMA-48 Control Functions for Coded Character Sets](https://ecma-international.org/wp-content/uploads/ECMA-48_5th_edition_june_1991.pdf), 5th edition, June 1991 — 8.3.15 CR - CARRIAGE RETURN
- [Plan 9 from User Space: host text windows and libutf](https://github.com/9fans/plan9port/tree/f39a2407b6e6ace6af68e466bfa2f362b9a9dd36), Pinned plan9port 0-unstable-2025-11-10 — src/cmd/9term/wind.c WCwrite; src/cmd/9term/win.c stdoutproc and dropcr; src/cmd/9term/rcstart.c dropcrnl

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`ecma-48/controls/crlf-retained-text-comparison` · status draft · origin ecma-48 · home `ecma-48` · sequences `(:C0 :CR :NAME "CR")`</sub>
