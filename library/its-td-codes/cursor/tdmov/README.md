# Text starts at the new spot

This command gives the client both an old and a new position. On a screen that can jump directly to a position, the next text belongs at the new one.

## What you should see

The new marker appears at the requested destination. It does not appear at the starting spot or at the old position carried in the command.

This demo is a connection record, not a picture. ttest plays the host end of the connection, and the record lists the bytes each side sent, anything typed at the client and anything the client printed. Bytes the host sent never count as the client's answer.

## The original

No ITS origin capture.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [RFC 734 SUPDUP Protocol](https://www.rfc-editor.org/rfc/rfc734.txt), October 1977 — Output — Display Protocol (%TD Codes), p. 9, %TDMOV

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`its-td-codes/cursor/tdmov` · status draft · origin its-td-codes · home `its-td-codes` · sequences `80 01 02 03 05`</sub>
