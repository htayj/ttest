# Text styles add up

With the Advanced Video Option fitted, bold, underline, blinking and reverse video are separate switches. Turning one on does not turn another off, so a program can show a word both bold and underlined. The base VT100 without that add-on cannot display these combinations.

## What you should see

Row 6 shows ALL bold, underlined and reversed, flashing on and off. Row 8 shows BU bold and underlined, switched on one after the other, and staying steady. If styles replace each other rather than adding up, one or more of these effects is missing.

## The original

![Text styles add up as the original showed it](exemplar.gif)

*Change seen during 4.0 seconds (target region).*

Captured on **xterm acting as a VT102 (stand-in)** <sub>`xterm-102 412` · run `2026-11-15T235308Z-a29f`, 2026-11-15T23:53:08Z, test `dec-vt100/sgr/sgr-attributes-combine#demo`</sub>

*Caveat:* The terminal-simulator VT100 has no Advanced Video Option and cannot blink text or combine these attributes. xterm identifying as a VT102 stands in to demonstrate them: a modern reimplementation, not DEC firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T011123Z.lisp.card.md#dec-vt100-sgr-sgr-attributes-combine) | DEC VT100 (strict; AVO optional) | ❔ unobservable | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T011123Z.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T011123Z.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-m2c5-dec-vt102.lisp.card.md#dec-vt100-sgr-sgr-attributes-combine) | DEC VT102 (DEC Level 1) | ❔ unobservable | [screen render demo](../../../../results/ghostty-vt/run-m2c5-dec-vt102.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-m2c5-dec-vt102.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.card.md#dec-vt100-sgr-sgr-attributes-combine) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt100-sgr-sgr-attributes-combine) | DEC VT320 (DEC Level 3) | ❔ unobservable | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt100-sgr-sgr-attributes-combine) | DEC VT420 (DEC Level 4) | ❔ unobservable | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt100-sgr-sgr-attributes-combine) | DEC VT520 / VT525 (DEC Level 5) | ❔ unobservable | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.txt) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-2026-11-16T010750Z.lisp.card.md#dec-vt100-sgr-sgr-attributes-combine) | DEC VT100 (strict; AVO optional) | ❔ unobservable |  |
| [tmux inside xterm](../../../../results/tmux-in-xterm/run-2026-11-16T010844Z.lisp.card.md#dec-vt100-sgr-sgr-attributes-combine) | DEC VT102 (DEC Level 1) | ❔ unobservable | [Animation — open GIF](../../../../results/tmux-in-xterm/run-2026-11-16T010844Z.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.gif) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T235306Z.lisp.card.md#dec-vt100-sgr-sgr-attributes-combine) | DEC VT100 (strict; AVO optional) | ❔ unobservable | [Animation — open GIF](../../../../results/xterm-102/run-2026-11-15T235306Z.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.gif) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-16T010513Z.lisp.card.md#dec-vt100-sgr-sgr-attributes-combine) | DEC VT102 (DEC Level 1) | ❔ unobservable | [Animation — open GIF](../../../../results/xterm-102/run-2026-11-16T010513Z.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.gif) |
| [xterm acting as a VT220](../../../../results/xterm-220/run-2026-11-16T010951Z.lisp.card.md#dec-vt100-sgr-sgr-attributes-combine) | DEC VT102 (DEC Level 1) | ❔ unobservable | [Animation — open GIF](../../../../results/xterm-220/run-2026-11-16T010951Z.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.gif) |
| [xterm acting as a VT220](../../../../results/xterm-220/run-2026-11-16T010752Z.lisp.card.md#dec-vt100-sgr-sgr-attributes-combine) | DEC VT220 (DEC Level 2) | ❔ unobservable | [Animation — open GIF](../../../../results/xterm-220/run-2026-11-16T010752Z.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.gif) |
| [xterm acting as an eight-bit VT220](../../../../results/xterm-220-8bit/run-2026-11-16T011852Z.lisp.card.md#dec-vt100-sgr-sgr-attributes-combine) | DEC VT220 (DEC Level 2) | ❔ unobservable | [Animation — open GIF](../../../../results/xterm-220-8bit/run-2026-11-16T011852Z.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.gif) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-16T013236Z.lisp.card.md#dec-vt100-sgr-sgr-attributes-combine) | DEC VT102 (DEC Level 1) | ❔ unobservable | [Animation — open GIF](../../../../results/xterm-320/run-2026-11-16T013236Z.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.gif) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-16T013044Z.lisp.card.md#dec-vt100-sgr-sgr-attributes-combine) | DEC VT220 (DEC Level 2) | ❔ unobservable | [Animation — open GIF](../../../../results/xterm-320/run-2026-11-16T013044Z.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.gif) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-16T012843Z.lisp.card.md#dec-vt100-sgr-sgr-attributes-combine) | DEC VT320 (DEC Level 3) | ❔ unobservable | [Animation — open GIF](../../../../results/xterm-320/run-2026-11-16T012843Z.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.gif) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T011128Z.lisp.card.md#dec-vt100-sgr-sgr-attributes-combine) | DEC VT100 (strict; AVO optional) | ❔ unobservable | [Animation — open GIF](../../../../results/xterm-420/run-2026-11-16T011128Z.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.gif) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T011154Z.lisp.card.md#dec-vt100-sgr-sgr-attributes-combine) | DEC VT102 (DEC Level 1) | ✅ pass | [Animation — open GIF](../../../../results/xterm-420/run-2026-11-16T011154Z.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.gif) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010955Z.lisp.card.md#dec-vt100-sgr-sgr-attributes-combine) | DEC VT220 (DEC Level 2) | ✅ pass | [Animation — open GIF](../../../../results/xterm-420/run-2026-11-16T010955Z.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.gif) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010753Z.lisp.card.md#dec-vt100-sgr-sgr-attributes-combine) | DEC VT320 (DEC Level 3) | ✅ pass | [Animation — open GIF](../../../../results/xterm-420/run-2026-11-16T010753Z.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.gif) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#dec-vt100-sgr-sgr-attributes-combine) | DEC VT420 (DEC Level 4) | ✅ pass | [Animation — open GIF](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.gif) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011525Z.lisp.card.md#dec-vt100-sgr-sgr-attributes-combine) | DEC VT102 (DEC Level 1) | ✅ pass | [Animation — open GIF](../../../../results/xterm-520/run-2026-11-16T011525Z.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.gif) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011330Z.lisp.card.md#dec-vt100-sgr-sgr-attributes-combine) | DEC VT220 (DEC Level 2) | ✅ pass | [Animation — open GIF](../../../../results/xterm-520/run-2026-11-16T011330Z.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.gif) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011131Z.lisp.card.md#dec-vt100-sgr-sgr-attributes-combine) | DEC VT320 (DEC Level 3) | ✅ pass | [Animation — open GIF](../../../../results/xterm-520/run-2026-11-16T011131Z.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.gif) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.card.md#dec-vt100-sgr-sgr-attributes-combine) | DEC VT420 (DEC Level 4) | ✅ pass | [Animation — open GIF](../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.gif) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt100-sgr-sgr-attributes-combine) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [Animation — open GIF](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.gif) |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt100-sgr-sgr-attributes-combine) | DEC VT520 / VT525 (DEC Level 5) | 🔒 refused-by-policy | [Animation — open GIF](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.gif) |

## Sources

- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, 3.3.3, SGR (all following characters are rendered according to the parameters until the next SGR)
- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 4, Advanced Video Option (all attributes available at the same time)
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, SELECT GRAPHIC RENDITION (SGR)

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt100/sgr/sgr-attributes-combine` · status verified-provisional · origin dec-vt100 · home `dec-vt100` · sequences `SGR: CSI Ps;… m`</sub>
