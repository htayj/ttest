# How foot on an isolated Wayland display did against xterm, the terminal (default VT420 personality plus its own extensions)

foot running in a private headless sway display, with an 80-column, 24-row text area and fixed DejaVu Sans Mono fonts. Keys and primary-selection paste are delivered through Wayland; screenshots show the text area without window borders.

The newest results recorded outcomes for 21 behaviours: 9 pass, 2 fail, 6 unsupported, 2 unobservable, 2 not-applicable. Of the unobservable ones: 2 not checked yet.

<sub>Verification of the rules themselves: 2 verified; 13 awaiting re-verification; 6 draft.</sub>

<sub>ttest scorecard · terminal `foot` 1.28.0 · standard `xterm-terminal`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 21 of the 273 behaviours in [xterm, the terminal (default VT420 personality plus its own extensions)](../../library/made-of.md#xterm-terminal) that can be scored. One more behaviour there has a disputed or unsettled rule and is never scored. The other 252 have not been run on foot on an isolated Wayland display for this card.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ✅ pass | [Asking the terminal whether it is working](#ecma-48-reports-dsr-five-answered-with-status) | A program can ask the terminal whether it is in working order, and the terminal answers with a short coded reply, normally meaning "ready, nothing wrong". |
| ❔ not checked yet | [Reversing the screen colours](#dec-vt100-rendering-decscnm-reverses-screen) | Screen reversal exchanges the foreground and background for the whole page.<br>*The test needs two independent captures that can be checked against the terminal’s original text and background colours.* |
| ❌ fail | [Identifying as a VT420](#dec-vt100-reports-da1-vt100-parameters) | A VT420 answers a device-identification question with 64, followed by numbers for its optional features. |
| ❔ not checked yet | [Printing the margin region or the whole page](#dec-vt102-printer-decpex-selects-print-extent) | OUT is outside a two-row margin region and IN is inside.<br>*The test could not monitor printer output. The screen alone cannot show which bytes went to the printer.* |
| ❌ fail | [Switching between national and international alphabets](#dec-vt220-modes-decnrcm-is-a-mode) | VT220s can work with one of several national 7-bit alphabets, in which a few symbols are replaced by letters such as £, Ä or Ø, or with DEC's 8-bit multinational alphabet that has all of them at once. |
| 🚫 unsupported | [Asking whether saved-cursor text is protected from erasing](#dec-vt320-reports-deccir-reports-character-protection) | The full cursor report includes whether newly written text is protected from selective erasing. |
| ➖ not-applicable | [Turning to the next page of the terminal's memory](#dec-vt420-pages-np-moves-to-home-of-next-page) | A VT420 keeps several screens' worth of text, called pages, in its memory, and a program can turn to the next page much like turning the page of a book: the cursor goes to the top-left corner of a fresh page and the previous page is kept for later. |
| ➖ not-applicable | [Turning back to the previous page of the terminal's memory](#dec-vt420-pages-pp-moves-to-home-of-preceding-page) | A VT420 keeps several pages of text in its memory. |
| 🚫 unsupported | [Asking where the cursor is, including the page](#dec-vt420-reports-decxcpr-reports-page) | Besides the ordinary question "where is the cursor?", a VT420 answers an extended form whose reply also names the page the cursor is on, for terminals that keep several pages in memory. |
| ✅ pass | [Backspacing from the start of a line into the line above](#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) | When a long command wraps onto a second line, deleting characters with backspace must be able to go back up into the first line. |
| ✅ pass | [Asking to be told when the window gains or loses focus](#xterm-mouse-modes-focus-event-mode-is-stored) | A program can ask the terminal to tell it when the user switches to or away from the terminal window. |
| 🚫 unsupported | [Asking for the keyboard setting through the general settings report](#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | Besides its own question for the extended keyboard setting, xterm also answers it through the general "report a setting" mechanism that DEC terminals use for their own settings. |
| ✅ pass | [Asking to have pasted text marked as pasted](#bracketed-paste-modes-bracketed-paste-mode-is-stored) | Shells and editors can ask the terminal to mark text that is pasted, as opposed to typed, with an invisible code before and after it. |
| 🚫 unsupported | [Copying to the clipboard from a program, and reading it back](#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection) | A program running in the terminal, even on another computer over ssh, can put text on the desktop's clipboard by sending it through the terminal, so that copying in a remote editor lands in the local clipboard. |
| ✅ pass | [Changing a colour of the terminal's palette](#xterm-color-control-colour-osc-four-sets-palette-colour) | A program can redefine a colour of the terminal's palette, for example so that "red" becomes a softer shade that suits its theme. |
| ✅ pass | [Picking any colour by its red, green and blue amounts](#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | Beyond a palette of fixed colours, a program can ask for any of about sixteen million colours by giving the amounts of red, green and blue, each from 0 to 255. |
| ✅ pass | [Leaving the second screen wipes it behind you](#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | One of the ways to switch to the second screen wipes it on the way out. |
| 🚫 unsupported | [Setting the window title](#xterm-title-title-osc-two-sets-window-title) | A program can give the terminal window a title, the text the desktop shows in the window's title bar and task list. |
| 🚫 unsupported | [Switching how the screen checksum is worked out](#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) | A terminal can add up the character codes in a rectangle of the screen and report the total, a checksum that test programs use to check what is on the screen. |
| ✅ pass | [Asking whether the terminal window is open or minimised](#xterm-winops-winops-xtwinops-11-reports-window-state) | A program can ask whether the terminal's window is open on the screen or shrunk to an icon. |

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on foot on an isolated Wayland display (test demo)](../media/91/91ee0b4974dbd29be9b98fbd303352d73d5669d96c247301deb957ae35df3592.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status verified · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T050307Z-d6c2`, primary cold run of a paired acquisition, recorded 2026-12-23T05:03:07Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `673dcf0121dbd3097e6c16f4b344d3bfdf67de51`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 5027c746dd88df2614e5f816461d089c0d17bead0c63e8afadcc430cf553e95d.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-dsr-five-answered-with-status"></a>

## ✅ Asking the terminal whether it is working

A program can ask the terminal whether it is in working order, and the terminal answers with a short coded reply, normally meaning "ready, nothing wrong". Programs use it to check that a terminal is connected and responding before sending it more work.

**What you should see:** The terminal was asked whether it is working. The line "Terminal answered:" shows its reply character by character, normally ESC \[ 0 n, meaning ready with no malfunction. Replies with 1 or 2 mean busy and replies with 3 or 4 mean a malfunction; these are also valid answers. "(no answer)" means it never replied.

![Asking the terminal whether it is working on foot on an isolated Wayland display (test demo)](../media/fa/fa7e983e4947776f56ea028d41585f5911ca2d31cc2d39d2a82ba70fe10ad18a.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/dsr-five-answered-with-status/README.md)

<sub>`ecma-48/reports/dsr-five-answered-with-status` · status verified · tests `ecma-48/reports/dsr-five-answered-with-status#answered` ✅, `ecma-48/reports/dsr-five-answered-with-status#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071626Z-3d70`, single session with resets between cases, recorded 2026-12-20T07:16:26Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e1ecebb8469ea01d7e3d206e193c5d7b9ee48e935521a7169b17121b25384be6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-decscnm-reverses-screen"></a>

## ❔ Reversing the screen colours

Screen reversal exchanges the foreground and background for the whole page. This demo draws NORMAL COLOURS and then reverses the screen.

**What you should see:** The page has a light background and dark letters, including NORMAL COLOURS on row 6. The dark default background should have become light across the entire page.

![Reversing the screen colours on foot on an isolated Wayland display (test scored)](../media/22/2238bbd1490bf9d1eb3ffe5251b87902ebeb8e5aa52ea3b17eaebbe44c8519d7.png)

![Reversing the screen colours on foot on an isolated Wayland display (test demo)](../media/22/2238bbd1490bf9d1eb3ffe5251b87902ebeb8e5aa52ea3b17eaebbe44c8519d7.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: The test needs two independent captures that can be checked against the terminal’s original text and background colours.
- Test *demo*: The test needs two independent captures that can be checked against the terminal’s original text and background colours.

[Compare with the original](../../library/dec-vt100/rendering/decscnm-reverses-screen/README.md)

<sub>`dec-vt100/rendering/decscnm-reverses-screen` · status draft · tests `dec-vt100/rendering/decscnm-reverses-screen#scored` incomparable, `dec-vt100/rendering/decscnm-reverses-screen#demo` incomparable</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071626Z-3d70`, single session with resets between cases, recorded 2026-12-20T07:16:26Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e1ecebb8469ea01d7e3d206e193c5d7b9ee48e935521a7169b17121b25384be6.
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-da1-vt100-parameters"></a>

## ❌ Identifying as a VT420

A VT420 answers a device-identification question with 64, followed by numbers for its optional features. This tells programs which generation of terminal they are using.

**What you should see:** The terminal's answer starts with ESC \[ ? 6 4, like the correct answer above it. Numbers after 64 describe optional features and may differ.

![Identifying as a VT420 on foot on an isolated Wayland display (test demo)](../media/b5/b55acd5e5a152166508900bf29a6a3fc3c2f0f5cdd6ab53e12e26d8bd49a4525.png)

**What went wrong**

- Test *da1*: expected an answer like `ESC [ ? 6 4 ; … c`; it answered `ESC [ ? 6 2 ; 4 ; 2 2 ; 2 8 ; 5 2 c`
- Test *demo*: expected an answer like `ESC [ ? 6 4 ; … c`; it answered `ESC [ ? 6 2 ; 4 ; 2 2 ; 2 8 ; 5 2 c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/da1-vt100-parameters/README.md#in-dec-vt420)

<sub>`dec-vt100/reports/da1-vt100-parameters` · status Awaiting re-verification (recorded: verified-provisional) · overridden in dec-vt420 · tests `dec-vt100/reports/da1-vt100-parameters#da1` ❌, `dec-vt100/reports/da1-vt100-parameters#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071626Z-3d70`, single session with resets between cases, recorded 2026-12-20T07:16:26Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e1ecebb8469ea01d7e3d206e193c5d7b9ee48e935521a7169b17121b25384be6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-printer-decpex-selects-print-extent"></a>

## ❔ Printing the margin region or the whole page

OUT is outside a two-row margin region and IN is inside. One print selects only the region; the next selects the full page.

**What you should see:** OUT and IN remain on rows 1 and 2. The final sink observation contains both words for the full-page print; the separately scored first print contains only IN.

![Printing the margin region or the whole page on foot on an isolated Wayland display (test demo)](../media/3c/3c24dffcbf789612c7b023b400cf4caddbe88d5b960dd013db2c7419c4b11cfc.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: The test could not monitor printer output. The screen alone cannot show which bytes went to the printer.
- Test *demo*: The test could not monitor printer output. The screen alone cannot show which bytes went to the printer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/printer/decpex-selects-print-extent/README.md)

<sub>`dec-vt102/printer/decpex-selects-print-extent` · status draft · tests `dec-vt102/printer/decpex-selects-print-extent#scored` ❔, `dec-vt102/printer/decpex-selects-print-extent#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071626Z-3d70`, single session with resets between cases, recorded 2026-12-20T07:16:26Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e1ecebb8469ea01d7e3d206e193c5d7b9ee48e935521a7169b17121b25384be6.
- Note from test `dec-vt102/printer/decpex-selects-print-extent#scored`: printer byte observation is unavailable
- Note from test `dec-vt102/printer/decpex-selects-print-extent#demo`: printer byte observation is unavailable
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-modes-decnrcm-is-a-mode"></a>

## ❌ Switching between national and international alphabets

VT220s can work with one of several national 7-bit alphabets, in which a few symbols are replaced by letters such as £, Ä or Ø, or with DEC's 8-bit multinational alphabet that has all of them at once. A single switch selects between the two ways of working.

**What you should see:** The terminal was asked to switch to national alphabets. On a terminal that can report this switch, "Terminal answered:" should say ?42 is set, matching "Correct answer". A real VT220 cannot send this report. No alphabet sample is drawn here, so this picture does not demonstrate that any letters changed.

![Switching between national and international alphabets on foot on an isolated Wayland display (test demo)](../media/cc/cc954c81cc2f3200d3cd2329dd76dca4c807a605716ef4a24a012d9a9871ce46.png)

**What went wrong**

- Test *round-trip*: expected the terminal to report mode `?42` as set; it said it does not recognise that mode
- Test *demo*: expected the terminal to report mode `?42` as set; it said it does not recognise that mode

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/modes/decnrcm-is-a-mode/README.md)

<sub>`dec-vt220/modes/decnrcm-is-a-mode` · status draft · tests `dec-vt220/modes/decnrcm-is-a-mode#round-trip` ❌, `dec-vt220/modes/decnrcm-is-a-mode#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071626Z-3d70`, single session with resets between cases, recorded 2026-12-20T07:16:26Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e1ecebb8469ea01d7e3d206e193c5d7b9ee48e935521a7169b17121b25384be6.
- Exact check for test `dec-vt220/modes/decnrcm-is-a-mode#round-trip`: expected `(:MODE (:DEC 42) :SET)`; observed `(:MODE (:DEC 42) :NOT-RECOGNISED 0)`
- Exact check for test `dec-vt220/modes/decnrcm-is-a-mode#demo`: expected `(:MODE (:DEC 42) :SET)`; observed `(:MODE (:DEC 42) :NOT-RECOGNISED 0)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-deccir-reports-character-protection"></a>

## 🚫 Asking whether saved-cursor text is protected from erasing

The full cursor report includes whether newly written text is protected from selective erasing. A program saving this report needs that flag to restore the protection correctly.

**What you should see:** Protection is switched on and then off. The two answers should say protected T and protected NIL respectively. A second T means the report kept protection switched on after it was cleared.

![Asking whether saved-cursor text is protected from erasing on foot on an isolated Wayland display (test demo)](../media/3f/3f7b5663ec0b0a98eb798bee33d12a58e790aa261dbd17a8406b38074c015eeb.png)

**What went wrong**

- Test *on-and-off*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *demo*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-character-protection/README.md)

<sub>`dec-vt320/reports/deccir-reports-character-protection` · status draft · tests `dec-vt320/reports/deccir-reports-character-protection#on-and-off` 🚫, `dec-vt320/reports/deccir-reports-character-protection#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071626Z-3d70`, single session with resets between cases, recorded 2026-12-20T07:16:26Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e1ecebb8469ea01d7e3d206e193c5d7b9ee48e935521a7169b17121b25384be6.
- Note from test `dec-vt320/reports/deccir-reports-character-protection#on-and-off`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-character-protection#demo`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-pages-np-moves-to-home-of-next-page"></a>

## ➖ Turning to the next page of the terminal's memory

A VT420 keeps several screens' worth of text, called pages, in its memory, and a program can turn to the next page much like turning the page of a book: the cursor goes to the top-left corner of a fresh page and the previous page is kept for later. Only terminals with page memory can do this, so it is optional.

**What you should see:** The screen shows a page with just the line "Page 2: the terminal turned to a new, empty page." at the top. The explanation written on page 1 is no longer on the screen. If the terminal has no pages, that line is written over the top of the explanation instead, which stays visible.

*No screenshot was captured for this behaviour in this run.*

[Compare with the original](../../library/dec-vt420/pages/np-moves-to-home-of-next-page/README.md)

<sub>`dec-vt420/pages/np-moves-to-home-of-next-page` · status draft · tests `dec-vt420/pages/np-moves-to-home-of-next-page#demo` ➖, `dec-vt420/pages/np-moves-to-home-of-next-page#home-of-next-page` ➖</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T050307Z-d6c2`, primary cold run of a paired acquisition, recorded 2026-12-23T05:03:07Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `673dcf0121dbd3097e6c16f4b344d3bfdf67de51`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 5027c746dd88df2614e5f816461d089c0d17bead0c63e8afadcc430cf553e95d.
- Note from test `dec-vt420/pages/np-moves-to-home-of-next-page#demo`: detection: DECRQM says ?64 is not recognised (0)
- Note from test `dec-vt420/pages/np-moves-to-home-of-next-page#home-of-next-page`: detection: DECRQM says ?64 is not recognised (0)

</details>

<a id="dec-vt420-pages-pp-moves-to-home-of-preceding-page"></a>

## ➖ Turning back to the previous page of the terminal's memory

A VT420 keeps several pages of text in its memory. After turning forward, a program can turn back to the previous page, finding its text as it left it, with the cursor in the top-left corner. Only terminals with page memory can do this, so it is optional.

**What you should see:** The screen shows page 1 again: the title and the explanation written there, with the line "Back on page 1" on row 10. Page 2 was used in between and its text, "This is page 2", is not on the screen. If the terminal has no pages, both texts are mixed on one screen.

*No screenshot was captured for this behaviour in this run.*

[Compare with the original](../../library/dec-vt420/pages/pp-moves-to-home-of-preceding-page/README.md)

<sub>`dec-vt420/pages/pp-moves-to-home-of-preceding-page` · status draft · tests `dec-vt420/pages/pp-moves-to-home-of-preceding-page#demo` ➖, `dec-vt420/pages/pp-moves-to-home-of-preceding-page#home-of-preceding-page` ➖</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T050307Z-d6c2`, primary cold run of a paired acquisition, recorded 2026-12-23T05:03:07Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `673dcf0121dbd3097e6c16f4b344d3bfdf67de51`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 5027c746dd88df2614e5f816461d089c0d17bead0c63e8afadcc430cf553e95d.
- Note from test `dec-vt420/pages/pp-moves-to-home-of-preceding-page#demo`: detection: DECRQM says ?64 is not recognised (0)
- Note from test `dec-vt420/pages/pp-moves-to-home-of-preceding-page#home-of-preceding-page`: detection: DECRQM says ?64 is not recognised (0)

</details>

<a id="dec-vt420-reports-decxcpr-reports-page"></a>

## 🚫 Asking where the cursor is, including the page

Besides the ordinary question "where is the cursor?", a VT420 answers an extended form whose reply also names the page the cursor is on, for terminals that keep several pages in memory.

**What you should see:** The cursor was placed on row 5, column 10, and the terminal was asked for its extended position report. The line "Terminal answered:" must match the line "Correct answer:" above it, ESC \[ ? 5 ; 1 0 ; 1 R: row 5, column 10, page 1. A reply without the page number, or without the question mark, means the terminal sends a different form of the report.

![Asking where the cursor is, including the page on foot on an isolated Wayland display (test demo)](../media/b1/b1207f38eac097fabc669534d9b7c6e3404a4c9c9f26cc17f4cfc9ce75c6fcb0.png)

**What went wrong**

- Test *position-and-page*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/reports/decxcpr-reports-page/README.md)

<sub>`dec-vt420/reports/decxcpr-reports-page` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/reports/decxcpr-reports-page#position-and-page` 🚫, `dec-vt420/reports/decxcpr-reports-page#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T050307Z-d6c2`, primary cold run of a paired acquisition, recorded 2026-12-23T05:03:07Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `673dcf0121dbd3097e6c16f4b344d3bfdf67de51`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 5027c746dd88df2614e5f816461d089c0d17bead0c63e8afadcc430cf553e95d.
- Note from test `dec-vt420/reports/decxcpr-reports-page#position-and-page`: no reply before the sentinel
- Note from test `dec-vt420/reports/decxcpr-reports-page#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line"></a>

## ✅ Backspacing from the start of a line into the line above

When a long command wraps onto a second line, deleting characters with backspace must be able to go back up into the first line. With this setting on, backspacing from the first column moves the cursor to the end of the line above, so line editors in shells can erase across the wrap.

**What you should see:** Row 6 was filled with dots ending in a | in the last column, and an x after it wrapped to the start of row 7. Two backspaces were then sent and a # written. The # must have replaced the | at the end of row 6, with the cursor waiting there, and the x must still be at the start of row 7. If the # sits at the start of row 7 instead of the x, the backspace stopped at the edge.

![Backspacing from the start of a line into the line above on foot on an isolated Wayland display (test demo)](../media/6b/6bb392c5461eef314d5c5f326a2e135c01e310bea63a0eac84377fc5d7ffffab.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line/README.md)

<sub>`xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line` · status Awaiting re-verification (recorded: verified) · tests `xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line#back-across-wrap` ✅, `xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071626Z-3d70`, single session with resets between cases, recorded 2026-12-20T07:16:26Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e1ecebb8469ea01d7e3d206e193c5d7b9ee48e935521a7169b17121b25384be6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-modes-focus-event-mode-is-stored"></a>

## ✅ Asking to be told when the window gains or loses focus

A program can ask the terminal to tell it when the user switches to or away from the terminal window. Editors use this to reload files changed elsewhere, and to stop a blinking cursor while the window is in the background. The program switches the setting on when it starts and off when it exits.

**What you should see:** Focus reports (setting 1004) were switched on, then the terminal was asked whether they are on. The line "Terminal answered:" must read "DECRQM says ?1004 is set (1)", like the line "Correct answer:" above it. "reset (2)" means the switch was ignored, "not recognised (0)" that the terminal has no such setting.

![Asking to be told when the window gains or loses focus on foot on an isolated Wayland display (test demo)](../media/9d/9d7a1895d10e497396ccd8fcb0a56d0c0b5256f6a12598d38dc4e4b0854271f2.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/modes/focus-event-mode-is-stored/README.md)

<sub>`xterm-mouse/modes/focus-event-mode-is-stored` · status Awaiting re-verification (recorded: verified) · tests `xterm-mouse/modes/focus-event-mode-is-stored#stored` ✅, `xterm-mouse/modes/focus-event-mode-is-stored#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071626Z-3d70`, single session with resets between cases, recorded 2026-12-20T07:16:26Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e1ecebb8469ea01d7e3d206e193c5d7b9ee48e935521a7169b17121b25384be6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss"></a>

## 🚫 Asking for the keyboard setting through the general settings report

Besides its own question for the extended keyboard setting, xterm also answers it through the general "report a setting" mechanism that DEC terminals use for their own settings. Programs that already use that mechanism can read the keyboard setting the same way.

**What you should see:** The extended keyboard setting (number 4) was set to level 2, then requested through the general settings report. The line "Terminal answered:" must read DECRQSS "&gt;4m" answered "&gt;4;2m" (flag 1), like the line "Correct answer:" above it. "answered nothing" means the terminal does not know this setting; "(no answer)" means it does not answer settings reports at all.

![Asking for the keyboard setting through the general settings report on foot on an isolated Wayland display (test demo)](../media/60/605ca99412311b5d942634ebe4f3f4d6f98c0f1ffdc641d5ec072524a8006e8c.png)

**What went wrong**

- Test *reported*: The terminal replied that it cannot report the modifyOtherKeys setting (DECRQSS status 0).
- Test *demo*: The terminal replied that it cannot report the modifyOtherKeys setting (DECRQSS status 0).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss/README.md)

<sub>`xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss` · status Awaiting re-verification (recorded: verified) · tests `xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss#reported` 🚫, `xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071626Z-3d70`, single session with resets between cases, recorded 2026-12-20T07:16:26Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e1ecebb8469ea01d7e3d206e193c5d7b9ee48e935521a7169b17121b25384be6.
- Note from test `xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss#reported`: DECRQSS cannot report this setting
- Note from test `xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss#demo`: DECRQSS cannot report this setting
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="bracketed-paste-modes-bracketed-paste-mode-is-stored"></a>

## ✅ Asking to have pasted text marked as pasted

Shells and editors can ask the terminal to mark text that is pasted, as opposed to typed, with an invisible code before and after it. The program can then insert pasted text as it is, instead of running each pasted line as a command or re-indenting it. Programs switch this on when they start and off when they exit.

**What you should see:** Marking of pasted text (setting 2004) was switched on, then the terminal was asked whether it is on. The line "Terminal answered:" must read "DECRQM says ?2004 is set (1)", like the line "Correct answer:" above it. "reset (2)" means the switch was ignored, "not recognised (0)" that the terminal has no such setting, and "(no answer)" that it cannot report settings at all.

![Asking to have pasted text marked as pasted on foot on an isolated Wayland display (test demo)](../media/e4/e438fb576069e97ec6021452e70ff4a4e16a6b7690c0f06550a5b94acf5ea656.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/bracketed-paste/modes/bracketed-paste-mode-is-stored/README.md)

<sub>`bracketed-paste/modes/bracketed-paste-mode-is-stored` · status Awaiting re-verification (recorded: verified) · tests `bracketed-paste/modes/bracketed-paste-mode-is-stored#stored` ✅, `bracketed-paste/modes/bracketed-paste-mode-is-stored#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071626Z-3d70`, single session with resets between cases, recorded 2026-12-20T07:16:26Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e1ecebb8469ea01d7e3d206e193c5d7b9ee48e935521a7169b17121b25384be6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection"></a>

## 🚫 Copying to the clipboard from a program, and reading it back

A program running in the terminal, even on another computer over ssh, can put text on the desktop's clipboard by sending it through the terminal, so that copying in a remote editor lands in the local clipboard. A program can also ask what is on the clipboard. Because this lets programs read the clipboard, many terminals switch the reading half off by default.

**What you should see:** The word ttest was put on the clipboard (sent as dHRlc3Q=, its base64 spelling), then the terminal was asked what the clipboard holds. The line "Terminal answered:" must read ESC \] 5 2 ; c ; d H R l c 3 Q = ESC \\, like the line "Correct answer:" above it. Other letters after c ; mean the clipboard holds something else; "(no answer)" means the terminal does not let programs read the clipboard, so the copy could not be checked.

![Copying to the clipboard from a program, and reading it back on foot on an isolated Wayland display (test demo)](../media/dc/dcfa62738fa155238c855c82a36d8f6f12782f2756b1be8cd4b08e9aee831c8f.png)

**What went wrong**

- Test *clipboard*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *primary*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection/README.md)

<sub>`osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection` · status Awaiting re-verification (recorded: verified) · tests `osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection#clipboard` 🚫, `osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection#primary` 🚫, `osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T111025Z-9209`, primary cold run of a paired acquisition, recorded 2026-12-20T11:10:25Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 1115291eb8b76ee9597c3f54af65435aad0dd9fa436c39165b28c5aef42e18dd.
- Note from test `osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection#clipboard`: no reply before the sentinel
- Note from test `osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection#primary`: no reply before the sentinel
- Note from test `osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-color-control-colour-osc-four-sets-palette-colour"></a>

## ✅ Changing a colour of the terminal's palette

A program can redefine a colour of the terminal's palette, for example so that "red" becomes a softer shade that suits its theme. Everything shown in that colour changes at once, including text already on the screen. Colour-scheme tools and some editors do this, and put the palette back when they finish.

**What you should see:** The sentence on row 6 was written in palette colour 1, normally red, and colour 1 was then changed to a medium blue. The sentence must now be blue, not red. Below, the terminal was asked for colour 1; the line "Terminal answered:" must read ESC \] 4 ; 1 ; r g b : 0 0 0 0 / 8 0 8 0 / f f f f ESC \\, like the line "Correct answer:" above it. Red text, or an answer with other digits, means the colour was not changed.

![Changing a colour of the terminal's palette on foot on an isolated Wayland display (test demo)](../media/7d/7dc0b27a96fdcf96d7e2c7f017bafaf4244be3131e7140bb8f57f7e5ea08caa4.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-color-control/colour/osc-four-sets-palette-colour/README.md)

<sub>`xterm-color-control/colour/osc-four-sets-palette-colour` · status Awaiting re-verification (recorded: verified) · tests `xterm-color-control/colour/osc-four-sets-palette-colour#hash-form` ✅, `xterm-color-control/colour/osc-four-sets-palette-colour#rgb-form` ✅, `xterm-color-control/colour/osc-four-sets-palette-colour#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071626Z-3d70`, single session with resets between cases, recorded 2026-12-20T07:16:26Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e1ecebb8469ea01d7e3d206e193c5d7b9ee48e935521a7169b17121b25384be6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour"></a>

## ✅ Picking any colour by its red, green and blue amounts

Beyond a palette of fixed colours, a program can ask for any of about sixteen million colours by giving the amounts of red, green and blue, each from 0 to 255. Modern colour themes and image previews in the terminal rely on this. This spelling, with semicolons between the numbers, is the one most programs send.

**What you should see:** Three blocks are painted with colours given as red, green and blue amounts: orange on row 5, teal on row 6 and purple on row 7, each after a label naming the colour. A missing or grey block, or one in a clearly different colour, means the amounts were not understood. Below, the terminal was asked for its current text colour after choosing orange; the line "Terminal answered:" must match the line "Correct answer:" above it (the colons in the answer are another spelling of the same colour).

![Picking any colour by its red, green and blue amounts on foot on an isolated Wayland display (test demo)](../media/3e/3ece8f127927ad273b22ec3a2aa1e3910dddafc849f600341ccad1a7245b56c8.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour/README.md)

<sub>`xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour` · status Awaiting re-verification (recorded: verified-provisional) · tests `xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour#direct-foreground` ✅, `xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour#direct-background` ✅, `xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071626Z-3d70`, single session with resets between cases, recorded 2026-12-20T07:16:26Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e1ecebb8469ea01d7e3d206e193c5d7b9ee48e935521a7169b17121b25384be6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit"></a>

## ✅ Leaving the second screen wipes it behind you

One of the ways to switch to the second screen wipes it on the way out. Whatever a program left there is gone, so the next program that shows the second screen without wiping it first does not reveal the last program's text.

**What you should see:** The picture shows the second screen. A line was written on row 8 of the second screen and the terminal then left it with the wiping switch; now the second screen is shown again without wiping. Only the title and explanation should be visible: if row 8 says "If you can read this line, leaving the second screen did not wipe it", the wipe did not happen.

![Leaving the second screen wipes it behind you on foot on an isolated Wayland display (test demo)](../media/c6/c685b2ac40dc2e0e107768a8414dffe41fc31bd75c0d37ba270085ea40986930.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit/README.md)

<sub>`xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit` · status Awaiting re-verification (recorded: verified) · tests `xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit#left-empty` ✅, `xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071626Z-3d70`, single session with resets between cases, recorded 2026-12-20T07:16:26Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e1ecebb8469ea01d7e3d206e193c5d7b9ee48e935521a7169b17121b25384be6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-title-title-osc-two-sets-window-title"></a>

## 🚫 Setting the window title

A program can give the terminal window a title, the text the desktop shows in the window's title bar and task list. Shells put the current directory or command there and editors the name of the file being edited. The terminal can also be asked what the title is, which is how ttest checks that the title was set.

**What you should see:** The window title was set to ttest-title and the terminal was then asked what its title is. The line "Terminal answered:" must read ESC \] l t t e s t - t i t l e ESC \\, like the line "Correct answer:" above it: the small letter l marks a window title. Another title means it was not set; "(no answer)" means the terminal does not report its title, so the setting could not be checked.

![Setting the window title on foot on an isolated Wayland display (test demo)](../media/7f/7ffccb952c1ce7734d0469ade913706f1125a095659535c7b0853e0737642460.png)

**What went wrong**

- Test *reported*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-title/title/osc-two-sets-window-title/README.md)

<sub>`xterm-title/title/osc-two-sets-window-title` · status Awaiting re-verification (recorded: verified-provisional) · tests `xterm-title/title/osc-two-sets-window-title#reported` 🚫, `xterm-title/title/osc-two-sets-window-title#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071626Z-3d70`, single session with resets between cases, recorded 2026-12-20T07:16:26Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e1ecebb8469ea01d7e3d206e193c5d7b9ee48e935521a7169b17121b25384be6.
- Note from test `xterm-title/title/osc-two-sets-window-title#reported`: no reply before the sentinel
- Note from test `xterm-title/title/osc-two-sets-window-title#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-queries-checksum-xtchecksum-bit-one-stops-negation"></a>

## 🚫 Switching how the screen checksum is worked out

A terminal can add up the character codes in a rectangle of the screen and report the total, a checksum that test programs use to check what is on the screen. By default xterm reports the total turned negative, as DEC's VT420 did; a program can ask for the plain total instead and switch back afterwards. Programs that compare checksums across terminals need to know which way the total is reported.

**What you should see:** An A was written on row 15 and the terminal was asked three times for the checksum of that one cell. First the default, which must read ESC P 1 ! ~ F F B F ESC \\ (the negative total); then, after switching to the plain total, ESC P 2 ! ~ 0 0 4 1 ESC \\ (41 is the code of A); then, after switching back, ESC P 3 ! ~ F F B F ESC \\ again. Each "Terminal answered:" line must match the "Correct answer:" line above it. The same number in all three answers means the switch did nothing; "(no answer)" means the terminal does not report checksums at all.

![Switching how the screen checksum is worked out on foot on an isolated Wayland display (test demo)](../media/a8/a8545241714db0eb4fc27ce7b9a041628e1bfb67815ed6b250a69a3b4fae1acd.png)

**What went wrong**

- Test *plain-total*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-queries/checksum/xtchecksum-bit-one-stops-negation/README.md)

<sub>`xterm-queries/checksum/xtchecksum-bit-one-stops-negation` · status Awaiting re-verification (recorded: verified) · tests `xterm-queries/checksum/xtchecksum-bit-one-stops-negation#plain-total` 🚫, `xterm-queries/checksum/xtchecksum-bit-one-stops-negation#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071626Z-3d70`, single session with resets between cases, recorded 2026-12-20T07:16:26Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e1ecebb8469ea01d7e3d206e193c5d7b9ee48e935521a7169b17121b25384be6.
- Note from test `xterm-queries/checksum/xtchecksum-bit-one-stops-negation#plain-total`: no reply before the sentinel
- Note from test `xterm-queries/checksum/xtchecksum-bit-one-stops-negation#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-winops-winops-xtwinops-11-reports-window-state"></a>

## ✅ Asking whether the terminal window is open or minimised

A program can ask whether the terminal's window is open on the screen or shrunk to an icon. A program can use the answer to avoid redrawing, or to stop showing animations, while nobody can see the window.

**What you should see:** The terminal, whose window is open on the screen, was asked whether it is open or minimised. The line "Terminal answered:" must read ESC \[ 1 t, like the line "Correct answer:" above it; 1 means open. ESC \[ 2 t would claim the window is minimised, and "(no answer)" means the terminal does not answer the question.

![Asking whether the terminal window is open or minimised on foot on an isolated Wayland display (test demo)](../media/5e/5e9585041ffe76bd585ee5a43d92274b00aeae25411914822acd09cdf4392ba0.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-winops/winops/xtwinops-11-reports-window-state/README.md)

<sub>`xterm-winops/winops/xtwinops-11-reports-window-state` · status Awaiting re-verification (recorded: verified-provisional) · tests `xterm-winops/winops/xtwinops-11-reports-window-state#open-window` ✅, `xterm-winops/winops/xtwinops-11-reports-window-state#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T071626Z-3d70`, single session with resets between cases, recorded 2026-12-20T07:16:26Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e1ecebb8469ea01d7e3d206e193c5d7b9ee48e935521a7169b17121b25384be6.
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
| xterm-terminal | 52.9% (9/17) | 89.5% (17/19) | 21 | 9 | 2 | 0 | 6 | 2 | 2 | 0 |
| xterm-terminal (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt420 (own) | — (0/2, n<10) | 100% (2/2) | 4 | 0 | 1 | 0 | 1 | 0 | 2 | 0 |
| dec-vt320 (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| dec-vt220 (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| dec-vt102 (own) | — | 0% (0/1) | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| dec-vt100 (own) | — | 0% (0/1) | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| xterm (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-mouse (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-modified-keys (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| bracketed-paste (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| osc-52-clipboard (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| xterm-color-control (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-extended-sgr-color (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-alt-screen (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-title (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| xterm-queries (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| xterm-winops (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-terminal | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-terminal (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-23T050307Z-d6c2`: primary cold run of a paired acquisition · no level limit · 4 behaviours
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-20T111025Z-9209`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-20T071626Z-3d70`: single session with resets between cases · no level limit · 16 behaviours
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- terminal's own plain text copy: `:foot`
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- For text checks, Foot sends the visible screen through pipe-visible to a private file. Before each test ttest checks a fresh marker, the right edge and the cleared screen. This reader covers 24 rows and cannot verify cell attributes.

</details>
