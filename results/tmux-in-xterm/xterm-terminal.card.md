# How tmux inside xterm did against xterm, the terminal (default VT420 personality plus its own extensions)

The tmux terminal multiplexer running in the "xterm acting as a VT102" window. tmux keeps its own copy of the screen and redraws it through xterm, so these results show how tmux handles what programs send, not how xterm does.

The newest results recorded outcomes for 11 behaviours: 1 pass, 8 unsupported, 2 not-applicable.

<sub>Verification of the rules themselves: 1 verified; 8 awaiting re-verification; 2 draft.</sub>

<sub>ttest scorecard · terminal `tmux-in-xterm` 3.8 · standard `xterm-terminal`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 11 of the 273 behaviours in [xterm, the terminal (default VT420 personality plus its own extensions)](../../library/made-of.md#xterm-terminal) that can be scored. One more behaviour there has a disputed or unsettled rule and is never scored. The other 262 have not been run on tmux inside xterm for this card.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ➖ not-applicable | [Turning to the next page of the terminal's memory](#dec-vt420-pages-np-moves-to-home-of-next-page) | A VT420 keeps several screens' worth of text, called pages, in its memory, and a program can turn to the next page much like turning the page of a book: the cursor goes to the top-left corner of a fresh page and the previous page is kept for later. |
| ➖ not-applicable | [Turning back to the previous page of the terminal's memory](#dec-vt420-pages-pp-moves-to-home-of-preceding-page) | A VT420 keeps several pages of text in its memory. |
| 🚫 unsupported | [Asking where the cursor is, including the page](#dec-vt420-reports-decxcpr-reports-page) | Besides the ordinary question "where is the cursor?", a VT420 answers an extended form whose reply also names the page the cursor is on, for terminals that keep several pages in memory. |
| 🚫 unsupported | [Picking text and background colours from a 256-colour palette](#xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour) | The original colour codes offer only eight colours. |
| 🚫 unsupported | [Picking any colour by its red, green and blue amounts](#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | Beyond a palette of fixed colours, a program can ask for any of about sixteen million colours by giving the amounts of red, green and blue, each from 0 to 255. |
| 🚫 unsupported | [Picking colours with the standard colon spelling](#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) | The international standard that defines the extended colour codes separates their numbers with colons rather than semicolons, so that a terminal can never mistake a colour amount for a separate style code. |
| 🚫 unsupported | [Setting the window title](#xterm-title-title-osc-two-sets-window-title) | A program can give the terminal window a title, the text the desktop shows in the window's title bar and task list. |
| 🚫 unsupported | [Setting the window title and the icon name together](#xterm-title-title-osc-zero-sets-title-and-icon-label) | Besides the window title, a terminal keeps a second, shorter name for when the window is shown as an icon or in a task list. |
| 🚫 unsupported | [Saving the window title and putting it back later](#xterm-title-title-title-stack-push-and-pop) | A program that changes the window title, such as an editor showing the file name, can first save the title the shell had set and put it back when it exits. |
| 🚫 unsupported | [Getting the window title back as hexadecimal digits](#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) | A window title can contain characters that would confuse a program reading the terminal's reply, or that a shell script cannot handle. |

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on tmux inside xterm (test demo)](../media/06/06f8c97ea17a2112e4b520536dce84b3310c7ea7877e9fab6822c1b2460c32b3.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status verified · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T051310Z-fa07`, primary cold run of a paired acquisition, recorded 2026-12-23T05:13:10Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `673dcf0121dbd3097e6c16f4b344d3bfdf67de51`
- Capture: TMUX; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 1ce8cf2c80066ae0d31cdfbfb1eef3f1d02bfe76370e8e256755715a2b949e0b.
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

- Run `2026-12-23T051310Z-fa07`, primary cold run of a paired acquisition, recorded 2026-12-23T05:13:10Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `673dcf0121dbd3097e6c16f4b344d3bfdf67de51`
- Capture: TMUX; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 1ce8cf2c80066ae0d31cdfbfb1eef3f1d02bfe76370e8e256755715a2b949e0b.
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

- Run `2026-12-23T051310Z-fa07`, primary cold run of a paired acquisition, recorded 2026-12-23T05:13:10Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `673dcf0121dbd3097e6c16f4b344d3bfdf67de51`
- Capture: TMUX; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 1ce8cf2c80066ae0d31cdfbfb1eef3f1d02bfe76370e8e256755715a2b949e0b.
- Note from test `dec-vt420/pages/pp-moves-to-home-of-preceding-page#demo`: detection: DECRQM says ?64 is not recognised (0)
- Note from test `dec-vt420/pages/pp-moves-to-home-of-preceding-page#home-of-preceding-page`: detection: DECRQM says ?64 is not recognised (0)

</details>

<a id="dec-vt420-reports-decxcpr-reports-page"></a>

## 🚫 Asking where the cursor is, including the page

Besides the ordinary question "where is the cursor?", a VT420 answers an extended form whose reply also names the page the cursor is on, for terminals that keep several pages in memory.

**What you should see:** The cursor was placed on row 5, column 10, and the terminal was asked for its extended position report. The line "Terminal answered:" must match the line "Correct answer:" above it, ESC \[ ? 5 ; 1 0 ; 1 R: row 5, column 10, page 1. A reply without the page number, or without the question mark, means the terminal sends a different form of the report.

![Asking where the cursor is, including the page on tmux inside xterm (test demo)](../media/08/08f500ef271978b735a9be382c9d341b19f1e9a80d6ae6acf4e85dab3858e6b6.png)

**What went wrong**

- Test *position-and-page*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/reports/decxcpr-reports-page/README.md)

<sub>`dec-vt420/reports/decxcpr-reports-page` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/reports/decxcpr-reports-page#position-and-page` 🚫, `dec-vt420/reports/decxcpr-reports-page#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T051310Z-fa07`, primary cold run of a paired acquisition, recorded 2026-12-23T05:13:10Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `673dcf0121dbd3097e6c16f4b344d3bfdf67de51`
- Capture: TMUX; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 1ce8cf2c80066ae0d31cdfbfb1eef3f1d02bfe76370e8e256755715a2b949e0b.
- Note from test `dec-vt420/reports/decxcpr-reports-page#position-and-page`: no reply before the sentinel
- Note from test `dec-vt420/reports/decxcpr-reports-page#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour"></a>

## 🚫 Picking text and background colours from a 256-colour palette

The original colour codes offer only eight colours. Most terminals also have a palette of 256 colours that a program can pick from by number, for text and for the background behind it. Editors, prompts and listing programs use it for their colour themes.

**What you should see:** Three blocks are coloured from the 256-colour palette: bright red (colour 196) on row 5, deep blue (21) on row 6 and green (46) on row 7, each after a label saying which colour to expect. A missing, grey or wrongly coloured block means the colour number was not understood. Below, the terminal was asked for its current text colour after choosing colour 196; the line "Terminal answered:" must match the line "Correct answer:" above it.

![Picking text and background colours from a 256-colour palette on tmux inside xterm (test demo)](../media/1a/1ad5cf6ba890e6d62556dfb5ea645e77bf318f238dff3bff4d01c9d9f43eeab1.png)

**What went wrong**

- Test *indexed-foreground*: The terminal replied that it cannot report the current text style (DECRQSS status 0).
- Test *indexed-background*: The terminal replied that it cannot report the current text style (DECRQSS status 0).
- Test *demo*: The terminal replied that it cannot report the current text style (DECRQSS status 0).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour/README.md)

<sub>`xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour` · status Awaiting re-verification (recorded: verified) · tests `xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour#indexed-foreground` 🚫, `xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour#indexed-background` 🚫, `xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113000Z-51f1`, single session with resets between cases, recorded 2026-12-19T11:30:00Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: TMUX; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 3d4f4f9a9109992632e7206de226ab3fd5dc8cefa1fbcb78fe2c20f9bf9db935.
- Note from test `xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour#indexed-foreground`: DECRQSS cannot report this setting
- Note from test `xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour#indexed-background`: DECRQSS cannot report this setting
- Note from test `xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour#demo`: DECRQSS cannot report this setting
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour"></a>

## 🚫 Picking any colour by its red, green and blue amounts

Beyond a palette of fixed colours, a program can ask for any of about sixteen million colours by giving the amounts of red, green and blue, each from 0 to 255. Modern colour themes and image previews in the terminal rely on this. This spelling, with semicolons between the numbers, is the one most programs send.

**What you should see:** Three blocks are painted with colours given as red, green and blue amounts: orange on row 5, teal on row 6 and purple on row 7, each after a label naming the colour. A missing or grey block, or one in a clearly different colour, means the amounts were not understood. Below, the terminal was asked for its current text colour after choosing orange; the line "Terminal answered:" must match the line "Correct answer:" above it (the colons in the answer are another spelling of the same colour).

![Picking any colour by its red, green and blue amounts on tmux inside xterm (test demo)](../media/9f/9f4cb5421e8d7e1c9d04195dba5c6fae8ba89422763d8f61b3c7331f8d859576.png)

**What went wrong**

- Test *direct-foreground*: The terminal replied that it cannot report the current text style (DECRQSS status 0).
- Test *direct-background*: The terminal replied that it cannot report the current text style (DECRQSS status 0).
- Test *demo*: The terminal replied that it cannot report the current text style (DECRQSS status 0).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour/README.md)

<sub>`xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour` · status Awaiting re-verification (recorded: verified-provisional) · tests `xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour#direct-foreground` 🚫, `xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour#direct-background` 🚫, `xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113000Z-51f1`, single session with resets between cases, recorded 2026-12-19T11:30:00Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: TMUX; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 3d4f4f9a9109992632e7206de226ab3fd5dc8cefa1fbcb78fe2c20f9bf9db935.
- Note from test `xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour#direct-foreground`: DECRQSS cannot report this setting
- Note from test `xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour#direct-background`: DECRQSS cannot report this setting
- Note from test `xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour#demo`: DECRQSS cannot report this setting
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours"></a>

## 🚫 Picking colours with the standard colon spelling

The international standard that defines the extended colour codes separates their numbers with colons rather than semicolons, so that a terminal can never mistake a colour amount for a separate style code. Newer programs send this spelling, and a terminal that does not understand it shows their text in the wrong colours or with stray styles.

**What you should see:** Three blocks are painted with colours given in the colon spelling: orange from the palette (colour 208) on row 5, sky blue by red, green and blue amounts on row 6, and the same sky blue with the optional colour-space number on row 7. A missing, grey or wrongly coloured block means that spelling was not understood. Below, the terminal was asked for its current text colour after choosing palette colour 100 in the colon spelling; the line "Terminal answered:" must match the line "Correct answer:" above it.

![Picking colours with the standard colon spelling on tmux inside xterm (test demo)](../media/25/25f00e87830a077b901b5f9086230846d823b21e12d69d142dc5c86be9394466.png)

**What went wrong**

- Test *indexed-colon*: The terminal replied that it cannot report the current text style (DECRQSS status 0).
- Test *direct-empty-colour-space*: The terminal replied that it cannot report the current text style (DECRQSS status 0).
- Test *direct-colour-space-zero*: The terminal replied that it cannot report the current text style (DECRQSS status 0).
- Test *demo*: The terminal replied that it cannot report the current text style (DECRQSS status 0).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours/README.md)

<sub>`xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours` · status Awaiting re-verification (recorded: verified) · tests `xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours#indexed-colon` 🚫, `xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours#direct-empty-colour-space` 🚫, `xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours#direct-colour-space-zero` 🚫, `xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113000Z-51f1`, single session with resets between cases, recorded 2026-12-19T11:30:00Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: TMUX; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 3d4f4f9a9109992632e7206de226ab3fd5dc8cefa1fbcb78fe2c20f9bf9db935.
- Note from test `xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours#indexed-colon`: DECRQSS cannot report this setting
- Note from test `xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours#direct-empty-colour-space`: DECRQSS cannot report this setting
- Note from test `xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours#direct-colour-space-zero`: DECRQSS cannot report this setting
- Note from test `xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours#demo`: DECRQSS cannot report this setting
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-title-title-osc-two-sets-window-title"></a>

## 🚫 Setting the window title

A program can give the terminal window a title, the text the desktop shows in the window's title bar and task list. Shells put the current directory or command there and editors the name of the file being edited. The terminal can also be asked what the title is, which is how ttest checks that the title was set.

**What you should see:** The window title was set to ttest-title and the terminal was then asked what its title is. The line "Terminal answered:" must read ESC \] l t t e s t - t i t l e ESC \\, like the line "Correct answer:" above it: the small letter l marks a window title. Another title means it was not set; "(no answer)" means the terminal does not report its title, so the setting could not be checked.

![Setting the window title on tmux inside xterm (test demo)](../media/9b/9b5b539f448a771a715f162bd3b45186d86dc6b41f46d79dd6da2edfb483d586.png)

**What went wrong**

- Test *reported*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-title/title/osc-two-sets-window-title/README.md)

<sub>`xterm-title/title/osc-two-sets-window-title` · status Awaiting re-verification (recorded: verified-provisional) · tests `xterm-title/title/osc-two-sets-window-title#reported` 🚫, `xterm-title/title/osc-two-sets-window-title#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113000Z-51f1`, single session with resets between cases, recorded 2026-12-19T11:30:00Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: TMUX; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 3d4f4f9a9109992632e7206de226ab3fd5dc8cefa1fbcb78fe2c20f9bf9db935.
- Note from test `xterm-title/title/osc-two-sets-window-title#reported`: no reply before the sentinel
- Note from test `xterm-title/title/osc-two-sets-window-title#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-title-title-osc-zero-sets-title-and-icon-label"></a>

## 🚫 Setting the window title and the icon name together

Besides the window title, a terminal keeps a second, shorter name for when the window is shown as an icon or in a task list. The most common way programs set a title sets both names at once, and shells use it on every prompt, so a terminal that sets only one of them shows stale text in the other place.

**What you should see:** Both names were set to ttest-both in one go, then the terminal was asked for each. For the icon name the line "Terminal answered:" must read ESC \] L t t e s t - b o t h ESC \\ (capital L), and for the window title ESC \] l t t e s t - b o t h ESC \\ (small l), each matching the "Correct answer:" line above it. A different name on either line means only one of the two was set; "(no answer)" means the terminal does not report the name.

![Setting the window title and the icon name together on tmux inside xterm (test demo)](../media/08/088fed222df8dbcb2ed4a83748579f5b738a58531e91664ad078179c352e996e.png)

**What went wrong**

- Test *icon-label*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *window-title*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-title/title/osc-zero-sets-title-and-icon-label/README.md)

<sub>`xterm-title/title/osc-zero-sets-title-and-icon-label` · status Awaiting re-verification (recorded: verified-provisional) · tests `xterm-title/title/osc-zero-sets-title-and-icon-label#icon-label` 🚫, `xterm-title/title/osc-zero-sets-title-and-icon-label#window-title` 🚫, `xterm-title/title/osc-zero-sets-title-and-icon-label#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113000Z-51f1`, single session with resets between cases, recorded 2026-12-19T11:30:00Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: TMUX; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 3d4f4f9a9109992632e7206de226ab3fd5dc8cefa1fbcb78fe2c20f9bf9db935.
- Note from test `xterm-title/title/osc-zero-sets-title-and-icon-label#icon-label`: no reply before the sentinel
- Note from test `xterm-title/title/osc-zero-sets-title-and-icon-label#window-title`: no reply before the sentinel
- Note from test `xterm-title/title/osc-zero-sets-title-and-icon-label#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-title-title-title-stack-push-and-pop"></a>

## 🚫 Saving the window title and putting it back later

A program that changes the window title, such as an editor showing the file name, can first save the title the shell had set and put it back when it exits. Without this the window keeps showing the editor's title after the editor has gone.

**What you should see:** The title was set to ttest-first and saved, then changed to ttest-second, then the saved one was put back. Asked in between, the terminal must answer ESC \] l t t e s t - s e c o n d ESC \\; asked at the end, ESC \] l t t e s t - f i r s t ESC \\. Each "Terminal answered:" line must match the "Correct answer:" line above it. If the last answer still says ttest-second, the saved title was not put back; "(no answer)" means the terminal does not report its title.

![Saving the window title and putting it back later on tmux inside xterm (test demo)](../media/30/300145ab9839d5d87872c4c5fa373834b4e712ac8fa46e5a575a843b15d5a789.png)

**What went wrong**

- Test *pop-restores*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-title/title/title-stack-push-and-pop/README.md)

<sub>`xterm-title/title/title-stack-push-and-pop` · status Awaiting re-verification (recorded: verified) · tests `xterm-title/title/title-stack-push-and-pop#pop-restores` 🚫, `xterm-title/title/title-stack-push-and-pop#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113000Z-51f1`, single session with resets between cases, recorded 2026-12-19T11:30:00Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: TMUX; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 3d4f4f9a9109992632e7206de226ab3fd5dc8cefa1fbcb78fe2c20f9bf9db935.
- Note from test `xterm-title/title/title-stack-push-and-pop#pop-restores`: no reply before the sentinel
- Note from test `xterm-title/title/title-stack-push-and-pop#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-title-title-xtsmtitle-reports-title-in-hexadecimal"></a>

## 🚫 Getting the window title back as hexadecimal digits

A window title can contain characters that would confuse a program reading the terminal's reply, or that a shell script cannot handle. A program can therefore ask the terminal to spell the title as hexadecimal digits when it reports it, and switch that off again afterwards.

**What you should see:** The title was set to abc. With the hexadecimal setting on, asking for the title must give ESC \] l 6 1 6 2 6 3 ESC \\ (61, 62 and 63 are the codes of a, b and c); with it off again, ESC \] l a b c ESC \\. Each "Terminal answered:" line must match the "Correct answer:" line above it. Plain abc in the first answer means the setting was ignored; "(no answer)" means the terminal does not report its title.

![Getting the window title back as hexadecimal digits on tmux inside xterm (test demo)](../media/a7/a734a7c9fe045cbc59ec32f9fa73775a1899700f73f1d260ca28059d4fa2bedf.png)

**What went wrong**

- Test *hex-report*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *status-report*: The terminal replied that it cannot report whether it reports titles in hexadecimal (DECRQSS status 0).
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-title/title/xtsmtitle-reports-title-in-hexadecimal/README.md)

<sub>`xterm-title/title/xtsmtitle-reports-title-in-hexadecimal` · status Awaiting re-verification (recorded: verified) · tests `xterm-title/title/xtsmtitle-reports-title-in-hexadecimal#hex-report` 🚫, `xterm-title/title/xtsmtitle-reports-title-in-hexadecimal#status-report` 🚫, `xterm-title/title/xtsmtitle-reports-title-in-hexadecimal#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113000Z-51f1`, single session with resets between cases, recorded 2026-12-19T11:30:00Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: TMUX; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 3d4f4f9a9109992632e7206de226ab3fd5dc8cefa1fbcb78fe2c20f9bf9db935.
- Note from test `xterm-title/title/xtsmtitle-reports-title-in-hexadecimal#hex-report`: no reply before the sentinel
- Note from test `xterm-title/title/xtsmtitle-reports-title-in-hexadecimal#status-report`: DECRQSS cannot report this setting
- Note from test `xterm-title/title/xtsmtitle-reports-title-in-hexadecimal#demo`: no reply before the sentinel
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
| xterm-terminal | — (1/9, n<10) | 100% (9/9) | 11 | 1 | 0 | 0 | 8 | 0 | 2 | 0 |
| xterm-terminal (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt420 (own) | — (0/1, n<10) | 100% (1/1) | 3 | 0 | 0 | 0 | 1 | 0 | 2 | 0 |
| xterm-extended-sgr-color (own) | — (0/3, n<10) | 100% (3/3) | 3 | 0 | 0 | 0 | 3 | 0 | 0 | 0 |
| xterm-title (own) | — (0/4, n<10) | 100% (4/4) | 4 | 0 | 0 | 0 | 4 | 0 | 0 | 0 |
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

- Run `2026-12-23T051310Z-fa07`: primary cold run of a paired acquisition · no level limit · 4 behaviours
- device attributes (DA1): `?1;2;4c`
- secondary device attributes (DA2): `>84;0;0c`
- version (XTVERSION): `tmux 3.8`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- tmux pane capture (capture-pane): `(:calibrated :rows 24 :cols 80 :attributes (:bold :underline :blink :reverse :invisible) :pane "%0" :server 5866)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- tmux keeps its own copy of the screen. ttest read that copy (capture-pane) after a query confirmed that tmux had processed the test. It checked a known screen, changed one cell and checked that only that cell changed. The ordinary pane reader covers printable ASCII and the bold, underline, blink, reverse and invisible attributes in tmux’s model. The colours in the capture were ignored, and tmux keeps no record of protected cells.
- Run `2026-12-19T113000Z-51f1`: single session with resets between cases · no level limit · 7 behaviours
- device attributes (DA1): `?1;2;4c`
- secondary device attributes (DA2): `>84;0;0c`
- version (XTVERSION): `tmux 3.8`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- tmux pane capture (capture-pane): `(:calibrated :rows 24 :cols 80 :attributes (:bold :underline :blink :reverse :invisible) :pane "%0" :server 3865414)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- tmux keeps its own copy of the screen. ttest read that copy (capture-pane) after a query confirmed that tmux had processed the test. It checked a known screen, changed one cell and checked that only that cell changed. The ordinary pane reader covers printable ASCII and the bold, underline, blink, reverse and invisible attributes in tmux’s model. The colours in the capture were ignored, and tmux keeps no record of protected cells.

</details>
