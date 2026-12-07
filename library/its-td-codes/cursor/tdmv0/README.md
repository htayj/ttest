# Text jumps to a spot named by row and column

This shorter command names only the destination. The client places what comes next there, even when the cursor starts somewhere else.

## What you should see

The fresh marker appears at the requested spot, not where the cursor started or where the two coordinates would put it if swapped.

This demo is a connection record, not a picture. ttest plays the host end of the connection, and the record lists the bytes each side sent, anything typed at the client and anything the client printed. Bytes the host sent never count as the client's answer.

## The original

No ITS origin capture.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [RFC 734 SUPDUP Protocol](https://www.rfc-editor.org/rfc/rfc734.txt), October 1977 — Output — Display Protocol (%TD Codes), pp. 9–10, coordinate origin and %TDMV0

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`its-td-codes/cursor/tdmv0` · status draft · origin its-td-codes · home `its-td-codes` · sequences `8F 03 05`</sub>
