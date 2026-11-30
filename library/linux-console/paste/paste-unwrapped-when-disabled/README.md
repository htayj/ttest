# Leaving a Linux console selection paste unmarked

The kernel selects eight characters on its own screen and sends them to the program on tty1. This uses the virtual console selection, not a desktop clipboard.

## What you should see

The screen shows PASTEVT1. The paste report below must contain only those eight characters, with no markers.

## The original

No exemplar has been captured yet; it will come from **Linux 6.16.0 framebuffer console**.

*Caveat:* Planned exemplar: linux-console subject, pinned Linux 6.16.0 tty1 under headless QEMU, using fbcon. No catalogue run recorded yet.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Documented: a cited passage states the rule.

- [Linux VT bracketed paste](https://git.kernel.org/linus/80fa7a033785), Linux mainline change 80fa7a033785 — Mainline change 80fa7a033785, paste\_selection description: “Selection paste inserts the two bracket markers only in the enabled state. When disabled, the selected bytes reach the tty without the markers.”

<sub>Audited 2026-11-27</sub>

## Sources

- [Linux VT bracketed paste](https://git.kernel.org/linus/80fa7a033785), Linux mainline change 80fa7a033785

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`linux-console/paste/paste-unwrapped-when-disabled` · status draft · origin linux-console · home `linux-console` · sequences `?2004: CSI ?2004 h`</sub>
