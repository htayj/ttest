# Imitating a VT100 does not change what the terminal says it is

A VT320 can be told to behave like the older VT100, so that old programs work on it. When asked what kind of terminal it is, it should still give its own identity, Level 3, because the answer describes what the terminal can do, not the mode it happens to be in; a program that wants the current mode asks a different question.

## What you should see

The terminal was told to behave like a VT100 and then asked what kind of device it is. The line "Terminal answered:" must start ESC \[ ? 6 3, like the correct answer above it; the numbers after 63 list optional features and may differ. An answer starting ESC \[ ? 1 ; or ESC \[ ? 6 1 means the terminal changed its identity with the mode; "(no answer)" means it did not reply.

## The original

![Imitating a VT100 does not change what the terminal says it is as the original showed it](exemplar.png)

Captured on **xterm acting as a VT320 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-320 412` · run `2026-11-15T221758Z-21b6`, 2026-11-15T22:17:58Z, test `dec-vt320/level/da1-keeps-level-three-after-decscl#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* Stand-in: no VT320 emulator is available, so this is xterm configured to identify as a VT320 (decTerminalID 320), not DEC VT320 firmware.

<a id="in-dec-vt420"></a>

## In DEC VT420 (DEC Level 4) <sub>`dec-vt420`</sub>

`dec-vt420` replaces this behaviour's tests and description for this standard.<sub> Status: Awaiting re-verification (recorded: verified-provisional)</sub>

**An older operating mode does not change the VT420's identity**

A VT420 can run programs written for older terminals without concealing which terminal it really is. Its identity answer should still start with 64 after selecting an older mode.

**What you should see:** After selecting VT100 mode, the terminal's answer starts with ESC \[ ? 6 4, like the correct answer above it. Numbers after 64 describe optional features and may differ.

![An older operating mode does not change the VT420's identity as the original showed it](in-dec-vt420/exemplar.png)

Captured on **xterm acting as a VT420 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-16T010513Z-efb6`, 2026-11-16T01:05:13Z, test `dec-vt320/level/da1-keeps-level-three-after-decscl#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* xterm configured as a VT420, not DEC firmware or hardware.

### How we know

Reviewed; the sources disagree.

### Sources

- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 4, DA, p. 18: device code is the highest supported level, not current operation
- [VT420 Programmer Reference Manual EK-VT420-RM.002](https://vt100.net/mirror/mds-199909/cd3/term/vt420rm2.pdf), EK-VT420-RM.002, second edition, February 1992 — Chapter 12, Primary DA, pp. 229-230
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI Ps c, response depends on decTerminalID

<a id="in-dec-vt520"></a>

## In DEC VT520 / VT525 (DEC Level 5) <sub>`dec-vt520`</sub>

`dec-vt520` replaces this behaviour's tests and description for this standard.<sub> Status: Awaiting re-verification (recorded: verified-provisional)</sub>

**Still identifying as a VT520 after switching to an older mode**

When a VT520 is told to behave like an older terminal, it still tells programs that ask what it is that it is a level 5 terminal. A program can therefore find out what the terminal really is, even after some other program has switched it into a compatibility mode.

**What you should see:** The terminal was switched to its level 1 (VT100) mode and then asked what kind of device it is. The line "Terminal answered:" must start with ESC \[ ? 6 5, as the "Correct answer:" line above it does; the numbers after 65 list optional features and may differ, and a long answer continues on the next line. A terminal that changes its identity with the level answers something else, for example ESC \[ ? 1 ; 2 c, the answer of a VT100.

![Still identifying as a VT520 after switching to an older mode as the original showed it](in-dec-vt520/exemplar.png)

Captured on **xterm acting as a VT520 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-520 412` · run `2026-11-15T221843Z-5be0`, 2026-11-15T22:18:43Z, test `dec-vt320/level/da1-keeps-level-three-after-decscl#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* Stand-in: no VT520 emulator is available, so this is xterm 412 configured to identify as a VT520 (decTerminalID 520), not DEC VT520 firmware.

### How we know

Documented: a cited passage states the rule.

- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 2 Terminal Mode, discussion of DECSCL; chapter 5 DA1, p. 5-9: “Changing conformance level changes how extensions are reported, not the VT520 level identifier: the primary service class remains 65.”

<sub>Audited 2026-11-27</sub>

### Sources

- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 2, 2.10.1 Emulation Mode, p. 2-33
- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 5, DA1—Primary Device Attributes, p. 5-9
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI Ps c, Send Device Attributes (Primary DA): the response depends on the decTerminalID resource setting

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [Alacritty in an isolated X11 window](../../../../results/alacritty/dec-vt320.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT320 (DEC Level 3) | ⏸️ blocked by another check |  |
| [Alacritty in an isolated X11 window](../../../../results/alacritty/dec-vt420.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT420 (DEC Level 4) (scored by [its own version](#in-dec-vt420) above) | ⏸️ blocked by another check |  |
| [Alacritty in an isolated X11 window](../../../../results/alacritty/dec-vt520.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT520 / VT525 (DEC Level 5) (scored by [its own version](#in-dec-vt520) above) | ⏸️ blocked by another check |  |
| [common-term in an isolated X11 window](../../../../results/common-term/dec-vt320.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT320 (DEC Level 3) | ⏸️ blocked by another check |  |
| [common-term in an isolated X11 window](../../../../results/common-term/dec-vt420.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT420 (DEC Level 4) (scored by [its own version](#in-dec-vt420) above) | ⏸️ blocked by another check |  |
| [common-term in an isolated X11 window](../../../../results/common-term/dec-vt520.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT520 / VT525 (DEC Level 5) (scored by [its own version](#in-dec-vt520) above) | ⏸️ blocked by another check |  |
| [Contour in an isolated X11 window](../../../../results/contour/dec-vt320.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)<br><sub>Earlier runs: [2026-12-19T194916Z-2c54](../../../../results/contour/references/2026-12-19T194916Z-2c54.tar.zst)</sub> | DEC VT320 (DEC Level 3) | ❌ fail | <a href="../../../../results/contour/dec-vt320.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl"><img src="../../../../results/media/da/da3c67bddcc4f82521aec7df977dff8fa99088ad306d16a47af0d18a5f4bb3ff.png" alt="screenshot demo" width="240"></a> |
| [Contour in an isolated X11 window](../../../../results/contour/dec-vt420.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)<br><sub>Earlier runs: [2026-12-19T195346Z-37bd](../../../../results/contour/references/2026-12-19T195346Z-37bd.tar.zst)</sub> | DEC VT420 (DEC Level 4) (scored by [its own version](#in-dec-vt420) above) | ❌ fail | <a href="../../../../results/contour/dec-vt420.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl"><img src="../../../../results/media/02/02b53d67a4763e99d3331cdbf65e1ea72267a9e2a49f597114322b60ff02dbcd.png" alt="screenshot demo" width="240"></a> |
| [Contour in an isolated X11 window](../../../../results/contour/dec-vt520.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)<br><sub>Earlier runs: [2026-12-19T195615Z-48c5](../../../../results/contour/references/2026-12-19T195615Z-48c5.tar.zst)</sub> | DEC VT520 / VT525 (DEC Level 5) (scored by [its own version](#in-dec-vt520) above) | ✅ pass | <a href="../../../../results/contour/dec-vt520.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl"><img src="../../../../results/media/00/00b15e1d750d60d9c2d68f193648f0b2391a9db114c40b687d370ab26649a7b5.png" alt="screenshot demo" width="240"></a> |
| [foot on an isolated Wayland display](../../../../results/foot/dec-vt320.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT320 (DEC Level 3) | ⏸️ blocked by another check |  |
| [foot on an isolated Wayland display](../../../../results/foot/dec-vt420.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT420 (DEC Level 4) (scored by [its own version](#in-dec-vt420) above) | ⏸️ blocked by another check |  |
| [foot on an isolated Wayland display](../../../../results/foot/dec-vt520.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT520 / VT525 (DEC Level 5) (scored by [its own version](#in-dec-vt520) above) | ⏸️ blocked by another check |  |
| [Ghostty GUI in an isolated X11 window](../../../../results/ghostty/dec-vt320.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT320 (DEC Level 3) | ⏸️ blocked by another check |  |
| [Ghostty GUI in an isolated X11 window](../../../../results/ghostty/dec-vt420.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT420 (DEC Level 4) (scored by [its own version](#in-dec-vt420) above) | ⏸️ blocked by another check |  |
| [Ghostty GUI in an isolated X11 window](../../../../results/ghostty/dec-vt520.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT520 / VT525 (DEC Level 5) (scored by [its own version](#in-dec-vt520) above) | ⏸️ blocked by another check |  |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt320.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)<br><sub>Earlier runs: [2026-12-22T091019Z-9583](../../../../results/ghostty-vt/references/2026-12-22T091019Z-9583.tar.zst), [2026-12-19T141635Z-1b46](../../../../results/ghostty-vt/references/2026-12-19T141635Z-1b46.tar.zst), [2026-12-19T091012Z-d654](../../../../results/ghostty-vt/references/2026-12-19T091012Z-d654.tar.zst), [2026-11-19T004320Z-ea33](../../../../results/ghostty-vt/references/2026-11-19T004320Z-ea33.tar.zst), [2026-11-16T173309Z-2432](../../../../results/ghostty-vt/references/2026-11-16T173309Z-2432.tar.zst), [2026-11-15T221839Z-690b](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl), [2026-11-15T221456Z-d481](../../../../results/ghostty-vt/run-2026-11-15T221456Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)</sub> | DEC VT320 (DEC Level 3) | ⏸️ blocked by another check | <a href="../../../../results/ghostty-vt/dec-vt320.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl"><img src="../../../../results/media/3b/3b17b260bf85d284ca729f8d581ce2709c06be1ac782dea81589432cd3cd7ed8.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/22/221dccc6b4616a927638f0f83f8427d0c75a83ba41da52240b9d0b9b8822fb82.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)<br><sub>Earlier runs: [2026-12-22T103307Z-1e03](../../../../results/ghostty-vt/references/2026-12-22T103307Z-1e03.tar.zst), [2026-12-22T091132Z-9fe6](../../../../results/ghostty-vt/references/2026-12-22T091132Z-9fe6.tar.zst), [2026-12-19T141749Z-42c4](../../../../results/ghostty-vt/references/2026-12-19T141749Z-42c4.tar.zst), [2026-12-19T091157Z-a9e4](../../../../results/ghostty-vt/references/2026-12-19T091157Z-a9e4.tar.zst), [2026-11-19T004326Z-c3a7](../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7.tar.zst), [2026-11-16T173314Z-0951](../../../../results/ghostty-vt/references/2026-11-16T173314Z-0951.tar.zst), [2026-11-16T001526Z-a5a0](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl), [2026-11-16T000824Z-f3df](../../../../results/ghostty-vt/run-2026-11-16T000824Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl), [2026-11-15T220109Z-862f](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)</sub> | DEC VT420 (DEC Level 4) (scored by [its own version](#in-dec-vt420) above) | ⏸️ blocked by another check | <a href="../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl"><img src="../../../../results/media/7e/7e41a88ad52afde4e5ed7756a3d8ab39c5415d878ec061953eb04945c491d22a.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/0a/0a7c3bf6a40270f1f8b314230b0462edb5e163394effd5a97bdf832804fc529b.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)<br><sub>Earlier runs: [2026-12-22T103422Z-28a1](../../../../results/ghostty-vt/references/2026-12-22T103422Z-28a1.tar.zst), [2026-12-22T091247Z-a825](../../../../results/ghostty-vt/references/2026-12-22T091247Z-a825.tar.zst), [2026-12-19T141904Z-0fe4](../../../../results/ghostty-vt/references/2026-12-19T141904Z-0fe4.tar.zst), [2026-12-19T105716Z-d993](../../../../results/ghostty-vt/references/2026-12-19T105716Z-d993.tar.zst), [2026-12-19T091344Z-ec80](../../../../results/ghostty-vt/references/2026-12-19T091344Z-ec80.tar.zst), [2026-11-19T004334Z-19fd](../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd.tar.zst), [2026-11-16T173321Z-6927](../../../../results/ghostty-vt/references/2026-11-16T173321Z-6927.tar.zst), [2026-11-16T002257Z-2db1](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl), [2026-11-16T001548Z-4d60](../../../../results/ghostty-vt/run-2026-11-16T001548Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl), [2026-11-15T222038Z-4f40](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)</sub> | DEC VT520 / VT525 (DEC Level 5) (scored by [its own version](#in-dec-vt520) above) | ⏸️ blocked by another check | <a href="../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl"><img src="../../../../results/media/6e/6eb0d22241e694d0a2dc19c1a8ee00badf83888f3c204f2de9550c355ca1c52d.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/69/695d47b7a8a8f60c45f5aa30c44b5b7798817dafe00c9f13d4bc76c9fa74c65d.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm-terminal.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)<br><sub>Earlier runs: [2026-12-22T103538Z-94c0](../../../../results/ghostty-vt/references/2026-12-22T103538Z-94c0.tar.zst), [2026-12-22T091403Z-fcc2](../../../../results/ghostty-vt/references/2026-12-22T091403Z-fcc2.tar.zst), [2026-12-19T142019Z-bc41](../../../../results/ghostty-vt/references/2026-12-19T142019Z-bc41.tar.zst), [2026-12-19T091611Z-7c01](../../../../results/ghostty-vt/references/2026-12-19T091611Z-7c01.tar.zst)</sub> | xterm, the terminal (default VT420 personality plus its own extensions) (scored by the [DEC VT420 (DEC Level 4) version](#in-dec-vt420) above) | ⏸️ blocked by another check | <a href="../../../../results/ghostty-vt/xterm-terminal.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl"><img src="../../../../results/media/7e/7e41a88ad52afde4e5ed7756a3d8ab39c5415d878ec061953eb04945c491d22a.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/0a/0a7c3bf6a40270f1f8b314230b0462edb5e163394effd5a97bdf832804fc529b.txt) |
| [kitty in an isolated X11 window](../../../../results/kitty/dec-vt320.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT320 (DEC Level 3) | ⏸️ blocked by another check |  |
| [kitty in an isolated X11 window](../../../../results/kitty/dec-vt420.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT420 (DEC Level 4) (scored by [its own version](#in-dec-vt420) above) | ⏸️ blocked by another check |  |
| [kitty in an isolated X11 window](../../../../results/kitty/dec-vt520.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT520 / VT525 (DEC Level 5) (scored by [its own version](#in-dec-vt520) above) | ⏸️ blocked by another check |  |
| [Rio in an isolated X11 window](../../../../results/rio/dec-vt320.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT320 (DEC Level 3) | ⏸️ blocked by another check |  |
| [Rio in an isolated X11 window](../../../../results/rio/dec-vt420.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT420 (DEC Level 4) (scored by [its own version](#in-dec-vt420) above) | ⏸️ blocked by another check |  |
| [Rio in an isolated X11 window](../../../../results/rio/dec-vt520.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT520 / VT525 (DEC Level 5) (scored by [its own version](#in-dec-vt520) above) | ⏸️ blocked by another check |  |
| [st in an isolated X11 window](../../../../results/st/dec-vt320.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT320 (DEC Level 3) | ⏸️ blocked by another check |  |
| [st in an isolated X11 window](../../../../results/st/dec-vt420.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT420 (DEC Level 4) (scored by [its own version](#in-dec-vt420) above) | ⏸️ blocked by another check |  |
| [st in an isolated X11 window](../../../../results/st/dec-vt520.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT520 / VT525 (DEC Level 5) (scored by [its own version](#in-dec-vt520) above) | ⏸️ blocked by another check |  |
| [tmux inside xterm](../../../../results/tmux-in-xterm/dec-vt320.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT320 (DEC Level 3) | ⏸️ blocked by another check |  |
| [tmux inside xterm](../../../../results/tmux-in-xterm/dec-vt420.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT420 (DEC Level 4) (scored by [its own version](#in-dec-vt420) above) | ⏸️ blocked by another check |  |
| [tmux inside xterm](../../../../results/tmux-in-xterm/dec-vt520.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT520 / VT525 (DEC Level 5) (scored by [its own version](#in-dec-vt520) above) | ⏸️ blocked by another check |  |
| [rxvt-unicode in an isolated X11 window](../../../../results/urxvt/dec-vt320.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT320 (DEC Level 3) | ⏸️ blocked by another check |  |
| [rxvt-unicode in an isolated X11 window](../../../../results/urxvt/dec-vt420.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT420 (DEC Level 4) (scored by [its own version](#in-dec-vt420) above) | ⏸️ blocked by another check |  |
| [rxvt-unicode in an isolated X11 window](../../../../results/urxvt/dec-vt520.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT520 / VT525 (DEC Level 5) (scored by [its own version](#in-dec-vt520) above) | ⏸️ blocked by another check |  |
| [WezTerm in an isolated X11 window](../../../../results/wezterm/dec-vt320.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT320 (DEC Level 3) | ⏸️ blocked by another check |  |
| [WezTerm in an isolated X11 window](../../../../results/wezterm/dec-vt420.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT420 (DEC Level 4) (scored by [its own version](#in-dec-vt420) above) | ⏸️ blocked by another check |  |
| [WezTerm in an isolated X11 window](../../../../results/wezterm/dec-vt520.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT520 / VT525 (DEC Level 5) (scored by [its own version](#in-dec-vt520) above) | ⏸️ blocked by another check |  |
| [WezTerm with the kitty keyboard protocol turned on](../../../../results/wezterm-kitty-keyboard/dec-vt320.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT320 (DEC Level 3) | ⏸️ blocked by another check |  |
| [WezTerm with the kitty keyboard protocol turned on](../../../../results/wezterm-kitty-keyboard/dec-vt420.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT420 (DEC Level 4) (scored by [its own version](#in-dec-vt420) above) | ⏸️ blocked by another check |  |
| [WezTerm with the kitty keyboard protocol turned on](../../../../results/wezterm-kitty-keyboard/dec-vt520.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT520 / VT525 (DEC Level 5) (scored by [its own version](#in-dec-vt520) above) | ⏸️ blocked by another check |  |
| [Native xterm in an isolated X11 window](../../../../results/xterm/dec-vt320.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT320 (DEC Level 3) | ❌ fail | <a href="../../../../results/xterm/dec-vt320.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl"><img src="../../../../results/media/b2/b2cde05fa7f4427186349d0f6c93cf0e8136f0822f68e45e597a4e29ffabcf78.png" alt="screenshot demo" width="240"></a> |
| [Native xterm in an isolated X11 window](../../../../results/xterm/dec-vt520.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT520 / VT525 (DEC Level 5) (scored by [its own version](#in-dec-vt520) above) | ❌ fail | <a href="../../../../results/xterm/dec-vt520.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl"><img src="../../../../results/media/91/917294bb07ae1d3b3800a70fcf850b817ef6440e48c4eafdcfc87be6cfea1496.png" alt="screenshot demo" width="240"></a> |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | xterm, the terminal (default VT420 personality plus its own extensions) (scored by the [DEC VT420 (DEC Level 4) version](#in-dec-vt420) above) | ✅ pass | <a href="../../../../results/xterm/xterm-terminal.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl"><img src="../../../../results/media/62/62a07882b65b0f27a86fba07e297b70020d40a0539994d03056f1116c526ec11.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT320](../../../../results/xterm-320/dec-vt320.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)<br><sub>Earlier runs: [2026-11-16T012845Z-e80b](../../../../results/xterm-320/run-2026-11-16T012843Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl), [2026-11-15T221758Z-21b6](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)</sub> | DEC VT320 (DEC Level 3) | ✅ pass | <a href="../../../../results/xterm-320/dec-vt320.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl"><img src="../../../../results/media/09/0999c3ced4cf7c10d502a46631ce6f36851616b3957f8a9b16f8692a95486049.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/dec-vt320.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT320 (DEC Level 3) | ➖ not-applicable |  |
| [xterm acting as a VT420](../../../../results/xterm-420/dec-vt420.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)<br><sub>Earlier runs: [2026-11-16T010513Z-efb6](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl), [2026-11-16T001237Z-9dd1](../../../../results/xterm-420/run-2026-11-16T001237Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl), [2026-11-16T000534Z-d98e](../../../../results/xterm-420/run-2026-11-16T000534Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl), [2026-11-15T220018Z-2a5d](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)</sub> | DEC VT420 (DEC Level 4) (scored by [its own version](#in-dec-vt420) above) | ✅ pass | <a href="../../../../results/xterm-420/dec-vt420.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl"><img src="../../../../results/media/62/62a07882b65b0f27a86fba07e297b70020d40a0539994d03056f1116c526ec11.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm-terminal.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | xterm, the terminal (default VT420 personality plus its own extensions) (scored by the [DEC VT420 (DEC Level 4) version](#in-dec-vt420) above) | ✅ pass | <a href="../../../../results/xterm-420/xterm-terminal.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl"><img src="../../../../results/media/62/62a07882b65b0f27a86fba07e297b70020d40a0539994d03056f1116c526ec11.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt320.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT320 (DEC Level 3) | ➖ not-applicable |  |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt420.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl) | DEC VT420 (DEC Level 4) (scored by [its own version](#in-dec-vt420) above) | ➖ not-applicable |  |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt520.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)<br><sub>Earlier runs: [2026-11-16T011025Z-2859](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl), [2026-11-16T001530Z-0040](../../../../results/xterm-520/run-2026-11-16T001530Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl), [2026-11-16T000828Z-c5c4](../../../../results/xterm-520/run-2026-11-16T000828Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl), [2026-11-15T221843Z-5be0](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)</sub> | DEC VT520 / VT525 (DEC Level 5) (scored by [its own version](#in-dec-vt520) above) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt520.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl"><img src="../../../../results/media/42/424645c8fd7323dde63321dcb35f187eec4d6bc1125e906ed44f041ea0f6e6b0.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/dec-vt520.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)<br><sub>Earlier runs: [2026-11-16T001917Z-a7db](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl), [2026-11-16T001211Z-c888](../../../../results/xterm-525/run-2026-11-16T001210Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl), [2026-11-15T221942Z-ea3b](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl)</sub> | DEC VT520 / VT525 (DEC Level 5) (scored by [its own version](#in-dec-vt520) above) | ✅ pass | <a href="../../../../results/xterm-525/dec-vt520.card.md#dec-vt320-level-da1-keeps-level-three-after-decscl"><img src="../../../../results/media/42/424645c8fd7323dde63321dcb35f187eec4d6bc1125e906ed44f041ea0f6e6b0.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [common-term--dec-vt320](../../../../results/matrix/common-term--dec-vt320.md), [common-term--dec-vt420](../../../../results/matrix/common-term--dec-vt420.md), [common-term--dec-vt520](../../../../results/matrix/common-term--dec-vt520.md), [contour--dec-vt320](../../../../results/matrix/contour--dec-vt320.md), [contour--dec-vt420](../../../../results/matrix/contour--dec-vt420.md), [contour--dec-vt520](../../../../results/matrix/contour--dec-vt520.md), [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-320--dec-vt320](../../../../results/matrix/xterm-320--dec-vt320.md), [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-420--xterm-terminal](../../../../results/matrix/xterm-420--xterm-terminal.md), [xterm-520--dec-vt420](../../../../results/matrix/xterm-520--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt420](../../../../results/matrix/xterm-525--dec-vt420.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Reviewed; the sources disagree.

## Sources

- [VT330/VT340 Text Programming EK-VT3XX-TP-002](https://bitsavers.org/pdf/dec/terminal/vt340/EK-VT3XX-TP-002_VT330_VT340_Text_Programming_198805.pdf), EK-VT3XX-TP-002, May 1988 — Chapter 12, VT300 Reports, Primary DA, Terminal Response, p. 197 (Psc is the maximum operating level, regardless of the current one)
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 4 (EL-00070-04), DEVICE ATTRIBUTES (Primary) DA, pp. 17-18 (a Level 3 device operating at a lower level still responds 63)
- [Installing and Using the VT320 Video Terminal EK-VT320-UU-001](https://vt100.net/docs/vt320-uu/), EK-VT320-UU-001 — Appendix E, VT320 Programming Summary, 4 Emulating VT Series Terminals, Selecting an Operating Level (DECSCL)
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI Ps c

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt320/level/da1-keeps-level-three-after-decscl` · status Awaiting re-verification (recorded: verified-provisional) · origin dec-vt320 · home `dec-vt320` · sequences `DECSCL: CSI 61" p`, `DA: CSI c`</sub>
