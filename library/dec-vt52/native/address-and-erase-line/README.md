# Clearing part of a line on a VT52

A program can jump to a spot in a line and clear just the rest of that line. A matching line underneath makes it easy to see where the clearing stopped.

## What you should see

The top row is a caption. Under it, rows 2 and 3 were each written as four X marks; then the program jumped to the second mark on row 2 and cleared from there to the end of that row. The picture must show a single X on row 2 and all four X marks on row 3. If the jump misses or nothing is cleared, row 2 does not show exactly one X.

## The original

No exemplar has been captured yet; it will come from **DEC VT52 (emulated by MAME, needs your own ROMs)**.

*Caveat:* Target: VT52 firmware in MAME, not a physical terminal. No native capture yet.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Documented: a cited passage states the rule.

- [DECscope User's Manual EK-VT5X-OP-001](https://bitsavers.org/pdf/dec/terminal/vt52/EK-VT5X-OP-001_DECscope_Users_Manual_Mar77.pdf), EK-VT5X-OP-001, Mar 1977 — Printed pp. 20–21, items 11 and 12: “The two address bytes select line then column, starting at octal 040. Erase to end of line includes that cell and stops at the line boundary.”

<sub>Audited 2026-11-30</sub>

## Sources

- [DECscope User's Manual EK-VT5X-OP-001](https://bitsavers.org/pdf/dec/terminal/vt52/EK-VT5X-OP-001_DECscope_Users_Manual_Mar77.pdf), EK-VT5X-OP-001, Mar 1977 — Printed pp. 20–21, items 11 and 12, direct addressing and erase to end of line

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt52/native/address-and-erase-line` · status draft · origin dec-vt52 · home `dec-vt52` · sequences `ESC Y`, `ESC K`</sub>
