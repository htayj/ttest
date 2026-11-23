# Switching between national and international alphabets

VT220s can work with one of several national 7-bit alphabets, in which a few symbols are replaced by letters such as £, Ä or Ø, or with DEC's 8-bit multinational alphabet that has all of them at once. A single switch selects between the two ways of working.

## What you should see

The terminal was asked to switch to national alphabets. On a terminal that can report this switch, "Terminal answered:" should say ?42 is set, matching "Correct answer". A real VT220 cannot send this report. No alphabet sample is drawn here, so this picture does not demonstrate that any letters changed.

## The original

![Switching between national and international alphabets as the original showed it](exemplar.png)

Legacy capture: rendering environment unpinned.

Captured on **xterm acting as a VT220 (stand-in)** <sub>`xterm-220 412` · run `2026-11-15T195225Z-cc07`, 2026-11-15T19:52:25Z, test `dec-vt220/modes/decnrcm-is-a-mode#demo`</sub>

*Caveat:* Stand-in: no VT220 emulator runs here without ROMs (MAME vt240 needs them), so this is xterm configured to identify as a VT220 (decTerminalID 220), not DEC VT220 firmware. The switch is read back with DECRQM, a VT320 report a real VT220 does not have.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/references/2026-11-19T004315Z-36b5/dec-vt220.lisp.card.md)<br><sub>Earlier runs: [2026-11-16T000530Z-5430](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.card.md#dec-vt220-modes-decnrcm-is-a-mode), [2026-11-15T221254Z-2075](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.card.md)</sub> | DEC VT220 (DEC Level 2) | ❌ fail | <a href="../../../../results/ghostty-vt/references/2026-11-19T004315Z-36b5/dec-vt220.lisp.evidence/dec-vt220/modes/decnrcm-is-a-mode--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004315Z-36b5/dec-vt220.lisp.evidence/dec-vt220/modes/decnrcm-is-a-mode--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004315Z-36b5/dec-vt220.lisp.evidence/dec-vt220/modes/decnrcm-is-a-mode--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt220-modes-decnrcm-is-a-mode) | DEC VT320 (DEC Level 3) | ❌ fail | <a href="../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt220/modes/decnrcm-is-a-mode--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt220/modes/decnrcm-is-a-mode--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt220/modes/decnrcm-is-a-mode--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt220-modes-decnrcm-is-a-mode) | DEC VT420 (DEC Level 4) | ❌ fail | <a href="../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt220/modes/decnrcm-is-a-mode--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt220/modes/decnrcm-is-a-mode--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt220/modes/decnrcm-is-a-mode--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt220-modes-decnrcm-is-a-mode) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | <a href="../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt220/modes/decnrcm-is-a-mode--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt220/modes/decnrcm-is-a-mode--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt220/modes/decnrcm-is-a-mode--demo.txt) |
| [xterm acting as a VT220](../../../../results/xterm-220/pairs/2026-11-21T194936Z-e88f/run.lisp.card.md)<br><sub>Earlier runs: [2026-11-15T221136Z-124a](../../../../results/xterm-220/run-2026-11-15T221135Z.lisp.card.md)</sub> | DEC VT220 (DEC Level 2) | ❔ unobservable | <a href="../../../../results/xterm-220/pairs/2026-11-21T194936Z-e88f/run.lisp.evidence/2026-11-21T194936Z-e88f/1/72/captures/dec-vt220-modes-decnrcm-is-a-mode--demo.png"><img src="../../../../results/xterm-220/pairs/2026-11-21T194936Z-e88f/run.lisp.evidence/2026-11-21T194936Z-e88f/1/72/captures/dec-vt220-modes-decnrcm-is-a-mode--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as an eight-bit VT220](../../../../results/xterm-220-8bit/pairs/2026-11-21T212450Z-9e17/run.lisp.card.md)<br><sub>Earlier runs: [2026-11-15T221217Z-1afc](../../../../results/xterm-220-8bit/run-2026-11-15T221217Z.lisp.card.md)</sub> | DEC VT220 (DEC Level 2) | ❔ unobservable | <a href="../../../../results/xterm-220-8bit/pairs/2026-11-21T212450Z-9e17/run.lisp.evidence/2026-11-21T212450Z-9e17/1/72/captures/dec-vt220-modes-decnrcm-is-a-mode--demo.png"><img src="../../../../results/xterm-220-8bit/pairs/2026-11-21T212450Z-9e17/run.lisp.evidence/2026-11-21T212450Z-9e17/1/72/captures/dec-vt220-modes-decnrcm-is-a-mode--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/pairs/2026-11-22T023608Z-b465/run.lisp.card.md)<br><sub>Earlier runs: [2026-11-15T221141Z-5742](../../../../results/xterm-420/run-2026-11-15T221141Z.lisp.card.md)</sub> | DEC VT220 (DEC Level 2) | ✅ pass | <a href="../../../../results/xterm-420/pairs/2026-11-22T023608Z-b465/run.lisp.evidence/2026-11-22T023608Z-b465/1/72/captures/dec-vt220-modes-decnrcm-is-a-mode--demo.png"><img src="../../../../results/xterm-420/pairs/2026-11-22T023608Z-b465/run.lisp.evidence/2026-11-22T023608Z-b465/1/72/captures/dec-vt220-modes-decnrcm-is-a-mode--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt220-modes-decnrcm-is-a-mode) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt220/modes/decnrcm-is-a-mode--demo.png"><img src="../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt220/modes/decnrcm-is-a-mode--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm-220--dec-vt220](../../../../results/matrix/xterm-220--dec-vt220.md), [xterm-220-8bit--dec-vt220](../../../../results/matrix/xterm-220-8bit--dec-vt220.md), [xterm-320--dec-vt320](../../../../results/matrix/xterm-320--dec-vt320.md), [xterm-420--dec-vt220](../../../../results/matrix/xterm-420--dec-vt220.md), [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [VT220 Programmer Reference Manual EK-VT220-RM-002](https://vt100.net/docs/vt220-rm/contents.html), EK-VT220-RM-002 — Chapter 4, 4.6.19 Character Set Mode (DECNRCM)
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, DECNRCM, p. 5-126
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECNRCM—National Replacement Character Set Mode
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI ? Pm h, Ps = 4 2

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt220/modes/decnrcm-is-a-mode` · status draft · origin dec-vt220 · home `dec-vt220` · sequences `DECNRCM: CSI ?42 h`</sub>
