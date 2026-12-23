# Keeping the screen when switching between 80 and 132 columns

DEC terminals can switch between 80 and 132 characters per line, and normally wipe the screen when they do. A program can ask the terminal to keep what is on the screen during the switch, so that widening or narrowing the display does not lose the text the user was looking at.

## What you should see

The whole top part of the screen, from the title down to the row of digit groups, was drawn before the terminal was switched to 132 columns and back to 80, and is still there. While the terminal was 132 columns wide the cursor was sent to the far right of row 1; the line "Terminal answered:" shows where it went and must match the "Correct answer: row 1, column 132" line above it, which proves the switch really happened. A terminal that wipes the screen on the switch shows only the answer line and the last sentence, drawn afterwards, on an otherwise empty screen.

## The original

![Keeping the screen when switching between 80 and 132 columns as the original showed it](exemplar.png)

Captured on **xterm acting as a VT520 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-520 412` · run `2026-11-15T221843Z-5be0`, 2026-11-15T22:18:43Z, test `dec-vt520/modes/decncsm-keeps-screen-on-column-change#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* Stand-in: no VT520 emulator is available, so this is xterm 412 configured to identify as a VT520 (decTerminalID 520), not DEC VT520 firmware. xterm changes its window size to switch to 132 columns.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [Alacritty in an isolated X11 window](../../../../results/alacritty/dec-vt520.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change) | DEC VT520 / VT525 (DEC Level 5) | 🚫 unsupported |  |
| [common-term in an isolated X11 window](../../../../results/common-term/dec-vt520.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change) | DEC VT520 / VT525 (DEC Level 5) | 🚫 unsupported |  |
| [Contour in an isolated X11 window](../../../../results/contour/dec-vt520.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | <a href="../../../../results/contour/dec-vt520.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change"><img src="../../../../results/media/bd/bd1dd62afb9d60ba65e8b1ddac644e7f7131544b79166a2f9845a212c530e6d6.png" alt="screenshot demo" width="240"></a> |
| [foot on an isolated Wayland display](../../../../results/foot/dec-vt520.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change) | DEC VT520 / VT525 (DEC Level 5) | 🚫 unsupported |  |
| [Ghostty GUI in an isolated X11 window](../../../../results/ghostty/dec-vt520.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change) | DEC VT520 / VT525 (DEC Level 5) | 🚫 unsupported |  |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change)<br><sub>Earlier runs: [2026-12-22T103422Z-28a1](../../../../results/ghostty-vt/references/2026-12-22T103422Z-28a1.tar.zst), [2026-12-22T091247Z-a825](../../../../results/ghostty-vt/references/2026-12-22T091247Z-a825.tar.zst), [2026-12-19T141904Z-0fe4](../../../../results/ghostty-vt/references/2026-12-19T141904Z-0fe4.tar.zst), [2026-12-19T105716Z-d993](../../../../results/ghostty-vt/references/2026-12-19T105716Z-d993.tar.zst), [2026-12-19T091344Z-ec80](../../../../results/ghostty-vt/references/2026-12-19T091344Z-ec80.tar.zst), [2026-11-19T004334Z-19fd](../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd.tar.zst), [2026-11-16T173321Z-6927](../../../../results/ghostty-vt/references/2026-11-16T173321Z-6927.tar.zst), [2026-11-16T002257Z-2db1](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change), [2026-11-16T001548Z-4d60](../../../../results/ghostty-vt/run-2026-11-16T001548Z.lisp.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change), [2026-11-15T222038Z-4f40](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change)</sub> | DEC VT520 / VT525 (DEC Level 5) | 🚫 unsupported |  |
| [kitty in an isolated X11 window](../../../../results/kitty/dec-vt520.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change)<br><sub>Earlier runs: [2026-12-19T122816Z-8573](../../../../results/kitty/references/2026-12-19T122816Z-8573.tar.zst)</sub> | DEC VT520 / VT525 (DEC Level 5) | 🚫 unsupported |  |
| [Rio in an isolated X11 window](../../../../results/rio/dec-vt520.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change) | DEC VT520 / VT525 (DEC Level 5) | 🚫 unsupported |  |
| [st in an isolated X11 window](../../../../results/st/dec-vt520.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | <a href="../../../../results/st/dec-vt520.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change"><img src="../../../../results/media/72/72a3edfa2ebd97f14634f0530cc05f581bc59a05d5a13fb65e5e667b90055c8f.png" alt="screenshot demo" width="240"></a> |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/dec-vt520.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change)<br><sub>Earlier runs: [2026-12-20T011212Z-db7e](../../../../results/terminal-simulator-vt100/references/2026-12-20T011212Z-db7e.tar.zst)</sub> | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | <a href="../../../../results/terminal-simulator-vt100/dec-vt520.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change"><img src="../../../../results/media/0b/0baaf1ebbaf45c5a6a45a79292576af7757b745e9add8603006f957a8b77281b.png" alt="screenshot demo" width="240"></a> |
| [tmux inside xterm](../../../../results/tmux-in-xterm/dec-vt520.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change) | DEC VT520 / VT525 (DEC Level 5) | 🚫 unsupported |  |
| [rxvt-unicode in an isolated X11 window](../../../../results/urxvt/dec-vt520.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change) | DEC VT520 / VT525 (DEC Level 5) | 🚫 unsupported |  |
| [WezTerm in an isolated X11 window](../../../../results/wezterm/dec-vt520.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change)<br><sub>Earlier runs: [2026-12-19T214111Z-0d8a](../../../../results/wezterm/references/2026-12-19T214111Z-0d8a.tar.zst), [2026-12-19T122845Z-3f46](../../../../results/wezterm/references/2026-12-19T122845Z-3f46.tar.zst)</sub> | DEC VT520 / VT525 (DEC Level 5) | 🚫 unsupported |  |
| [WezTerm with the kitty keyboard protocol turned on](../../../../results/wezterm-kitty-keyboard/dec-vt520.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change)<br><sub>Earlier runs: [2026-12-19T220915Z-b86a](../../../../results/wezterm-kitty-keyboard/references/2026-12-19T220915Z-b86a.tar.zst), [2026-12-19T123017Z-7d50](../../../../results/wezterm-kitty-keyboard/references/2026-12-19T123017Z-7d50.tar.zst)</sub> | DEC VT520 / VT525 (DEC Level 5) | 🚫 unsupported |  |
| [Native xterm in an isolated X11 window](../../../../results/xterm/dec-vt520.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change) | DEC VT520 / VT525 (DEC Level 5) | 🚫 unsupported |  |
| [xterm acting as a VT102](../../../../results/xterm-102/dec-vt520.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change) | DEC VT520 / VT525 (DEC Level 5) | 🚫 unsupported |  |
| [xterm acting as a VT220](../../../../results/xterm-220/dec-vt520.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change) | DEC VT520 / VT525 (DEC Level 5) | 🚫 unsupported |  |
| [xterm acting as an eight-bit VT220](../../../../results/xterm-220-8bit/dec-vt520.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change) | DEC VT520 / VT525 (DEC Level 5) | 🚫 unsupported |  |
| [xterm requesting an eight-bit German VT220 dialect](../../../../results/xterm-220-nrcs/dec-vt520.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change) | DEC VT520 / VT525 (DEC Level 5) | 🚫 unsupported |  |
| [xterm with a VT220 programmable keyboard](../../../../results/xterm-220-udk/dec-vt520.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change) | DEC VT520 / VT525 (DEC Level 5) | 🚫 unsupported |  |
| [xterm acting as a VT320](../../../../results/xterm-320/dec-vt520.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change) | DEC VT520 / VT525 (DEC Level 5) | 🚫 unsupported |  |
| [xterm acting as a VT420](../../../../results/xterm-420/dec-vt520.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change) | DEC VT520 / VT525 (DEC Level 5) | 🚫 unsupported |  |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt520.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change)<br><sub>Earlier runs: [2026-11-16T011025Z-2859](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change), [2026-11-16T001530Z-0040](../../../../results/xterm-520/run-2026-11-16T001530Z.lisp.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change), [2026-11-16T000828Z-c5c4](../../../../results/xterm-520/run-2026-11-16T000828Z.lisp.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change), [2026-11-15T221843Z-5be0](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt520.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change"><img src="../../../../results/media/ef/ef5c5f27ca9a6cc0f6ce55706d2d8f7bb315b81c8f1b84002f4fe85f2e8cac0e.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/dec-vt520.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change)<br><sub>Earlier runs: [2026-11-16T001917Z-a7db](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change), [2026-11-16T001211Z-c888](../../../../results/xterm-525/run-2026-11-16T001210Z.lisp.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change), [2026-11-15T221942Z-ea3b](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-525/dec-vt520.card.md#dec-vt520-modes-decncsm-keeps-screen-on-column-change"><img src="../../../../results/media/ef/ef5c5f27ca9a6cc0f6ce55706d2d8f7bb315b81c8f1b84002f4fe85f2e8cac0e.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [common-term--dec-vt520](../../../../results/matrix/common-term--dec-vt520.md), [terminal-simulator-vt100--dec-vt520](../../../../results/matrix/terminal-simulator-vt100--dec-vt520.md), [wezterm--dec-vt520](../../../../results/matrix/wezterm--dec-vt520.md), [wezterm-kitty-keyboard--dec-vt520](../../../../results/matrix/wezterm-kitty-keyboard--dec-vt520.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Documented: a cited passage states the rule.

- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 5 DECNCSM, p. 5-74; DECCOLM notes: “Setting private mode 95 suppresses the usual page-memory erase when column mode changes.”

<sub>Audited 2026-11-27</sub>

## Sources

- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECNCSM—Set/Reset No Clearing Screen On Column Change
- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 5, DECNCSM—No Clearing Screen On Column Change Mode, p. 5-74
- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 5, DECCOLM—Selecting 80 or 132 Columns per Page, Notes on DECCOLM, p. 5-34
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI ? Pm h, Ps = 9 5, Do not clear screen when DECCOLM is set/reset (DECNCSM), VT510 and up

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt520/modes/decncsm-keeps-screen-on-column-change` · status Awaiting re-verification (recorded: verified-provisional) · origin dec-vt510 · home `dec-vt520` · sequences `DECNCSM: CSI ?95 h`, `DECCOLM: CSI ?3 h`</sub>
