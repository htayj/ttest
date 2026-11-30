# Changing one Linux console palette entry

The console changes one numbered palette entry. The fixture checks the drawn colour while the global default table stays unchanged.

## What you should see

The second cell uses the new lighter blue. Both cells use the same palette slot.

## The original

No exemplar has been captured yet; it will come from **Linux 5.15.226 framebuffer console**.

*Caveat:* Planned exemplar: linux-console with exact Linux 5.15.226 on tty1 under headless QEMU fbcon. No catalogue run recorded yet.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Documented: a cited passage states the rule.

- [console\_codes(4)](https://man7.org/linux/man-pages/man4/console_codes.4.html), man-pages as rendered by man7.org — Operating system commands, OSC P: “The palette setter takes a slot and an RGB value and changes that slot, not the character's slot number.”

The tested color is the rendered cell. The Linux v5.15.226 con\_get\_cmap reader returns the global defaults, not this console's changed palette.

<sub>Audited 2026-11-27</sub>

## Sources

- [console\_codes(4)](https://man7.org/linux/man-pages/man4/console_codes.4.html), man-pages as rendered by man7.org — Operating system commands, OSC P and OSC R
- [Linux framebuffer console and default keyboard map](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/tree/?h=v5.15.226), v5.15.226; archive SHA-256 pinned in nix/linux-vt-kernel-pins.nix — drivers/tty/vt/vt.c: do\_con\_trol palette states and con\_get\_cmap

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`linux-console/palette/osc-p-sets-palette-entry` · status draft · origin linux-console · home `linux-console`</sub>
