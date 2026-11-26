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

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [Linux VT bracketed paste](https://git.kernel.org/linus/80fa7a033785), Linux mainline change 80fa7a033785

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`linux-console/paste/mode-2004-is-stored` · status draft · origin linux-console · home `linux-console` · sequences `?2004: CSI ?2004 h`</sub>
