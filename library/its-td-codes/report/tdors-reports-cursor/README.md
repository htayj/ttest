# The client tells the host where its cursor is

The host moves the cursor to a fresh spot and asks where it is. Then it repeats the check at a different spot to make sure the client is not returning a fixed answer.

## What you should see

The connection record shows two different replies, and each names the spot the host asked the cursor to move to. This does not prove that anything was drawn.

This demo is a connection record, not a picture. ttest plays the host end of the connection, and the record lists the bytes each side sent, anything typed at the client and anything the client printed. Bytes the host sent never count as the client's answer.

## The original

No ITS origin capture.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [RFC 734 SUPDUP Protocol](https://www.rfc-editor.org/rfc/rfc734.txt), October 1977 — Output Resets, p. 8; Output — Display Protocol (%TD Codes), p. 10, %TDORS
- [RFC 749 Telnet SUPDUP-OUTPUT Option](https://www.rfc-editor.org/rfc/rfc749.txt), September 1978 — Section 5, Description of the Option, p. 4, prohibition on %TDORS in a SUPDUP-OUTPUT block

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`its-td-codes/report/tdors-reports-cursor` · status draft · origin its-td-codes · home `its-td-codes` · sequences `8C`</sub>
