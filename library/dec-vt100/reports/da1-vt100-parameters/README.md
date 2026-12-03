# Identifying as a VT100

Asked what kind of device it is, a VT100 answers with the code for a VT100 followed by its options: 0 for none, 2 for the Advanced Video Option, an add-on board that gives more character styles. Programs written for DEC terminals read this answer to decide which features they can use.

## What you should see

The terminal was asked what kind of device it is. The line "Terminal answered:" shows ESC \[ ? 1 ; 0 c (a VT100 without options) or ESC \[ ? 1 ; 2 c (a VT100 with the Advanced Video Option), matching one of the two correct answers printed below it. Any other code means the terminal is not identifying as a plain VT100 or one with the Advanced Video Option (the VT100 has other option codes, for its processor and graphics options, but this standard does not accept them).

## The original

![Identifying as a VT100 as the original showed it](exemplar.png)

Captured on **Genuine VT100 firmware (emulated)**.

<details><summary>About this capture</summary>

- `terminal-simulator-vt100 0-unstable-2024-03-03` · run `2026-12-03T035538Z-b3b4`, 2026-12-03T03:55:38Z, test `dec-vt100/reports/da1-vt100-parameters#demo`
- Capture environment recorded; paired-acquisition metadata is retained when available.

</details>

*Caveat:* Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes from the simulator's flat build, which copies each dot of the emulated screen straight into the picture instead of using its CRT effect, so it is not curved and does not glow.

<a id="in-dec-vt102"></a>

## In DEC VT102 (DEC Level 1) <sub>`dec-vt102`</sub>

`dec-vt102` replaces this behaviour's tests and description for this standard.<sub> Status: Awaiting re-verification (recorded: verified-provisional)</sub>

**Identifying as a VT102**

Asked what kind of device it is, a VT102 answers with the code for a VT102. Programs use the answer to tell a VT102 from a VT100, and so to know they can use the VT102's extra editing functions: deleting characters, inserting and deleting lines, and insert mode.

**What you should see:** The terminal was asked what kind of device it is. The line "Terminal answered:" shows ESC \[ ? 6 c, matching the correct answer printed below it. A VT100-style answer such as ESC \[ ? 1 ; 2 c, or any other code, means the terminal is not identifying as a VT102.

![Identifying as a VT102 as the original showed it](in-dec-vt102/exemplar.png)

Captured on **xterm acting as a VT102 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-102 412` · run `2026-11-15T221101Z-aaa6`, 2026-11-15T22:11:01Z, test `dec-vt100/reports/da1-vt100-parameters#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* Stand-in: no VT102 emulator is available, so this is xterm configured to identify as a VT102 (decTerminalID 102), not DEC VT102 firmware.

### How we know

Documented: a cited passage states the rule.

- [VT102 Video Terminal User Guide](https://vt100.net/docs/vt102-ug/), EK-VT102-UG-003 — §5.5.2.26 Reports, Device Attributes: “On the VT102 a primary device-attributes request returns private parameter 6.”

<sub>Audited 2026-11-27</sub>

### Sources

- [VT102 Video Terminal User Guide](https://vt100.net/docs/vt102-ug/), EK-VT102-UG-003 — Chapter 5, 5.5.2.26 Reports, DA
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI Ps c

<a id="in-dec-vt220"></a>

## In DEC VT220 (DEC Level 2) <sub>`dec-vt220`</sub>

`dec-vt220` replaces this behaviour's tests and description for this standard.<sub> Status: Awaiting re-verification (recorded: verified-provisional)</sub>

**Identifying as a VT220**

A VT220 answers a device-identification question with 62, followed by numbers for its optional features. This tells programs which generation of terminal they are using.

**What you should see:** The terminal's answer starts with ESC \[ ? 6 2, like the correct answer above it. Numbers after 62 describe optional features and may differ.

![Identifying as a VT220 as the original showed it](in-dec-vt220/exemplar.png)

Captured on **xterm acting as a VT220 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-220 412` · run `2026-11-16T010752Z-22c0`, 2026-11-16T01:07:52Z, test `dec-vt100/reports/da1-vt100-parameters#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* xterm configured as a VT220, not DEC firmware or hardware.

### How we know

Documented: a cited passage states the rule.

- [VT220 Programmer Reference Manual EK-VT220-RM-002](https://vt100.net/docs/vt220-rm/contents.html), EK-VT220-RM-002 — §4.17.1.1 Primary DA, VT220 response: “In its own identity the VT220 reports service class 62 followed by its extensions.”

<sub>Audited 2026-11-27</sub>

### Sources

- [VT220 Programmer Reference Manual EK-VT220-RM-002](https://vt100.net/docs/vt220-rm/contents.html), EK-VT220-RM-002 — VT220 Reference Manual 4.17.1 Device Attributes, primary DA exchange
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI Ps c, primary device attributes

<a id="in-dec-vt320"></a>

## In DEC VT320 (DEC Level 3) <sub>`dec-vt320`</sub>

`dec-vt320` replaces this behaviour's tests and description for this standard.<sub> Status: Awaiting re-verification (recorded: verified-provisional)</sub>

**Identifying as a VT300-series terminal**

Asked what kind of device it is, a VT320 answers 63, the code for a Level 3 (VT300-series) terminal, followed by numbers for its optional features. Programs use the first number to decide whether they can rely on the VT300 series' features, such as the reports that let them save and restore the terminal's settings.

**What you should see:** The terminal was asked what kind of device it is. The line "Terminal answered:" must start ESC \[ ? 6 3, like the correct answer above it; the numbers after 63 list optional features (for example 1 for 132 columns, 2 for a printer port) and may differ. A first number other than 63, such as 62 for a VT220-class terminal or 1 for a VT100, means the terminal is not identifying as a VT300-series terminal; "(no answer)" means it did not reply.

![Identifying as a VT300-series terminal as the original showed it](in-dec-vt320/exemplar.png)

Captured on **xterm acting as a VT320 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-320 412` · run `2026-11-15T221758Z-21b6`, 2026-11-15T22:17:58Z, test `dec-vt100/reports/da1-vt100-parameters#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* Stand-in: no VT320 emulator is available, so this is xterm configured to identify as a VT320 (decTerminalID 320), not DEC VT320 firmware.

### How we know

Documented: a cited passage states the rule.

- [Installing and Using the VT320 Video Terminal EK-VT320-UU-001](https://vt100.net/docs/vt320-uu/), EK-VT320-UU-001 — Appendix E §11, Primary Device Attributes: “With the native Level 3 identity selected the VT320 reports class 63 and its extension parameters. An alias selected in setup is a different case.”

<sub>Audited 2026-11-27</sub>

### Sources

- [Installing and Using the VT320 Video Terminal EK-VT320-UU-001](https://vt100.net/docs/vt320-uu/), EK-VT320-UU-001 — Appendix E, VT320 Programming Summary, 11 Reports, Primary Device Attributes
- [VT330/VT340 Text Programming EK-VT3XX-TP-002](https://bitsavers.org/pdf/dec/terminal/vt340/EK-VT3XX-TP-002_VT330_VT340_Text_Programming_198805.pdf), EK-VT3XX-TP-002, May 1988 — Chapter 12, VT300 Reports, Primary DA, pp. 197-198
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 4 (EL-00070-04), DEVICE ATTRIBUTES (Primary) DA, pp. 17-18
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI Ps c

<a id="in-dec-vt420"></a>

## In DEC VT420 (DEC Level 4) <sub>`dec-vt420`</sub>

`dec-vt420` replaces this behaviour's tests and description for this standard.<sub> Status: Awaiting re-verification (recorded: verified-provisional)</sub>

**Identifying as a VT420**

A VT420 answers a device-identification question with 64, followed by numbers for its optional features. This tells programs which generation of terminal they are using.

**What you should see:** The terminal's answer starts with ESC \[ ? 6 4, like the correct answer above it. Numbers after 64 describe optional features and may differ.

![Identifying as a VT420 as the original showed it](in-dec-vt420/exemplar.png)

Captured on **xterm acting as a VT420 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-16T010513Z-efb6`, 2026-11-16T01:05:13Z, test `dec-vt100/reports/da1-vt100-parameters#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* xterm configured as a VT420, not DEC firmware or hardware.

### How we know

Documented: a cited passage states the rule.

- [VT420 Programmer Reference Manual EK-VT420-RM.002](https://vt100.net/mirror/mds-199909/cd3/term/vt420rm2.pdf), EK-VT420-RM.002, second edition, February 1992 — Chapter 12 Primary DA, pp. 229–230, native response example: “The native VT420 response example starts with architectural class 64. This does not settle the reply after lowering the operating level.”

<sub>Audited 2026-11-27</sub>

### Sources

- [VT420 Programmer Reference Manual EK-VT420-RM.002](https://vt100.net/mirror/mds-199909/cd3/term/vt420rm2.pdf), EK-VT420-RM.002, second edition, February 1992 — Chapter 12, Primary DA, pp. 229-230
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 4, DA, pp. 17-18
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI Ps c, primary device attributes

<a id="in-dec-vt520"></a>

## In DEC VT520 / VT525 (DEC Level 5) <sub>`dec-vt520`</sub>

`dec-vt520` replaces this behaviour's tests and description for this standard.<sub> Status: Awaiting re-verification (recorded: verified-provisional)</sub>

**Identifying as a VT520**

Asked what kind of device it is, a VT520 answers with 65, the code for a level 5 DEC terminal, followed by a list of numbers naming its optional features, such as 132 columns or a printer port. Programs read the first number to learn which generation of DEC functions they can use.

**What you should see:** The terminal was asked what kind of device it is. The line "Terminal answered:" must start with ESC \[ ? 6 5, as the "Correct answer:" line above it does; the numbers after 65 list optional features and may differ from terminal to terminal, and a long answer continues on the next line. A VT100-style answer such as ESC \[ ? 1 ; 2 c, or 6 4 (a VT420 or VT510) in place of 6 5, means the terminal is not identifying as a VT520.

![Identifying as a VT520 as the original showed it](in-dec-vt520/exemplar.png)

Captured on **xterm acting as a VT520 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-520 412` · run `2026-11-15T221843Z-5be0`, 2026-11-15T22:18:43Z, test `dec-vt100/reports/da1-vt100-parameters#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* Stand-in: no VT520 emulator is available, so this is xterm 412 configured to identify as a VT520 (decTerminalID 520), not DEC VT520 firmware.

### How we know

Documented: a cited passage states the rule.

- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 5 DA1, p. 5-9: “The VT520's native architectural class is 65 and precedes the supported extensions in its primary reply.”

<sub>Audited 2026-11-27</sub>

### Sources

- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 5, DA1—Primary Device Attributes, p. 5-9
- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 4, 4.7 ANSI Control Function Tables, Device Attributes, Primary Device Attributes, p. 4-35
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI Ps c, Send Device Attributes (Primary DA), CSI ? 6 5 ; Ps c

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt100.card.md#dec-vt100-reports-da1-vt100-parameters)<br><sub>Earlier runs: [2026-11-23T173838Z-a173](../../../../results/ghostty-vt/references/2026-11-23T173838Z-a173/run.lisp.card.md), [2026-11-19T004305Z-f995](../../../../results/ghostty-vt/references/2026-11-19T004305Z-f995/dec-vt100.lisp.card.md), [2026-11-16T173255Z-582f](../../../../results/ghostty-vt/references/2026-11-16T173255Z-582f/v7-ghostty-vt100.lisp), [2026-11-16T011124Z-c652](../../../../results/ghostty-vt/run-2026-11-16T011123Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-15T235940Z-8360](../../../../results/ghostty-vt/run-2026-11-15T235939Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-15T222121Z-c8dd](../../../../results/ghostty-vt/run-m2c1-lnm-final-2026-11-15T222100Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters)</sub> | DEC VT100 (strict; AVO optional) | ❌ fail | <a href="../../../../results/ghostty-vt/dec-vt100.card.md#dec-vt100-reports-da1-vt100-parameters"><img src="../../../../results/ghostty-vt/references/2026-11-23T173900Z-2d00/run.lisp.evidence/dec-vt100/reports/da1-vt100-parameters--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-23T173900Z-2d00/run.lisp.evidence/dec-vt100/reports/da1-vt100-parameters--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt102.card.md#dec-vt100-reports-da1-vt100-parameters)<br><sub>Earlier runs: [2026-11-16T173259Z-49bf](../../../../results/ghostty-vt/references/2026-11-16T173259Z-49bf/v7-ghostty-vt102.lisp), [2026-11-15T225943Z-f4f4](../../../../results/ghostty-vt/run-m2c5-dec-vt102.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-15T221131Z-2275](../../../../results/ghostty-vt/run-2026-11-15T221131Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters)</sub> | DEC VT102 (DEC Level 1) (scored by [its own version](#in-dec-vt102) above) | ❌ fail | <a href="../../../../results/ghostty-vt/dec-vt102.card.md#dec-vt100-reports-da1-vt100-parameters"><img src="../../../../results/ghostty-vt/references/2026-11-19T004310Z-7532/dec-vt102.lisp.evidence/dec-vt100/reports/da1-vt100-parameters--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004310Z-7532/dec-vt102.lisp.evidence/dec-vt100/reports/da1-vt100-parameters--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters)<br><sub>Earlier runs: [2026-11-16T173304Z-e426](../../../../results/ghostty-vt/references/2026-11-16T173304Z-e426/v7-ghostty-vt220.lisp), [2026-11-16T000530Z-5430](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-15T221254Z-2075](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters)</sub> | DEC VT220 (DEC Level 2) (scored by [its own version](#in-dec-vt220) above) | ✅ pass | <a href="../../../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters"><img src="../../../../results/ghostty-vt/references/2026-11-19T004315Z-36b5/dec-vt220.lisp.evidence/dec-vt100/reports/da1-vt100-parameters--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004315Z-36b5/dec-vt220.lisp.evidence/dec-vt100/reports/da1-vt100-parameters--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt320.card.md#dec-vt100-reports-da1-vt100-parameters)<br><sub>Earlier runs: [2026-11-16T173309Z-2432](../../../../results/ghostty-vt/references/2026-11-16T173309Z-2432/v7-ghostty-vt320.lisp), [2026-11-15T221839Z-690b](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-15T221456Z-d481](../../../../results/ghostty-vt/run-2026-11-15T221456Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters)</sub> | DEC VT320 (DEC Level 3) (scored by [its own version](#in-dec-vt320) above) | ❌ fail | <a href="../../../../results/ghostty-vt/dec-vt320.card.md#dec-vt100-reports-da1-vt100-parameters"><img src="../../../../results/ghostty-vt/references/2026-11-19T004320Z-ea33/dec-vt320.lisp.evidence/dec-vt100/reports/da1-vt100-parameters--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004320Z-ea33/dec-vt320.lisp.evidence/dec-vt100/reports/da1-vt100-parameters--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt100-reports-da1-vt100-parameters)<br><sub>Earlier runs: [2026-11-16T173314Z-0951](../../../../results/ghostty-vt/references/2026-11-16T173314Z-0951/v7-ghostty-vt420.lisp), [2026-11-16T001526Z-a5a0](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-16T000824Z-f3df](../../../../results/ghostty-vt/run-2026-11-16T000824Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-15T220109Z-862f](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters)</sub> | DEC VT420 (DEC Level 4) (scored by [its own version](#in-dec-vt420) above) | ❌ fail | <a href="../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt100-reports-da1-vt100-parameters"><img src="../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7/dec-vt420.lisp.evidence/dec-vt100/reports/da1-vt100-parameters--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7/dec-vt420.lisp.evidence/dec-vt100/reports/da1-vt100-parameters--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt100-reports-da1-vt100-parameters)<br><sub>Earlier runs: [2026-11-16T173321Z-6927](../../../../results/ghostty-vt/references/2026-11-16T173321Z-6927/v7-ghostty-vt520.lisp), [2026-11-16T002257Z-2db1](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-16T001548Z-4d60](../../../../results/ghostty-vt/run-2026-11-16T001548Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-15T222038Z-4f40](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters)</sub> | DEC VT520 / VT525 (DEC Level 5) (scored by [its own version](#in-dec-vt520) above) | ❌ fail | <a href="../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt100-reports-da1-vt100-parameters"><img src="../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt100/reports/da1-vt100-parameters--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt100/reports/da1-vt100-parameters--demo.txt) |
| [st in an isolated X11 window](../../../../results/st/st.card.md#dec-vt100-reports-da1-vt100-parameters) | st (suckless simple terminal) (scored by the [DEC VT102 (DEC Level 1) version](#in-dec-vt102) above) | ✅ pass | <a href="../../../../results/st/st.card.md#dec-vt100-reports-da1-vt100-parameters"><img src="../../../../results/st/pairs/2026-11-16T211226Z-b873/run.lisp.evidence/2026-11-16T211226Z-b873/1/118/captures/dec-vt100-reports-da1-vt100-parameters--demo.png" alt="screenshot demo" width="240"></a> |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/dec-vt100.card.md#dec-vt100-reports-da1-vt100-parameters)<br><sub>Earlier runs: [2026-11-16T010755Z-aa1c](../../../../results/terminal-simulator-vt100/run-2026-11-16T010750Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-15T235544Z-ce5c](../../../../results/terminal-simulator-vt100/run-2026-11-15T235538Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-15T222121Z-8150](../../../../results/terminal-simulator-vt100/run-m2c1-lnm-final-2026-11-15T222100Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-15T221032Z-3803](../../../../results/terminal-simulator-vt100/run-2026-11-15T221027Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-15T220019Z-9e24](../../../../results/terminal-simulator-vt100/run-2026-11-15T220014Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters)</sub> | DEC VT100 (strict; AVO optional) | ✅ pass | <a href="../../../../results/terminal-simulator-vt100/dec-vt100.card.md#dec-vt100-reports-da1-vt100-parameters"><img src="../../../../results/terminal-simulator-vt100/pairs/2026-12-03T035538Z-b3b4/run.lisp.evidence/2026-12-03T035538Z-b3b4/1/17/captures/dec-vt100-reports-da1-vt100-parameters--demo.png" alt="screenshot demo" width="240"></a> |
| [tmux inside xterm](../../../../results/tmux-in-xterm/dec-vt102.card.md#dec-vt100-reports-da1-vt100-parameters) | DEC VT102 (DEC Level 1) (scored by [its own version](#in-dec-vt102) above) | ❌ fail | <a href="../../../../results/tmux-in-xterm/dec-vt102.card.md#dec-vt100-reports-da1-vt100-parameters"><img src="../../../../results/tmux-in-xterm/run-2026-11-16T010844Z.lisp.evidence/dec-vt100/reports/da1-vt100-parameters--demo.png" alt="screenshot demo" width="240"></a> |
| [rxvt-unicode in an isolated X11 window](../../../../results/urxvt/rxvt-unicode.card.md#dec-vt100-reports-da1-vt100-parameters) | rxvt-unicode (urxvt) own extensions (scored by the [DEC VT102 (DEC Level 1) version](#in-dec-vt102) above) | ❌ fail | <a href="../../../../results/urxvt/rxvt-unicode.card.md#dec-vt100-reports-da1-vt100-parameters"><img src="../../../../results/urxvt/pairs/2026-11-17T043232Z-93a5/urxvt-lowmem-ratchet.lisp.evidence/2026-11-17T043232Z-93a5/1/137/captures/dec-vt100-reports-da1-vt100-parameters--demo.png" alt="screenshot demo" width="240"></a> |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#dec-vt100-reports-da1-vt100-parameters) | xterm, the terminal (default VT420 personality plus its own extensions) (scored by the [DEC VT420 (DEC Level 4) version](#in-dec-vt420) above) | ✅ pass | <a href="../../../../results/xterm/xterm-terminal.card.md#dec-vt100-reports-da1-vt100-parameters"><img src="../../../../results/xterm/pairs/2026-11-28T170111Z-fefa/run.lisp.evidence/2026-11-28T170111Z-fefa/1/38/captures/dec-vt100-reports-da1-vt100-parameters--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT102](../../../../results/xterm-102/dec-vt100.card.md#dec-vt100-reports-da1-vt100-parameters)<br><sub>Earlier runs: [2026-11-15T235308Z-a29f](../../../../results/xterm-102/run-2026-11-15T235306Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-15T221353Z-757c](../../../../results/xterm-102/run-2026-11-15T221353Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters)</sub> | DEC VT100 (strict; AVO optional) | ➖ not-applicable |  |
| [xterm acting as a VT102](../../../../results/xterm-102/dec-vt102.card.md#dec-vt100-reports-da1-vt100-parameters)<br><sub>Earlier runs: [2026-11-18T084948Z-220b](../../../../results/xterm-102/pairs/2026-11-18T084948Z-220b/run.lisp.card.md), [2026-11-18T084914Z-805c](../../../../results/xterm-102/pairs/2026-11-18T084914Z-805c/run.lisp.card.md), [2026-11-16T010515Z-6045](../../../../results/xterm-102/run-2026-11-16T010513Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-15T221101Z-aaa6](../../../../results/xterm-102/run-2026-11-15T221101Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters)</sub> | DEC VT102 (DEC Level 1) (scored by [its own version](#in-dec-vt102) above) | ✅ pass | <a href="../../../../results/xterm-102/dec-vt102.card.md#dec-vt100-reports-da1-vt100-parameters"><img src="../../../../results/xterm-102/pairs/2026-11-21T191124Z-f6db/run.lisp.evidence/2026-11-21T191124Z-f6db/1/168/captures/dec-vt100-reports-da1-vt100-parameters--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT220](../../../../results/xterm-220/dec-vt102.card.md#dec-vt100-reports-da1-vt100-parameters) | DEC VT102 (DEC Level 1) (scored by [its own version](#in-dec-vt102) above) | ➖ not-applicable |  |
| [xterm acting as a VT220](../../../../results/xterm-220/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters)<br><sub>Earlier runs: [2026-11-21T194936Z-e88f](../../../../results/xterm-220/pairs/2026-11-21T194936Z-e88f/run.lisp.card.md), [2026-11-18T102127Z-c991](../../../../results/xterm-220/pairs/2026-11-18T102127Z-c991/run.lisp.card.md), [2026-11-18T102103Z-f11d](../../../../results/xterm-220/pairs/2026-11-18T102103Z-f11d/run.lisp.card.md), [2026-11-16T010752Z-22c0](../../../../results/xterm-220/run-2026-11-16T010752Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-16T000114Z-82bd](../../../../results/xterm-220/run-2026-11-16T000114Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-15T221136Z-124a](../../../../results/xterm-220/run-2026-11-15T221135Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-15T195225Z-cc07](../../../../results/xterm-220/v4-mode-observer.lisp.card.md#dec-vt100-reports-da1-vt100-parameters)</sub> | DEC VT220 (DEC Level 2) (scored by [its own version](#in-dec-vt220) above) | ✅ pass | <a href="../../../../results/xterm-220/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters"><img src="../../../../results/xterm-220/pairs/2026-11-21T203639Z-d89a/run.lisp.evidence/2026-11-21T203639Z-d89a/1/264/captures/dec-vt100-reports-da1-vt100-parameters--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as an eight-bit VT220](../../../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters)<br><sub>Earlier runs: [2026-11-21T212450Z-9e17](../../../../results/xterm-220-8bit/pairs/2026-11-21T212450Z-9e17/run.lisp.card.md), [2026-11-18T114010Z-c72b](../../../../results/xterm-220-8bit/pairs/2026-11-18T114010Z-c72b/run.lisp.card.md), [2026-11-18T113947Z-2329](../../../../results/xterm-220-8bit/pairs/2026-11-18T113947Z-2329/run.lisp.card.md), [2026-11-16T011852Z-9b6c](../../../../results/xterm-220-8bit/run-2026-11-16T011852Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-16T000324Z-11be](../../../../results/xterm-220-8bit/run-2026-11-16T000324Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-15T221217Z-1afc](../../../../results/xterm-220-8bit/run-2026-11-15T221217Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters)</sub> | DEC VT220 (DEC Level 2) (scored by [its own version](#in-dec-vt220) above) | ✅ pass | <a href="../../../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters"><img src="../../../../results/xterm-220-8bit/pairs/2026-11-21T221141Z-bace/run.lisp.evidence/2026-11-21T221141Z-bace/1/264/captures/dec-vt100-reports-da1-vt100-parameters--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm with a VT220 programmable keyboard](../../../../results/xterm-220-udk/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters)<br><sub>Earlier runs: [2026-11-18T125921Z-9aa8](../../../../results/xterm-220-udk/pairs/2026-11-18T125921Z-9aa8/run.lisp.card.md)</sub> | DEC VT220 (DEC Level 2) (scored by [its own version](#in-dec-vt220) above) | ✅ pass | <a href="../../../../results/xterm-220-udk/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters"><img src="../../../../results/xterm-220-udk/pairs/2026-11-18T125944Z-d8eb/run.lisp.evidence/2026-11-18T125944Z-d8eb/1/1/captures/dec-vt100-reports-da1-vt100-parameters--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT320](../../../../results/xterm-320/dec-vt102.card.md#dec-vt100-reports-da1-vt100-parameters) | DEC VT102 (DEC Level 1) (scored by [its own version](#in-dec-vt102) above) | ➖ not-applicable |  |
| [xterm acting as a VT320](../../../../results/xterm-320/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters) | DEC VT220 (DEC Level 2) (scored by [its own version](#in-dec-vt220) above) | ➖ not-applicable |  |
| [xterm acting as a VT320](../../../../results/xterm-320/dec-vt320.card.md#dec-vt100-reports-da1-vt100-parameters)<br><sub>Earlier runs: [2026-11-21T225858Z-1110](../../../../results/xterm-320/pairs/2026-11-21T225858Z-1110/run.lisp.card.md), [2026-11-18T141734Z-90b2](../../../../results/xterm-320/pairs/2026-11-18T141734Z-90b2/run.lisp.card.md), [2026-11-18T141710Z-bd35](../../../../results/xterm-320/pairs/2026-11-18T141710Z-bd35/run.lisp.card.md), [2026-11-16T012845Z-e80b](../../../../results/xterm-320/run-2026-11-16T012843Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-15T221758Z-21b6](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters)</sub> | DEC VT320 (DEC Level 3) (scored by [its own version](#in-dec-vt320) above) | ✅ pass | <a href="../../../../results/xterm-320/dec-vt320.card.md#dec-vt100-reports-da1-vt100-parameters"><img src="../../../../results/xterm-320/pairs/2026-11-21T235138Z-7aed/run.lisp.evidence/2026-11-21T235138Z-7aed/1/331/captures/dec-vt100-reports-da1-vt100-parameters--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/dec-vt100.card.md#dec-vt100-reports-da1-vt100-parameters)<br><sub>Earlier runs: [2026-11-21T091504Z-a134](../../../../results/xterm-420/pairs/2026-11-21T091504Z-a134/run.lisp.card.md), [2026-11-16T011128Z-9442](../../../../results/xterm-420/run-2026-11-16T011128Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-15T235943Z-d781](../../../../results/xterm-420/run-2026-11-15T235943Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-15T235440Z-31d8](../../../../results/xterm-420/run-2026-11-15T235440Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-15T222125Z-ba4d](../../../../results/xterm-420/run-2026-11-15T222125Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-15T221322Z-68bd](../../../../results/xterm-420/run-2026-11-15T221322Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters)</sub> | DEC VT100 (strict; AVO optional) | ➖ not-applicable |  |
| [xterm acting as a VT420](../../../../results/xterm-420/dec-vt102.card.md#dec-vt100-reports-da1-vt100-parameters)<br><sub>Earlier runs: [2026-11-16T011154Z-cabc](../../../../results/xterm-420/run-2026-11-16T011154Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-15T221109Z-be32](../../../../results/xterm-420/run-2026-11-15T221107Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters)</sub> | DEC VT102 (DEC Level 1) (scored by [its own version](#in-dec-vt102) above) | ➖ not-applicable |  |
| [xterm acting as a VT420](../../../../results/xterm-420/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters)<br><sub>Earlier runs: [2026-11-16T010955Z-ec09](../../../../results/xterm-420/run-2026-11-16T010955Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-15T235613Z-8a8c](../../../../results/xterm-420/run-2026-11-15T235613Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-15T221141Z-5742](../../../../results/xterm-420/run-2026-11-15T221141Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters)</sub> | DEC VT220 (DEC Level 2) (scored by [its own version](#in-dec-vt220) above) | ➖ not-applicable |  |
| [xterm acting as a VT420](../../../../results/xterm-420/dec-vt320.card.md#dec-vt100-reports-da1-vt100-parameters) | DEC VT320 (DEC Level 3) (scored by [its own version](#in-dec-vt320) above) | ➖ not-applicable |  |
| [xterm acting as a VT420](../../../../results/xterm-420/dec-vt420.card.md#dec-vt100-reports-da1-vt100-parameters)<br><sub>Earlier runs: [2026-11-22T032414Z-44f2](../../../../results/xterm-420/pairs/2026-11-22T032414Z-44f2/run.lisp.card.md), [2026-11-18T155044Z-bedf](../../../../results/xterm-420/pairs/2026-11-18T155044Z-bedf/run.lisp.card.md), [2026-11-18T155021Z-6b05](../../../../results/xterm-420/pairs/2026-11-18T155021Z-6b05/run.lisp.card.md), [2026-11-16T010513Z-efb6](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-16T001237Z-9dd1](../../../../results/xterm-420/run-2026-11-16T001237Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-16T000534Z-d98e](../../../../results/xterm-420/run-2026-11-16T000534Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-15T220018Z-2a5d](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters)</sub> | DEC VT420 (DEC Level 4) (scored by [its own version](#in-dec-vt420) above) | ✅ pass | <a href="../../../../results/xterm-420/dec-vt420.card.md#dec-vt100-reports-da1-vt100-parameters"><img src="../../../../results/xterm-420/pairs/2026-11-22T042740Z-865a/run.lisp.evidence/2026-11-22T042740Z-865a/1/433/captures/dec-vt100-reports-da1-vt100-parameters--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt102.card.md#dec-vt100-reports-da1-vt100-parameters) | DEC VT102 (DEC Level 1) (scored by [its own version](#in-dec-vt102) above) | ➖ not-applicable |  |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters) | DEC VT220 (DEC Level 2) (scored by [its own version](#in-dec-vt220) above) | ➖ not-applicable |  |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt320.card.md#dec-vt100-reports-da1-vt100-parameters) | DEC VT320 (DEC Level 3) (scored by [its own version](#in-dec-vt320) above) | ➖ not-applicable |  |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt420.card.md#dec-vt100-reports-da1-vt100-parameters) | DEC VT420 (DEC Level 4) (scored by [its own version](#in-dec-vt420) above) | ➖ not-applicable |  |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt520.card.md#dec-vt100-reports-da1-vt100-parameters)<br><sub>Earlier runs: [2026-11-22T211236Z-b63d](../../../../results/xterm-520/pairs/2026-11-22T211236Z-b63d/run.lisp.card.md), [2026-11-18T174523Z-50da](../../../../results/xterm-520/pairs/2026-11-18T174523Z-50da/run.lisp.card.md), [2026-11-18T174501Z-1531](../../../../results/xterm-520/pairs/2026-11-18T174501Z-1531/run.lisp.card.md), [2026-11-16T011025Z-2859](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-16T001530Z-0040](../../../../results/xterm-520/run-2026-11-16T001530Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-16T000828Z-c5c4](../../../../results/xterm-520/run-2026-11-16T000828Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-15T221843Z-5be0](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters)</sub> | DEC VT520 / VT525 (DEC Level 5) (scored by [its own version](#in-dec-vt520) above) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt520.card.md#dec-vt100-reports-da1-vt100-parameters"><img src="../../../../results/xterm-520/pairs/2026-11-22T222500Z-479a/run.lisp.evidence/2026-11-22T222500Z-479a/1/461/captures/dec-vt100-reports-da1-vt100-parameters--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/dec-vt520.card.md#dec-vt100-reports-da1-vt100-parameters)<br><sub>Earlier runs: [2026-11-18T194635Z-20d7](../../../../results/xterm-525/pairs/2026-11-18T194635Z-20d7/run.lisp.card.md), [2026-11-18T194610Z-4b17](../../../../results/xterm-525/pairs/2026-11-18T194610Z-4b17/run.lisp.card.md), [2026-11-16T001917Z-a7db](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-16T001211Z-c888](../../../../results/xterm-525/run-2026-11-16T001210Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters), [2026-11-15T221942Z-ea3b](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters)</sub> | DEC VT520 / VT525 (DEC Level 5) (scored by [its own version](#in-dec-vt520) above) | ✅ pass | <a href="../../../../results/xterm-525/dec-vt520.card.md#dec-vt100-reports-da1-vt100-parameters"><img src="../../../../results/xterm-525/pairs/2026-11-22T233538Z-edf7/run.lisp.evidence/2026-11-22T233538Z-edf7/1/461/captures/dec-vt100-reports-da1-vt100-parameters--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [st--st](../../../../results/matrix/st--st.md), [terminal-simulator-vt100--dec-vt100](../../../../results/matrix/terminal-simulator-vt100--dec-vt100.md), [urxvt--rxvt-unicode](../../../../results/matrix/urxvt--rxvt-unicode.md), [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-102--dec-vt100](../../../../results/matrix/xterm-102--dec-vt100.md), [xterm-102--dec-vt102](../../../../results/matrix/xterm-102--dec-vt102.md), [xterm-220--dec-vt220](../../../../results/matrix/xterm-220--dec-vt220.md), [xterm-220-8bit--dec-vt220](../../../../results/matrix/xterm-220-8bit--dec-vt220.md), [xterm-220-udk--dec-vt220](../../../../results/matrix/xterm-220-udk--dec-vt220.md), [xterm-320--dec-vt320](../../../../results/matrix/xterm-320--dec-vt320.md), [xterm-420--dec-vt100](../../../../results/matrix/xterm-420--dec-vt100.md), [xterm-420--dec-vt102](../../../../results/matrix/xterm-420--dec-vt102.md), [xterm-420--dec-vt220](../../../../results/matrix/xterm-420--dec-vt220.md), [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Documented: a cited passage states the rule.

- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — §3.3.3 DA, option table: “A base VT100 reports class 1 and option mask 0. With only AVO installed the mask is 2.”

<sub>Audited 2026-11-27</sub>

## Sources

- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, 3.3.3, DA (option table)
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI Ps c

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt100/reports/da1-vt100-parameters` · status Awaiting re-verification (recorded: verified) · origin dec-vt100 · home `dec-vt100` · sequences `DA: CSI c`</sub>
