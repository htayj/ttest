# Return also starts a new line

On this terminal the Return character by itself starts a new line. Because programs usually send Return followed by Line Feed, the terminal ignores a Line Feed that comes right after a Return so that the text does not skip a line.

## What you should see

Row 3 shows one and row 4 shows two, with no blank row between them. Row 6 shows uno and row 7 shows dos: the Return alone was enough to start a new line, so dos did not overwrite uno.

## The original

No Datamedia 2500 or its manual is available. Medley's DMCHAT emulator is the subject under test, never an exemplar.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Reviewed; no qualifying evidence was found for the whole rule.

## Sources

- [Medley source: library/DMCHAT](https://github.com/Interlisp/medley/blob/master/library/DMCHAT), Medley master (Xerox/Venue 1984-93) — DMCHAT.NEWLINE (explicit CR: column 0 now, line feed postponed to the next character, following LF eaten); DMCHAT.HANDLECHARACTER AUTOLF and EATLF

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dm2500/output/return-starts-next-line` · status draft · origin dm2500 · home `dm2500` · sequences `0D`, `0D 0A`</sub>
