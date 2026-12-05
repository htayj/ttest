# Colours for bold, underlined or reverse text (VT525)

Older terminals showed bold, underlined, blinking or reverse text in one colour. The colour VT525 can instead show each combination of these styles in its own pair of colours, chosen by the program, and can be asked which pair it uses for each one.

## What you should see

The terminal was told to show reverse text as colour 1 (red) on colour 6 (cyan) in its alternate colour mode and then asked for that setting. The line "Terminal answered:" must end like the "Correct answer:" line above it, with answered "2;1;6,}" (a "flag" number after it does not matter). Nothing else on the screen changes, because the terminal is not in alternate colour mode. A terminal without the VT525 colour functions shows "answered nothing".

## The original

![Colours for bold, underlined or reverse text (VT525) as the original showed it](exemplar.png)

Captured on **xterm acting as a colour VT525 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-525 412` · run `2026-11-15T221942Z-ea3b`, 2026-11-15T22:19:42Z, test `dec-vt520/colour/decatc-assigns-attribute-colours#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* Stand-in: xterm 412 configured as a VT525 (decTerminalID 525), not DEC firmware. Checksum reads are refused; this setting is read through DECRQSS.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt520-colour-decatc-assigns-attribute-colours)<br><sub>Earlier runs: [2026-11-16T173321Z-6927](../../../../results/ghostty-vt/references/2026-11-16T173321Z-6927/v7-ghostty-vt520.lisp), [2026-11-16T002257Z-2db1](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt520-colour-decatc-assigns-attribute-colours), [2026-11-16T001548Z-4d60](../../../../results/ghostty-vt/run-2026-11-16T001548Z.lisp.card.md#dec-vt520-colour-decatc-assigns-attribute-colours), [2026-11-15T222038Z-4f40](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt520-colour-decatc-assigns-attribute-colours)</sub> | DEC VT520 / VT525 (DEC Level 5) | – cannot be checked here | <a href="../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt520-colour-decatc-assigns-attribute-colours"><img src="../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt520/colour/decatc-assigns-attribute-colours--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt520/colour/decatc-assigns-attribute-colours--demo.txt) |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt520.card.md#dec-vt520-colour-decatc-assigns-attribute-colours)<br><sub>Earlier runs: [2026-11-22T211236Z-b63d](../../../../results/xterm-520/pairs/2026-11-22T211236Z-b63d/run.lisp.card.md), [2026-11-16T011025Z-2859](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt520-colour-decatc-assigns-attribute-colours), [2026-11-16T001530Z-0040](../../../../results/xterm-520/run-2026-11-16T001530Z.lisp.card.md#dec-vt520-colour-decatc-assigns-attribute-colours), [2026-11-16T000828Z-c5c4](../../../../results/xterm-520/run-2026-11-16T000828Z.lisp.card.md#dec-vt520-colour-decatc-assigns-attribute-colours), [2026-11-15T221843Z-5be0](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt520-colour-decatc-assigns-attribute-colours)</sub> | DEC VT520 / VT525 (DEC Level 5) | ➖ not-applicable | <a href="../../../../results/xterm-520/dec-vt520.card.md#dec-vt520-colour-decatc-assigns-attribute-colours"><img src="../../../../results/xterm-520/pairs/2026-11-22T222500Z-479a/run.lisp.evidence/2026-11-22T222500Z-479a/1/4/captures/dec-vt520-colour-decatc-assigns-attribute-colours--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/dec-vt520.card.md#dec-vt520-colour-decatc-assigns-attribute-colours)<br><sub>Earlier runs: [2026-11-16T001917Z-a7db](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt520-colour-decatc-assigns-attribute-colours), [2026-11-16T001211Z-c888](../../../../results/xterm-525/run-2026-11-16T001210Z.lisp.card.md#dec-vt520-colour-decatc-assigns-attribute-colours), [2026-11-15T221942Z-ea3b](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt520-colour-decatc-assigns-attribute-colours)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-525/dec-vt520.card.md#dec-vt520-colour-decatc-assigns-attribute-colours"><img src="../../../../results/xterm-525/pairs/2026-11-22T233538Z-edf7/run.lisp.evidence/2026-11-22T233538Z-edf7/1/4/captures/dec-vt520-colour-decatc-assigns-attribute-colours--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Documented: a cited passage states the rule.

- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 2 Alternate Text Colors; chapter 5 DECATC, p. 5-22 and DECRQSS: “On the color terminal the attribute combination selects which foreground/background pair is assigned. That selector also identifies the pair to report.”

<sub>Audited 2026-11-27</sub>

## Sources

- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 5, DECATC—Alternate Text Color, p. 5-22
- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 2, 2.9.2 Alternate Text Colors, p. 2-30
- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 5, DECRQSS—Request Selection or Setting, p. 5-112 (Alternate Text Color, ,})
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI Ps ; Pf ; Pb , }, Alternate Text Color (DECATC), VT525 only

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt520/colour/decatc-assigns-attribute-colours` · status Awaiting re-verification (recorded: verified-provisional) · origin dec-vt520 · home `dec-vt520` · sequences `DECATC: CSI Ps1;Pf;Pb, }`</sub>
