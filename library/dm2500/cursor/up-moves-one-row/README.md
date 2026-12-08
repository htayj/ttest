# One line up

A program moves the cursor up a line with a single control character. The column does not change, so the next character lands directly above where it would otherwise have gone.

## What you should see

The letter U sits at row 9, column 10, directly above row 10, column 10 where the cursor was before the move. Row 10 is empty.

## The original

No Datamedia 2500 or its manual is available. Medley's DMCHAT emulator is the subject under test, never an exemplar.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Convention: relied on by programs and checked by a long-standing test suite; not written down.

- Terminal capability `cuu1` in entry `dm2500`: [ncurses terminfo.src](https://invisible-island.net/ncurses/terminfo.src.html), unversioned; content as retrieved

Cursor up is ^Z. No Datamedia manual is available, so the terminfo entry is the only written description; Medley's DMCHAT is the subject under test, not a basis.

<sub>Audited 2026-12-08</sub>

## Sources

- [ncurses terminfo.src](https://invisible-island.net/ncurses/terminfo.src.html), unversioned; content as retrieved — dm2500: cuu1=^Z
- [Medley source: library/DMCHAT](https://github.com/Interlisp/medley/blob/master/library/DMCHAT), Medley master (Xerox/Venue 1984-93) — DMCHAT.HANDLECHARACTER ^Z: TERM.UP outside insert/delete mode

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dm2500/cursor/up-moves-one-row` · status draft · origin dm2500 · home `dm2500` · sequences `1A`</sub>
