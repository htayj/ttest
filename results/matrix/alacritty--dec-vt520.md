# alacritty--dec-vt520

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Cursor reports inside a scrolling region (origin mode)](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md) · after-margin-clamp <sub>Awaiting re-verification (recorded: verified)</sub> | fail ×2 | expected the cursor at row 5, column 1; the cursor was at row 1, column 1 |  <sub>Screen measurements</sub> <img src="../media/4d/4d699762271c74f4527d5dea637f3f568bd075a54ad44a82479b711039fa7d8f.png" alt="cursor on a space" width="240"><img src="../media/88/88b311ad386612a6fd70d981e9b29ea4859081f75b8087bdccccd5f6e7074a77.png" alt="cursor on A" width="240"><img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"><img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="before reading the screen" width="240"><img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="after reading the screen" width="240"> | [2026-12-21T075215Z-d41e](../alacritty/pairs/2026-12-21T075215Z-d41e.tar.zst) |
| [Asking the terminal where the cursor is](../../library/ecma-48/reports/cpr-reply/README.md) · answered <sub>verified</sub> | pass ×2 |  |  | [2026-12-21T075215Z-d41e](../alacritty/pairs/2026-12-21T075215Z-d41e.tar.zst) |
| home-is-one-one <sub>verified</sub> | pass ×2 |  |  | [2026-12-21T075215Z-d41e](../alacritty/pairs/2026-12-21T075215Z-d41e.tar.zst) |
| reports-position <sub>verified</sub> | pass ×2 |  |  | [2026-12-21T075215Z-d41e](../alacritty/pairs/2026-12-21T075215Z-d41e.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/06/06f8c97ea17a2112e4b520536dce84b3310c7ea7877e9fab6822c1b2460c32b3.png" alt="Captured terminal output" width="240"> | [2026-12-21T075215Z-d41e](../alacritty/pairs/2026-12-21T075215Z-d41e.tar.zst) |
