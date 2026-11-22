# A soft reset makes new text plain and erasable again

Text styles such as reverse video, and the "protected" mark that keeps text safe from selective erasing, apply to everything written after they are switched on. A soft reset must switch both off, so text written after it looks plain and can be erased.

## What you should see

The word BLINKING on row 14 was written before the soft reset and flashes on and off. Row 6, written after the reset, reads "This line must be plain, not in reverse video." in ordinary, steady characters. Row 8 has been selectively erased and is empty. The reset must clear styles for new text, not change the blinking text already drawn.

## The original

![A soft reset makes new text plain and erasable again as the original showed it](exemplar.gif)

*Change seen during 4.0 seconds (target region).*

Captured on **xterm acting as a VT420 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T235613Z-8a8c`, 2026-11-15T23:56:13Z, test `dec-vt220/reset/decstr-resets-character-attributes#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* Stand-in: no VT220 emulator runs here without ROMs, and reading back what is on the screen needs the VT420's checksum report, so this is xterm configured as a VT420 (decTerminalID 420), not DEC VT220 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.card.md#dec-vt220-reset-decstr-resets-character-attributes)<br><sub>Earlier runs: [2026-11-16T000530Z-5430](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.card.md#dec-vt220-reset-decstr-resets-character-attributes)</sub> | DEC VT220 (DEC Level 2) | ❌ fail | <a href="../../../../results/ghostty-vt/references/2026-11-19T004315Z-36b5/dec-vt220.lisp.evidence/dec-vt220/reset/decstr-resets-character-attributes--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004315Z-36b5/dec-vt220.lisp.evidence/dec-vt220/reset/decstr-resets-character-attributes--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004315Z-36b5/dec-vt220.lisp.evidence/dec-vt220/reset/decstr-resets-character-attributes--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt220-reset-decstr-resets-character-attributes) | DEC VT320 (DEC Level 3) | ❌ fail | <a href="../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-attributes--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-attributes--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-attributes--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt220-reset-decstr-resets-character-attributes)<br><sub>Earlier runs: [2026-11-16T001526Z-a5a0](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt220-reset-decstr-resets-character-attributes), [2026-11-16T000824Z-f3df](../../../../results/ghostty-vt/run-2026-11-16T000824Z.lisp.card.md)</sub> | DEC VT420 (DEC Level 4) | ❌ fail | <a href="../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7/dec-vt420.lisp.evidence/dec-vt220/reset/decstr-resets-character-attributes--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7/dec-vt420.lisp.evidence/dec-vt220/reset/decstr-resets-character-attributes--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7/dec-vt420.lisp.evidence/dec-vt220/reset/decstr-resets-character-attributes--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt220-reset-decstr-resets-character-attributes)<br><sub>Earlier runs: [2026-11-16T002257Z-2db1](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt220-reset-decstr-resets-character-attributes), [2026-11-16T001548Z-4d60](../../../../results/ghostty-vt/run-2026-11-16T001548Z.lisp.card.md)</sub> | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | <a href="../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt220/reset/decstr-resets-character-attributes--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt220/reset/decstr-resets-character-attributes--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt220/reset/decstr-resets-character-attributes--demo.txt) |
| [xterm acting as a VT220](../../../../results/xterm-220/run-2026-11-16T010752Z.lisp.card.md#dec-vt220-reset-decstr-resets-character-attributes) | DEC VT220 (DEC Level 2) | ❔ unobservable | <a href="../../../../results/xterm-220/run-2026-11-16T000114Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-attributes--demo.gif"><img src="../../../../results/xterm-220/run-2026-11-16T000114Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-attributes--demo.gif" alt="animation demo" width="240"></a> |
| [xterm acting as an eight-bit VT220](../../../../results/xterm-220-8bit/run-2026-11-16T011852Z.lisp.card.md#dec-vt220-reset-decstr-resets-character-attributes) | DEC VT220 (DEC Level 2) | ❔ unobservable | <a href="../../../../results/xterm-220-8bit/run-2026-11-16T000324Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-attributes--demo.gif"><img src="../../../../results/xterm-220-8bit/run-2026-11-16T000324Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-attributes--demo.gif" alt="animation demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010955Z.lisp.card.md#dec-vt220-reset-decstr-resets-character-attributes) | DEC VT220 (DEC Level 2) | ✅ pass | <a href="../../../../results/xterm-420/run-2026-11-15T235613Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-attributes--demo.gif"><img src="../../../../results/xterm-420/run-2026-11-15T235613Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-attributes--demo.gif" alt="animation demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#dec-vt220-reset-decstr-resets-character-attributes)<br><sub>Earlier runs: [2026-11-16T000534Z-d98e](../../../../results/xterm-420/run-2026-11-16T000534Z.lisp.card.md)</sub> | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/xterm-420/run-2026-11-16T001237Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-attributes--demo.gif"><img src="../../../../results/xterm-420/run-2026-11-16T001237Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-attributes--demo.gif" alt="animation demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt220-reset-decstr-resets-character-attributes)<br><sub>Earlier runs: [2026-11-16T000828Z-c5c4](../../../../results/xterm-520/run-2026-11-16T000828Z.lisp.card.md)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-520/run-2026-11-16T001530Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-attributes--demo.gif"><img src="../../../../results/xterm-520/run-2026-11-16T001530Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-attributes--demo.gif" alt="animation demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt220-reset-decstr-resets-character-attributes)<br><sub>Earlier runs: [2026-11-16T001211Z-c888](../../../../results/xterm-525/run-2026-11-16T001210Z.lisp.card.md)</sub> | DEC VT520 / VT525 (DEC Level 5) | ❔ unobservable | <a href="../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-attributes--demo.gif"><img src="../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-attributes--demo.gif" alt="animation demo" width="240"></a> |

## Sources

- [VT220 Programmer Reference Manual EK-VT220-RM-002](https://vt100.net/docs/vt220-rm/contents.html), EK-VT220-RM-002 — Chapter 4, 4.18.1 Soft Terminal Reset (DECSTR), Table 4-10, Video character attributes; Selective erase attributes
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 4, SOFT TERMINAL RESET DECSTR, Current Rendition; Current Attributes
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECSTR—Soft Terminal Reset, Table 5–9, SGR; DECSCA

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt220/reset/decstr-resets-character-attributes` · status draft · origin dec-vt220 · home `dec-vt220` · sequences `DECSTR: CSI ! p`, `SGR: CSI Pm m`, `DECSCA: CSI Ps" q`, `DECSEL: CSI ?Ps K`</sub>
