# Deleting one character

To delete a character a program switches the terminal into its editing mode, sends Backspace, and switches back. The characters to the right close up the gap.

## What you should see

Row 6 reads ACDE: the B that was under the cursor is gone and the rest of the word moved left by one.

## The original

No Datamedia 2500 or its manual is available. Medley's DMCHAT emulator is the subject under test, never an exemplar.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Convention: relied on by programs and checked by a long-standing test suite; not written down.

- Terminal capability `dch1` in entry `dm2500`: [ncurses terminfo.src](https://invisible-island.net/ncurses/terminfo.src.html), unversioned; content as retrieved

Delete one character is ^P, BS, ^X, ^\]. No Datamedia manual is available, so the terminfo entry is the only written description; Medley's DMCHAT is the subject under test, not a basis.

<sub>Audited 2026-12-08</sub>

## Sources

- [ncurses terminfo.src](https://invisible-island.net/ncurses/terminfo.src.html), unversioned; content as retrieved — dm2500: dch1=\\020\\010\\030\\035$&lt;10\*&gt;, smdc=^P, rmdc=^X^\]
- [Medley source: library/DMCHAT](https://github.com/Interlisp/medley/blob/master/library/DMCHAT), Medley master (Xerox/Venue 1984-93) — DMCHAT.HANDLECHARACTER ^P sets insert/delete mode; BS in that mode calls TERM.DELCHAR; ^X clears the modes

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dm2500/edit/delete-character` · status draft · origin dm2500 · home `dm2500` · sequences `10 08 18 1D`</sub>
