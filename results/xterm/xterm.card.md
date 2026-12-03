# How Native xterm in an isolated X11 window did against XTerm extensions (xterm-originated control functions, modes and protocols)

Native xterm running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 70 behaviours: 70 pass.

<sub>Verification of the rules themselves: 16 verified; 50 awaiting re-verification; 4 draft.</sub>

<sub>ttest scorecard · terminal `xterm` 412 · standard `xterm`</sub>

Scope: declared claim.

This card covers 70 of the 71 behaviours in [XTerm extensions (xterm-originated control functions, modes and protocols)](../../library/README.md#xterm). The other one has not been run on Native xterm in an isolated X11 window for this card. The overview compares only this standard's own rules; this card covers all 7 of them.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Jumping the cursor to a row and column](#ecma-48-cursor-cup) | A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. |
| ✅ pass | [Leaving out the row or column of a cursor jump](#ecma-48-cursor-cup-default-parameters) | When a program leaves a number out of a cursor jump, the terminal uses 1 in its place: with no numbers at all the cursor goes to the top-left corner, and with no column it goes to column 1. |
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ✅ pass | [Bold text](#ecma-48-sgr-sgr-one-selects-bold) | A program can switch on bold (or brighter) text for whatever it writes next, until it switches it off again. |
| ✅ pass | [Underlined text](#ecma-48-sgr-sgr-four-selects-underline) | A program can switch on underlining for whatever it writes next, until it switches it off again. |
| ✅ pass (animation not verified) | [Blinking text](#ecma-48-sgr-sgr-five-selects-blink) | A program can make whatever it writes next blink, until it switches blinking off again. |
| ✅ pass | [Reverse-video text](#ecma-48-sgr-sgr-seven-selects-negative-image) | A program can swap the text and background colours for whatever it writes next, until it switches back. |
| ✅ pass (animation not verified) | [Switching all text styles off at once](#ecma-48-sgr-sgr-zero-cancels-all-renditions) | A program can switch off bold, underline, blinking and reverse video all at once with a single code, going back to plain text. |
| ✅ pass (animation not verified) | [Switching one text style off](#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) | A program can switch off just one style, such as underline, while keeping the others, such as bold. |
| ✅ pass | [Switching the main character set](#ecma-35-designation-scs-into-g0-takes-effect-at-once) | A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. |
| ✅ pass | [Loading the second character set does not switch to it](#ecma-35-designation-scs-into-g1-waits-for-shift-out) | The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. |
| ✅ pass | [Flipping between the two character sets](#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. |
| ✅ pass | [Switching sets does not forget what was loaded](#ecma-35-designation-designation-survives-locking-shifts) | Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. |
| ✅ pass | [Using character slot G2 until switching back](#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | A program can load line drawing into character slot G2 without replacing ordinary letters in G0. |
| ✅ pass | [Using character slot G2 for just one character](#ecma-35-invocation-ss2-invokes-g2-for-one-character) | A program can load line drawing into character slot G2 without replacing ordinary letters in G0. |
| ✅ pass | [Using character slot G3 until switching back](#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0. |
| ✅ pass | [Using character slot G3 for just one character](#ecma-35-invocation-ss3-invokes-g3-for-one-character) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0. |
| ✅ pass | [Three numbers in xterm's model and version answer](#xterm-queries-da2-has-three-parameters) | A program can ask xterm which model it is imitating and which version it runs. |
| ✅ pass | [xterm's unit number is eight zeros](#xterm-queries-da3-uses-zero-unit-id) | A physical terminal can have a factory identification number. |
| ✅ pass | [Saving terminal settings and putting them back later](#xterm-modes-xtsave-xtrestore-private-modes) | A program can save the current value of particular terminal settings, change them for its own needs, and put the saved values back when it is done, without knowing what they were. |
| ✅ pass | [Asking how many colours are available for pictures](#xterm-queries-xtsmgraphics-answers-in-same-form) | Terminals that can show pictures inside the text keep a set of colour slots for them. |
| ✅ pass | [Asking which risky features the user has allowed](#xterm-queries-xtqallowed-lists-allowed-features) | Some terminal features, such as reading the clipboard or the window title, can be misused, so users can switch them off. |
| ✅ pass | [Saving the text style and getting it back later](#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) | A program can save the current text style, such as bold or underlined, change it to write something, and then return to exactly the style it had, without having to remember what that style was. |
| ✅ pass | [Backspacing from the start of a line into the line above](#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) | When a long command wraps onto a second line, deleting characters with backspace must be able to go back up into the first line. |
| ✅ pass | [Reporting a mouse press and release](#xterm-mouse-events-normal-reports-press-release) | The terminal is asked to report clicks, then the left button is pressed and released at column 4, row 2. |
| ✅ pass | [Finishing a mouse selection handshake](#xterm-mouse-events-highlight-handshake-completes) | The left button is held at column 4, row 2 over a line of text. |
| ✅ pass | [Reporting motion only while a button is held](#xterm-mouse-events-button-motion-requires-button) | A move without a button produces no input. |
| ✅ pass | [Reporting motion without a held button](#xterm-mouse-events-any-motion-reports-movement) | After positioning the pointer, the terminal is asked for all motion events. |
| ✅ pass | [Encoding a distant mouse column as UTF-8](#xterm-mouse-events-utf8-encodes-coordinates) | The window is widened to 120 columns. |
| ✅ pass | [Distinguishing mouse press from release](#xterm-mouse-events-sgr-encodes-press-release) | A left click at column 4, row 2 uses decimal coordinates. |
| ✅ pass | [Writing mouse coordinates as decimal numbers](#xterm-mouse-events-urxvt-encodes-coordinates) | A left click at column 4, row 2 produces decimal button values 32 for press and 35 for release, followed by the column and row. |
| ✅ pass | [Reporting mouse position in pixels](#xterm-mouse-events-sgr-pixel-uses-text-pixels) | The left button is clicked at pixel x=20, y=12 relative to the text area. |
| ✅ pass | [Reporting when the window loses and regains focus](#xterm-mouse-events-focus-reports-transitions) | With mouse tracking disabled and focus notifications enabled independently, moving focus away reports ESC \[ O and bringing it back reports ESC \[ I. |
| ✅ pass | [Turning mouse reporting on and off](#xterm-mouse-modes-mouse-tracking-modes-are-stored) | Programs such as editors, file managers and tmux ask the terminal to report mouse clicks and movement so the mouse can be used inside them. |
| ✅ pass | [Only one kind of mouse reporting at a time](#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) | There are several kinds of mouse reporting: clicks only, clicks and dragging, or every movement. |
| ✅ pass | [Choosing how mouse reports are spelled](#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) | Mouse reports can be spelled in several ways; the modern one (called SGR) works on any screen size, while older ones break on wide screens. |
| ✅ pass | [Asking to be told when the window gains or loses focus](#xterm-mouse-modes-focus-event-mode-is-stored) | A program can ask the terminal to tell it when the user switches to or away from the terminal window. |
| ✅ pass | [Spelling out Control-1](#xterm-modified-keys-encoding-modify-other-keys-level-one) | The program selects xterm keyboard level 1 and its usual report format. |
| ✅ pass | [Telling Control-Space apart from a zero byte](#xterm-modified-keys-encoding-modify-other-keys-level-two) | The program selects xterm keyboard level 2 and its usual report format. |
| ✅ pass | [Changing the spelling of Control-1](#xterm-modified-keys-encoding-format-other-keys-selects-csi-u) | The program selects xterm keyboard level 1 and its alternate report format. |
| ✅ pass | [Asking the keyboard to report Ctrl and Alt combinations in full](#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) | Ordinarily a terminal cannot tell a program about some key combinations, such as Ctrl together with a digit or Ctrl+Shift+a letter. |
| ✅ pass | [Asking for the keyboard setting through the general settings report](#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | Besides its own question for the extended keyboard setting, xterm also answers it through the general "report a setting" mechanism that DEC terminals use for their own settings. |
| ✅ pass | [Marking pasted text](#bracketed-paste-events-paste-wraps-when-enabled) | A real clipboard paste inserts two leading spaces, paste me, and two trailing spaces. |
| ✅ pass | [Leaving pasted text unmarked](#bracketed-paste-events-paste-unwrapped-when-disabled) | A real clipboard paste inserts two leading spaces, paste me, and two trailing spaces. |
| ✅ pass | [Asking to have pasted text marked as pasted](#bracketed-paste-modes-bracketed-paste-mode-is-stored) | Shells and editors can ask the terminal to mark text that is pasted, as opposed to typed, with an invisible code before and after it. |
| ✅ pass | [Copying to the clipboard from a program, and reading it back](#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection) | A program running in the terminal, even on another computer over ssh, can put text on the desktop's clipboard by sending it through the terminal, so that copying in a remote editor lands in the local clipboard. |
| ✅ pass | [Asking what colour a palette entry really is](#xterm-color-control-colour-osc-four-reports-palette-colour) | The basic colours that programs ask for by number, such as "red", look different on every terminal, because each has its own palette and users change it. |
| ✅ pass | [Changing a colour of the terminal's palette](#xterm-color-control-colour-osc-four-sets-palette-colour) | A program can redefine a colour of the terminal's palette, for example so that "red" becomes a softer shade that suits its theme. |
| ✅ pass | [Changing the terminal's own text and background colours](#xterm-color-control-colour-osc-ten-eleven-set-default-colours) | Apart from the numbered palette, a terminal has a default text colour and a default background, the colours of ordinary uncoloured text. |
| ✅ pass | [Picking text and background colours from a 256-colour palette](#xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour) | The original colour codes offer only eight colours. |
| ✅ pass | [Picking any colour by its red, green and blue amounts](#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | Beyond a palette of fixed colours, a program can ask for any of about sixteen million colours by giving the amounts of red, green and blue, each from 0 to 255. |
| ✅ pass | [Picking colours with the standard colon spelling](#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) | The international standard that defines the extended colour codes separates their numbers with colons rather than semicolons, so that a terminal can never mistake a colour amount for a separate style code. |
| ✅ pass | [Coming back from a full-screen program with the cursor where it was](#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) | Full-screen programs such as editors and pagers switch to a separate, second screen while they run and switch back when they exit. |
| ✅ pass | [A full-screen program starts on an empty second screen](#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) | When a full-screen program switches to the second screen, that screen is wiped first. |
| ✅ pass | [The shell's text comes back after a full-screen program exits](#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) | While a full-screen program such as an editor runs on the second screen, the shell's text is kept safe on the first. |
| ✅ pass | [Leaving the second screen wipes it behind you](#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | One of the ways to switch to the second screen wipes it on the way out. |
| ✅ pass | [Remembering the cursor position with the screen-switching codes](#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | Some terminal descriptions save and restore the cursor with the same family of codes that switch screens, but without switching. |
| ✅ pass | [Setting the window title](#xterm-title-title-osc-two-sets-window-title) | A program can give the terminal window a title, the text the desktop shows in the window's title bar and task list. |
| ✅ pass | [Setting the window title and the icon name together](#xterm-title-title-osc-zero-sets-title-and-icon-label) | Besides the window title, a terminal keeps a second, shorter name for when the window is shown as an icon or in a task list. |
| ✅ pass | [Saving the window title and putting it back later](#xterm-title-title-title-stack-push-and-pop) | A program that changes the window title, such as an editor showing the file name, can first save the title the shell had set and put it back when it exits. |
| ✅ pass | [Getting the window title back as hexadecimal digits](#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) | A window title can contain characters that would confuse a program reading the terminal's reply, or that a shell script cannot handle. |
| ✅ pass | [Switching how the screen checksum is worked out](#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) | A terminal can add up the character codes in a rectangle of the screen and report the total, a checksum that test programs use to check what is on the screen. |
| ✅ pass | [Asking the terminal for its name and version](#xterm-queries-queries-xtversion-reports-name-and-version) | A program can ask the terminal which program it is and which version it runs, and the terminal answers with a short coded reply that spells out its name, for example XTerm(412). |
| ✅ pass | [Asking the terminal for one of its capabilities by name](#xterm-queries-queries-xtgettcap-answers-known-capability) | Instead of trusting a database of terminal descriptions that may be out of date, a program can ask the terminal itself about a capability, such as how many colours it can show. |
| ✅ pass | [Being told plainly that a capability is unknown](#xterm-queries-queries-xtgettcap-rejects-unknown-capability) | When a program asks the terminal about a capability it does not know, the terminal should say so with a short "invalid" reply rather than stay silent. |
| ✅ pass | [Asking which text styles a stretch of the screen has](#xterm-queries-queries-xtreportsgr-reports-common-attributes) | A program can ask the terminal which styles, such as bold or underline, are used by the text in a given rectangle of the screen. |
| ✅ pass | [Asking how many rows and columns the screen has](#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) | A program can ask the terminal how many rows and columns of text fit on the screen, and the terminal answers with the two numbers. |
| ✅ pass | [Asking how much text would fit on the whole display](#xterm-winops-winops-xtwinops-19-reports-screen-in-characters) | A program can ask how many rows and columns of text would fit if the terminal window filled the whole display. |
| ✅ pass | [Asking how big the text area and one character are in pixels](#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes) | A program can ask how many pixels high and wide the text area is, and how big one character cell is. |
| ✅ pass | [Asking whether the terminal window is open or minimised](#xterm-winops-winops-xtwinops-11-reports-window-state) | A program can ask whether the terminal's window is open on the screen or shrunk to an icon. |

<a id="ecma-48-cursor-cup"></a>

## ✅ Jumping the cursor to a row and column

A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. Full-screen programs such as text editors, file managers and status bars depend on it to put each piece of text exactly where it belongs.

**What you should see:** A rectangular frame with + corners, - along the top and bottom and | down both sides, with the sentence "This line should be inside the box" inside it, and the cursor resting in the gap of the brackets at the end of "The cursor should rest between these brackets: \[ \]". When jumps go to the wrong place the frame comes out broken or scattered, the sentence lands outside it, and the cursor sits somewhere else.

![Jumping the cursor to a row and column on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/159/captures/ecma-48-cursor-cup--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cup/README.md)

<sub>`ecma-48/cursor/cup` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/cursor/cup#positions` ✅, `ecma-48/cursor/cup#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cup-default-parameters"></a>

## ✅ Leaving out the row or column of a cursor jump

When a program leaves a number out of a cursor jump, the terminal uses 1 in its place: with no numbers at all the cursor goes to the top-left corner, and with no column it goes to column 1. Programs and terminal libraries send these short forms all the time, for example to return to the top-left corner before redrawing the screen.

**What you should see:** On the top row the letters A and B sit in columns 1 and 7, each covering the dot that marked its place, and the letters C and D sit at the start of rows 10 and 12, covering their dots. A legend explains each jump, and the line "Letters that land here missed their jump:" has nothing after the colon. When a missing number is not taken as 1, a dot stays visible and its letter turns up somewhere else, often after that line.

![Leaving out the row or column of a cursor jump on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/164/captures/ecma-48-cursor-cup-default-parameters--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cup-default-parameters/README.md)

<sub>`ecma-48/cursor/cup-default-parameters` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/cursor/cup-default-parameters#no-parameters` ✅, `ecma-48/cursor/cup-default-parameters#empty-line` ✅, `ecma-48/cursor/cup-default-parameters#empty-column` ✅, `ecma-48/cursor/cup-default-parameters#trailing-column-omitted` ✅, `ecma-48/cursor/cup-default-parameters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/157/captures/ecma-48-reports-cpr-reply--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-one-selects-bold"></a>

## ✅ Bold text

A program can switch on bold (or brighter) text for whatever it writes next, until it switches it off again. Programs use it for headings, warnings and the names of things you should notice.

**What you should see:** The word BOLD between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BOLD is drawn brighter or with thicker strokes, while the surrounding words look ordinary. When the terminal does not support this style, BOLD looks exactly like the words around it.

![Bold text on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/166/captures/ecma-48-sgr-sgr-one-selects-bold--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-one-selects-bold/README.md)

<sub>`ecma-48/sgr/sgr-one-selects-bold` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-one-selects-bold#sets-bold` ✅, `ecma-48/sgr/sgr-one-selects-bold#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Note from test `ecma-48/sgr/sgr-one-selects-bold#sets-bold`: Readback: setting report (DECRQSS)
- Note from test `ecma-48/sgr/sgr-one-selects-bold#demo`: Readback: setting report (DECRQSS)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-four-selects-underline"></a>

## ✅ Underlined text

A program can switch on underlining for whatever it writes next, until it switches it off again. Programs use it to mark links, file names and the current choice in a menu.

**What you should see:** The word UNDERLINED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal UNDERLINED has a line under it, while the surrounding words look ordinary. When the terminal does not support this style, UNDERLINED looks exactly like the words around it.

![Underlined text on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/168/captures/ecma-48-sgr-sgr-four-selects-underline--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-four-selects-underline/README.md)

<sub>`ecma-48/sgr/sgr-four-selects-underline` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-four-selects-underline#sets-underline` ✅, `ecma-48/sgr/sgr-four-selects-underline#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Note from test `ecma-48/sgr/sgr-four-selects-underline#sets-underline`: Readback: setting report (DECRQSS)
- Note from test `ecma-48/sgr/sgr-four-selects-underline#demo`: Readback: setting report (DECRQSS)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-five-selects-blink"></a>

## ✅ (animation not verified) Blinking text

A program can make whatever it writes next blink, until it switches blinking off again. It is used sparingly for alarms and urgent messages.

**What you should see:** The word BLINKING between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BLINKING flashes on and off, while the surrounding words look ordinary. When the terminal does not support this style, BLINKING looks exactly like the words around it.

![Blinking text on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/170/captures/ecma-48-sgr-sgr-five-selects-blink--demo.gif)

*Change seen during 4.0 seconds (target region).*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-five-selects-blink/README.md)

<sub>`ecma-48/sgr/sgr-five-selects-blink` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-five-selects-blink#sets-blink` ✅, `ecma-48/sgr/sgr-five-selects-blink#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Note from test `ecma-48/sgr/sgr-five-selects-blink#sets-blink`: Readback: setting report (DECRQSS)
- Note from test `ecma-48/sgr/sgr-five-selects-blink#demo`: Readback: setting report (DECRQSS)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-seven-selects-negative-image"></a>

## ✅ Reverse-video text

A program can swap the text and background colours for whatever it writes next, until it switches back. Menus, status bars and selected items are usually drawn this way so they stand out as a solid block.

**What you should see:** The word REVERSED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal REVERSED is drawn in negative image, with the text and background colours swapped, while the surrounding words look ordinary. When the terminal does not support this style, REVERSED looks exactly like the words around it.

![Reverse-video text on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/172/captures/ecma-48-sgr-sgr-seven-selects-negative-image--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-seven-selects-negative-image/README.md)

<sub>`ecma-48/sgr/sgr-seven-selects-negative-image` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-seven-selects-negative-image#sets-negative-image` ✅, `ecma-48/sgr/sgr-seven-selects-negative-image#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Note from test `ecma-48/sgr/sgr-seven-selects-negative-image#sets-negative-image`: Readback: setting report (DECRQSS)
- Note from test `ecma-48/sgr/sgr-seven-selects-negative-image#demo`: Readback: setting report (DECRQSS)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-zero-cancels-all-renditions"></a>

## ✅ (animation not verified) Switching all text styles off at once

A program can switch off bold, underline, blinking and reverse video all at once with a single code, going back to plain text. Nearly every program that uses styled text sends it after each styled word, so a terminal that misses it leaves everything after highlighted.

**What you should see:** Bold, underline, blink and reverse video were all switched on for the words ALL STYLES ON in brackets on row 6, and switched off with one code before the closing bracket. The bracketed words are bold, underlined, blinking and reversed (a solid block with the colours swapped), while the closing bracket and the words plain text after the reset look ordinary. When the reset fails, the text after the brackets is still highlighted.

![Switching all text styles off at once on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/175/captures/ecma-48-sgr-sgr-zero-cancels-all-renditions--demo.gif)

*No change seen during 4.0 seconds (target region).*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-zero-cancels-all-renditions/README.md)

<sub>`ecma-48/sgr/sgr-zero-cancels-all-renditions` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-zero-cancels-all-renditions#zero-parameter` ✅, `ecma-48/sgr/sgr-zero-cancels-all-renditions#no-parameter` ✅, `ecma-48/sgr/sgr-zero-cancels-all-renditions#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#zero-parameter`: Readback: setting report (DECRQSS)
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#no-parameter`: Readback: setting report (DECRQSS)
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#demo`: Readback: setting report (DECRQSS)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-cancel-codes-clear-one-rendition"></a>

## ✅ (animation not verified) Switching one text style off

A program can switch off just one style, such as underline, while keeping the others, such as bold. Programs that nest styles, for example an underlined link inside bold text, rely on these codes to end one style without starting over.

**What you should see:** Each of rows 5 to 7 switched bold, underline and reverse video on for ALL ON and then switched one of them off: the words NOT BOLD are underlined and reversed but not bold, NOT UNDERLINED is bold and reversed without a line, and NOT REVERSED is bold and underlined on the normal background. On row 8, BLINKING flashes on and off and STEADY does not. When a code is not understood, the words after ALL ON look exactly like ALL ON; when it switches everything off, they look plain.

![Switching one text style off on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/180/captures/ecma-48-sgr-sgr-cancel-codes-clear-one-rendition--demo.gif)

*No change seen during 4.0 seconds (target region).*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-cancel-codes-clear-one-rendition/README.md)

<sub>`ecma-48/sgr/sgr-cancel-codes-clear-one-rendition` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-22` ✅, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-24` ✅, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-25` ✅, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-27` ✅, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-22`: Readback: setting report (DECRQSS)
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-24`: Readback: setting report (DECRQSS)
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-25`: Readback: setting report (DECRQSS)
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-27`: Readback: setting report (DECRQSS)
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#demo`: Readback: setting report (DECRQSS)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-scs-into-g0-takes-effect-at-once"></a>

## ✅ Switching the main character set

A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. A program can put a different set into G0, such as the DEC line-drawing set, and the very next characters it sends are shown from that set; putting ASCII back returns to ordinary letters.

**What you should see:** Row 6 shows a horizontal line of line-drawing segments followed by the word ascii in ordinary letters: the line was written as the letter q after the line-drawing set was put into G0, and ascii after ASCII was put back. When the switch is ignored, row 6 reads qqqqqqqqqqascii; when it is not undone, the word ascii is garbled into line pieces.

![Switching the main character set on Native xterm in an isolated X11 window, enlarged (test designate-special-graphics)](pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/1/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-special-graphics-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Switching the main character set on Native xterm in an isolated X11 window, enlarged (test designate-ascii-again)](pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/2/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-ascii-again-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Switching the main character set on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/3/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--demo.png)

Whole-screen captures for test designate-special-graphics: before the test <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/1/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-special-graphics-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/1/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-special-graphics-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/1/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-special-graphics-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test designate-ascii-again: before the test <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/2/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-ascii-again-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/2/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-ascii-again-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/2/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-ascii-again-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *designate-special-graphics*: The cells the test wrote look exactly like this terminal's own ─│, pixel for pixel, and not like its qx. The ─│ was also checked against the pinned font.
- Test *designate-ascii-again*: The cells the test wrote look exactly like this terminal's own qx, pixel for pixel, and not like its ─│. The qx was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md)

<sub>`ecma-35/designation/scs-into-g0-takes-effect-at-once` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T174213Z-939d`, primary cold run of a paired acquisition, recorded 2026-11-28T17:42:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f46bfa3dc83745c552bdc3386078865628dc54eee85df561853895560db3de04.
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics`: Readback: glyph comparison
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again`: Readback: glyph comparison
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#demo`: checksum route cannot read U+2500
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-scs-into-g1-waits-for-shift-out"></a>

## ✅ Loading the second character set does not switch to it

The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. Loading it changes nothing on its own; the terminal switches to it only when the program sends the "shift out" control. Programs load G1 once at start-up and then flip between the two sets cheaply.

**What you should see:** Row 6 reads qqqqqqqqqq in ordinary letters: the line-drawing set was loaded into G1 just before, but no shift was sent. Row 8 shows a horizontal line: the same q's written after the shift-out control. When loading G1 switches sets immediately, row 6 is a line too; when shift-out is ignored, row 8 shows q's.

![Loading the second character set does not switch to it on Native xterm in an isolated X11 window, enlarged (test no-effect-before-so)](pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/4/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--no-effect-before-so-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Loading the second character set does not switch to it on Native xterm in an isolated X11 window, enlarged (test effect-after-so)](pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/5/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--effect-after-so-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Loading the second character set does not switch to it on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/6/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--demo.png)

Whole-screen captures for test no-effect-before-so: before the test <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/4/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--no-effect-before-so-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/4/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--no-effect-before-so-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/4/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--no-effect-before-so-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test effect-after-so: before the test <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/5/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--effect-after-so-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/5/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--effect-after-so-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/5/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--effect-after-so-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *no-effect-before-so*: The cells the test wrote look exactly like this terminal's own qx, pixel for pixel, and not like its ─│. The qx was also checked against the pinned font.
- Test *effect-after-so*: The cells the test wrote look exactly like this terminal's own ─│, pixel for pixel, and not like its qx. The ─│ was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/designation/scs-into-g1-waits-for-shift-out/README.md)

<sub>`ecma-35/designation/scs-into-g1-waits-for-shift-out` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so` ✅, `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so` ✅, `ecma-35/designation/scs-into-g1-waits-for-shift-out#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T174213Z-939d`, primary cold run of a paired acquisition, recorded 2026-11-28T17:42:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f46bfa3dc83745c552bdc3386078865628dc54eee85df561853895560db3de04.
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so`: Readback: glyph comparison
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so`: Readback: glyph comparison
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#demo`: checksum route cannot read U+2500
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-locking-shifts-invoke-g0-and-g1"></a>

## ✅ Flipping between the two character sets

With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. The switch stays in effect for every following character, so a program can draw a whole frame and then return to text with two single-byte controls.

**What you should see:** Row 6 alternates: a short line, the word text, another short line, the word text. Each line was written as q's after shift-out and each word after shift-in, with line drawing in G1 and ASCII in G0. When the shifts are ignored, the row reads qqqqtextqqqqtext; when shift-in does not switch back, the words are garbled into line pieces.

![Flipping between the two character sets on Native xterm in an isolated X11 window, enlarged (test so-then-si)](pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/7/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--so-then-si-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Flipping between the two character sets on Native xterm in an isolated X11 window, enlarged (test shift-lasts)](pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/8/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--shift-lasts-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Flipping between the two character sets on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/9/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--demo.png)

Whole-screen captures for test so-then-si: before the test <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/7/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--so-then-si-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/7/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--so-then-si-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/7/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--so-then-si-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test shift-lasts: before the test <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/8/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--shift-lasts-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/8/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--shift-lasts-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/8/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--shift-lasts-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *so-then-si*: The cells the test wrote look exactly like this terminal's own ─q, pixel for pixel, and not like its qq or its ──. The ─q was also checked against the pinned font.
- Test *shift-lasts*: The rows the test wrote look exactly like this terminal's own ─── / │, pixel for pixel, and not like its qqq / x. The ─── / │ was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md)

<sub>`ecma-35/designation/locking-shifts-invoke-g0-and-g1` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T174213Z-939d`, primary cold run of a paired acquisition, recorded 2026-11-28T17:42:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f46bfa3dc83745c552bdc3386078865628dc54eee85df561853895560db3de04.
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si`: Readback: glyph comparison
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts`: Readback: glyph comparison
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#demo`: checksum route cannot read U+2500
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-designation-survives-locking-shifts"></a>

## ✅ Switching sets does not forget what was loaded

Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. Programs load the set once and rely on it staying loaded.

**What you should see:** Rows 6, 7 and 8 each show a short horizontal line: each was written as q's after a shift-out, with shift-ins and shift-outs in between but the line-drawing set loaded into G1 only once, before row 6. Row 10 reads qqqq in ordinary letters: ASCII was loaded into G1 before it. When a shift forgets the loaded set, rows 7 and 8 show q's.

![Switching sets does not forget what was loaded on Native xterm in an isolated X11 window, enlarged (test after-several-shifts)](pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/10/captures/ecma-35-designation-designation-survives-locking-shifts--after-several-shifts-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Switching sets does not forget what was loaded on Native xterm in an isolated X11 window, enlarged (test until-redesignated)](pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/11/captures/ecma-35-designation-designation-survives-locking-shifts--until-redesignated-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Switching sets does not forget what was loaded on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/12/captures/ecma-35-designation-designation-survives-locking-shifts--demo.png)

Whole-screen captures for test after-several-shifts: before the test <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/10/captures/ecma-35-designation-designation-survives-locking-shifts--after-several-shifts-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/10/captures/ecma-35-designation-designation-survives-locking-shifts--after-several-shifts-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/10/captures/ecma-35-designation-designation-survives-locking-shifts--after-several-shifts-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test until-redesignated: before the test <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/11/captures/ecma-35-designation-designation-survives-locking-shifts--until-redesignated-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/11/captures/ecma-35-designation-designation-survives-locking-shifts--until-redesignated-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/11/captures/ecma-35-designation-designation-survives-locking-shifts--until-redesignated-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *after-several-shifts*: The cell the test wrote looks exactly like this terminal's own ─, pixel for pixel, and not like its q. The ─ was also checked against the pinned font.
- Test *until-redesignated*: The cell the test wrote looks exactly like this terminal's own q, pixel for pixel, and not like its ─. The q was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/designation/designation-survives-locking-shifts/README.md)

<sub>`ecma-35/designation/designation-survives-locking-shifts` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts` ✅, `ecma-35/designation/designation-survives-locking-shifts#until-redesignated` ✅, `ecma-35/designation/designation-survives-locking-shifts#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T174213Z-939d`, primary cold run of a paired acquisition, recorded 2026-11-28T17:42:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f46bfa3dc83745c552bdc3386078865628dc54eee85df561853895560db3de04.
- Note from test `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts`: Readback: glyph comparison
- Note from test `ecma-35/designation/designation-survives-locking-shifts#until-redesignated`: Readback: glyph comparison
- Note from test `ecma-35/designation/designation-survives-locking-shifts#demo`: checksum route cannot read U+2500
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ls2-invokes-g2-until-shift-in"></a>

## ✅ Using character slot G2 until switching back

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 until switching back on Native xterm in an isolated X11 window, enlarged (test scored)](pairs/2026-12-03T014831Z-476d/run.lisp.evidence/2026-12-03T014831Z-476d/1/1/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--scored-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Using character slot G2 until switching back on Native xterm in an isolated X11 window (test demo)](pairs/2026-12-03T014831Z-476d/run.lisp.evidence/2026-12-03T014831Z-476d/1/2/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo-glyph-s1.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![Using character slot G2 until switching back on Native xterm in an isolated X11 window, enlarged (test demo)](pairs/2026-12-03T014831Z-476d/run.lisp.evidence/2026-12-03T014831Z-476d/1/2/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test scored: before the test <img src="pairs/2026-12-03T014831Z-476d/run.lisp.evidence/2026-12-03T014831Z-476d/1/1/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--scored-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-12-03T014831Z-476d/run.lisp.evidence/2026-12-03T014831Z-476d/1/1/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--scored-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-12-03T014831Z-476d/run.lisp.evidence/2026-12-03T014831Z-476d/1/1/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--scored-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="pairs/2026-12-03T014831Z-476d/run.lisp.evidence/2026-12-03T014831Z-476d/1/2/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-12-03T014831Z-476d/run.lisp.evidence/2026-12-03T014831Z-476d/1/2/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-12-03T014831Z-476d/run.lisp.evidence/2026-12-03T014831Z-476d/1/2/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *scored*: The cells the test wrote look exactly like this terminal's own ──q, pixel for pixel, and not like its qqq or its ───. The ──q was also checked against the pinned font.
- Test *demo*: The cells the test wrote look exactly like this terminal's own ──q, pixel for pixel, and not like its qqq or its ───. The ──q was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ls2-invokes-g2-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls2-invokes-g2-until-shift-in` · status draft · tests `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored` ✅, `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T014831Z-476d`, primary cold run of a paired acquisition, recorded 2026-12-03T01:48:31Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `539a11cc15b3418219e7ef419fff6a7425b5632d`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment ad0390d827a90be2c0d1e93b52b93d59cdaf38e1115271448f5edf0dbf07d7dd.
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored`: Readback: glyph comparison
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo`: Readback: glyph comparison

</details>

<a id="ecma-35-invocation-ss2-invokes-g2-for-one-character"></a>

## ✅ Using character slot G2 for just one character

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 for just one character on Native xterm in an isolated X11 window, enlarged (test scored)](pairs/2026-12-03T014831Z-476d/run.lisp.evidence/2026-12-03T014831Z-476d/1/3/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--scored-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Using character slot G2 for just one character on Native xterm in an isolated X11 window (test demo)](pairs/2026-12-03T014831Z-476d/run.lisp.evidence/2026-12-03T014831Z-476d/1/4/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo-glyph-s1.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![Using character slot G2 for just one character on Native xterm in an isolated X11 window, enlarged (test demo)](pairs/2026-12-03T014831Z-476d/run.lisp.evidence/2026-12-03T014831Z-476d/1/4/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test scored: before the test <img src="pairs/2026-12-03T014831Z-476d/run.lisp.evidence/2026-12-03T014831Z-476d/1/3/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--scored-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-12-03T014831Z-476d/run.lisp.evidence/2026-12-03T014831Z-476d/1/3/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--scored-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-12-03T014831Z-476d/run.lisp.evidence/2026-12-03T014831Z-476d/1/3/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--scored-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="pairs/2026-12-03T014831Z-476d/run.lisp.evidence/2026-12-03T014831Z-476d/1/4/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-12-03T014831Z-476d/run.lisp.evidence/2026-12-03T014831Z-476d/1/4/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-12-03T014831Z-476d/run.lisp.evidence/2026-12-03T014831Z-476d/1/4/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *scored*: The cells the test wrote look exactly like this terminal's own ─qq, pixel for pixel, and not like its qqq or its ─── or its ──q. The ─qq was also checked against the pinned font.
- Test *demo*: The cells the test wrote look exactly like this terminal's own ─qq, pixel for pixel, and not like its qqq or its ─── or its ──q. The ─qq was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ss2-invokes-g2-for-one-character/README.md)

<sub>`ecma-35/invocation/ss2-invokes-g2-for-one-character` · status draft · tests `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored` ✅, `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T014831Z-476d`, primary cold run of a paired acquisition, recorded 2026-12-03T01:48:31Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `539a11cc15b3418219e7ef419fff6a7425b5632d`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment ad0390d827a90be2c0d1e93b52b93d59cdaf38e1115271448f5edf0dbf07d7dd.
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored`: Readback: glyph comparison
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo`: Readback: glyph comparison

</details>

<a id="ecma-35-invocation-ls3-invokes-g3-until-shift-in"></a>

## ✅ Using character slot G3 until switching back

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 until switching back on Native xterm in an isolated X11 window, enlarged (test scored)](pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/17/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--scored-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Using character slot G3 until switching back on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/18/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo-glyph-s1.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![Using character slot G3 until switching back on Native xterm in an isolated X11 window, enlarged (test demo)](pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/18/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test scored: before the test <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/17/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--scored-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/17/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--scored-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/17/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--scored-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/18/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/18/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/18/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *scored*: The cells the test wrote look exactly like this terminal's own ──q, pixel for pixel, and not like its qqq or its ───. The ──q was also checked against the pinned font.
- Test *demo*: The cells the test wrote look exactly like this terminal's own ──q, pixel for pixel, and not like its qqq or its ───. The ──q was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ls3-invokes-g3-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls3-invokes-g3-until-shift-in` · status draft · tests `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored` ✅, `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T174213Z-939d`, primary cold run of a paired acquisition, recorded 2026-11-28T17:42:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f46bfa3dc83745c552bdc3386078865628dc54eee85df561853895560db3de04.
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored`: Readback: glyph comparison
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo`: Readback: glyph comparison

</details>

<a id="ecma-35-invocation-ss3-invokes-g3-for-one-character"></a>

## ✅ Using character slot G3 for just one character

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 for just one character on Native xterm in an isolated X11 window, enlarged (test scored)](pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/19/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--scored-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Using character slot G3 for just one character on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/20/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo-glyph-s1.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![Using character slot G3 for just one character on Native xterm in an isolated X11 window, enlarged (test demo)](pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/20/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test scored: before the test <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/19/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--scored-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/19/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--scored-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/19/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--scored-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/20/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/20/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-11-28T174213Z-939d/run.lisp.evidence/2026-11-28T174213Z-939d/1/20/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *scored*: The cells the test wrote look exactly like this terminal's own ─qq, pixel for pixel, and not like its qqq or its ─── or its ──q. The ─qq was also checked against the pinned font.
- Test *demo*: The cells the test wrote look exactly like this terminal's own ─qq, pixel for pixel, and not like its qqq or its ─── or its ──q. The ─qq was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ss3-invokes-g3-for-one-character/README.md)

<sub>`ecma-35/invocation/ss3-invokes-g3-for-one-character` · status draft · tests `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored` ✅, `ecma-35/invocation/ss3-invokes-g3-for-one-character#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T174213Z-939d`, primary cold run of a paired acquisition, recorded 2026-11-28T17:42:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f46bfa3dc83745c552bdc3386078865628dc54eee85df561853895560db3de04.
- Note from test `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored`: Readback: glyph comparison
- Note from test `ecma-35/invocation/ss3-invokes-g3-for-one-character#demo`: Readback: glyph comparison

</details>

<a id="xterm-queries-da2-has-three-parameters"></a>

## ✅ Three numbers in xterm's model and version answer

A program can ask xterm which model it is imitating and which version it runs. xterm's answer contains three numbers. This checks the number of fields, not whether the model number proves that every feature of that model works.

**What you should see:** The page asks for model and version information. Expected shows ESC \[ &gt; followed by three numbers separated by semicolons and a final c. Observed shows the actual coded reply on row 7. The numbers may differ from the labels, but there must be exactly three.

![Three numbers in xterm's model and version answer on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/3/captures/xterm-queries-da2-has-three-parameters--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm/queries/da2-has-three-parameters/README.md)

<sub>`xterm/queries/da2-has-three-parameters` · status verified · tests `xterm/queries/da2-has-three-parameters#omitted` ✅, `xterm/queries/da2-has-three-parameters#zero` ✅, `xterm/queries/da2-has-three-parameters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-queries-da3-uses-zero-unit-id"></a>

## ✅ xterm's unit number is eight zeros

A physical terminal can have a factory identification number. xterm does not invent a unique serial number for this question: it answers with eight zeros. Programs must not use that answer to distinguish xterm windows.

**What you should see:** Expected shows ESC P ! | followed by eight zeros and ESC backslash. Observed on row 7 should show the same coded answer. A different unit number or no answer does not match xterm's documented policy.

![xterm's unit number is eight zeros on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/6/captures/xterm-queries-da3-uses-zero-unit-id--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm/queries/da3-uses-zero-unit-id/README.md)

<sub>`xterm/queries/da3-uses-zero-unit-id` · status verified · tests `xterm/queries/da3-uses-zero-unit-id#omitted` ✅, `xterm/queries/da3-uses-zero-unit-id#zero` ✅, `xterm/queries/da3-uses-zero-unit-id#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-modes-xtsave-xtrestore-private-modes"></a>

## ✅ Saving terminal settings and putting them back later

A program can save the current value of particular terminal settings, change them for its own needs, and put the saved values back when it is done, without knowing what they were. For example, a program can save whether lines wrap at the right edge, switch wrapping off while it draws, and restore it afterwards.

**What you should see:** Wrapping at the right edge (setting 7) was on; it was saved, switched off and then restored. Asked afterwards, the terminal must answer "DECRQM says ?7 is set (1)" on the line "Terminal answered:", like the line "Correct answer:" above it. "reset (2)" means the saved value was not put back.

![Saving terminal settings and putting them back later on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/9/captures/xterm-modes-xtsave-xtrestore-private-modes--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm/modes/xtsave-xtrestore-private-modes/README.md)

<sub>`xterm/modes/xtsave-xtrestore-private-modes` · status Awaiting re-verification (recorded: verified) · tests `xterm/modes/xtsave-xtrestore-private-modes#restores-set` ✅, `xterm/modes/xtsave-xtrestore-private-modes#restores-reset` ✅, `xterm/modes/xtsave-xtrestore-private-modes#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-queries-xtsmgraphics-answers-in-same-form"></a>

## ✅ Asking how many colours are available for pictures

Terminals that can show pictures inside the text keep a set of colour slots for them. A program that wants to draw a picture can ask how many slots there are, or whether pictures are available at all, and a terminal that supports this question answers either way. A terminal with picture support built in but switched off still answers that pictures are unavailable.

**What you should see:** The terminal was asked how many colour slots it has for pictures. The line "Terminal answered:" must have the form of the line "Correct answer:" above it: ESC \[ ? 1 ;, a status number, and possibly ; and the number of slots, then S. Status 0 means success; xterm set up as a VT420, which has no picture support, answers ESC \[ ? 1 ; 3 S, status 3 meaning "not available". "(no answer)" means the terminal ignored the question.

![Asking how many colours are available for pictures on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/12/captures/xterm-queries-xtsmgraphics-answers-in-same-form--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm/queries/xtsmgraphics-answers-in-same-form/README.md)

<sub>`xterm/queries/xtsmgraphics-answers-in-same-form` · status Awaiting re-verification (recorded: verified) · tests `xterm/queries/xtsmgraphics-answers-in-same-form#colour-registers` ✅, `xterm/queries/xtsmgraphics-answers-in-same-form#sixel-geometry` ✅, `xterm/queries/xtsmgraphics-answers-in-same-form#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-queries-xtqallowed-lists-allowed-features"></a>

## ✅ Asking which risky features the user has allowed

Some terminal features, such as reading the clipboard or the window title, can be misused, so users can switch them off. A program can ask which of these feature groups are allowed instead of trying each and waiting for answers that never come.

**What you should see:** The terminal was asked which feature groups are allowed. The line "Terminal answered:" (it may run over several lines) must start ESC \] 6 0 ; and continue with names separated by commas, such as a l l o w W i n d o w O p s, ending with ESC \\. xterm set up for ttest allows six groups. "(no answer)" means the terminal does not support the question.

![Asking which risky features the user has allowed on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/15/captures/xterm-queries-xtqallowed-lists-allowed-features--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm/queries/xtqallowed-lists-allowed-features/README.md)

<sub>`xterm/queries/xtqallowed-lists-allowed-features` · status Awaiting re-verification (recorded: verified) · tests `xterm/queries/xtqallowed-lists-allowed-features#allowed` ✅, `xterm/queries/xtqallowed-lists-allowed-features#disallowed` ✅, `xterm/queries/xtqallowed-lists-allowed-features#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes"></a>

## ✅ Saving the text style and getting it back later

A program can save the current text style, such as bold or underlined, change it to write something, and then return to exactly the style it had, without having to remember what that style was. This helps when one piece of a program writes inside text styled by another, such as a status line inside a coloured prompt.

**What you should see:** Row 6 shows three words written one after another: "bold" in bold letters, then "underlined-reverse" still bold but also underlined and in reverse colours, then "bold-again" in bold only, because the style was saved before the middle word and restored after it. If "bold-again" is underlined or reversed, the saved style was not restored. Below, the terminal was asked for its current style after the restore; the line "Terminal answered:" must match the line "Correct answer:" above it.

![Saving the text style and getting it back later on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/18/captures/xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes/README.md)

<sub>`xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes` · status Awaiting re-verification (recorded: verified) · tests `xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes#push-all` ✅, `xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes#push-underline-only` ✅, `xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line"></a>

## ✅ Backspacing from the start of a line into the line above

When a long command wraps onto a second line, deleting characters with backspace must be able to go back up into the first line. With this setting on, backspacing from the first column moves the cursor to the end of the line above, so line editors in shells can erase across the wrap.

**What you should see:** Row 6 was filled with dots ending in a | in the last column, and an x after it wrapped to the start of row 7. Two backspaces were then sent and a # written. The # must have replaced the | at the end of row 6, with the cursor waiting there, and the x must still be at the start of row 7. If the # sits at the start of row 7 instead of the x, the backspace stopped at the edge.

![Backspacing from the start of a line into the line above on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/20/captures/xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line/README.md)

<sub>`xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line` · status Awaiting re-verification (recorded: verified) · tests `xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line#back-across-wrap` ✅, `xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Note from test `xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line#demo`: Readback: screen checksum (DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-normal-reports-press-release"></a>

## ✅ Reporting a mouse press and release

The terminal is asked to report clicks, then the left button is pressed and released at column 4, row 2. Two reports identify the press and release at that cell.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting a mouse press and release on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/22/captures/xterm-mouse-events-normal-reports-press-release--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/normal-reports-press-release/README.md)

<sub>`xterm-mouse/events/normal-reports-press-release` · status verified · tests `xterm-mouse/events/normal-reports-press-release#scored` ✅, `xterm-mouse/events/normal-reports-press-release#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-highlight-handshake-completes"></a>

## ✅ Finishing a mouse selection handshake

The left button is held at column 4, row 2 over a line of text. After its press report, the program supplies the allowed selection rows and starting point, then drags to column 6 before release. The final short selection report identifies column 6, row 2.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Finishing a mouse selection handshake on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/24/captures/xterm-mouse-events-highlight-handshake-completes--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/highlight-handshake-completes/README.md)

<sub>`xterm-mouse/events/highlight-handshake-completes` · status verified · tests `xterm-mouse/events/highlight-handshake-completes#scored` ✅, `xterm-mouse/events/highlight-handshake-completes#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-button-motion-requires-button"></a>

## ✅ Reporting motion only while a button is held

A move without a button produces no input. Holding the left button while moving one cell right produces a press, a motion report, and a release. The pointer is positioned before reporting is enabled.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting motion only while a button is held on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/26/captures/xterm-mouse-events-button-motion-requires-button--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/button-motion-requires-button/README.md)

<sub>`xterm-mouse/events/button-motion-requires-button` · status verified · tests `xterm-mouse/events/button-motion-requires-button#scored` ✅, `xterm-mouse/events/button-motion-requires-button#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-any-motion-reports-movement"></a>

## ✅ Reporting motion without a held button

After positioning the pointer, the terminal is asked for all motion events. Moving one cell right with no button held reports the new cell, column 5, row 2.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting motion without a held button on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/28/captures/xterm-mouse-events-any-motion-reports-movement--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/any-motion-reports-movement/README.md)

<sub>`xterm-mouse/events/any-motion-reports-movement` · status verified · tests `xterm-mouse/events/any-motion-reports-movement#scored` ✅, `xterm-mouse/events/any-motion-reports-movement#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-utf8-encodes-coordinates"></a>

## ✅ Encoding a distant mouse column as UTF-8

The window is widened to 120 columns. Clicking column 100, row 2 reports its column plus 32 as the two UTF-8 bytes 0xC2 0x84, for both press and release.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Encoding a distant mouse column as UTF-8 on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/30/captures/xterm-mouse-events-utf8-encodes-coordinates--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/utf8-encodes-coordinates/README.md)

<sub>`xterm-mouse/events/utf8-encodes-coordinates` · status verified · tests `xterm-mouse/events/utf8-encodes-coordinates#scored` ✅, `xterm-mouse/events/utf8-encodes-coordinates#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-sgr-encodes-press-release"></a>

## ✅ Distinguishing mouse press from release

A left click at column 4, row 2 uses decimal coordinates. The press ends with uppercase M and the release with lowercase m, both identifying the left button as zero.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Distinguishing mouse press from release on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/32/captures/xterm-mouse-events-sgr-encodes-press-release--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/sgr-encodes-press-release/README.md)

<sub>`xterm-mouse/events/sgr-encodes-press-release` · status verified · tests `xterm-mouse/events/sgr-encodes-press-release#scored` ✅, `xterm-mouse/events/sgr-encodes-press-release#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-urxvt-encodes-coordinates"></a>

## ✅ Writing mouse coordinates as decimal numbers

A left click at column 4, row 2 produces decimal button values 32 for press and 35 for release, followed by the column and row. This spelling originated in rxvt-unicode; xterm is an adoption cross-check.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Writing mouse coordinates as decimal numbers on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/34/captures/xterm-mouse-events-urxvt-encodes-coordinates--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/urxvt-encodes-coordinates/README.md)

<sub>`xterm-mouse/events/urxvt-encodes-coordinates` · status verified · tests `xterm-mouse/events/urxvt-encodes-coordinates#scored` ✅, `xterm-mouse/events/urxvt-encodes-coordinates#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-sgr-pixel-uses-text-pixels"></a>

## ✅ Reporting mouse position in pixels

The left button is clicked at pixel x=20, y=12 relative to the text area. The reports use one-based pixel coordinates 21 and 13, rather than character cell positions.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting mouse position in pixels on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/36/captures/xterm-mouse-events-sgr-pixel-uses-text-pixels--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/sgr-pixel-uses-text-pixels/README.md)

<sub>`xterm-mouse/events/sgr-pixel-uses-text-pixels` · status verified · tests `xterm-mouse/events/sgr-pixel-uses-text-pixels#scored` ✅, `xterm-mouse/events/sgr-pixel-uses-text-pixels#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-focus-reports-transitions"></a>

## ✅ Reporting when the window loses and regains focus

With mouse tracking disabled and focus notifications enabled independently, moving focus away reports ESC \[ O and bringing it back reports ESC \[ I.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting when the window loses and regains focus on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/38/captures/xterm-mouse-events-focus-reports-transitions--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/focus-reports-transitions/README.md)

<sub>`xterm-mouse/events/focus-reports-transitions` · status verified · tests `xterm-mouse/events/focus-reports-transitions#scored` ✅, `xterm-mouse/events/focus-reports-transitions#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-modes-mouse-tracking-modes-are-stored"></a>

## ✅ Turning mouse reporting on and off

Programs such as editors, file managers and tmux ask the terminal to report mouse clicks and movement so the mouse can be used inside them. They switch reporting on when they start and off when they exit; if the terminal does not keep track of the switch, clicks either never reach the program or keep arriving as garbage after it has gone.

**What you should see:** Mouse reporting of clicks (mode 1000) was switched on and the terminal was asked whether it is on. The line "Terminal answered:" must read "DECRQM says ?1000 is set (1)", like the line "Correct answer:" above it: the terminal's own report that the setting is on. "reset (2)" means the switch was ignored, "not recognised (0)" means the terminal has no such setting, and "(no answer)" means it cannot report settings at all.

![Turning mouse reporting on and off on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/42/captures/xterm-mouse-modes-mouse-tracking-modes-are-stored--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/modes/mouse-tracking-modes-are-stored/README.md)

<sub>`xterm-mouse/modes/mouse-tracking-modes-are-stored` · status Awaiting re-verification (recorded: verified) · tests `xterm-mouse/modes/mouse-tracking-modes-are-stored#button-tracking` ✅, `xterm-mouse/modes/mouse-tracking-modes-are-stored#button-motion` ✅, `xterm-mouse/modes/mouse-tracking-modes-are-stored#any-motion` ✅, `xterm-mouse/modes/mouse-tracking-modes-are-stored#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-modes-mouse-protocols-are-mutually-exclusive"></a>

## ✅ Only one kind of mouse reporting at a time

There are several kinds of mouse reporting: clicks only, clicks and dragging, or every movement. A terminal uses one of them at a time, so switching on a new kind switches off the old one. A program that changes its mind about which kind it wants, or two programs in a row with different wishes, then get exactly what they asked for last.

**What you should see:** Reporting of clicks (setting 1000) was switched on, then reporting of clicks and dragging (setting 1002). The terminal was asked about both. For 1000 the line "Terminal answered:" must read "DECRQM says ?1000 is reset (2)" (switched off by the newer choice), and for 1002 "DECRQM says ?1002 is set (1)", each like the "Correct answer:" line above it. "set (1)" for 1000 means the terminal keeps both kinds on at once.

![Only one kind of mouse reporting at a time on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/45/captures/xterm-mouse-modes-mouse-protocols-are-mutually-exclusive--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/modes/mouse-protocols-are-mutually-exclusive/README.md)

<sub>`xterm-mouse/modes/mouse-protocols-are-mutually-exclusive` · status Awaiting re-verification (recorded: verified) · tests `xterm-mouse/modes/mouse-protocols-are-mutually-exclusive#button-then-motion` ✅, `xterm-mouse/modes/mouse-protocols-are-mutually-exclusive#motion-then-any` ✅, `xterm-mouse/modes/mouse-protocols-are-mutually-exclusive#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-modes-mouse-encodings-are-mutually-exclusive"></a>

## ✅ Choosing how mouse reports are spelled

Mouse reports can be spelled in several ways; the modern one (called SGR) works on any screen size, while older ones break on wide screens. A program picks one spelling, and picking another replaces it, so the terminal never mixes two spellings that the program would misread.

**What you should see:** The modern spelling (setting 1006) was chosen and the terminal asked about it: the first "Terminal answered:" line must read "DECRQM says ?1006 is set (1)". Then another spelling (setting 1015) was chosen and the terminal asked about 1006 again: the second line must read "DECRQM says ?1006 is reset (2)". Each must match the "Correct answer:" line above it; "set (1)" on the second means the terminal keeps two spellings on at once.

![Choosing how mouse reports are spelled on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/48/captures/xterm-mouse-modes-mouse-encodings-are-mutually-exclusive--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/modes/mouse-encodings-are-mutually-exclusive/README.md)

<sub>`xterm-mouse/modes/mouse-encodings-are-mutually-exclusive` · status Awaiting re-verification (recorded: verified) · tests `xterm-mouse/modes/mouse-encodings-are-mutually-exclusive#sgr-stored` ✅, `xterm-mouse/modes/mouse-encodings-are-mutually-exclusive#urxvt-replaces-sgr` ✅, `xterm-mouse/modes/mouse-encodings-are-mutually-exclusive#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-modes-focus-event-mode-is-stored"></a>

## ✅ Asking to be told when the window gains or loses focus

A program can ask the terminal to tell it when the user switches to or away from the terminal window. Editors use this to reload files changed elsewhere, and to stop a blinking cursor while the window is in the background. The program switches the setting on when it starts and off when it exits.

**What you should see:** Focus reports (setting 1004) were switched on, then the terminal was asked whether they are on. The line "Terminal answered:" must read "DECRQM says ?1004 is set (1)", like the line "Correct answer:" above it. "reset (2)" means the switch was ignored, "not recognised (0)" that the terminal has no such setting.

![Asking to be told when the window gains or loses focus on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/50/captures/xterm-mouse-modes-focus-event-mode-is-stored--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/modes/focus-event-mode-is-stored/README.md)

<sub>`xterm-mouse/modes/focus-event-mode-is-stored` · status Awaiting re-verification (recorded: verified) · tests `xterm-mouse/modes/focus-event-mode-is-stored#stored` ✅, `xterm-mouse/modes/focus-event-mode-is-stored#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-modified-keys-encoding-modify-other-keys-level-one"></a>

## ✅ Spelling out Control-1

The program selects xterm keyboard level 1 and its usual report format. Holding Control while tapping 1 sends a report containing 49 for the digit and 5 for Control. Holding Control while tapping Space still sends its familiar invisible zero byte, shown as 0x00. The two comparisons demonstrate which combinations level 1 changes. This is xterm modifyOtherKeys, not the kitty keyboard protocol.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Spelling out Control-1 on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/52/captures/xterm-modified-keys-encoding-modify-other-keys-level-one--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-modified-keys/encoding/modify-other-keys-level-one/README.md)

<sub>`xterm-modified-keys/encoding/modify-other-keys-level-one` · status verified · tests `xterm-modified-keys/encoding/modify-other-keys-level-one#scored` ✅, `xterm-modified-keys/encoding/modify-other-keys-level-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-modified-keys-encoding-modify-other-keys-level-two"></a>

## ✅ Telling Control-Space apart from a zero byte

The program selects xterm keyboard level 2 and its usual report format. Holding Control while tapping Space now sends a report containing 32 for Space and 5 for Control, instead of its usual invisible zero byte. The screen compares that report with the bytes actually received. This is xterm modifyOtherKeys, not the kitty keyboard protocol.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Telling Control-Space apart from a zero byte on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/54/captures/xterm-modified-keys-encoding-modify-other-keys-level-two--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-modified-keys/encoding/modify-other-keys-level-two/README.md)

<sub>`xterm-modified-keys/encoding/modify-other-keys-level-two` · status verified · tests `xterm-modified-keys/encoding/modify-other-keys-level-two#scored` ✅, `xterm-modified-keys/encoding/modify-other-keys-level-two#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-modified-keys-encoding-format-other-keys-selects-csi-u"></a>

## ✅ Changing the spelling of Control-1

The program selects xterm keyboard level 1 and its alternate report format. Holding Control while tapping 1 sends a report containing 49 for the digit, then 5 for Control, ending in lowercase u. The screen compares that spelling with the bytes actually received. This is xterm formatOtherKeys, not the kitty keyboard protocol.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Changing the spelling of Control-1 on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/56/captures/xterm-modified-keys-encoding-format-other-keys-selects-csi-u--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-modified-keys/encoding/format-other-keys-selects-csi-u/README.md)

<sub>`xterm-modified-keys/encoding/format-other-keys-selects-csi-u` · status verified · tests `xterm-modified-keys/encoding/format-other-keys-selects-csi-u#scored` ✅, `xterm-modified-keys/encoding/format-other-keys-selects-csi-u#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys"></a>

## ✅ Asking the keyboard to report Ctrl and Alt combinations in full

Ordinarily a terminal cannot tell a program about some key combinations, such as Ctrl together with a digit or Ctrl+Shift+a letter. A program like an editor can switch on an extended keyboard setting that spells such combinations out, ask the terminal whether the setting is on, and switch it back to the default when it exits.

**What you should see:** The extended keyboard setting (number 4) was set to level 2 and the terminal was asked for it: the first "Terminal answered:" line must read ESC \[ &gt; 4 ; 2 m. Then the setting was returned to its default and asked for again: the second line must read ESC \[ &gt; 4 ; 0 m. Each must match the "Correct answer:" line above it. A 0 in the first answer means the setting was ignored; "(no answer)" means the terminal cannot report it.

![Asking the keyboard to report Ctrl and Alt combinations in full on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/59/captures/xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys/README.md)

<sub>`xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys` · status Awaiting re-verification (recorded: verified) · tests `xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys#set-and-query` ✅, `xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys#reset-to-initial` ✅, `xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss"></a>

## ✅ Asking for the keyboard setting through the general settings report

Besides its own question for the extended keyboard setting, xterm also answers it through the general "report a setting" mechanism that DEC terminals use for their own settings. Programs that already use that mechanism can read the keyboard setting the same way.

**What you should see:** The extended keyboard setting (number 4) was set to level 2, then requested through the general settings report. The line "Terminal answered:" must read DECRQSS "&gt;4m" answered "&gt;4;2m" (flag 1), like the line "Correct answer:" above it. "answered nothing" means the terminal does not know this setting; "(no answer)" means it does not answer settings reports at all.

![Asking for the keyboard setting through the general settings report on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/61/captures/xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss/README.md)

<sub>`xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss` · status Awaiting re-verification (recorded: verified) · tests `xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss#reported` ✅, `xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="bracketed-paste-events-paste-wraps-when-enabled"></a>

## ✅ Marking pasted text

A real clipboard paste inserts two leading spaces, paste me, and two trailing spaces. Paste mode adds an opening and closing marker around that exact interior.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Marking pasted text on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/63/captures/bracketed-paste-events-paste-wraps-when-enabled--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/bracketed-paste/events/paste-wraps-when-enabled/README.md)

<sub>`bracketed-paste/events/paste-wraps-when-enabled` · status verified · tests `bracketed-paste/events/paste-wraps-when-enabled#scored` ✅, `bracketed-paste/events/paste-wraps-when-enabled#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="bracketed-paste-events-paste-unwrapped-when-disabled"></a>

## ✅ Leaving pasted text unmarked

A real clipboard paste inserts two leading spaces, paste me, and two trailing spaces. With paste mode off, only that exact interior is sent, without markers.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Leaving pasted text unmarked on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/65/captures/bracketed-paste-events-paste-unwrapped-when-disabled--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/bracketed-paste/events/paste-unwrapped-when-disabled/README.md)

<sub>`bracketed-paste/events/paste-unwrapped-when-disabled` · status verified · tests `bracketed-paste/events/paste-unwrapped-when-disabled#scored` ✅, `bracketed-paste/events/paste-unwrapped-when-disabled#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="bracketed-paste-modes-bracketed-paste-mode-is-stored"></a>

## ✅ Asking to have pasted text marked as pasted

Shells and editors can ask the terminal to mark text that is pasted, as opposed to typed, with an invisible code before and after it. The program can then insert pasted text as it is, instead of running each pasted line as a command or re-indenting it. Programs switch this on when they start and off when they exit.

**What you should see:** Marking of pasted text (setting 2004) was switched on, then the terminal was asked whether it is on. The line "Terminal answered:" must read "DECRQM says ?2004 is set (1)", like the line "Correct answer:" above it. "reset (2)" means the switch was ignored, "not recognised (0)" that the terminal has no such setting, and "(no answer)" that it cannot report settings at all.

![Asking to have pasted text marked as pasted on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/67/captures/bracketed-paste-modes-bracketed-paste-mode-is-stored--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/bracketed-paste/modes/bracketed-paste-mode-is-stored/README.md)

<sub>`bracketed-paste/modes/bracketed-paste-mode-is-stored` · status Awaiting re-verification (recorded: verified) · tests `bracketed-paste/modes/bracketed-paste-mode-is-stored#stored` ✅, `bracketed-paste/modes/bracketed-paste-mode-is-stored#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection"></a>

## ✅ Copying to the clipboard from a program, and reading it back

A program running in the terminal, even on another computer over ssh, can put text on the desktop's clipboard by sending it through the terminal, so that copying in a remote editor lands in the local clipboard. A program can also ask what is on the clipboard. Because this lets programs read the clipboard, many terminals switch the reading half off by default.

**What you should see:** The word ttest was put on the clipboard (sent as dHRlc3Q=, its base64 spelling), then the terminal was asked what the clipboard holds. The line "Terminal answered:" must read ESC \] 5 2 ; c ; d H R l c 3 Q = ESC \\, like the line "Correct answer:" above it. Other letters after c ; mean the clipboard holds something else; "(no answer)" means the terminal does not let programs read the clipboard, so the copy could not be checked.

![Copying to the clipboard from a program, and reading it back on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/70/captures/osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection/README.md)

<sub>`osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection` · status Awaiting re-verification (recorded: verified) · tests `osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection#clipboard` ✅, `osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection#primary` ✅, `osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-color-control-colour-osc-four-reports-palette-colour"></a>

## ✅ Asking what colour a palette entry really is

The basic colours that programs ask for by number, such as "red", look different on every terminal, because each has its own palette and users change it. A program can ask what colour an entry really is, for example to pick text colours that stay readable, or to save the palette before changing it and put it back later.

**What you should see:** The terminal was asked what colour entry 1 of its palette is (the colour programs get when they ask for red). The line "Terminal answered:" must start like the line "Correct answer:" above it, ESC \] 4 ; 1 ; r g b :, followed by three groups of hexadecimal digits for red, green and blue, and end with ESC \\. xterm's default red is c d c d / 0 0 0 0 / 0 0 0 0; other terminals have other reds. "(no answer)" means the terminal does not tell.

![Asking what colour a palette entry really is on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/74/captures/xterm-color-control-colour-osc-four-reports-palette-colour--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-color-control/colour/osc-four-reports-palette-colour/README.md)

<sub>`xterm-color-control/colour/osc-four-reports-palette-colour` · status Awaiting re-verification (recorded: verified) · tests `xterm-color-control/colour/osc-four-reports-palette-colour#colour-one` ✅, `xterm-color-control/colour/osc-four-reports-palette-colour#bel-terminator` ✅, `xterm-color-control/colour/osc-four-reports-palette-colour#colour-two-hundred` ✅, `xterm-color-control/colour/osc-four-reports-palette-colour#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-color-control-colour-osc-four-sets-palette-colour"></a>

## ✅ Changing a colour of the terminal's palette

A program can redefine a colour of the terminal's palette, for example so that "red" becomes a softer shade that suits its theme. Everything shown in that colour changes at once, including text already on the screen. Colour-scheme tools and some editors do this, and put the palette back when they finish.

**What you should see:** The sentence on row 6 was written in palette colour 1, normally red, and colour 1 was then changed to a medium blue. The sentence must now be blue, not red. Below, the terminal was asked for colour 1; the line "Terminal answered:" must read ESC \] 4 ; 1 ; r g b : 0 0 0 0 / 8 0 8 0 / f f f f ESC \\, like the line "Correct answer:" above it. Red text, or an answer with other digits, means the colour was not changed.

![Changing a colour of the terminal's palette on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/77/captures/xterm-color-control-colour-osc-four-sets-palette-colour--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-color-control/colour/osc-four-sets-palette-colour/README.md)

<sub>`xterm-color-control/colour/osc-four-sets-palette-colour` · status Awaiting re-verification (recorded: verified) · tests `xterm-color-control/colour/osc-four-sets-palette-colour#hash-form` ✅, `xterm-color-control/colour/osc-four-sets-palette-colour#rgb-form` ✅, `xterm-color-control/colour/osc-four-sets-palette-colour#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-color-control-colour-osc-ten-eleven-set-default-colours"></a>

## ✅ Changing the terminal's own text and background colours

Apart from the numbered palette, a terminal has a default text colour and a default background, the colours of ordinary uncoloured text. A program can change them, which recolours the whole window at once, and can ask for them; editors ask for the background to decide whether a light or a dark colour theme will be readable.

**What you should see:** The default text colour was changed to yellow and the default background to dark navy blue, so the whole window must show yellow text on navy. Below, the terminal was asked for both; the two "Terminal answered:" lines must read ESC \] 1 0 ; r g b : f f f f / f f f f / 0 0 0 0 ESC \\ and ESC \] 1 1 ; r g b : 0 0 0 0 / 0 0 0 0 / 8 0 8 0 ESC \\, each like the "Correct answer:" line above it. The terminal's usual colours, or other digits, mean the change was ignored.

![Changing the terminal's own text and background colours on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/80/captures/xterm-color-control-colour-osc-ten-eleven-set-default-colours--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-color-control/colour/osc-ten-eleven-set-default-colours/README.md)

<sub>`xterm-color-control/colour/osc-ten-eleven-set-default-colours` · status Awaiting re-verification (recorded: verified) · tests `xterm-color-control/colour/osc-ten-eleven-set-default-colours#foreground` ✅, `xterm-color-control/colour/osc-ten-eleven-set-default-colours#background` ✅, `xterm-color-control/colour/osc-ten-eleven-set-default-colours#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour"></a>

## ✅ Picking text and background colours from a 256-colour palette

The original colour codes offer only eight colours. Most terminals also have a palette of 256 colours that a program can pick from by number, for text and for the background behind it. Editors, prompts and listing programs use it for their colour themes.

**What you should see:** Three blocks are coloured from the 256-colour palette: bright red (colour 196) on row 5, deep blue (21) on row 6 and green (46) on row 7, each after a label saying which colour to expect. A missing, grey or wrongly coloured block means the colour number was not understood. Below, the terminal was asked for its current text colour after choosing colour 196; the line "Terminal answered:" must match the line "Correct answer:" above it.

![Picking text and background colours from a 256-colour palette on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/83/captures/xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour/README.md)

<sub>`xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour` · status Awaiting re-verification (recorded: verified) · tests `xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour#indexed-foreground` ✅, `xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour#indexed-background` ✅, `xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour"></a>

## ✅ Picking any colour by its red, green and blue amounts

Beyond a palette of fixed colours, a program can ask for any of about sixteen million colours by giving the amounts of red, green and blue, each from 0 to 255. Modern colour themes and image previews in the terminal rely on this. This spelling, with semicolons between the numbers, is the one most programs send.

**What you should see:** Three blocks are painted with colours given as red, green and blue amounts: orange on row 5, teal on row 6 and purple on row 7, each after a label naming the colour. A missing or grey block, or one in a clearly different colour, means the amounts were not understood. Below, the terminal was asked for its current text colour after choosing orange; the line "Terminal answered:" must match the line "Correct answer:" above it (the colons in the answer are another spelling of the same colour).

![Picking any colour by its red, green and blue amounts on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/86/captures/xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour/README.md)

<sub>`xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour` · status Awaiting re-verification (recorded: verified-provisional) · tests `xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour#direct-foreground` ✅, `xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour#direct-background` ✅, `xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours"></a>

## ✅ Picking colours with the standard colon spelling

The international standard that defines the extended colour codes separates their numbers with colons rather than semicolons, so that a terminal can never mistake a colour amount for a separate style code. Newer programs send this spelling, and a terminal that does not understand it shows their text in the wrong colours or with stray styles.

**What you should see:** Three blocks are painted with colours given in the colon spelling: orange from the palette (colour 208) on row 5, sky blue by red, green and blue amounts on row 6, and the same sky blue with the optional colour-space number on row 7. A missing, grey or wrongly coloured block means that spelling was not understood. Below, the terminal was asked for its current text colour after choosing palette colour 100 in the colon spelling; the line "Terminal answered:" must match the line "Correct answer:" above it.

![Picking colours with the standard colon spelling on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/90/captures/xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours/README.md)

<sub>`xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours` · status Awaiting re-verification (recorded: verified) · tests `xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours#indexed-colon` ✅, `xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours#direct-empty-colour-space` ✅, `xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours#direct-colour-space-zero` ✅, `xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor"></a>

## ✅ Coming back from a full-screen program with the cursor where it was

Full-screen programs such as editors and pagers switch to a separate, second screen while they run and switch back when they exit. The switch remembers where the cursor was, so after the program quits the cursor is back at the end of the shell's text, ready for the next command.

**What you should see:** The cursor was put between the brackets on row 8, then the terminal switched to the second screen, moved the cursor elsewhere and switched back. The cursor must be resting between the brackets again, and all the text must be on screen as it was drawn. A cursor somewhere else means the position was not remembered.

![Coming back from a full-screen program with the cursor where it was on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/92/captures/xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor/README.md)

<sub>`xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor` · status Awaiting re-verification (recorded: verified) · tests `xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor#cursor-returns` ✅, `xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry"></a>

## ✅ A full-screen program starts on an empty second screen

When a full-screen program switches to the second screen, that screen is wiped first. The program starts from a blank page instead of seeing leftovers from the last program that used the second screen, and the shell's text stays safe on the first screen.

**What you should see:** The picture shows the second screen. Only the title and the explanation are on it; rows 6 and 8 are empty. Text there was written earlier on the second screen (row 6) and on the first screen (row 8) and says what went wrong if it is visible: row 6 means the second screen was not wiped, row 8 means the terminal did not switch screens at all.

![A full-screen program starts on an empty second screen on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/94/captures/xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry/README.md)

<sub>`xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry` · status Awaiting re-verification (recorded: verified) · tests `xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry#stale-text-cleared` ✅, `xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Note from test `xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry#stale-text-cleared`: Readback: screen checksum (DECRQCRA)
- Note from test `xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry#demo`: Readback: screen checksum (DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit"></a>

## ✅ The shell's text comes back after a full-screen program exits

While a full-screen program such as an editor runs on the second screen, the shell's text is kept safe on the first. When the program exits, the terminal switches back and the shell's earlier output reappears exactly as it was, instead of the editor's last screen.

**What you should see:** Row 6 reads "Normal screen text: this line must be back after the switch." The terminal switched to the second screen, filled rows 6 to 10 with a warning there, and switched back, so no warning about the second screen is visible. A visible warning means the terminal did not switch back, or never had a second screen and wrote over the first.

![The shell's text comes back after a full-screen program exits on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/97/captures/xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit/README.md)

<sub>`xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit` · status Awaiting re-verification (recorded: verified) · tests `xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit#contents-return` ✅, `xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit#mode-reported` ✅, `xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Note from test `xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit#contents-return`: Readback: screen checksum (DECRQCRA)
- Note from test `xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit#demo`: Readback: screen checksum (DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit"></a>

## ✅ Leaving the second screen wipes it behind you

One of the ways to switch to the second screen wipes it on the way out. Whatever a program left there is gone, so the next program that shows the second screen without wiping it first does not reveal the last program's text.

**What you should see:** The picture shows the second screen. A line was written on row 8 of the second screen and the terminal then left it with the wiping switch; now the second screen is shown again without wiping. Only the title and explanation should be visible: if row 8 says "If you can read this line, leaving the second screen did not wipe it", the wipe did not happen.

![Leaving the second screen wipes it behind you on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/99/captures/xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit/README.md)

<sub>`xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit` · status Awaiting re-verification (recorded: verified) · tests `xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit#left-empty` ✅, `xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Note from test `xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit#left-empty`: Readback: screen checksum (DECRQCRA)
- Note from test `xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit#demo`: Readback: screen checksum (DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor"></a>

## ✅ Remembering the cursor position with the screen-switching codes

Some terminal descriptions save and restore the cursor with the same family of codes that switch screens, but without switching. The terminal remembers where the cursor was and puts it back when told, so a program can draw elsewhere and return.

**What you should see:** The cursor was put between the brackets on row 8 and its position remembered; it was then moved elsewhere and told to return. The cursor must be resting between the brackets. A cursor somewhere else means the position was not remembered or not restored.

![Remembering the cursor position with the screen-switching codes on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/101/captures/xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor/README.md)

<sub>`xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor` · status Awaiting re-verification (recorded: verified) · tests `xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor#cursor-returns` ✅, `xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-title-title-osc-two-sets-window-title"></a>

## ✅ Setting the window title

A program can give the terminal window a title, the text the desktop shows in the window's title bar and task list. Shells put the current directory or command there and editors the name of the file being edited. The terminal can also be asked what the title is, which is how ttest checks that the title was set.

**What you should see:** The window title was set to ttest-title and the terminal was then asked what its title is. The line "Terminal answered:" must read ESC \] l t t e s t - t i t l e ESC \\, like the line "Correct answer:" above it: the small letter l marks a window title. Another title means it was not set; "(no answer)" means the terminal does not report its title, so the setting could not be checked.

![Setting the window title on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/103/captures/xterm-title-title-osc-two-sets-window-title--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-title/title/osc-two-sets-window-title/README.md)

<sub>`xterm-title/title/osc-two-sets-window-title` · status Awaiting re-verification (recorded: verified-provisional) · tests `xterm-title/title/osc-two-sets-window-title#reported` ✅, `xterm-title/title/osc-two-sets-window-title#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-title-title-osc-zero-sets-title-and-icon-label"></a>

## ✅ Setting the window title and the icon name together

Besides the window title, a terminal keeps a second, shorter name for when the window is shown as an icon or in a task list. The most common way programs set a title sets both names at once, and shells use it on every prompt, so a terminal that sets only one of them shows stale text in the other place.

**What you should see:** Both names were set to ttest-both in one go, then the terminal was asked for each. For the icon name the line "Terminal answered:" must read ESC \] L t t e s t - b o t h ESC \\ (capital L), and for the window title ESC \] l t t e s t - b o t h ESC \\ (small l), each matching the "Correct answer:" line above it. A different name on either line means only one of the two was set; "(no answer)" means the terminal does not report the name.

![Setting the window title and the icon name together on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/106/captures/xterm-title-title-osc-zero-sets-title-and-icon-label--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-title/title/osc-zero-sets-title-and-icon-label/README.md)

<sub>`xterm-title/title/osc-zero-sets-title-and-icon-label` · status Awaiting re-verification (recorded: verified-provisional) · tests `xterm-title/title/osc-zero-sets-title-and-icon-label#icon-label` ✅, `xterm-title/title/osc-zero-sets-title-and-icon-label#window-title` ✅, `xterm-title/title/osc-zero-sets-title-and-icon-label#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-title-title-title-stack-push-and-pop"></a>

## ✅ Saving the window title and putting it back later

A program that changes the window title, such as an editor showing the file name, can first save the title the shell had set and put it back when it exits. Without this the window keeps showing the editor's title after the editor has gone.

**What you should see:** The title was set to ttest-first and saved, then changed to ttest-second, then the saved one was put back. Asked in between, the terminal must answer ESC \] l t t e s t - s e c o n d ESC \\; asked at the end, ESC \] l t t e s t - f i r s t ESC \\. Each "Terminal answered:" line must match the "Correct answer:" line above it. If the last answer still says ttest-second, the saved title was not put back; "(no answer)" means the terminal does not report its title.

![Saving the window title and putting it back later on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/108/captures/xterm-title-title-title-stack-push-and-pop--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-title/title/title-stack-push-and-pop/README.md)

<sub>`xterm-title/title/title-stack-push-and-pop` · status Awaiting re-verification (recorded: verified) · tests `xterm-title/title/title-stack-push-and-pop#pop-restores` ✅, `xterm-title/title/title-stack-push-and-pop#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-title-title-xtsmtitle-reports-title-in-hexadecimal"></a>

## ✅ Getting the window title back as hexadecimal digits

A window title can contain characters that would confuse a program reading the terminal's reply, or that a shell script cannot handle. A program can therefore ask the terminal to spell the title as hexadecimal digits when it reports it, and switch that off again afterwards.

**What you should see:** The title was set to abc. With the hexadecimal setting on, asking for the title must give ESC \] l 6 1 6 2 6 3 ESC \\ (61, 62 and 63 are the codes of a, b and c); with it off again, ESC \] l a b c ESC \\. Each "Terminal answered:" line must match the "Correct answer:" line above it. Plain abc in the first answer means the setting was ignored; "(no answer)" means the terminal does not report its title.

![Getting the window title back as hexadecimal digits on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/111/captures/xterm-title-title-xtsmtitle-reports-title-in-hexadecimal--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-title/title/xtsmtitle-reports-title-in-hexadecimal/README.md)

<sub>`xterm-title/title/xtsmtitle-reports-title-in-hexadecimal` · status Awaiting re-verification (recorded: verified) · tests `xterm-title/title/xtsmtitle-reports-title-in-hexadecimal#hex-report` ✅, `xterm-title/title/xtsmtitle-reports-title-in-hexadecimal#status-report` ✅, `xterm-title/title/xtsmtitle-reports-title-in-hexadecimal#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-queries-checksum-xtchecksum-bit-one-stops-negation"></a>

## ✅ Switching how the screen checksum is worked out

A terminal can add up the character codes in a rectangle of the screen and report the total, a checksum that test programs use to check what is on the screen. By default xterm reports the total turned negative, as DEC's VT420 did; a program can ask for the plain total instead and switch back afterwards. Programs that compare checksums across terminals need to know which way the total is reported.

**What you should see:** An A was written on row 15 and the terminal was asked three times for the checksum of that one cell. First the default, which must read ESC P 1 ! ~ F F B F ESC \\ (the negative total); then, after switching to the plain total, ESC P 2 ! ~ 0 0 4 1 ESC \\ (41 is the code of A); then, after switching back, ESC P 3 ! ~ F F B F ESC \\ again. Each "Terminal answered:" line must match the "Correct answer:" line above it. The same number in all three answers means the switch did nothing; "(no answer)" means the terminal does not report checksums at all.

![Switching how the screen checksum is worked out on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/113/captures/xterm-queries-checksum-xtchecksum-bit-one-stops-negation--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-queries/checksum/xtchecksum-bit-one-stops-negation/README.md)

<sub>`xterm-queries/checksum/xtchecksum-bit-one-stops-negation` · status Awaiting re-verification (recorded: verified) · tests `xterm-queries/checksum/xtchecksum-bit-one-stops-negation#plain-total` ✅, `xterm-queries/checksum/xtchecksum-bit-one-stops-negation#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-queries-queries-xtversion-reports-name-and-version"></a>

## ✅ Asking the terminal for its name and version

A program can ask the terminal which program it is and which version it runs, and the terminal answers with a short coded reply that spells out its name, for example XTerm(412). Editors and terminal libraries use the answer to switch features on or to work around a bug in one particular version, which the older device-identification replies cannot tell apart.

**What you should see:** The terminal was asked for its name and version. The line "Terminal answered:" shows the reply character by character: it starts with ESC P &gt; |, then comes the terminal's name and version, and it ends with ESC \\. xterm 412 answers ESC P &gt; | X T e r m ( 4 1 2 ) ESC \\, the same as the line "Correct answer:" above it. Another terminal names itself instead, but the reply must still start with ESC P &gt; | and end with ESC \\. "(no answer)" means the terminal does not support the question.

![Asking the terminal for its name and version on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/116/captures/xterm-queries-queries-xtversion-reports-name-and-version--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-queries/queries/xtversion-reports-name-and-version/README.md)

<sub>`xterm-queries/queries/xtversion-reports-name-and-version` · status Awaiting re-verification (recorded: verified) · tests `xterm-queries/queries/xtversion-reports-name-and-version#no-parameter` ✅, `xterm-queries/queries/xtversion-reports-name-and-version#zero-parameter` ✅, `xterm-queries/queries/xtversion-reports-name-and-version#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-queries-queries-xtgettcap-answers-known-capability"></a>

## ✅ Asking the terminal for one of its capabilities by name

Instead of trusting a database of terminal descriptions that may be out of date, a program can ask the terminal itself about a capability, such as how many colours it can show. The terminal answers with the capability's name and its value, both spelled as hexadecimal digits. Editors such as vim use this to learn what the terminal really supports.

**What you should see:** The terminal was asked how many colours it has (the capability Co, sent as the hexadecimal digits 4 3 6 f). The line "Terminal answered:" must start like the line "Correct answer:" above it: ESC P 1 + r, the name 4 3 6 f again, then =. After the = comes the number of colours in hexadecimal digits; xterm with 256 colours sends 3 2 3 5 3 6, the digits of "256", and the reply ends with ESC \\. A reply starting ESC P 0 + r means the terminal claims not to know the name; "(no answer)" means it does not support the question.

![Asking the terminal for one of its capabilities by name on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/119/captures/xterm-queries-queries-xtgettcap-answers-known-capability--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-queries/queries/xtgettcap-answers-known-capability/README.md)

<sub>`xterm-queries/queries/xtgettcap-answers-known-capability` · status Awaiting re-verification (recorded: verified) · tests `xterm-queries/queries/xtgettcap-answers-known-capability#colours` ✅, `xterm-queries/queries/xtgettcap-answers-known-capability#terminal-name` ✅, `xterm-queries/queries/xtgettcap-answers-known-capability#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-queries-queries-xtgettcap-rejects-unknown-capability"></a>

## ✅ Being told plainly that a capability is unknown

When a program asks the terminal about a capability it does not know, the terminal should say so with a short "invalid" reply rather than stay silent. A program that gets no reply has to wait for a timeout before it can go on, so a clear refusal keeps start-up fast.

**What you should see:** The terminal was asked about a capability called zz, which no terminal has (sent as the hexadecimal digits 7 a 7 a). The line "Terminal answered:" must read ESC P 0 + r ESC \\, like the line "Correct answer:" above it; the 0 after ESC P means "not known". A reply with 1 instead of 0 claims a capability that does not exist, and "(no answer)" means the terminal left the question unanswered.

![Being told plainly that a capability is unknown on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/121/captures/xterm-queries-queries-xtgettcap-rejects-unknown-capability--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-queries/queries/xtgettcap-rejects-unknown-capability/README.md)

<sub>`xterm-queries/queries/xtgettcap-rejects-unknown-capability` · status Awaiting re-verification (recorded: verified) · tests `xterm-queries/queries/xtgettcap-rejects-unknown-capability#unknown-name` ✅, `xterm-queries/queries/xtgettcap-rejects-unknown-capability#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-queries-queries-xtreportsgr-reports-common-attributes"></a>

## ✅ Asking which text styles a stretch of the screen has

A program can ask the terminal which styles, such as bold or underline, are used by the text in a given rectangle of the screen. The answer lists only the styles that every character in the rectangle has in common. Test programs use it to check that text was drawn in the right style without looking at the screen.

**What you should see:** Row 5 holds AB in bold underlined letters followed by a plain C. The terminal was asked twice which styles the characters share. For A and B together the line "Terminal answered:" must read ESC \[ 0 ; 1 ; 4 m (bold is 1, underline is 4). For A, B and C together it must read ESC \[ 0 m, because the plain C shares no style with them. Each answer sits under its "Correct answer:" line; a different reply means the terminal reports styles the letters do not share, or misses ones they do.

![Asking which text styles a stretch of the screen has on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/124/captures/xterm-queries-queries-xtreportsgr-reports-common-attributes--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-queries/queries/xtreportsgr-reports-common-attributes/README.md)

<sub>`xterm-queries/queries/xtreportsgr-reports-common-attributes` · status Awaiting re-verification (recorded: verified) · tests `xterm-queries/queries/xtreportsgr-reports-common-attributes#shared-attributes` ✅, `xterm-queries/queries/xtreportsgr-reports-common-attributes#nothing-in-common` ✅, `xterm-queries/queries/xtreportsgr-reports-common-attributes#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-winops-winops-xtwinops-18-reports-text-area-in-characters"></a>

## ✅ Asking how many rows and columns the screen has

A program can ask the terminal how many rows and columns of text fit on the screen, and the terminal answers with the two numbers. Full-screen programs need the size to lay out their display, and this question works even where the operating system cannot tell them, for example over a serial line.

**What you should see:** The terminal, whose screen is 24 rows by 80 columns, was asked for its size. The line "Terminal answered:" must read ESC \[ 8 ; 2 4 ; 8 0 t, like the line "Correct answer:" above it: 8 marks the kind of answer, then 24 rows and 80 columns. Other numbers mean the terminal reported the wrong size; "(no answer)" means it does not answer the question.

![Asking how many rows and columns the screen has on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/126/captures/xterm-winops-winops-xtwinops-18-reports-text-area-in-characters--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-winops/winops/xtwinops-18-reports-text-area-in-characters/README.md)

<sub>`xterm-winops/winops/xtwinops-18-reports-text-area-in-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `xterm-winops/winops/xtwinops-18-reports-text-area-in-characters#size` ✅, `xterm-winops/winops/xtwinops-18-reports-text-area-in-characters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-winops-winops-xtwinops-19-reports-screen-in-characters"></a>

## ✅ Asking how much text would fit on the whole display

A program can ask how many rows and columns of text would fit if the terminal window filled the whole display. Programs use it to decide how far they may grow the window, or to pick a layout before resizing.

**What you should see:** The terminal was asked how much text would fit on its whole display. The line "Terminal answered:" must have the shape of the line "Correct answer:" above it: ESC \[ 9 ;, a number of rows, ;, a number of columns, and t. The numbers depend on the display and font (for example, xterm on a 1280 by 1024 display answers 78 rows and 213 columns) and describe the display, not the window; a window can extend beyond the display. A reply that does not start with 9, or "(no answer)", is a failure.

![Asking how much text would fit on the whole display on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/128/captures/xterm-winops-winops-xtwinops-19-reports-screen-in-characters--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-winops/winops/xtwinops-19-reports-screen-in-characters/README.md)

<sub>`xterm-winops/winops/xtwinops-19-reports-screen-in-characters` · status Awaiting re-verification (recorded: verified) · tests `xterm-winops/winops/xtwinops-19-reports-screen-in-characters#reply-form` ✅, `xterm-winops/winops/xtwinops-19-reports-screen-in-characters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-winops-winops-xtwinops-14-16-report-pixel-sizes"></a>

## ✅ Asking how big the text area and one character are in pixels

A program can ask how many pixels high and wide the text area is, and how big one character cell is. Programs that draw pictures in the terminal need these numbers to make an image line up with the text around it.

**What you should see:** The terminal was asked two questions. For the size of the text area the line "Terminal answered:" must have the shape ESC \[ 4 ; height ; width t, and for the size of one character ESC \[ 6 ; height ; width t, as on the "Correct answer:" lines. The numbers depend on the font; for a 6 by 13 pixel font, such as xterm's fixed font, they are 312 by 480 and 13 by 6, and the text area is 24 rows times the character height and 80 columns times its width. A reply starting with another number, or "(no answer)", is a failure.

![Asking how big the text area and one character are in pixels on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/131/captures/xterm-winops-winops-xtwinops-14-16-report-pixel-sizes--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-winops/winops/xtwinops-14-16-report-pixel-sizes/README.md)

<sub>`xterm-winops/winops/xtwinops-14-16-report-pixel-sizes` · status Awaiting re-verification (recorded: verified-provisional) · tests `xterm-winops/winops/xtwinops-14-16-report-pixel-sizes#text-area` ✅, `xterm-winops/winops/xtwinops-14-16-report-pixel-sizes#character-cell` ✅, `xterm-winops/winops/xtwinops-14-16-report-pixel-sizes#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-winops-winops-xtwinops-11-reports-window-state"></a>

## ✅ Asking whether the terminal window is open or minimised

A program can ask whether the terminal's window is open on the screen or shrunk to an icon. A program can use the answer to avoid redrawing, or to stop showing animations, while nobody can see the window.

**What you should see:** The terminal, whose window is open on the screen, was asked whether it is open or minimised. The line "Terminal answered:" must read ESC \[ 1 t, like the line "Correct answer:" above it; 1 means open. ESC \[ 2 t would claim the window is minimised, and "(no answer)" means the terminal does not answer the question.

![Asking whether the terminal window is open or minimised on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/133/captures/xterm-winops-winops-xtwinops-11-reports-window-state--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-winops/winops/xtwinops-11-reports-window-state/README.md)

<sub>`xterm-winops/winops/xtwinops-11-reports-window-state` · status Awaiting re-verification (recorded: verified-provisional) · tests `xterm-winops/winops/xtwinops-11-reports-window-state#open-window` ✅, `xterm-winops/winops/xtwinops-11-reports-window-state#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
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
| xterm | 100% (70/70) | 100% (70/70) | 70 | 70 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm (own) | — (7/7, n<10) | 100% (7/7) | 7 | 7 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-mouse (own) | 100% (13/13) | 100% (13/13) | 13 | 13 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-modified-keys (own) | — (5/5, n<10) | 100% (5/5) | 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 |
| bracketed-paste (own) | — (3/3, n<10) | 100% (3/3) | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |
| osc-52-clipboard (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-color-control (own) | — (3/3, n<10) | 100% (3/3) | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-extended-sgr-color (own) | — (3/3, n<10) | 100% (3/3) | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-alt-screen (own) | — (5/5, n<10) | 100% (5/5) | 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-title (own) | — (4/4, n<10) | 100% (4/4) | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-queries (own) | — (5/5, n<10) | 100% (5/5) | 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-winops (own) | — (4/4, n<10) | 100% (4/4) | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — (9/9, n<10) | 100% (9/9) | 9 | 9 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-35 (own) | — (8/8, n<10) | 100% (8/8) | 8 | 8 | 0 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm | 100% (16/16) | 100% (16/16) | 16 | 16 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-mouse (own) | — (9/9, n<10) | 100% (9/9) | 9 | 9 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-modified-keys (own) | — (3/3, n<10) | 100% (3/3) | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |
| bracketed-paste (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-12-03T014831Z-476d`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?64;1;2;6;9;15;16;17;18;21;22;28;29c`
- secondary device attributes (DA2): `>41;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 4
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- screen print (Media Copy): `(:calibrated :format :attributed :attributes (:bold :underline :blink :reverse :invisible) :rows 24 :dumps ("c4a77fe90b6d25f4046fd218778fa1d8069a699f717749cf6464c0230f2dbd2c" "12d4710156b73c1d7ca34bd4253663fcfe2e144d2bd0cc0a3f875e263fcaf02e"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints, with bold, underline, blink, reverse and invisible. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- For character-set checks, ttest compares the cells the test wrote with this terminal's own reference characters in the same screenshot. Only decisive comparisons that agree with the pinned font are scored.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-11-28T174213Z-939d`: primary cold run of a paired acquisition · no level limit · 6 behaviours
- device attributes (DA1): `?64;1;2;6;9;15;16;17;18;21;22;28;29c`
- secondary device attributes (DA2): `>41;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 4
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- For character-set checks, ttest compares the cells the test wrote with this terminal's own reference characters in the same screenshot. Only decisive comparisons that agree with the pinned font are scored.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-11-20T233707Z-879c`: primary cold run of a paired acquisition · no level limit · 62 behaviours
- device attributes (DA1): `?64;1;2;6;9;15;16;17;18;21;22;28;29c`
- secondary device attributes (DA2): `>41;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 4
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.

</details>

### Known-gap ratchet

The ratchet compares recorded outcomes, not just terminal defects. An unobservable case can differ from its expected outcome because a prerequisite failed; a missing case was not in this selection. Neither is a measured change in terminal behaviour.

No mismatches.

Prerequisite-blocked: 0. These cases did not execute; they are neither passes nor measured terminal failures.
