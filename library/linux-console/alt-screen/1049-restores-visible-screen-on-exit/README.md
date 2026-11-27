# Getting the Linux console screen back

A full-screen program uses a second screen. On exit the shell screen should reappear. The fixture reads the visible character cells (vcsa), not the Unicode shadow (vcsu), which still contains the alternate text on the pinned Linux 6.18.0.

## What you should see

Row 4 shows MAIN, not AWAY.

## The original

No exemplar has been captured yet; it will come from **Linux 6.18.0 framebuffer console**.

*Caveat:* Planned exemplar: linux-console subject, pinned Linux 6.18.0 tty1 under headless QEMU, using fbcon. No catalogue run recorded yet.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [Linux VT alternate screen](https://git.kernel.org/linus/23743ba64709), Linux mainline change 23743ba64709

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`linux-console/alt-screen/1049-restores-visible-screen-on-exit` · status draft · origin linux-console · home `linux-console` · sequences `?1049: CSI ?1049 h`</sub>
