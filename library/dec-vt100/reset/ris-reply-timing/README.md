# How long a full reset keeps the terminal from answering

A full reset makes a VT100 run its power-on self-test, and DEC's guide warns that characters arriving during it are thrown away. This check measures that pause. It resets the terminal, asks for the cursor position on a fixed timetable, notes when the first answer comes back and counts every answer. It then waits for a quiet line before reading the screen state once. The same timetable without the reset is the comparison. This is a measurement for the test suite's own use, not a conformance check.

## What you should see

The top rows explain the check: rows 5 to 10 were a scrolling region with origin mode on, then the terminal was fully reset and left alone for ten seconds before it was asked three times where its cursor was. Row 15 is empty: a line written there before the reset was erased by it. The bottom row starts with the letter A, written after a jump to row 99, and after a gap reads "&lt;- A belongs here". If an answer is missing or the jump does not reach the bottom row, the check stops before the picture is taken and reports why, including how long the terminal stayed silent.

## The original

No exemplar has been captured yet; it will come from **Genuine VT100 firmware (emulated)**.

*Caveat:* Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. In two cold diagnostic runs the immediate schedule missed one reply; after the ten-second wait all three replies arrived. This is not a measurement on physical hardware or an exemplar of reset conformance.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Documented: a cited passage states the rule.

- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, 3.2 Communications Protocols: “Reset and Self-Test reinitialize the terminal and clear its input buffer, so characters that arrive meanwhile are lost unprocessed. The host either treats the reset as an XOFF and waits for XON, or waits at least 10 seconds.”
- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — §3.3.3 RIS: “RIS returns the terminal to its power-on state and runs the power-up self-test.”

The guide gives the host's wait but not how long a particular terminal stays unresponsive; this draft diagnostic measures that and is not coverage of dec-vt100/reset/ris-resets-margins-and-origin-mode.

<sub>Audited 2026-11-30</sub>

## Sources

- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, 3.2 Communications Protocols (Reset and Self-Test reinitialize the terminal and erase its input buffer, so characters received meanwhile are destroyed; the host either waits for XON or delays at least 10 seconds)
- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, 3.3.3, RIS (reset to the power-on state, which runs the power-up self-test)
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Appendix D, D.2 Reset to Initial State (RIS), note 2 and Algorithm

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt100/reset/ris-reply-timing` · status draft · origin dec-vt100 · home `dec-vt100` · sequences `ESC cNAMERIS`, `DSR: CSI 6 n`, `CPR: CSI Pl;Pc R`, `DECSTBM: CSI Pt;Pb r`, `DECOM: CSI ?6 h`</sub>
