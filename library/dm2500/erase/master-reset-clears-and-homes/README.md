# Clearing the screen

A program wipes the Datamedia 2500's screen with one control character, and the cursor goes back to the top-left corner ready for new text.

## What you should see

Only the letter N in the top-left corner and the explanation below remain. The word OLD written before the reset is gone.

## The original

No Datamedia 2500 or its manual is available. Medley's DMCHAT emulator is the subject under test, never an exemplar.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Convention: relied on by programs and checked by a long-standing test suite; not written down.

- Terminal capability `clear` in entry `dm2500`: [ncurses terminfo.src](https://invisible-island.net/ncurses/terminfo.src.html), unversioned; content as retrieved

Clear screen and home is ^^ ^^ DEL. No Datamedia manual is available, so the terminfo entry is the only written description; Medley's DMCHAT is the subject under test, not a basis.

<sub>Audited 2026-12-08</sub>

## Sources

- [ncurses terminfo.src](https://invisible-island.net/ncurses/terminfo.src.html), unversioned; content as retrieved — dm2500: clear=^^^^^? (two ^^ and a DEL)
- [Medley source: library/DMCHAT](https://github.com/Interlisp/medley/blob/master/library/DMCHAT), Medley master (Xerox/Venue 1984-93) — DMCHAT.HANDLECHARACTER ^^ and ^\_: master reset, DMCHAT.CLEAR (clear window, clear modes, home)

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dm2500/erase/master-reset-clears-and-homes` · status draft · origin dm2500 · home `dm2500` · sequences `1E`</sub>
