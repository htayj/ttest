# Switching the Linux console character mapping

The ordinary mapping ignores Delete. The first alternate mapping draws it, and the second also sets the high bit of a printable byte before drawing it. The fixture reads the glyph slots on the screen.

## What you should see

Look for two 3s, a small house, a vertical line, then 3!. If the line is another 3, the high-bit mapping did not take effect.

## The original

No exemplar has been captured yet; it will come from **Linux 5.15.226 framebuffer console**.

*Caveat:* Planned exemplar: linux-console with exact Linux 5.15.226 on tty1 under headless QEMU fbcon. No catalogue run recorded yet.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Documented: a cited passage states the rule.

- [console\_codes(4)](https://man7.org/linux/man-pages/man4/console_codes.4.html), man-pages as rendered by man7.org — Control characters; SGR parameters 10, 11 and 12 under ECMA-48 Set Graphics Rendition: “In the tested non-UTF setting SGR 10 restores the normal map and disables display of control characters. SGR 11 displays controls using the direct map; SGR 12 also toggles the high bit before mapping.”

<sub>Audited 2026-11-27</sub>

## Sources

- [console\_codes(4)](https://man7.org/linux/man-pages/man4/console_codes.4.html), man-pages as rendered by man7.org — ECMA-48 SGR 10, 11 and 12
- [Linux framebuffer console and default keyboard map](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/tree/?h=v5.15.226), v5.15.226; archive SHA-256 pinned in nix/linux-vt-kernel-pins.nix — drivers/tty/vt/vt.c: csi\_m, vc\_translate\_ascii and vc\_con\_write\_normal; drivers/tty/vt/cp437.uni: glyphs 127 and 179

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`linux-console/sgr/sgr-10-11-12-mapping` · status draft · origin linux-console · home `linux-console` · sequences `SGR: CSI 10 m`, `SGR: CSI 11 m`, `SGR: CSI 12 m`</sub>
