# Erasing the rest of a line

A program clears the tail of one line with a single control character, keeping what comes before the cursor and every other line.

## What you should see

Row 7 shows only KEEP; the x's that followed it are gone. Row 8 still shows BELOW.

## The original

No Datamedia 2500 or its manual is available. Medley's DMCHAT emulator is the subject under test, never an exemplar.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Convention: relied on by programs and checked by a long-standing test suite; not written down.

- Terminal capability `el` in entry `dm2500`: [ncurses terminfo.src](https://invisible-island.net/ncurses/terminfo.src.html), unversioned; content as retrieved

Erase to end of line is ^W. No Datamedia manual is available, so the terminfo entry is the only written description; Medley's DMCHAT is the subject under test, not a basis.

<sub>Audited 2026-12-08</sub>

## Sources

- [ncurses terminfo.src](https://invisible-island.net/ncurses/terminfo.src.html), unversioned; content as retrieved — dm2500: el=^W
- [Medley source: library/DMCHAT](https://github.com/Interlisp/medley/blob/master/library/DMCHAT), Medley master (Xerox/Venue 1984-93) — DMCHAT.HANDLECHARACTER ^W: TERM.ERASE.TO.EOL

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dm2500/erase/erase-to-end-of-line` · status draft · origin dm2500 · home `dm2500` · sequences `17`</sub>
