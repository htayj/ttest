# Starting with an empty second screen

The fixture uses the Linux screen switch twice. It reads visible cells (vcsa) on entry, without relying on mode 47 or the Unicode shadow.

## What you should see

Below the heading, rows 4 and 5 are blank: neither MAIN nor AWAY remains.

## The original

No exemplar has been captured yet; it will come from **Linux 6.18.0 framebuffer console**.

*Caveat:* Planned exemplar: linux-console subject, pinned Linux 6.18.0 tty1 under headless QEMU, using fbcon. No catalogue run recorded yet.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Documented: a cited passage states the rule.

- [Linux VT alternate screen](https://git.kernel.org/linus/23743ba64709), Linux mainline change 23743ba64709 — Mainline change 23743ba64709, description and enter\_alt\_screen clear-screen note: “Entering the Linux alternate screen with private mode 1049 clears the whole visible screen on a fresh entry. The change does not describe this as an erase of the Unicode shadow.”

<sub>Audited 2026-11-27</sub>

## Sources

- [Linux VT alternate screen](https://git.kernel.org/linus/23743ba64709), Linux mainline change 23743ba64709

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`linux-console/alt-screen/1049-clears-alternate-screen-on-entry` · status draft · origin linux-console · home `linux-console` · sequences `?1049: CSI ?1049 h`</sub>
