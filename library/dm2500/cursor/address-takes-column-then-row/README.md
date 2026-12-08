# Jumping to a row and column

A program moves the Datamedia 2500's cursor by sending one control character and then the column and the row, each disguised by flipping two bits so that it never looks like a control character. Getting the order or the disguise wrong puts text in the wrong place.

## What you should see

The letter A sits at row 5, column 10. Nothing is at row 10, column 5, where it would land if the row and column were swapped. The explanation is written below it.

## The original

No Datamedia 2500 or its manual is available. Medley's DMCHAT emulator is the subject under test, never an exemplar.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Convention: relied on by programs and checked by a long-standing test suite; not written down.

- Terminal capability `cup` in entry `dm2500`: [ncurses terminfo.src](https://invisible-island.net/ncurses/terminfo.src.html), unversioned; content as retrieved

The capability sends ^L, then the column and then the row, each exclusive-ored with 0140. No Datamedia manual is available, so the terminfo entry is the only written description; Medley's DMCHAT is the subject under test, not a basis.

<sub>Audited 2026-12-08</sub>

## Sources

- [ncurses terminfo.src](https://invisible-island.net/ncurses/terminfo.src.html), unversioned; content as retrieved — dm2500: cup=\\014%p2%'\`'%^%c%p1%'\`'%^%c (column, then row, each XOR 0140)
- [Medley source: library/DMCHAT](https://github.com/Interlisp/medley/blob/master/library/DMCHAT), Medley master (Xerox/Venue 1984-93) — DMCHAT.HANDLECHARACTER ^L starts an address; DMCHAT.ADDRESS takes the x position, then the y position, each LOGXOR 96

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dm2500/cursor/address-takes-column-then-row` · status draft · origin dm2500 · home `dm2500` · sequences `0C 69 64`</sub>
