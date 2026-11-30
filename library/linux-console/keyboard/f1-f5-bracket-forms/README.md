# Reading the first five Linux console function keys

On the default Linux keymap the first five function keys each produce an escape followed by two opening brackets and one letter. Each key needs its own delivery witness.

## What you should see

The input report lists the exact bytes, or explains why the key could not be observed.

## The original

No exemplar has been captured yet; it will come from **Linux 5.15.226 framebuffer console**.

*Caveat:* Planned exemplar: linux-console with exact Linux 5.15.226 on tty1 under headless QEMU fbcon. No catalogue run recorded yet.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Documented: a cited passage states the rule.

- [Linux framebuffer console and default keyboard map](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/tree/?h=v5.15.226), v5.15.226; archive SHA-256 pinned in nix/linux-vt-kernel-pins.nix — v5.15.226 drivers/tty/vt/defkeymap.map, unmodified keycodes 59–63 and F1–F5 strings: “The default table maps F1 through F5 to ESC followed by two left brackets and A through E respectively. Rebound function keys need not use those strings.”

<sub>Audited 2026-11-27</sub>

## Sources

- [console\_codes(4)](https://man7.org/linux/man-pages/man4/console_codes.4.html), man-pages as rendered by man7.org — Linux console CSI handling of echoed function keys
- [Linux framebuffer console and default keyboard map](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/tree/?h=v5.15.226), v5.15.226; archive SHA-256 pinned in nix/linux-vt-kernel-pins.nix — drivers/tty/vt/defkeymap.map: unmodified F1 through F5 strings

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`linux-console/keyboard/f1-f5-bracket-forms` · status draft · origin linux-console · home `linux-console`</sub>
