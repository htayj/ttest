# Switching the terminal into its VT520 (level 5) mode

DEC terminals can be told to behave like an older, simpler model, which DEC calls a conformance level; the VT520 adds level 5, its own full feature set. A program that switches the level, or wants to know which one is in force, needs the terminal to accept level 5 and to say so when asked.

## What you should see

The terminal was switched to level 5 with 7-bit replies and then asked which level is in force. The line "Terminal answered:" must end like the "Correct answer:" line above it, with answered "65;1\\"p": 65 means level 5 and 1 means 7-bit replies (the backslash only marks the quote mark that belongs to the answer, and a "flag" number after it does not matter). A terminal without level 5 answers a lower number such as 64, or nothing.

## The original

![Switching the terminal into its VT520 (level 5) mode as the original showed it](exemplar.png)

Captured on **xterm acting as a VT520 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-520 412` · run `2026-11-15T221843Z-5be0`, 2026-11-15T22:18:43Z, test `dec-vt520/level/decscl-sixty-five-selects-level-five#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* Stand-in: no VT520 emulator is available, so this is xterm 412 configured to identify as a VT520 (decTerminalID 520), not DEC VT520 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [Alacritty in an isolated X11 window](../../../../results/alacritty/dec-vt520.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five) | DEC VT520 / VT525 (DEC Level 5) | ⏸️ blocked by another check |  |
| [common-term in an isolated X11 window](../../../../results/common-term/dec-vt520.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five) | DEC VT520 / VT525 (DEC Level 5) | ⏸️ blocked by another check |  |
| [Contour in an isolated X11 window](../../../../results/contour/dec-vt520.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five)<br><sub>Earlier runs: [2026-12-19T195615Z-48c5](../../../../results/contour/references/2026-12-19T195615Z-48c5.tar.zst)</sub> | DEC VT520 / VT525 (DEC Level 5) | ❔ not checked yet |  |
| [foot on an isolated Wayland display](../../../../results/foot/dec-vt520.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five) | DEC VT520 / VT525 (DEC Level 5) | ⏸️ blocked by another check |  |
| [Ghostty GUI in an isolated X11 window](../../../../results/ghostty/dec-vt520.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five) | DEC VT520 / VT525 (DEC Level 5) | ⏸️ blocked by another check |  |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five)<br><sub>Earlier runs: [2026-12-22T103422Z-28a1](../../../../results/ghostty-vt/references/2026-12-22T103422Z-28a1.tar.zst), [2026-12-22T091247Z-a825](../../../../results/ghostty-vt/references/2026-12-22T091247Z-a825.tar.zst), [2026-12-19T141904Z-0fe4](../../../../results/ghostty-vt/references/2026-12-19T141904Z-0fe4.tar.zst), [2026-12-19T105716Z-d993](../../../../results/ghostty-vt/references/2026-12-19T105716Z-d993.tar.zst), [2026-12-19T091344Z-ec80](../../../../results/ghostty-vt/references/2026-12-19T091344Z-ec80.tar.zst), [2026-11-19T004334Z-19fd](../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd.tar.zst), [2026-11-16T173321Z-6927](../../../../results/ghostty-vt/references/2026-11-16T173321Z-6927.tar.zst), [2026-11-16T002257Z-2db1](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five), [2026-11-16T001548Z-4d60](../../../../results/ghostty-vt/run-2026-11-16T001548Z.lisp.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five), [2026-11-15T222038Z-4f40](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five)</sub> | DEC VT520 / VT525 (DEC Level 5) | ⏸️ blocked by another check | <a href="../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five"><img src="../../../../results/media/fa/fa3c7d527e0bed29fc0cefb1031a944d7e0c2a5da7db9538643ecb8c2fba63e5.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/da/da0b63ddd948bac104963050e0208d8910c46357b4b1c995720e608b5309945f.txt) |
| [kitty in an isolated X11 window](../../../../results/kitty/dec-vt520.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five) | DEC VT520 / VT525 (DEC Level 5) | ⏸️ blocked by another check |  |
| [Rio in an isolated X11 window](../../../../results/rio/dec-vt520.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five) | DEC VT520 / VT525 (DEC Level 5) | ⏸️ blocked by another check |  |
| [st in an isolated X11 window](../../../../results/st/dec-vt520.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five) | DEC VT520 / VT525 (DEC Level 5) | ⏸️ blocked by another check |  |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/dec-vt520.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five) | DEC VT520 / VT525 (DEC Level 5) | ⏸️ blocked by another check |  |
| [tmux inside xterm](../../../../results/tmux-in-xterm/dec-vt520.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five) | DEC VT520 / VT525 (DEC Level 5) | ⏸️ blocked by another check |  |
| [rxvt-unicode in an isolated X11 window](../../../../results/urxvt/dec-vt520.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five) | DEC VT520 / VT525 (DEC Level 5) | ⏸️ blocked by another check |  |
| [WezTerm in an isolated X11 window](../../../../results/wezterm/dec-vt520.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five) | DEC VT520 / VT525 (DEC Level 5) | ⏸️ blocked by another check |  |
| [WezTerm with the kitty keyboard protocol turned on](../../../../results/wezterm-kitty-keyboard/dec-vt520.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five) | DEC VT520 / VT525 (DEC Level 5) | ⏸️ blocked by another check |  |
| [Native xterm in an isolated X11 window](../../../../results/xterm/dec-vt520.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | <a href="../../../../results/xterm/dec-vt520.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five"><img src="../../../../results/media/a1/a18993421c775de96a090e44d6ae4128341d3aa54603cfa799b20af0877035de.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT102](../../../../results/xterm-102/dec-vt520.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five) | DEC VT520 / VT525 (DEC Level 5) | ⏸️ blocked by another check |  |
| [xterm acting as a VT220](../../../../results/xterm-220/dec-vt520.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five) | DEC VT520 / VT525 (DEC Level 5) | ⏸️ blocked by another check |  |
| [xterm acting as an eight-bit VT220](../../../../results/xterm-220-8bit/dec-vt520.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five) | DEC VT520 / VT525 (DEC Level 5) | ⏸️ blocked by another check |  |
| [xterm requesting an eight-bit German VT220 dialect](../../../../results/xterm-220-nrcs/dec-vt520.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five) | DEC VT520 / VT525 (DEC Level 5) | ⏸️ blocked by another check |  |
| [xterm with a VT220 programmable keyboard](../../../../results/xterm-220-udk/dec-vt520.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five) | DEC VT520 / VT525 (DEC Level 5) | ⏸️ blocked by another check |  |
| [xterm acting as a VT320](../../../../results/xterm-320/dec-vt520.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | <a href="../../../../results/xterm-320/dec-vt520.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five"><img src="../../../../results/media/40/404f032b47f904901dee8d88f6e146ea9c7b8203b0d97d5bcf090a3826998ef6.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/dec-vt520.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | <a href="../../../../results/xterm-420/dec-vt520.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five"><img src="../../../../results/media/a1/a18993421c775de96a090e44d6ae4128341d3aa54603cfa799b20af0877035de.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt520.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five)<br><sub>Earlier runs: [2026-11-16T011025Z-2859](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five), [2026-11-16T001530Z-0040](../../../../results/xterm-520/run-2026-11-16T001530Z.lisp.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five), [2026-11-16T000828Z-c5c4](../../../../results/xterm-520/run-2026-11-16T000828Z.lisp.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five), [2026-11-15T221843Z-5be0](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt520.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five"><img src="../../../../results/media/97/970dbcae2ede60f5d133ac7b06bf61b5c5794cc1f2c2d48e9f5c24b068acdc99.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/dec-vt520.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five)<br><sub>Earlier runs: [2026-11-16T001917Z-a7db](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five), [2026-11-16T001211Z-c888](../../../../results/xterm-525/run-2026-11-16T001210Z.lisp.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five), [2026-11-15T221942Z-ea3b](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-525/dec-vt520.card.md#dec-vt520-level-decscl-sixty-five-selects-level-five"><img src="../../../../results/media/97/970dbcae2ede60f5d133ac7b06bf61b5c5794cc1f2c2d48e9f5c24b068acdc99.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [common-term--dec-vt520](../../../../results/matrix/common-term--dec-vt520.md), [contour--dec-vt520](../../../../results/matrix/contour--dec-vt520.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Documented: a cited passage states the rule.

- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 5 DECSCL, p. 5-122, and DECRQSS/DECRPSS setting tables: “65 selects Level 5 and 1 selects seven-bit C1 transmission. The setting report gives the level and control encoding that would select the current state.”

<sub>Audited 2026-11-27</sub>

## Sources

- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 5, DECSCL—Select Conformance Level, p. 5-122
- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 5, DECRQSS—Request Selection or Setting, p. 5-112 (Set Conformance Level, "p)
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI Pl ; Pc " p, Set conformance level (DECSCL), VT220 and up

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt520/level/decscl-sixty-five-selects-level-five` · status Awaiting re-verification (recorded: verified-provisional) · origin dec-vt520 · home `dec-vt520` · sequences `DECSCL: CSI 65;1" p`</sub>
