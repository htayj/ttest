# contour--dec-vt100

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [The British character set shows a pound sign for #](../../library/dec-vt100/charset/scs-uk-set-shows-pound/README.md) · pound <sub>verified-provisional</sub> | pass ×2 | Readback: screen grid |  | [2026-12-20T073207Z-8484](../contour/pairs/2026-12-20T073207Z-8484.tar.zst) |
| demo <sub>verified-provisional</sub> | pass ×2 | Readback: screen grid | <img src="../media/e3/e3f94c90f3e4d7675d70f6d60ec2213c9657ce1cf736d48c8c9ecd214b0257a4.png" alt="Captured terminal output" width="240"> | [2026-12-20T073207Z-8484](../contour/pairs/2026-12-20T073207Z-8484.tar.zst) |
| [Drawing boxes with the line-drawing characters](../../library/dec-vt100/charset/special-graphics-draws-lines/README.md) · line-pieces <sub>verified-provisional</sub> | pass ×2 | Readback: screen grid |  | [2026-12-20T073207Z-8484](../contour/pairs/2026-12-20T073207Z-8484.tar.zst) |
| ascii-unaffected <sub>verified-provisional</sub> | pass ×2 | Readback: screen grid |  | [2026-12-20T073207Z-8484](../contour/pairs/2026-12-20T073207Z-8484.tar.zst) |
| demo <sub>verified-provisional</sub> | pass ×2 |  | <img src="../media/ff/ff3fdf5d2159e7015cc1cccd55aa0f3a2b05bc0f41050e3a46371dcf7628ad05.png" alt="Captured terminal output" width="240"> | [2026-12-20T073207Z-8484](../contour/pairs/2026-12-20T073207Z-8484.tar.zst) |
| [Saving and restoring the character set](../../library/dec-vt100/cursor/decsc-saves-character-set/README.md) · restores-line-drawing <sub>verified-provisional</sub> | pass ×2 | Readback: screen grid |  | [2026-12-20T073207Z-8484](../contour/pairs/2026-12-20T073207Z-8484.tar.zst) |
| restores-ascii <sub>verified-provisional</sub> | pass ×2 | Readback: screen grid |  | [2026-12-20T073207Z-8484](../contour/pairs/2026-12-20T073207Z-8484.tar.zst) |
| demo <sub>verified-provisional</sub> | pass ×2 |  | <img src="../media/df/df6e638a2074ed89b0b453980f23e493c9a95a25ac9b7633f2e0015f4c96547a.png" alt="Captured terminal output" width="240"> | [2026-12-20T073207Z-8484](../contour/pairs/2026-12-20T073207Z-8484.tar.zst) |
| [Cursor reports inside a scrolling region (origin mode)](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md) · after-margin-clamp <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  <sub>Screen measurements</sub> <img src="../media/e4/e48e474503cfcc8d44358d963f2b2818d94e3fb18044e2aee2e9c0efe206256b.png" alt="cursor on a space" width="240"><img src="../media/50/50ce4f3fb95e5724e982cdc3c2ba49f9d86e1e913ee18dec33e73479d71e5d6a.png" alt="cursor on A" width="240"><img src="../media/87/8774373b3d8e80ae34e2a78432696c4854267c9cbee991ccba320ab641996376.png" alt="cleared screen" width="240"><img src="../media/90/90d4ac536eecf84ede722761f499cb9bae846aabb32ecbd073a445a3d71733bf.png" alt="before reading the screen" width="240"><img src="../media/90/90d4ac536eecf84ede722761f499cb9bae846aabb32ecbd073a445a3d71733bf.png" alt="after reading the screen" width="240"> | [2026-12-20T214255Z-9e4f](../contour/pairs/2026-12-20T214255Z-9e4f.tar.zst) |
| [Asking the terminal where the cursor is](../../library/ecma-48/reports/cpr-reply/README.md) · answered <sub>verified</sub> | pass ×2 |  |  | [2026-12-20T214255Z-9e4f](../contour/pairs/2026-12-20T214255Z-9e4f.tar.zst) |
| home-is-one-one <sub>verified</sub> | pass ×2 |  |  | [2026-12-20T214255Z-9e4f](../contour/pairs/2026-12-20T214255Z-9e4f.tar.zst) |
| reports-position <sub>verified</sub> | pass ×2 |  |  | [2026-12-20T214255Z-9e4f](../contour/pairs/2026-12-20T214255Z-9e4f.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/06/06f8c97ea17a2112e4b520536dce84b3310c7ea7877e9fab6822c1b2460c32b3.png" alt="Captured terminal output" width="240"> | [2026-12-20T214255Z-9e4f](../contour/pairs/2026-12-20T214255Z-9e4f.tar.zst) |
