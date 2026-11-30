# Holding a completed line before the program receives it

With a program already waiting to read, a complete line is typed and Enter is pressed. The same line is submitted again with hold set.

## What you should see

Without hold, the line arrives promptly. With hold, the program keeps waiting after Enter; releasing hold delivers the whole line once.

## The original

Host demonstration only; no Research muxterm origin animation.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [rio(1)](https://github.com/9front/9front/blob/front/sys/man/1/rio), 9front front branch — Text window hold mode

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`plan9-rio-text/input/hold-defers-delivery` · status draft · origin research-muxterm · home `plan9-rio-text`</sub>
