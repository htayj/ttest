# Reading the Linux console identity

The console answers the primary device-attributes request with the same identification as a VT102. This does not establish VT102 compatibility.

## What you should see

The report shows CSI ? 6 c.

## The original

No exemplar has been captured yet; it will come from **Linux 5.15.226 framebuffer console**.

*Caveat:* Planned exemplar: linux-console with exact Linux 5.15.226 on tty1 under headless QEMU fbcon. No catalogue run recorded yet.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Documented: a cited passage states the rule.

- [console\_codes(4)](https://man7.org/linux/man-pages/man4/console_codes.4.html), man-pages as rendered by man7.org — ESC sequences, DECID; ECMA-48 CSI sequences, DA: “The Linux console identifies itself with the VT102 primary DA reply. That response describes the identity string, not the rest of VT102 emulation.”

<sub>Audited 2026-11-27</sub>

## Sources

- [console\_codes(4)](https://man7.org/linux/man-pages/man4/console_codes.4.html), man-pages as rendered by man7.org — Linux console controls, ESC Z and CSI c
- [Linux framebuffer console and default keyboard map](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/tree/?h=v5.15.226), v5.15.226; archive SHA-256 pinned in nix/linux-vt-kernel-pins.nix — drivers/tty/vt/vt.c: respond\_ID

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`linux-console/reports/da1-identifies-vt102` · status draft · origin linux-console · home `linux-console` · sequences `DA: CSI 0 c`</sub>
