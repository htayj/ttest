# Reading the Linux console paste setting

A program switches marking of pasted text on and off. The fixture reads the setting through the Linux console ioctl, not through a terminal mode query.

## What you should see

The first report should show 1 (on) and the second 0 (off).

## The original

No exemplar has been captured yet; it will come from **Linux 6.16.0 framebuffer console**.

*Caveat:* Planned exemplar: linux-console subject, pinned Linux 6.16.0 tty1 under headless QEMU, using fbcon. No catalogue run recorded yet.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Documented: a cited passage states the rule.

- [Linux VT bracketed paste](https://git.kernel.org/linus/80fa7a033785), Linux mainline change 80fa7a033785 — Mainline change 80fa7a033785, bracketed paste description and status ioctl: “The kernel stores the state selected by private mode 2004 and exposes it via TIOCL\_GETBRACKETEDPASTE. This is not a DECRQM report.”

<sub>Audited 2026-11-27</sub>

## Sources

- [Linux VT bracketed paste](https://git.kernel.org/linus/80fa7a033785), Linux mainline change 80fa7a033785

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`linux-console/paste/mode-2004-is-stored` · status draft · origin linux-console · home `linux-console` · sequences `?2004: CSI ?2004 h`</sub>
