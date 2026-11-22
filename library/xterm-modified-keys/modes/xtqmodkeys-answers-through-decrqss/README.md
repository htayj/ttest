# Asking for the keyboard setting through the general settings report

Besides its own question for the extended keyboard setting, xterm also answers it through the general "report a setting" mechanism that DEC terminals use for their own settings. Programs that already use that mechanism can read the keyboard setting the same way.

## What you should see

The extended keyboard setting (number 4) was set to level 2, then requested through the general settings report. The line "Terminal answered:" must read DECRQSS "&gt;4m" answered "&gt;4;2m" (flag 1), like the line "Correct answer:" above it. "answered nothing" means the terminal does not know this setting; "(no answer)" means it does not answer settings reports at all.

## The original

![Asking for the keyboard setting through the general settings report as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T222042Z-aef4`, 2026-11-15T22:20:42Z, test `xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where this report comes from, so it is the reference itself; the picture is xterm's own window.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss)<br><sub>Earlier runs: [2026-11-15T222055Z-ee70](../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss), [2026-11-15T200418Z-1f4e](../../../../results/ghostty-vt/run-2026-11-15T200417Z.lisp.card.md)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ❔ unobservable | <a href="../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T194449Z.lisp.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | XTerm keyboard encoding extensions (modifyOtherKeys, formatOtherKeys, PC-style keys) | ❔ unobservable | <a href="../../../../results/ghostty-vt/run-2026-11-15T194449Z.lisp.evidence/xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-15T194449Z.lisp.evidence/xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T194449Z.lisp.evidence/xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss--demo.txt) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss)<br><sub>Earlier runs: [2026-11-16T011432Z-47b7](../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss), [2026-11-15T200405Z-a330](../../../../results/xterm-420/run-2026-11-15T200405Z.lisp.card.md)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-420/pairs/2026-11-21T131619Z-5e6f/run.lisp.evidence/2026-11-21T131619Z-5e6f/1/61/captures/xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss--demo.png"><img src="../../../../results/xterm-420/pairs/2026-11-21T131619Z-5e6f/run.lisp.evidence/2026-11-21T131619Z-5e6f/1/61/captures/xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T194448Z.lisp.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | XTerm keyboard encoding extensions (modifyOtherKeys, formatOtherKeys, PC-style keys) | ✅ pass | <a href="../../../../results/xterm-420/run-2026-11-15T194448Z.lisp.evidence/xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss--demo.png"><img src="../../../../results/xterm-420/run-2026-11-15T194448Z.lisp.evidence/xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.evidence/xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss--demo.png"><img src="../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.evidence/xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [alacritty--xterm-modified-keys](../../../../results/matrix/alacritty--xterm-modified-keys.md), [foot--xterm-modified-keys](../../../../results/matrix/foot--xterm-modified-keys.md), [ghostty--xterm-modified-keys](../../../../results/matrix/ghostty--xterm-modified-keys.md), [kitty--xterm-modified-keys](../../../../results/matrix/kitty--xterm-modified-keys.md), [st--xterm-modified-keys](../../../../results/matrix/st--xterm-modified-keys.md), [urxvt--xterm-modified-keys](../../../../results/matrix/urxvt--xterm-modified-keys.md), [wezterm--xterm-modified-keys](../../../../results/matrix/wezterm--xterm-modified-keys.md), [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm--xterm-modified-keys](../../../../results/matrix/xterm--xterm-modified-keys.md), [xterm-102--xterm-modified-keys](../../../../results/matrix/xterm-102--xterm-modified-keys.md), [xterm-220--xterm-modified-keys](../../../../results/matrix/xterm-220--xterm-modified-keys.md), [xterm-220-8bit--xterm-modified-keys](../../../../results/matrix/xterm-220-8bit--xterm-modified-keys.md), [xterm-220-udk--xterm-modified-keys](../../../../results/matrix/xterm-220-udk--xterm-modified-keys.md), [xterm-320--xterm-modified-keys](../../../../results/matrix/xterm-320--xterm-modified-keys.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-420--xterm-modified-keys](../../../../results/matrix/xterm-420--xterm-modified-keys.md), [xterm-520--xterm-modified-keys](../../../../results/matrix/xterm-520--xterm-modified-keys.md), [xterm-525--xterm-modified-keys](../../../../results/matrix/xterm-525--xterm-modified-keys.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Device-Control functions, DCS $ q Pt ST, Request Status String (DECRQSS), &gt; Pm m -&gt; XTQMODKEYS (xterm)

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss` · status verified · origin xterm · home `xterm-modified-keys` · sequences `XTMODKEYS: CSI >4;2 m`, `DCS $q>4m ST`</sub>
