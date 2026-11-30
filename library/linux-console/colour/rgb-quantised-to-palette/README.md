# Approximating a requested RGB colour

The framebuffer console uses a palette entry for the requested foreground. The fixture compares it with the default and the matching indexed green.

## What you should see

The first H is grey. The next two H characters use the same green, not the exact RGB in the request.

## The original

No exemplar has been captured yet; it will come from **Linux 5.15.226 framebuffer console**.

*Caveat:* Planned exemplar: linux-console with exact Linux 5.15.226 on tty1 under headless QEMU fbcon. No catalogue run recorded yet.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Reviewed; no qualifying evidence was found for the whole rule.

## Sources

- [console\_codes(4)](https://man7.org/linux/man-pages/man4/console_codes.4.html), man-pages as rendered by man7.org — ECMA-48 SGR 38
- [Linux framebuffer console and default keyboard map](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/tree/?h=v5.15.226), v5.15.226; archive SHA-256 pinned in nix/linux-vt-kernel-pins.nix — drivers/tty/vt/vt.c: rgb\_foreground and color\_table

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`linux-console/colour/rgb-quantised-to-palette` · status draft · origin linux-console · home `linux-console` · sequences `SGR: CSI 38;2;0;180;0 m`</sub>
