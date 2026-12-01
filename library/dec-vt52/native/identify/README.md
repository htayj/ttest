# Asking a VT52 to identify itself

A program can ask a terminal which model it is. A VT52 answers by sending a three-character code back over the cable; nobody types anything. The code ends in K for a plain VT52 and in L for one with the built-in copier, a small printer. Later terminals that imitate a VT52 answer with a different code, so the answer tells a real VT52 apart.

## What you should see

The screen shows two lines of text and nothing else: the question "Which terminal is on the cable?" and, under it, a note that the answer goes back over the cable. The terminal sends its answer to the program and does not draw it, so the picture looks the same whether the answer was right, wrong or missing. Only the recorded result says which code came back.

## The original

No exemplar has been captured yet; it will come from **DEC VT52 (emulated by MAME, needs your own ROMs)**.

*Caveat:* Target: VT52 firmware in MAME, not a physical terminal. No native capture yet.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Documented: a cited passage states the rule.

- [DECscope User's Manual EK-VT5X-OP-001](https://bitsavers.org/pdf/dec/terminal/vt52/EK-VT5X-OP-001_DECscope_Users_Manual_Mar77.pdf), EK-VT5X-OP-001, Mar 1977 — Printed p. 22, item 15: “A VT52 answers ESC Z with ESC / K or ESC / L according to copier configuration.”

<sub>Audited 2026-11-30</sub>

## Sources

- [DECscope User's Manual EK-VT5X-OP-001](https://bitsavers.org/pdf/dec/terminal/vt52/EK-VT5X-OP-001_DECscope_Users_Manual_Mar77.pdf), EK-VT5X-OP-001, Mar 1977 — Printed p. 22, item 15, Identify

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt52/native/identify` · status draft · origin dec-vt52 · home `dec-vt52` · sequences `ESC Z`</sub>
