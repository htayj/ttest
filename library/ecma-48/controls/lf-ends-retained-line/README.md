# Starting a new line in retained text

A line feed divides the retained text into two lines. This text-window fixture cannot measure whether the print position keeps its column.

## What you should see

The retained text has A, a single line feed, then B. The picture does not establish column preservation.

## The original

No origin capture for this narrower retained-text fixture. The existing ECMA-48 line-feed exemplar is unchanged.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [ECMA-48 Control Functions for Coded Character Sets](https://ecma-international.org/wp-content/uploads/ECMA-48_5th_edition_june_1991.pdf), 5th edition, June 1991 — 8.3.74 LF - LINE FEED

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`ecma-48/controls/lf-ends-retained-line` · status draft · origin ecma-48 · home `ecma-48` · sequences `(:C0 :LF :NAME "LF")`</sub>
