# Getting the Linux console cursor back

The cursor moves on the second screen. The fixture asks the console for its cursor position before and after leaving the second screen. Neither grid supplies text to this assertion.

## What you should see

The last cursor position is row 4, column 7, between the brackets.

## The original

No exemplar has been captured yet; it will come from **Linux 6.18.0 framebuffer console**.

*Caveat:* Planned exemplar: linux-console subject, pinned Linux 6.18.0 tty1 under headless QEMU, using fbcon. No catalogue run recorded yet.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Reviewed; no qualifying evidence was found for the whole rule.

## Sources

- [Linux VT alternate screen](https://git.kernel.org/linus/23743ba64709), Linux mainline change 23743ba64709

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`linux-console/alt-screen/1049-saves-and-restores-cursor` · status draft · origin linux-console · home `linux-console` · sequences `?1049: CSI ?1049 h`</sub>
