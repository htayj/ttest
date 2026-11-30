# Sending a line without sending the program's output back to it

A program prints text before and during typing. Its input is read before Enter, after Enter, and once more to check for duplicates.

## What you should see

The program receives the typed characters followed by one newline. Neither piece of program output is part of its input, and nothing else follows.

## The original

No Research muxterm origin capture; host observation only.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [rio(1)](https://github.com/9front/9front/blob/front/sys/man/1/rio), 9front front branch — Text windows and submitting input

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`plan9-rio-text/input/submitted-line-delivered-once` · status draft · origin research-muxterm · home `plan9-rio-text`</sub>
