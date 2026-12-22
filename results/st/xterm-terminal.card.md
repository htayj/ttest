# How st in an isolated X11 window did against xterm, the terminal (default VT420 personality plus its own extensions)

st running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 17 behaviours: 2 pass, 4 fail, 5 unsupported, 6 unobservable. Of the unobservable ones: 6 not checked yet.

<sub>Verification of the rules themselves: 1 verified; 12 awaiting re-verification; 4 draft.</sub>

<sub>ttest scorecard · terminal `st` 0.9.3 · standard `xterm-terminal`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 17 of the 273 behaviours in [xterm, the terminal (default VT420 personality plus its own extensions)](../../library/made-of.md#xterm-terminal) that can be scored. One more behaviour there has a disputed or unsettled rule and is never scored. The other 256 have not been run on st in an isolated X11 window for this card.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Asking the terminal whether it is working](#ecma-48-reports-dsr-five-answered-with-status) | A program can ask the terminal whether it is in working order, and the terminal answers with a short coded reply, normally meaning "ready, nothing wrong". |
| ❔ not checked yet | [Reversing the screen colours](#dec-vt100-rendering-decscnm-reverses-screen) | Screen reversal exchanges the foreground and background for the whole page.<br>*The test needs two independent captures that can be checked against the terminal’s original text and background colours.* |
| ❌ fail | [Identifying as a VT420](#dec-vt100-reports-da1-vt100-parameters) | A VT420 answers a device-identification question with 64, followed by numbers for its optional features. |
| ❌ fail | [Printing the margin region or the whole page](#dec-vt102-printer-decpex-selects-print-extent) | OUT is outside a two-row margin region and IN is inside. |
| ❔ not checked yet | [Switching between national and international alphabets](#dec-vt220-modes-decnrcm-is-a-mode) | VT220s can work with one of several national 7-bit alphabets, in which a few symbols are replaced by letters such as £, Ä or Ø, or with DEC's 8-bit multinational alphabet that has all of them at once.<br>*The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.* |
| 🚫 unsupported | [Asking whether saved-cursor text is protected from erasing](#dec-vt320-reports-deccir-reports-character-protection) | The full cursor report includes whether newly written text is protected from selective erasing. |
| ❌ fail | [Backspacing from the start of a line into the line above](#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) | When a long command wraps onto a second line, deleting characters with backspace must be able to go back up into the first line. |
| ❔ not checked yet | [Asking to be told when the window gains or loses focus](#xterm-mouse-modes-focus-event-mode-is-stored) | A program can ask the terminal to tell it when the user switches to or away from the terminal window.<br>*The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.* |
| ❔ not checked yet | [Asking for the keyboard setting through the general settings report](#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | Besides its own question for the extended keyboard setting, xterm also answers it through the general "report a setting" mechanism that DEC terminals use for their own settings.<br>*The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.* |
| ❔ not checked yet | [Asking to have pasted text marked as pasted](#bracketed-paste-modes-bracketed-paste-mode-is-stored) | Shells and editors can ask the terminal to mark text that is pasted, as opposed to typed, with an invisible code before and after it.<br>*The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.* |
| 🚫 unsupported | [Copying to the clipboard from a program, and reading it back](#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection) | A program running in the terminal, even on another computer over ssh, can put text on the desktop's clipboard by sending it through the terminal, so that copying in a remote editor lands in the local clipboard. |
| ❌ fail | [Changing a colour of the terminal's palette](#xterm-color-control-colour-osc-four-sets-palette-colour) | A program can redefine a colour of the terminal's palette, for example so that "red" becomes a softer shade that suits its theme. |
| ❔ not checked yet | [Picking any colour by its red, green and blue amounts](#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | Beyond a palette of fixed colours, a program can ask for any of about sixteen million colours by giving the amounts of red, green and blue, each from 0 to 255.<br>*The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.* |
| ✅ pass | [Leaving the second screen wipes it behind you](#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | One of the ways to switch to the second screen wipes it on the way out. |
| 🚫 unsupported | [Setting the window title](#xterm-title-title-osc-two-sets-window-title) | A program can give the terminal window a title, the text the desktop shows in the window's title bar and task list. |
| 🚫 unsupported | [Switching how the screen checksum is worked out](#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) | A terminal can add up the character codes in a rectangle of the screen and report the total, a checksum that test programs use to check what is on the screen. |
| 🚫 unsupported | [Asking whether the terminal window is open or minimised](#xterm-winops-winops-xtwinops-11-reports-window-state) | A program can ask whether the terminal's window is open on the screen or shrunk to an icon. |

<a id="ecma-48-reports-dsr-five-answered-with-status"></a>

## ✅ Asking the terminal whether it is working

A program can ask the terminal whether it is in working order, and the terminal answers with a short coded reply, normally meaning "ready, nothing wrong". Programs use it to check that a terminal is connected and responding before sending it more work.

**What you should see:** The terminal was asked whether it is working. The line "Terminal answered:" shows its reply character by character, normally ESC \[ 0 n, meaning ready with no malfunction. Replies with 1 or 2 mean busy and replies with 3 or 4 mean a malfunction; these are also valid answers. "(no answer)" means it never replied.

![Asking the terminal whether it is working on st in an isolated X11 window (test demo)](../media/69/6925b802d38434e65910acf29ec9a42db09b71cb777311337807b5b57d04f3a3.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/dsr-five-answered-with-status/README.md)

<sub>`ecma-48/reports/dsr-five-answered-with-status` · status verified · tests `ecma-48/reports/dsr-five-answered-with-status#answered` ✅, `ecma-48/reports/dsr-five-answered-with-status#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071847Z-14ae`, single session with resets between cases, recorded 2026-12-20T07:18:47Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 72776cb61150c0da2f7c4738afa30890d3b2f896d847ac1fa51c86a3fb27fc36.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-decscnm-reverses-screen"></a>

## ❔ Reversing the screen colours

Screen reversal exchanges the foreground and background for the whole page. This demo draws NORMAL COLOURS and then reverses the screen.

**What you should see:** The page has a light background and dark letters, including NORMAL COLOURS on row 6. The dark default background should have become light across the entire page.

![Reversing the screen colours on st in an isolated X11 window (test scored)](../media/eb/ebb60c1a688431c2ceeb54df7766a279ce4f6bddb5c7173a2c9d01ab794dd3fe.png)

![Reversing the screen colours on st in an isolated X11 window (test demo)](../media/eb/ebb60c1a688431c2ceeb54df7766a279ce4f6bddb5c7173a2c9d01ab794dd3fe.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: The test needs two independent captures that can be checked against the terminal’s original text and background colours.
- Test *demo*: The test needs two independent captures that can be checked against the terminal’s original text and background colours.

[Compare with the original](../../library/dec-vt100/rendering/decscnm-reverses-screen/README.md)

<sub>`dec-vt100/rendering/decscnm-reverses-screen` · status draft · tests `dec-vt100/rendering/decscnm-reverses-screen#scored` incomparable, `dec-vt100/rendering/decscnm-reverses-screen#demo` incomparable</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071847Z-14ae`, single session with resets between cases, recorded 2026-12-20T07:18:47Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 72776cb61150c0da2f7c4738afa30890d3b2f896d847ac1fa51c86a3fb27fc36.
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-da1-vt100-parameters"></a>

## ❌ Identifying as a VT420

A VT420 answers a device-identification question with 64, followed by numbers for its optional features. This tells programs which generation of terminal they are using.

**What you should see:** The terminal's answer starts with ESC \[ ? 6 4, like the correct answer above it. Numbers after 64 describe optional features and may differ.

![Identifying as a VT420 on st in an isolated X11 window (test demo)](../media/a7/a7ae25fc15d166939c85d81d489ec350cbe4f509f3e97ee271fc34001d6c9ae1.png)

**What went wrong**

- Test *da1*: expected an answer like `ESC [ ? 6 4 ; … c`; it answered `ESC [ ? 6 c`
- Test *demo*: expected an answer like `ESC [ ? 6 4 ; … c`; it answered `ESC [ ? 6 c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/da1-vt100-parameters/README.md#in-dec-vt420)

<sub>`dec-vt100/reports/da1-vt100-parameters` · status Awaiting re-verification (recorded: verified-provisional) · overridden in dec-vt420 · tests `dec-vt100/reports/da1-vt100-parameters#da1` ❌, `dec-vt100/reports/da1-vt100-parameters#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071847Z-14ae`, single session with resets between cases, recorded 2026-12-20T07:18:47Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 72776cb61150c0da2f7c4738afa30890d3b2f896d847ac1fa51c86a3fb27fc36.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-printer-decpex-selects-print-extent"></a>

## ❌ Printing the margin region or the whole page

OUT is outside a two-row margin region and IN is inside. One print selects only the region; the next selects the full page.

**What you should see:** OUT and IN remain on rows 1 and 2. The final sink observation contains both words for the full-page print; the separately scored first print contains only IN.

![Printing the margin region or the whole page on st in an isolated X11 window (test demo)](../media/46/46ff52712df0b1ef5829d8cc8880adb7abf38b15ccd2556649a6896bdda52f29.png)

**What went wrong**

- Test *scored*: expected the result this test checks for; it gave a different result
- Test *demo*: expected the result this test checks for; it gave a different result

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/printer/decpex-selects-print-extent/README.md)

<sub>`dec-vt102/printer/decpex-selects-print-extent` · status draft · tests `dec-vt102/printer/decpex-selects-print-extent#scored` ❌, `dec-vt102/printer/decpex-selects-print-extent#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071847Z-14ae`, single session with resets between cases, recorded 2026-12-20T07:18:47Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 72776cb61150c0da2f7c4738afa30890d3b2f896d847ac1fa51c86a3fb27fc36.
- Exact check for test `dec-vt102/printer/decpex-selects-print-extent#scored`: expected `(:PRINTER (:BYTES 73 78 13 10 13 10))`; observed `(:PRINTER :BYTES  #(79 85 84 10 73 78 10 10 10 10 10 10 10 10 10 10 10 10 10 10 10 10 10 10 10    10 10 10 10)  :AVAILABLE T :REASON NIL)`
- Exact check for test `dec-vt102/printer/decpex-selects-print-extent#demo`: expected `(:PRINTER (:BYTES 73 78 13 10 13 10))`; observed `(:PRINTER :BYTES  #(79 85 84 10 73 78 10 10 10 10 10 10 10 10 10 10 10 10 10 10 10 10 10 10 10    10 10 10 10)  :AVAILABLE T :REASON NIL)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-modes-decnrcm-is-a-mode"></a>

## ❔ Switching between national and international alphabets

VT220s can work with one of several national 7-bit alphabets, in which a few symbols are replaced by letters such as £, Ä or Ø, or with DEC's 8-bit multinational alphabet that has all of them at once. A single switch selects between the two ways of working.

**What you should see:** The terminal was asked to switch to national alphabets. On a terminal that can report this switch, "Terminal answered:" should say ?42 is set, matching "Correct answer". A real VT220 cannot send this report. No alphabet sample is drawn here, so this picture does not demonstrate that any letters changed.

![Switching between national and international alphabets on st in an isolated X11 window (test demo)](../media/f6/f6aae72df0343726538f1656398d2d1ebad973340597988ca7c89bdb22d76139.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *round-trip*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/modes/decnrcm-is-a-mode/README.md)

<sub>`dec-vt220/modes/decnrcm-is-a-mode` · status draft · tests `dec-vt220/modes/decnrcm-is-a-mode#round-trip` ❔, `dec-vt220/modes/decnrcm-is-a-mode#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071847Z-14ae`, single session with resets between cases, recorded 2026-12-20T07:18:47Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 72776cb61150c0da2f7c4738afa30890d3b2f896d847ac1fa51c86a3fb27fc36.
- Note from test `dec-vt220/modes/decnrcm-is-a-mode#round-trip`: DECRQM not answered
- Note from test `dec-vt220/modes/decnrcm-is-a-mode#demo`: DECRQM not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-deccir-reports-character-protection"></a>

## 🚫 Asking whether saved-cursor text is protected from erasing

The full cursor report includes whether newly written text is protected from selective erasing. A program saving this report needs that flag to restore the protection correctly.

**What you should see:** Protection is switched on and then off. The two answers should say protected T and protected NIL respectively. A second T means the report kept protection switched on after it was cleared.

![Asking whether saved-cursor text is protected from erasing on st in an isolated X11 window (test demo)](../media/da/daa63ed633ae37a2201891543461065da194b2cce577e07d7c1d5f011928eee3.png)

**What went wrong**

- Test *on-and-off*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-character-protection/README.md)

<sub>`dec-vt320/reports/deccir-reports-character-protection` · status draft · tests `dec-vt320/reports/deccir-reports-character-protection#on-and-off` 🚫, `dec-vt320/reports/deccir-reports-character-protection#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071847Z-14ae`, single session with resets between cases, recorded 2026-12-20T07:18:47Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 72776cb61150c0da2f7c4738afa30890d3b2f896d847ac1fa51c86a3fb27fc36.
- Note from test `dec-vt320/reports/deccir-reports-character-protection#on-and-off`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-character-protection#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line"></a>

## ❌ Backspacing from the start of a line into the line above

When a long command wraps onto a second line, deleting characters with backspace must be able to go back up into the first line. With this setting on, backspacing from the first column moves the cursor to the end of the line above, so line editors in shells can erase across the wrap.

**What you should see:** Row 6 was filled with dots ending in a | in the last column, and an x after it wrapped to the start of row 7. Two backspaces were then sent and a # written. The # must have replaced the | at the end of row 6, with the cursor waiting there, and the x must still be at the start of row 7. If the # sits at the start of row 7 instead of the x, the backspace stopped at the edge.

![Backspacing from the start of a line into the line above on st in an isolated X11 window (test demo)](../media/8e/8ed50a8eea8c96799fd763f9ce7822484d388cbbbe67c2e6eabfd4b6431c93b8.png)

**What went wrong**

- Test *back-across-wrap*: expected the terminal to report the cursor at row 4, column 80; it reported row 5, column 1
- Test *demo*: expected the terminal to report the cursor at row 6, column 80; it reported row 7, column 1

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line/README.md)

<sub>`xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line` · status Awaiting re-verification (recorded: verified) · tests `xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line#back-across-wrap` ❌, `xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071847Z-14ae`, single session with resets between cases, recorded 2026-12-20T07:18:47Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 72776cb61150c0da2f7c4738afa30890d3b2f896d847ac1fa51c86a3fb27fc36.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-modes-focus-event-mode-is-stored"></a>

## ❔ Asking to be told when the window gains or loses focus

A program can ask the terminal to tell it when the user switches to or away from the terminal window. Editors use this to reload files changed elsewhere, and to stop a blinking cursor while the window is in the background. The program switches the setting on when it starts and off when it exits.

**What you should see:** Focus reports (setting 1004) were switched on, then the terminal was asked whether they are on. The line "Terminal answered:" must read "DECRQM says ?1004 is set (1)", like the line "Correct answer:" above it. "reset (2)" means the switch was ignored, "not recognised (0)" that the terminal has no such setting.

![Asking to be told when the window gains or loses focus on st in an isolated X11 window (test demo)](../media/39/39df288c8056a2ba3eea68952087ce30667ef8bd859483f0e90a369a2f762b3b.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *stored*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-mouse/modes/focus-event-mode-is-stored/README.md)

<sub>`xterm-mouse/modes/focus-event-mode-is-stored` · status Awaiting re-verification (recorded: verified) · tests `xterm-mouse/modes/focus-event-mode-is-stored#stored` ❔, `xterm-mouse/modes/focus-event-mode-is-stored#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071847Z-14ae`, single session with resets between cases, recorded 2026-12-20T07:18:47Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 72776cb61150c0da2f7c4738afa30890d3b2f896d847ac1fa51c86a3fb27fc36.
- Note from test `xterm-mouse/modes/focus-event-mode-is-stored#stored`: DECRQM not answered
- Note from test `xterm-mouse/modes/focus-event-mode-is-stored#demo`: DECRQM not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss"></a>

## ❔ Asking for the keyboard setting through the general settings report

Besides its own question for the extended keyboard setting, xterm also answers it through the general "report a setting" mechanism that DEC terminals use for their own settings. Programs that already use that mechanism can read the keyboard setting the same way.

**What you should see:** The extended keyboard setting (number 4) was set to level 2, then requested through the general settings report. The line "Terminal answered:" must read DECRQSS "&gt;4m" answered "&gt;4;2m" (flag 1), like the line "Correct answer:" above it. "answered nothing" means the terminal does not know this setting; "(no answer)" means it does not answer settings reports at all.

![Asking for the keyboard setting through the general settings report on st in an isolated X11 window (test demo)](../media/ea/eab945b4c68fbdcc0eab0ac06f432159ce92613497ad8df072133a1217380d7d.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *reported*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss/README.md)

<sub>`xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss` · status Awaiting re-verification (recorded: verified) · tests `xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss#reported` ❔, `xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071847Z-14ae`, single session with resets between cases, recorded 2026-12-20T07:18:47Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 72776cb61150c0da2f7c4738afa30890d3b2f896d847ac1fa51c86a3fb27fc36.
- Note from test `xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss#reported`: DECRQSS not answered
- Note from test `xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss#demo`: DECRQSS not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="bracketed-paste-modes-bracketed-paste-mode-is-stored"></a>

## ❔ Asking to have pasted text marked as pasted

Shells and editors can ask the terminal to mark text that is pasted, as opposed to typed, with an invisible code before and after it. The program can then insert pasted text as it is, instead of running each pasted line as a command or re-indenting it. Programs switch this on when they start and off when they exit.

**What you should see:** Marking of pasted text (setting 2004) was switched on, then the terminal was asked whether it is on. The line "Terminal answered:" must read "DECRQM says ?2004 is set (1)", like the line "Correct answer:" above it. "reset (2)" means the switch was ignored, "not recognised (0)" that the terminal has no such setting, and "(no answer)" that it cannot report settings at all.

![Asking to have pasted text marked as pasted on st in an isolated X11 window (test demo)](../media/e0/e08f88d0584e22f9a8a7ba85779eca539e7ab143f864c05b62fe38a652896c7d.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *stored*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/bracketed-paste/modes/bracketed-paste-mode-is-stored/README.md)

<sub>`bracketed-paste/modes/bracketed-paste-mode-is-stored` · status Awaiting re-verification (recorded: verified) · tests `bracketed-paste/modes/bracketed-paste-mode-is-stored#stored` ❔, `bracketed-paste/modes/bracketed-paste-mode-is-stored#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071847Z-14ae`, single session with resets between cases, recorded 2026-12-20T07:18:47Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 72776cb61150c0da2f7c4738afa30890d3b2f896d847ac1fa51c86a3fb27fc36.
- Note from test `bracketed-paste/modes/bracketed-paste-mode-is-stored#stored`: DECRQM not answered
- Note from test `bracketed-paste/modes/bracketed-paste-mode-is-stored#demo`: DECRQM not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection"></a>

## 🚫 Copying to the clipboard from a program, and reading it back

A program running in the terminal, even on another computer over ssh, can put text on the desktop's clipboard by sending it through the terminal, so that copying in a remote editor lands in the local clipboard. A program can also ask what is on the clipboard. Because this lets programs read the clipboard, many terminals switch the reading half off by default.

**What you should see:** The word ttest was put on the clipboard (sent as dHRlc3Q=, its base64 spelling), then the terminal was asked what the clipboard holds. The line "Terminal answered:" must read ESC \] 5 2 ; c ; d H R l c 3 Q = ESC \\, like the line "Correct answer:" above it. Other letters after c ; mean the clipboard holds something else; "(no answer)" means the terminal does not let programs read the clipboard, so the copy could not be checked.

![Copying to the clipboard from a program, and reading it back on st in an isolated X11 window (test demo)](../media/02/02e01cf985e27a2ce1664305f25471892f92a893e103e38c5b5a88238c8818d9.png)

**What went wrong**

- Test *clipboard*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *primary*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection/README.md)

<sub>`osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection` · status Awaiting re-verification (recorded: verified) · tests `osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection#clipboard` 🚫, `osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection#primary` 🚫, `osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T111244Z-7ebe`, single cold capture, recorded 2026-12-20T11:12:44Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment febcef223d1b9ec062dbb2847d36449b7a2f101f215c459ef2b0c3493d8533cf.
- Note from test `osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection#clipboard`: no reply before the sentinel
- Note from test `osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection#primary`: no reply before the sentinel
- Note from test `osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-color-control-colour-osc-four-sets-palette-colour"></a>

## ❌ Changing a colour of the terminal's palette

A program can redefine a colour of the terminal's palette, for example so that "red" becomes a softer shade that suits its theme. Everything shown in that colour changes at once, including text already on the screen. Colour-scheme tools and some editors do this, and put the palette back when they finish.

**What you should see:** The sentence on row 6 was written in palette colour 1, normally red, and colour 1 was then changed to a medium blue. The sentence must now be blue, not red. Below, the terminal was asked for colour 1; the line "Terminal answered:" must read ESC \] 4 ; 1 ; r g b : 0 0 0 0 / 8 0 8 0 / f f f f ESC \\, like the line "Correct answer:" above it. Red text, or an answer with other digits, means the colour was not changed.

![Changing a colour of the terminal's palette on st in an isolated X11 window (test demo)](../media/18/1884766206063d4c8c7e91564edfb9f3bc68b6724da22e03086f8eb2bff593d2.png)

**What went wrong**

- Test *hash-form*: expected an answer like `ESC ] 4 ; 1 ; r g b : 1 2 1 2 / 3 4 3 4 / 5 6 5 6 ESC \ (ST terminator)`; it answered `ESC ] 4 ; 1 ; r g b : 1 2 1 2 / 3 4 3 4 / 5 6 5 6 ESC \`
- Test *rgb-form*: expected an answer like `ESC ] 4 ; 1 ; r g b : a b a b / c d c d / e f e f ESC \ (ST terminator)`; it answered `ESC ] 4 ; 1 ; r g b : a b a b / c d c d / e f e f ESC \`
- Test *demo*: expected an answer like `ESC ] 4 ; 1 ; r g b : 0 0 0 0 / 8 0 8 0 / f f f f ESC \ (ST terminator)`; it answered `ESC ] 4 ; 1 ; r g b : 0 0 0 0 / 8 0 8 0 / f f f f ESC \`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-color-control/colour/osc-four-sets-palette-colour/README.md)

<sub>`xterm-color-control/colour/osc-four-sets-palette-colour` · status Awaiting re-verification (recorded: verified) · tests `xterm-color-control/colour/osc-four-sets-palette-colour#hash-form` ❌, `xterm-color-control/colour/osc-four-sets-palette-colour#rgb-form` ❌, `xterm-color-control/colour/osc-four-sets-palette-colour#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071847Z-14ae`, single session with resets between cases, recorded 2026-12-20T07:18:47Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 72776cb61150c0da2f7c4738afa30890d3b2f896d847ac1fa51c86a3fb27fc36.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour"></a>

## ❔ Picking any colour by its red, green and blue amounts

Beyond a palette of fixed colours, a program can ask for any of about sixteen million colours by giving the amounts of red, green and blue, each from 0 to 255. Modern colour themes and image previews in the terminal rely on this. This spelling, with semicolons between the numbers, is the one most programs send.

**What you should see:** Three blocks are painted with colours given as red, green and blue amounts: orange on row 5, teal on row 6 and purple on row 7, each after a label naming the colour. A missing or grey block, or one in a clearly different colour, means the amounts were not understood. Below, the terminal was asked for its current text colour after choosing orange; the line "Terminal answered:" must match the line "Correct answer:" above it (the colons in the answer are another spelling of the same colour).

![Picking any colour by its red, green and blue amounts on st in an isolated X11 window (test demo)](../media/91/91ef202ec520f081c705721cbcc4c5491589587029b61555249767716fd8467b.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *direct-foreground*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.
- Test *direct-background*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour/README.md)

<sub>`xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour` · status Awaiting re-verification (recorded: verified-provisional) · tests `xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour#direct-foreground` ❔, `xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour#direct-background` ❔, `xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071847Z-14ae`, single session with resets between cases, recorded 2026-12-20T07:18:47Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 72776cb61150c0da2f7c4738afa30890d3b2f896d847ac1fa51c86a3fb27fc36.
- Note from test `xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour#direct-foreground`: DECRQSS not answered
- Note from test `xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour#direct-background`: DECRQSS not answered
- Note from test `xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour#demo`: DECRQSS not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit"></a>

## ✅ Leaving the second screen wipes it behind you

One of the ways to switch to the second screen wipes it on the way out. Whatever a program left there is gone, so the next program that shows the second screen without wiping it first does not reveal the last program's text.

**What you should see:** The picture shows the second screen. A line was written on row 8 of the second screen and the terminal then left it with the wiping switch; now the second screen is shown again without wiping. Only the title and explanation should be visible: if row 8 says "If you can read this line, leaving the second screen did not wipe it", the wipe did not happen.

![Leaving the second screen wipes it behind you on st in an isolated X11 window (test demo)](../media/a3/a3f7d8a9f0ae4183b9a07644f492afa9c49ec73785c1829a4625a2b5cacbc198.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit/README.md)

<sub>`xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit` · status Awaiting re-verification (recorded: verified) · tests `xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit#left-empty` ✅, `xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071847Z-14ae`, single session with resets between cases, recorded 2026-12-20T07:18:47Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 72776cb61150c0da2f7c4738afa30890d3b2f896d847ac1fa51c86a3fb27fc36.
- Note from test `xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit#left-empty`: Readback: printed screen contents
- Note from test `xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-title-title-osc-two-sets-window-title"></a>

## 🚫 Setting the window title

A program can give the terminal window a title, the text the desktop shows in the window's title bar and task list. Shells put the current directory or command there and editors the name of the file being edited. The terminal can also be asked what the title is, which is how ttest checks that the title was set.

**What you should see:** The window title was set to ttest-title and the terminal was then asked what its title is. The line "Terminal answered:" must read ESC \] l t t e s t - t i t l e ESC \\, like the line "Correct answer:" above it: the small letter l marks a window title. Another title means it was not set; "(no answer)" means the terminal does not report its title, so the setting could not be checked.

![Setting the window title on st in an isolated X11 window (test demo)](../media/e1/e1058c27b3ac910d7e0b8fe3687518aca509948a67cfa07f510c5b41a37a2c20.png)

**What went wrong**

- Test *reported*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-title/title/osc-two-sets-window-title/README.md)

<sub>`xterm-title/title/osc-two-sets-window-title` · status Awaiting re-verification (recorded: verified-provisional) · tests `xterm-title/title/osc-two-sets-window-title#reported` 🚫, `xterm-title/title/osc-two-sets-window-title#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071847Z-14ae`, single session with resets between cases, recorded 2026-12-20T07:18:47Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 72776cb61150c0da2f7c4738afa30890d3b2f896d847ac1fa51c86a3fb27fc36.
- Note from test `xterm-title/title/osc-two-sets-window-title#reported`: no reply before the sentinel
- Note from test `xterm-title/title/osc-two-sets-window-title#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-queries-checksum-xtchecksum-bit-one-stops-negation"></a>

## 🚫 Switching how the screen checksum is worked out

A terminal can add up the character codes in a rectangle of the screen and report the total, a checksum that test programs use to check what is on the screen. By default xterm reports the total turned negative, as DEC's VT420 did; a program can ask for the plain total instead and switch back afterwards. Programs that compare checksums across terminals need to know which way the total is reported.

**What you should see:** An A was written on row 15 and the terminal was asked three times for the checksum of that one cell. First the default, which must read ESC P 1 ! ~ F F B F ESC \\ (the negative total); then, after switching to the plain total, ESC P 2 ! ~ 0 0 4 1 ESC \\ (41 is the code of A); then, after switching back, ESC P 3 ! ~ F F B F ESC \\ again. Each "Terminal answered:" line must match the "Correct answer:" line above it. The same number in all three answers means the switch did nothing; "(no answer)" means the terminal does not report checksums at all.

![Switching how the screen checksum is worked out on st in an isolated X11 window (test demo)](../media/ef/ef97f9371dd7617091de91ca8dfad056cb69956a640a0804a412d84cacc6bdce.png)

**What went wrong**

- Test *plain-total*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-queries/checksum/xtchecksum-bit-one-stops-negation/README.md)

<sub>`xterm-queries/checksum/xtchecksum-bit-one-stops-negation` · status Awaiting re-verification (recorded: verified) · tests `xterm-queries/checksum/xtchecksum-bit-one-stops-negation#plain-total` 🚫, `xterm-queries/checksum/xtchecksum-bit-one-stops-negation#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071847Z-14ae`, single session with resets between cases, recorded 2026-12-20T07:18:47Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 72776cb61150c0da2f7c4738afa30890d3b2f896d847ac1fa51c86a3fb27fc36.
- Note from test `xterm-queries/checksum/xtchecksum-bit-one-stops-negation#plain-total`: no reply before the sentinel
- Note from test `xterm-queries/checksum/xtchecksum-bit-one-stops-negation#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-winops-winops-xtwinops-11-reports-window-state"></a>

## 🚫 Asking whether the terminal window is open or minimised

A program can ask whether the terminal's window is open on the screen or shrunk to an icon. A program can use the answer to avoid redrawing, or to stop showing animations, while nobody can see the window.

**What you should see:** The terminal, whose window is open on the screen, was asked whether it is open or minimised. The line "Terminal answered:" must read ESC \[ 1 t, like the line "Correct answer:" above it; 1 means open. ESC \[ 2 t would claim the window is minimised, and "(no answer)" means the terminal does not answer the question.

![Asking whether the terminal window is open or minimised on st in an isolated X11 window (test demo)](../media/39/39f91787b56f28db46c767efd2594dbf8bbc939882382440a5afbd1f2597c176.png)

**What went wrong**

- Test *open-window*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-winops/winops/xtwinops-11-reports-window-state/README.md)

<sub>`xterm-winops/winops/xtwinops-11-reports-window-state` · status Awaiting re-verification (recorded: verified-provisional) · tests `xterm-winops/winops/xtwinops-11-reports-window-state#open-window` 🚫, `xterm-winops/winops/xtwinops-11-reports-window-state#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071847Z-14ae`, single session with resets between cases, recorded 2026-12-20T07:18:47Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 72776cb61150c0da2f7c4738afa30890d3b2f896d847ac1fa51c86a3fb27fc36.
- Note from test `xterm-winops/winops/xtwinops-11-reports-window-state#open-window`: no reply before the sentinel
- Note from test `xterm-winops/winops/xtwinops-11-reports-window-state#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

## The numbers

**Det-score** is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.

**Coverage** is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.

The **measured set** counts every behaviour whose rule can be scored: verified rules, rules still being verified, rules awaiting re-verification and drafts. A measurement records what the terminal did, not how recently the rule was checked. Results for a rule that is disputed or unsettled are shown but never scored. The **verified-only set** counts only the behaviours whose rule is verified today.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

### Measured set

Statuses counted: verified, verified-provisional, awaiting-reverification, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-terminal | 18.2% (2/11) | 64.7% (11/17) | 17 | 2 | 4 | 0 | 5 | 6 | 0 | 0 |
| xterm-terminal (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt420 (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| dec-vt320 (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| dec-vt220 (own) | — | 0% (0/1) | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| dec-vt102 (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — | 0% (0/1) | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| xterm (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| xterm-mouse (own) | — | 0% (0/1) | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| xterm-modified-keys (own) | — | 0% (0/1) | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| bracketed-paste (own) | — | 0% (0/1) | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| osc-52-clipboard (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| xterm-color-control (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| xterm-extended-sgr-color (own) | — | 0% (0/1) | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| xterm-alt-screen (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-title (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| xterm-queries (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| xterm-winops (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| ecma-48 (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-terminal | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-terminal (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-20T111244Z-7ebe`: single cold capture · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :text :attributes nil :rows 24 :dumps ("c573d73f0c30b96dba7a825b403265d7ffb2aeff68b365e47bd53aba10c8a8f7" "d6b1220615917165143db37782fc203ba60bc2c376d685b5f0be615f2bed0e02"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Run `2026-12-20T071847Z-14ae`: single session with resets between cases · no level limit · 16 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :text :attributes nil :rows 24 :dumps ("c573d73f0c30b96dba7a825b403265d7ffb2aeff68b365e47bd53aba10c8a8f7" "d6b1220615917165143db37782fc203ba60bc2c376d685b5f0be615f2bed0e02"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.

</details>
