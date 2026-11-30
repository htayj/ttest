# Changing the Linux console’s special colours

Private commands choose colours for underline and half intensity, or store the current attributes as defaults. The cases compare numbered palette attributes against ordinary rendering.

## What you should see

In the underline and half-intensity cases the first H is red and the second is green. In the default-colour case the first H is grey and the next two are red.

## The original

No exemplar has been captured yet; it will come from **Linux 5.15.226 framebuffer console**.

*Caveat:* Planned exemplar: linux-console with exact Linux 5.15.226 on tty1 under headless QEMU fbcon. No catalogue run recorded yet.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Documented: a cited passage states the rule.

- [console\_codes(4)](https://man7.org/linux/man-pages/man4/console_codes.4.html), man-pages as rendered by man7.org — Linux console private CSI sequences, selectors 1, 2 and 8: “The private commands select palette numbers for underline and dim text, or make the current colors the defaults. These are Linux settings, not DEC modes.”

<sub>Audited 2026-11-27</sub>

## Sources

- [console\_codes(4)](https://man7.org/linux/man-pages/man4/console_codes.4.html), man-pages as rendered by man7.org — Linux console private CSI bracket sequences, selectors 1, 2 and 8
- [Linux framebuffer console and default keyboard map](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/tree/?h=v5.15.226), v5.15.226; archive SHA-256 pinned in nix/linux-vt-kernel-pins.nix — drivers/tty/vt/vt.c: setterm\_command and color\_table

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`linux-console/setterm/csi-bracket-controls` · status draft · origin linux-console · home `linux-console`</sub>
