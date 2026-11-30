# Choosing a Linux console foreground with a colon-separated colour code

The Linux console chooses a colour from its palette instead of showing the requested RGB value exactly. The fixture compares the console cell attributes for the default colour, an unrecognised code, the established semicolon form, and the colon form without a colour-space field.

## What you should see

On row 8, the first two H characters are plain. The last two both have a bright green letter.

## The original

No exemplar has been captured yet; it will come from **Linux 7.1.0 framebuffer console**.

*Caveat:* Planned exemplar: linux-console subject, pinned Linux 7.1.0 tty1 under headless QEMU, using fbcon. No catalogue run recorded yet.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Reviewed; no qualifying evidence was found for the whole rule.

## Sources

- [Linux VT colon-separated SGR operands](https://git.kernel.org/linus/fa4268cfe899), Linux mainline change fa4268cfe899

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`linux-console/colour/colon-rgb-foreground` · status draft · origin linux-console · home `linux-console` · sequences `SGR: CSI 38:2:0:180:0 m`</sub>
