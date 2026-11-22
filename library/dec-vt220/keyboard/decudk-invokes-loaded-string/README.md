# A loaded Shift-function key sends its text

The program loads UDK into Shift-F6, presses Shift-F6 and then clears the user-defined keys. Only one unlocked key definition is tested, not the whole programmable keyboard.

## What you should see

The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

## The original

![A loaded Shift-function key sends its text as the original showed it](exemplar.png)

Capture environment recorded; paired-acquisition metadata is retained when available.

Captured on **xterm with a VT220 programmable keyboard (stand-in)** <sub>`xterm-220-udk 412` · run `2026-11-16T195929Z-3572`, 2026-11-16T19:59:29Z, test `dec-vt220/keyboard/decudk-invokes-loaded-string#demo`</sub>

*Caveat:* Xterm stand-in with the admitted VT220 keyboard profile on an owned display, not DEC firmware. Diagnostic evidence does not establish hardware conformance.

## How scored terminals did

No whole-standard score is shown for this behaviour.

Selected cold-run evidence: [xterm-220--dec-vt220](../../../../results/matrix/xterm-220--dec-vt220.md), [xterm-220-8bit--dec-vt220](../../../../results/matrix/xterm-220-8bit--dec-vt220.md), [xterm-220-udk--dec-vt220](../../../../results/matrix/xterm-220-udk--dec-vt220.md), [xterm-320--dec-vt320](../../../../results/matrix/xterm-320--dec-vt320.md), [xterm-420--dec-vt220](../../../../results/matrix/xterm-420--dec-vt220.md), [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [VT220 Programmer Reference Manual EK-VT220-RM-002](https://vt100.net/docs/vt220-rm/contents.html), EK-VT220-RM-002 — Chapter 4, §§4.15, 4.15.1, User Defined Keys (DECUDK), F6 selector 17, clear parameter Pc and lock parameter Pl

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt220/keyboard/decudk-invokes-loaded-string` · status verified-provisional · origin dec-vt220 · home `dec-vt220` · sequences `DCS Pc;Pl|Ky/St ST`</sub>
