# Asking the terminal for its line settings

A program can ask a VT100 for its serial-line settings, such as parity, bits per character and line speeds, and the terminal answers with a coded report. Old communication programs used it; the answer's first number says whether the terminal may also send the report on its own.

## What you should see

The terminal was asked for its line settings twice. Each "Terminal answered:" line shows ESC \[ followed by seven numbers separated by ; and a final x: the first answer starts with 2 and the second with 3, and both have 1 in the sixth place. "(no answer)" or a different shape means the request is not supported.

## The original

![Asking the terminal for its line settings as the original showed it](exemplar.png)

Legacy capture: rendering environment unpinned.

Captured on **Genuine VT100 firmware (emulated)** <sub>`terminal-simulator-vt100 0-unstable-2024-03-03` · run `2026-11-15T221032Z-3803`, 2026-11-15T22:10:32Z, test `dec-vt100/reports/decreqtparm-reply-shape#demo`</sub>

*Caveat:* Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/references/2026-11-19T004305Z-f995/dec-vt100.lisp.card.md)<br><sub>Earlier runs: [2026-11-16T011124Z-c652](../../../../results/ghostty-vt/run-2026-11-16T011123Z.lisp.card.md#dec-vt100-reports-decreqtparm-reply-shape), [2026-11-15T222121Z-c8dd](../../../../results/ghostty-vt/run-m2c1-lnm-final-2026-11-15T222100Z.lisp.card.md)</sub> | DEC VT100 (strict; AVO optional) | 🚫 unsupported | <a href="../../../../results/ghostty-vt/references/2026-11-19T004305Z-f995/dec-vt100.lisp.evidence/dec-vt100/reports/decreqtparm-reply-shape--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004305Z-f995/dec-vt100.lisp.evidence/dec-vt100/reports/decreqtparm-reply-shape--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004305Z-f995/dec-vt100.lisp.evidence/dec-vt100/reports/decreqtparm-reply-shape--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt100-reports-decreqtparm-reply-shape) | DEC VT320 (DEC Level 3) | 🚫 unsupported | <a href="../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt100/reports/decreqtparm-reply-shape--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt100/reports/decreqtparm-reply-shape--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt100/reports/decreqtparm-reply-shape--demo.txt) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-2026-11-16T010750Z.lisp.card.md#dec-vt100-reports-decreqtparm-reply-shape)<br><sub>Earlier runs: [2026-11-15T222121Z-8150](../../../../results/terminal-simulator-vt100/run-m2c1-lnm-final-2026-11-15T222100Z.lisp.card.md)</sub> | DEC VT100 (strict; AVO optional) | ✅ pass | <a href="../../../../results/terminal-simulator-vt100/run-2026-11-16T010750Z.lisp.evidence/dec-vt100/reports/decreqtparm-reply-shape--demo.png"><img src="../../../../results/terminal-simulator-vt100/run-2026-11-16T010750Z.lisp.evidence/dec-vt100/reports/decreqtparm-reply-shape--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT102](../../../../results/xterm-102/pairs/2026-11-21T183801Z-17b1/run.lisp.card.md)<br><sub>Earlier runs: [2026-11-15T235308Z-a29f](../../../../results/xterm-102/run-2026-11-15T235306Z.lisp.card.md#dec-vt100-reports-decreqtparm-reply-shape), [2026-11-15T221353Z-757c](../../../../results/xterm-102/run-2026-11-15T221353Z.lisp.card.md)</sub> | DEC VT100 (strict; AVO optional) | ✅ pass | <a href="../../../../results/xterm-102/pairs/2026-11-21T183801Z-17b1/run.lisp.evidence/2026-11-21T183801Z-17b1/1/119/captures/dec-vt100-reports-decreqtparm-reply-shape--demo.png"><img src="../../../../results/xterm-102/pairs/2026-11-21T183801Z-17b1/run.lisp.evidence/2026-11-21T183801Z-17b1/1/119/captures/dec-vt100-reports-decreqtparm-reply-shape--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/pairs/2026-11-21T091504Z-a134/run.lisp.card.md)<br><sub>Earlier runs: [2026-11-15T222125Z-ba4d](../../../../results/xterm-420/run-2026-11-15T222125Z.lisp.card.md)</sub> | DEC VT100 (strict; AVO optional) · all levels | 🚫 unsupported | <a href="../../../../results/xterm-420/pairs/2026-11-21T091504Z-a134/run.lisp.evidence/2026-11-21T091504Z-a134/1/119/captures/dec-vt100-reports-decreqtparm-reply-shape--demo.png"><img src="../../../../results/xterm-420/pairs/2026-11-21T091504Z-a134/run.lisp.evidence/2026-11-21T091504Z-a134/1/119/captures/dec-vt100-reports-decreqtparm-reply-shape--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/pairs/2026-11-22T004509Z-aeca/run.lisp.card.md)<br><sub>Earlier runs: [2026-11-16T011128Z-9442](../../../../results/xterm-420/run-2026-11-16T011128Z.lisp.card.md#dec-vt100-reports-decreqtparm-reply-shape), [2026-11-15T221322Z-68bd](../../../../results/xterm-420/run-2026-11-15T221322Z.lisp.card.md)</sub> | DEC VT100 (strict; AVO optional) · capped at level 1 | 🚫 unsupported | <a href="../../../../results/xterm-420/pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/119/captures/dec-vt100-reports-decreqtparm-reply-shape--demo.png"><img src="../../../../results/xterm-420/pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/119/captures/dec-vt100-reports-decreqtparm-reply-shape--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm-102--dec-vt100](../../../../results/matrix/xterm-102--dec-vt100.md), [xterm-420--dec-vt100](../../../../results/matrix/xterm-420--dec-vt100.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, 3.3.3, DECREQTPARM and DECREPTPARM (parameter table)
- [VT100 Series Video Terminal Technical Manual](https://vt100.net/docs/vt100-tm/), EK-VT100-TM-003, July 1982 — Chapter 7, 7.4.2.3 (DECREPTPARM parameters, defaults and ranges)
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI Ps x (DECREQTPARM)

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt100/reports/decreqtparm-reply-shape` · status Awaiting re-verification (recorded: verified) · origin dec-vt100 · home `dec-vt100` · sequences `DECREQTPARM: CSI Ps x`, `DECREPTPARM: CSI Ps;… x`</sub>
