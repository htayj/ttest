# Asking the keyboard to report Ctrl and Alt combinations in full

Ordinarily a terminal cannot tell a program about some key combinations, such as Ctrl together with a digit or Ctrl+Shift+a letter. A program like an editor can switch on an extended keyboard setting that spells such combinations out, ask the terminal whether the setting is on, and switch it back to the default when it exits.

## What you should see

The extended keyboard setting (number 4) was set to level 2 and the terminal was asked for it: the first "Terminal answered:" line must read ESC \[ &gt; 4 ; 2 m. Then the setting was returned to its default and asked for again: the second line must read ESC \[ &gt; 4 ; 0 m. Each must match the "Correct answer:" line above it. A 0 in the first answer means the setting was ignored; "(no answer)" means the terminal cannot report it.

## The original

![Asking the keyboard to report Ctrl and Alt combinations in full as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T222042Z-aef4`, 2026-11-15T22:20:42Z, test `xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where modifyOtherKeys comes from, so it is the reference itself; the picture is xterm's own window.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys)<br><sub>Earlier runs: [2026-11-15T222055Z-ee70](../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys), [2026-11-15T200418Z-1f4e](../../../../results/ghostty-vt/run-2026-11-15T200417Z.lisp.card.md)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | 🚫 unsupported | <a href="../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T194449Z.lisp.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) | XTerm keyboard encoding extensions (modifyOtherKeys, formatOtherKeys, PC-style keys) | 🚫 unsupported | <a href="../../../../results/ghostty-vt/run-2026-11-15T194449Z.lisp.evidence/xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-15T194449Z.lisp.evidence/xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T194449Z.lisp.evidence/xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys--demo.txt) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys)<br><sub>Earlier runs: [2026-11-16T011432Z-47b7](../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys), [2026-11-15T200405Z-a330](../../../../results/xterm-420/run-2026-11-15T200405Z.lisp.card.md)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-420/pairs/2026-11-21T131619Z-5e6f/run.lisp.evidence/2026-11-21T131619Z-5e6f/1/59/captures/xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys--demo.png"><img src="../../../../results/xterm-420/pairs/2026-11-21T131619Z-5e6f/run.lisp.evidence/2026-11-21T131619Z-5e6f/1/59/captures/xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T194448Z.lisp.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) | XTerm keyboard encoding extensions (modifyOtherKeys, formatOtherKeys, PC-style keys) | ✅ pass | <a href="../../../../results/xterm-420/run-2026-11-15T194448Z.lisp.evidence/xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys--demo.png"><img src="../../../../results/xterm-420/run-2026-11-15T194448Z.lisp.evidence/xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.evidence/xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys--demo.png"><img src="../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.evidence/xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [alacritty--xterm-modified-keys](../../../../results/matrix/alacritty--xterm-modified-keys.md), [foot--xterm-modified-keys](../../../../results/matrix/foot--xterm-modified-keys.md), [ghostty--xterm-modified-keys](../../../../results/matrix/ghostty--xterm-modified-keys.md), [kitty--xterm-modified-keys](../../../../results/matrix/kitty--xterm-modified-keys.md), [st--xterm-modified-keys](../../../../results/matrix/st--xterm-modified-keys.md), [urxvt--xterm-modified-keys](../../../../results/matrix/urxvt--xterm-modified-keys.md), [wezterm--xterm-modified-keys](../../../../results/matrix/wezterm--xterm-modified-keys.md), [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm--xterm-modified-keys](../../../../results/matrix/xterm--xterm-modified-keys.md), [xterm-102--xterm-modified-keys](../../../../results/matrix/xterm-102--xterm-modified-keys.md), [xterm-220--xterm-modified-keys](../../../../results/matrix/xterm-220--xterm-modified-keys.md), [xterm-220-8bit--xterm-modified-keys](../../../../results/matrix/xterm-220-8bit--xterm-modified-keys.md), [xterm-220-udk--xterm-modified-keys](../../../../results/matrix/xterm-220-udk--xterm-modified-keys.md), [xterm-320--xterm-modified-keys](../../../../results/matrix/xterm-320--xterm-modified-keys.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-420--xterm-modified-keys](../../../../results/matrix/xterm-420--xterm-modified-keys.md), [xterm-520--xterm-modified-keys](../../../../results/matrix/xterm-520--xterm-modified-keys.md), [xterm-525--xterm-modified-keys](../../../../results/matrix/xterm-525--xterm-modified-keys.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI, CSI &gt; Pp ; Pv m, Set/reset key modifier options (XTMODKEYS), Pp = 4, modifyOtherKeys; "If the second parameter is omitted, the resource is reset to its initial value"
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI, CSI ? Pp m, Query key modifier options (XTQMODKEYS), "formatted as an XTMODKEYS control"
- [xterm(1) manual page](https://invisible-island.net/xterm/manpage/xterm.html), XTerm Patch #412 source snapshot (2026-10-11) — RESOURCES, VT100 Widget Resources, modifyOtherKeys

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys` · status verified · origin xterm · home `xterm-modified-keys` · sequences `XTMODKEYS: CSI >4;2 m`, `XTQMODKEYS: CSI ?4 m`</sub>
