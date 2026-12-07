# Clear the rest of the screen

On a screen that supports the full command, the client clears from the cursor to the bottom of the screen but keeps the earlier text. On a screen that doesn't, the standard allows it to clear just the rest of the current line.

## What you should see

In the full-screen erase, text above and to the left stays put. A fresh marker starts at the cursor's original spot, and the rest of that line and the lines below are empty. In the fallback, the lower lines stay put.

This demo is a connection record, not a picture. ttest plays the host end of the connection, and the record lists the bytes each side sent, anything typed at the client and anything the client printed. Bytes the host sent never count as the client's answer.

## The original

No ITS origin capture.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [RFC 734 SUPDUP Protocol](https://www.rfc-editor.org/rfc/rfc734.txt), October 1977 — Initialization, %TOERS; Output — Display Protocol (%TD Codes), p. 9, %TDEOF and %TDEOL

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`its-td-codes/erase/tdeof` · status draft · origin its-td-codes · home `its-td-codes` · sequences `82`</sub>
