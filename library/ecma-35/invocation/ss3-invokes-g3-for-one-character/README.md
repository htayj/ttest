# Using character slot G3 for just one character

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

## What you should see

Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

## The original

No exemplar has been captured yet; it will come from **Native xterm in an isolated X11 window**.

*Caveat:* Reference gap: the base VT100 firmware route is not established for G3 invocation. This is a diagnostic xterm stand-in, not an originating ECMA implementation or firmware proof. The DEC special graphics set is only the glyph vehicle; the shift semantics are ECMA-35's.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/references/2026-11-20T201944Z-1990/run.lisp.card.md)<br><sub>Earlier runs: [2026-11-16T172227Z-b1a5](../../../../results/ghostty-vt/references/2026-11-16T172227Z-b1a5/selected-library-ecma-35-invocation-ss3-invokes-g3-for-one-character-demo.lisp), [2026-11-16T172227Z-02c1](../../../../results/ghostty-vt/references/2026-11-16T172227Z-02c1/selected-library-ecma-35-invocation-ss3-invokes-g3-for-one-character-scored.lisp)</sub> | ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition) | ✅ pass | <a href="../../../../results/ghostty-vt/references/2026-11-20T201944Z-1990/run.lisp.evidence/ecma-35/invocation/ss3-invokes-g3-for-one-character--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-20T201944Z-1990/run.lisp.evidence/ecma-35/invocation/ss3-invokes-g3-for-one-character--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-20T201944Z-1990/run.lisp.evidence/ecma-35/invocation/ss3-invokes-g3-for-one-character--demo.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/references/2026-11-16T172613Z-7bf2/xterm-ss3-invokes-g3-for-one-character-demo.lisp.card.md)<br><sub>Earlier runs: [2026-11-16T172552Z-69f7](../../../../results/xterm/references/2026-11-16T172552Z-69f7/xterm-ss3-invokes-g3-for-one-character-scored.lisp.card.md)</sub> | ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition) | ❔ unobservable | <a href="../../../../results/xterm/references/2026-11-16T172613Z-7bf2/xterm-ss3-invokes-g3-for-one-character-demo.lisp.evidence/2026-11-16T172613Z-7bf2/1/1/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo.png"><img src="../../../../results/xterm/references/2026-11-16T172613Z-7bf2/xterm-ss3-invokes-g3-for-one-character-demo.lisp.evidence/2026-11-16T172613Z-7bf2/1/1/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [st--st](../../../../results/matrix/st--st.md), [urxvt--rxvt-unicode](../../../../results/matrix/urxvt--rxvt-unicode.md), [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm-102--dec-vt100](../../../../results/matrix/xterm-102--dec-vt100.md), [xterm-102--dec-vt102](../../../../results/matrix/xterm-102--dec-vt102.md), [xterm-102--ecma-35](../../../../results/matrix/xterm-102--ecma-35.md), [xterm-220--dec-vt220](../../../../results/matrix/xterm-220--dec-vt220.md), [xterm-220-8bit--dec-vt220](../../../../results/matrix/xterm-220-8bit--dec-vt220.md), [xterm-220-udk--dec-vt220](../../../../results/matrix/xterm-220-udk--dec-vt220.md), [xterm-320--dec-vt320](../../../../results/matrix/xterm-320--dec-vt320.md), [xterm-420--dec-vt100](../../../../results/matrix/xterm-420--dec-vt100.md), [xterm-420--dec-vt102](../../../../results/matrix/xterm-420--dec-vt102.md), [xterm-420--dec-vt220](../../../../results/matrix/xterm-420--dec-vt220.md), [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-420--ecma-35](../../../../results/matrix/xterm-420--ecma-35.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [ECMA-35 Character Code Structure and Extension Techniques](https://ecma-international.org/wp-content/uploads/ECMA-35_6th_edition_december_1994.pdf), 6th edition, December 1994 — 9.4 Invocation of single graphic characters by means of shift functions, pp. 23-24; single-shift area is GL in this 7-bit example
- [ECMA-35 Character Code Structure and Extension Techniques](https://ecma-international.org/wp-content/uploads/ECMA-35_6th_edition_december_1994.pdf), 6th edition, December 1994 — 14.3.2 Specifications, p. 35; designation into G2/G3
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using ESC, ESC + C, Designate G3 Character Set; ESC O, SS3

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`ecma-35/invocation/ss3-invokes-g3-for-one-character` · status draft · origin ecma-35 · home `ecma-35` · sequences `ESC +0NAMESCS`, `ESC ONAMESS3`</sub>
