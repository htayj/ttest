# Inserting a blank line

To open a gap for a new line a program switches the terminal into its editing mode, sends a line feed, and switches back. Lines from the cursor down slide one row lower.

## What you should see

Row 5 still shows first. Row 6 is now empty and second has moved down to row 7.

## The original

No Datamedia 2500 or its manual is available. Medley's DMCHAT emulator is the subject under test, never an exemplar.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Convention: relied on by programs and checked by a long-standing test suite; not written down.

- Terminal capability `il1` in entry `dm2500`: [ncurses terminfo.src](https://invisible-island.net/ncurses/terminfo.src.html), unversioned; content as retrieved

Insert one line is ^P, LF, ^X, ^\], ^X, ^\]. No Datamedia manual is available, so the terminfo entry is the only written description; Medley's DMCHAT is the subject under test, not a basis.

<sub>Audited 2026-12-08</sub>

## Sources

- [ncurses terminfo.src](https://invisible-island.net/ncurses/terminfo.src.html), unversioned; content as retrieved — dm2500: il1=\\020\\n\\030\\035\\030\\035$&lt;15&gt;
- [Medley source: library/DMCHAT](https://github.com/Interlisp/medley/blob/master/library/DMCHAT), Medley master (Xerox/Venue 1984-93) — DMCHAT.HANDLECHARACTER LF in insert/delete mode calls TERM.ADDLINE

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dm2500/edit/insert-line` · status draft · origin dm2500 · home `dm2500` · sequences `10 0A 18 1D 18 1D`</sub>
