# Changing the spelling of Control-1

The program selects xterm keyboard level 1 and its alternate report format. Holding Control while tapping 1 sends a report containing 49 for the digit, then 5 for Control, ending in lowercase u. The screen compares that spelling with the bytes actually received. This is xterm formatOtherKeys, not the kitty keyboard protocol.

## What you should see

Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

## The original

![Changing the spelling of Control-1 as the original showed it](exemplar.png)

Captured on **Native xterm in an isolated X11 window**.

<details><summary>About this capture</summary>

- `xterm 412` · run `2026-11-16T173417Z-ceea`, 2026-11-16T17:34:17Z, test `xterm-modified-keys/encoding/format-other-keys-selects-csi-u#demo`
- Capture environment recorded; paired-acquisition metadata is retained when available.

</details>

*Caveat:* Owned xterm on a virtual X display with pinned US layout; GUI input, not physical hardware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T194449Z.lisp.card.md#xterm-modified-keys-encoding-format-other-keys-selects-csi-u)<br><sub>Earlier runs: [2026-11-16T171917Z-6d3a](../../../../results/ghostty-vt/references/2026-11-16T171917Z-6d3a/xterm-modified-keys-encoding-format-other-keys-selects-csi-u-scored.lisp), [2026-11-16T171917Z-2fd8](../../../../results/ghostty-vt/references/2026-11-16T171917Z-2fd8/xterm-modified-keys-encoding-format-other-keys-selects-csi-u-demo.lisp)</sub> | XTerm keyboard encoding extensions (modifyOtherKeys, formatOtherKeys, PC-style keys) | ❌ fail | <a href="../../../../results/ghostty-vt/references/2026-11-20T211223Z-b268/run.lisp.evidence/xterm-modified-keys/encoding/format-other-keys-selects-csi-u--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-20T211223Z-b268/run.lisp.evidence/xterm-modified-keys/encoding/format-other-keys-selects-csi-u--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-20T211223Z-b268/run.lisp.evidence/xterm-modified-keys/encoding/format-other-keys-selects-csi-u--demo.txt) |
| [kitty in an isolated X11 window](../../../../results/kitty/xterm-modified-keys.card.md#xterm-modified-keys-encoding-format-other-keys-selects-csi-u)<br><sub>Earlier runs: [2026-11-16T174143Z-4f9f](../../../../results/kitty/references/2026-11-16T174143Z-4f9f/kitty-keys-serial.lisp.card.md)</sub> | XTerm keyboard encoding extensions (modifyOtherKeys, formatOtherKeys, PC-style keys) | ❌ fail | <a href="../../../../results/kitty/pairs/2026-11-20T222203Z-d04c/run.lisp.evidence/2026-11-20T222203Z-d04c/1/6/captures/xterm-modified-keys-encoding-format-other-keys-selects-csi-u--demo.png"><img src="../../../../results/kitty/pairs/2026-11-20T222203Z-d04c/run.lisp.evidence/2026-11-20T222203Z-d04c/1/6/captures/xterm-modified-keys-encoding-format-other-keys-selects-csi-u--demo.png" alt="screenshot demo" width="240"></a> |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm.card.md#xterm-modified-keys-encoding-format-other-keys-selects-csi-u)<br><sub>Earlier runs: [2026-11-16T232723Z-5bc6](../../../../results/xterm/pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.card.md)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm/pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/56/captures/xterm-modified-keys-encoding-format-other-keys-selects-csi-u--demo.png"><img src="../../../../results/xterm/pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/56/captures/xterm-modified-keys-encoding-format-other-keys-selects-csi-u--demo.png" alt="screenshot demo" width="240"></a> |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-modified-keys.card.md#xterm-modified-keys-encoding-format-other-keys-selects-csi-u)<br><sub>Earlier runs: [2026-11-17T040353Z-1f43](../../../../results/xterm/pairs/2026-11-17T040353Z-1f43/xterm-lowmem-xterm-modified-keys.lisp.card.md), [2026-11-16T173417Z-ceea](../../../../results/xterm/references/2026-11-16T173417Z-ceea/xterm-xterm-modified-keys-serial.lisp.card.md)</sub> | XTerm keyboard encoding extensions (modifyOtherKeys, formatOtherKeys, PC-style keys) | ✅ pass | <a href="../../../../results/xterm/pairs/2026-11-20T235942Z-40cc/run.lisp.evidence/2026-11-20T235942Z-40cc/1/6/captures/xterm-modified-keys-encoding-format-other-keys-selects-csi-u--demo.png"><img src="../../../../results/xterm/pairs/2026-11-20T235942Z-40cc/run.lisp.evidence/2026-11-20T235942Z-40cc/1/6/captures/xterm-modified-keys-encoding-format-other-keys-selects-csi-u--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.card.md#xterm-modified-keys-encoding-format-other-keys-selects-csi-u)<br><sub>Earlier runs: [2026-11-18T164517Z-58c1](../../../../results/xterm-420/pairs/2026-11-18T164517Z-58c1/run.lisp.card.md), [2026-11-18T164453Z-599d](../../../../results/xterm-420/pairs/2026-11-18T164453Z-599d/run.lisp.card.md)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-420/pairs/2026-11-21T131023Z-c017/run.lisp.evidence/2026-11-21T131023Z-c017/1/16/captures/xterm-modified-keys-encoding-format-other-keys-selects-csi-u--demo.png"><img src="../../../../results/xterm-420/pairs/2026-11-21T131023Z-c017/run.lisp.evidence/2026-11-21T131023Z-c017/1/16/captures/xterm-modified-keys-encoding-format-other-keys-selects-csi-u--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [alacritty--xterm-modified-keys](../../../../results/matrix/alacritty--xterm-modified-keys.md), [foot--xterm-modified-keys](../../../../results/matrix/foot--xterm-modified-keys.md), [ghostty--xterm-modified-keys](../../../../results/matrix/ghostty--xterm-modified-keys.md), [kitty--xterm-modified-keys](../../../../results/matrix/kitty--xterm-modified-keys.md), [st--xterm-modified-keys](../../../../results/matrix/st--xterm-modified-keys.md), [urxvt--xterm-modified-keys](../../../../results/matrix/urxvt--xterm-modified-keys.md), [wezterm--xterm-modified-keys](../../../../results/matrix/wezterm--xterm-modified-keys.md), [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm--xterm-modified-keys](../../../../results/matrix/xterm--xterm-modified-keys.md), [xterm-102--xterm-modified-keys](../../../../results/matrix/xterm-102--xterm-modified-keys.md), [xterm-220--xterm-modified-keys](../../../../results/matrix/xterm-220--xterm-modified-keys.md), [xterm-220-8bit--xterm-modified-keys](../../../../results/matrix/xterm-220-8bit--xterm-modified-keys.md), [xterm-220-udk--xterm-modified-keys](../../../../results/matrix/xterm-220-udk--xterm-modified-keys.md), [xterm-320--xterm-modified-keys](../../../../results/matrix/xterm-320--xterm-modified-keys.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-520--xterm](../../../../results/matrix/xterm-520--xterm.md), [xterm-525--xterm](../../../../results/matrix/xterm-525--xterm.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Alt and Meta Keys, modifyOtherKeys levels 1 and 2 and formatOtherKeys
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI &gt; Pp ; Pv f, XTFMTKEYS
- [xterm(1) manual page](https://invisible-island.net/xterm/manpage/xterm.html), XTerm Patch #412 source snapshot (2026-10-11) — VT100 Widget Resources, modifyOtherKeys levels 1/2 and formatOtherKeys values 0/1

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm-modified-keys/encoding/format-other-keys-selects-csi-u` · status verified · origin xterm · home `xterm-modified-keys` · sequences `XTMODKEYS: CSI >4;1 m`, `XTFMTKEYS: CSI >4;1 f`</sub>
