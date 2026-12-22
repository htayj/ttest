# How rxvt-unicode in an isolated X11 window did against DEC VT102 (DEC Level 1)

rxvt-unicode running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results counted 6 behaviours: 4 pass, 1 fail, 1 unobservable. 1 more was measured only in part and is not counted. Of the unobservable ones: 1 not checked yet.

<sub>Verification of the rules themselves: 3 verified; 3 awaiting re-verification; 1 draft.</sub>

<sub>ttest scorecard · terminal `urxvt` 9.31 · standard `dec-vt102`</sub>

Scope: declared claim.

This card covers 6 of the 129 behaviours in [DEC VT102 (DEC Level 1)](../../library/README.md#dec-vt102). 1 more was measured only in part and is not counted. The remaining 122 have not been run on rxvt-unicode in an isolated X11 window for this card.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Jumping the cursor to a row and column](#ecma-48-cursor-cup) | A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. |
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ✅ pass | [Asking the terminal whether it is working](#ecma-48-reports-dsr-five-answered-with-status) | A program can ask the terminal whether it is in working order, and the terminal answers with a short coded reply, normally meaning "ready, nothing wrong". |
| ✅ pass | [Jumping past the edge of the screen stops at the edge](#dec-vt100-cursor-cup-clamps-to-screen) | If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. |
| ❔ not checked yet | [Reversing the screen colours](#dec-vt100-rendering-decscnm-reverses-screen) | Screen reversal exchanges the foreground and background for the whole page.<br>*The test needs two independent captures that can be checked against the terminal’s original text and background colours.* |
| ❌ fail | [Identifying as a VT102](#dec-vt100-reports-da1-vt100-parameters) | Asked what kind of device it is, a VT102 answers with the code for a VT102. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Deleting more characters than the line has left](#dec-vt102-edit-dch-clamps-at-line-end) | A program can ask the terminal to delete characters at the cursor and pull the rest of the line left.<br>*Not all required rows were checked.* |

<a id="ecma-48-cursor-cup"></a>

## ✅ Jumping the cursor to a row and column

A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. Full-screen programs such as text editors, file managers and status bars depend on it to put each piece of text exactly where it belongs.

**What you should see:** A rectangular frame with + corners, - along the top and bottom and | down both sides, with the sentence "This line should be inside the box" inside it, and the cursor resting in the gap of the brackets at the end of "The cursor should rest between these brackets: \[ \]". When jumps go to the wrong place the frame comes out broken or scattered, the sentence lands outside it, and the cursor sits somewhere else.

![Jumping the cursor to a row and column on rxvt-unicode in an isolated X11 window (test demo)](../media/ec/ec09d10d0b4dd28b27773408698d38e6578c24b2037ad9ee832bfb3ff7d95dce.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cup/README.md)

<sub>`ecma-48/cursor/cup` · status verified · tests `ecma-48/cursor/cup#positions` ✅, `ecma-48/cursor/cup#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T161051Z-4c9c`, primary cold run of a paired acquisition, recorded 2026-12-22T16:10:51Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `6e591559486051dc60b1e659dd5c1647d94406f9`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 3fff11958d8ff71a8bd693c55e75c1d23e1a8b30ca5ed1823a4e190347387380.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on rxvt-unicode in an isolated X11 window (test demo)](../media/06/06f8c97ea17a2112e4b520536dce84b3310c7ea7877e9fab6822c1b2460c32b3.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status verified · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T161051Z-4c9c`, primary cold run of a paired acquisition, recorded 2026-12-22T16:10:51Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `6e591559486051dc60b1e659dd5c1647d94406f9`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 3fff11958d8ff71a8bd693c55e75c1d23e1a8b30ca5ed1823a4e190347387380.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-dsr-five-answered-with-status"></a>

## ✅ Asking the terminal whether it is working

A program can ask the terminal whether it is in working order, and the terminal answers with a short coded reply, normally meaning "ready, nothing wrong". Programs use it to check that a terminal is connected and responding before sending it more work.

**What you should see:** The terminal was asked whether it is working. The line "Terminal answered:" shows its reply character by character, normally ESC \[ 0 n, meaning ready with no malfunction. Replies with 1 or 2 mean busy and replies with 3 or 4 mean a malfunction; these are also valid answers. "(no answer)" means it never replied.

![Asking the terminal whether it is working on rxvt-unicode in an isolated X11 window (test demo)](../media/01/01335776cee1b5ecd70cffeb726af17e616e337d00f85b103208b23cff1b4884.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/dsr-five-answered-with-status/README.md)

<sub>`ecma-48/reports/dsr-five-answered-with-status` · status verified · tests `ecma-48/reports/dsr-five-answered-with-status#answered` ✅, `ecma-48/reports/dsr-five-answered-with-status#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T072057Z-a646`, single session with resets between cases, recorded 2026-12-20T07:20:57Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 1deff96b11a9cd30050eb6d6b7c831479d6d6c066b95386d4d42c6a82ffaf1cc.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-clamps-to-screen"></a>

## ✅ Jumping past the edge of the screen stops at the edge

If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up.

**What you should see:** The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear.

![Jumping past the edge of the screen stops at the edge on rxvt-unicode in an isolated X11 window (test demo)](../media/3e/3e087427515719fb6f148ab68eb88d01842ecb368a90ca0db10b00146415a561.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md)

<sub>`dec-vt100/cursor/cup-clamps-to-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-clamps-to-screen#row-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#col-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#both-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T161051Z-4c9c`, primary cold run of a paired acquisition, recorded 2026-12-22T16:10:51Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `6e591559486051dc60b1e659dd5c1647d94406f9`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 3fff11958d8ff71a8bd693c55e75c1d23e1a8b30ca5ed1823a4e190347387380.
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#row-overflow`: Readback: printed screen contents
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#both-overflow`: Readback: printed screen contents
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-decscnm-reverses-screen"></a>

## ❔ Reversing the screen colours

Screen reversal exchanges the foreground and background for the whole page. This demo draws NORMAL COLOURS and then reverses the screen.

**What you should see:** The page has a light background and dark letters, including NORMAL COLOURS on row 6. The dark default background should have become light across the entire page.

![Reversing the screen colours on rxvt-unicode in an isolated X11 window (test scored)](../media/0b/0b6e7f298293922a7d7078129bb4dbe5ab37d4eeb7bf34436f04556e81633b26.png)

![Reversing the screen colours on rxvt-unicode in an isolated X11 window (test demo)](../media/0b/0b6e7f298293922a7d7078129bb4dbe5ab37d4eeb7bf34436f04556e81633b26.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: The test needs two independent captures that can be checked against the terminal’s original text and background colours.
- Test *demo*: The test needs two independent captures that can be checked against the terminal’s original text and background colours.

[Compare with the original](../../library/dec-vt100/rendering/decscnm-reverses-screen/README.md)

<sub>`dec-vt100/rendering/decscnm-reverses-screen` · status draft · tests `dec-vt100/rendering/decscnm-reverses-screen#scored` incomparable, `dec-vt100/rendering/decscnm-reverses-screen#demo` incomparable</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T072057Z-a646`, single session with resets between cases, recorded 2026-12-20T07:20:57Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 1deff96b11a9cd30050eb6d6b7c831479d6d6c066b95386d4d42c6a82ffaf1cc.
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-da1-vt100-parameters"></a>

## ❌ Identifying as a VT102

Asked what kind of device it is, a VT102 answers with the code for a VT102. Programs use the answer to tell a VT102 from a VT100, and so to know they can use the VT102's extra editing functions: deleting characters, inserting and deleting lines, and insert mode.

**What you should see:** The terminal was asked what kind of device it is. The line "Terminal answered:" shows ESC \[ ? 6 c, matching the correct answer printed below it. A VT100-style answer such as ESC \[ ? 1 ; 2 c, or any other code, means the terminal is not identifying as a VT102.

![Identifying as a VT102 on rxvt-unicode in an isolated X11 window (test demo)](../media/2d/2d5031f191224e3a3e2f12642428afdbe54106beaf5fcb72edc5e16869fd4e51.png)

**What went wrong**

- Test *da1*: expected an answer like `ESC [ ? 6 c`; it answered `ESC [ ? 1 ; 2 c`
- Test *demo*: expected an answer like `ESC [ ? 6 c`; it answered `ESC [ ? 1 ; 2 c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/da1-vt100-parameters/README.md#in-dec-vt102)

<sub>`dec-vt100/reports/da1-vt100-parameters` · status Awaiting re-verification (recorded: verified-provisional) · overridden in dec-vt102 · tests `dec-vt100/reports/da1-vt100-parameters#da1` ❌, `dec-vt100/reports/da1-vt100-parameters#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T072057Z-a646`, single session with resets between cases, recorded 2026-12-20T07:20:57Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 1deff96b11a9cd30050eb6d6b7c831479d6d6c066b95386d4d42c6a82ffaf1cc.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-dch-clamps-at-line-end"></a>

## ❔ Deleting more characters than the line has left

A program can ask the terminal to delete characters at the cursor and pull the rest of the line left. When it asks for more characters than the line still holds, the terminal deletes only up to the end of the line, leaving the rest of that line blank. Editors rely on this to clear the tail of a line with one large delete without disturbing the line below.

**What you should see:** Row 6 first held ABCD followed by a long run of x's reaching the right edge. The cursor went to the first x and the terminal was told to delete 99 characters, more than the row had left. Row 6 now reads only ABCD, every x is gone, and row 7 underneath is unchanged. A terminal that ignores an oversized count leaves the x's in place; one that carries the deletion onto the next row eats the start of row 7.

Screen measurements for test past-line-end <img src="../media/0c/0cb4793269718c5160dd51540e11e519974e02a22e3a6f58b23464e7517102c1.png" alt="cursor on a space" width="240"> <img src="../media/d7/d70b74776dfff1b525495ba2ec7d3d5b3efde2a44cd1c6ffa48049ef1ad3536b.png" alt="cursor on A" width="240"> <img src="../media/da/dac5de617f65458449d3a9b3ea433c36ab87c0513bc6c1c0a30ca05b4b987658.png" alt="cursor on a printed character" width="240"> <img src="../media/e7/e733d7e2424d1fe3ae89490b5c8c535df68ee941833d84026937e30d2ce76efd.png" alt="cursor on a printed character" width="240"> <img src="../media/b7/b70cf5572c5928f95fbe0f86977a9e81c93be7cbacf08d529946a8df7c387c13.png" alt="cursor on a printed character" width="240"> <img src="../media/4c/4c2afed435d96f3e00f85c60bc8f0b83b66363596039a315d7805e1291406bb1.png" alt="cursor on a printed character" width="240"> <img src="../media/5c/5c066851e2b71b1df53fc963130297de24f170655a7cf0c158118bf372864762.png" alt="cursor on a printed character" width="240"> <img src="../media/60/600260ce4293b9ff4f6bae014757ac6d114b20ac222580e42c4ed518feb58efc.png" alt="cursor on a printed character" width="240"> <img src="../media/32/32aea8439dd95d6d3f3d00ef2f3451e936f8b988985ce5f259ea8b70edba5743.png" alt="cursor on a printed character" width="240"> <img src="../media/f4/f44d5a3f1e85dcd2205483cd41d319da9fc1c8b4f80f86f76d10ae55e85f6ef7.png" alt="cursor on a printed character" width="240"> <img src="../media/6c/6cb259207a5a18a59b79034d50361fd5d7d587ca3bbe1ceecc05f8fb105435ed.png" alt="cursor on a printed character" width="240"> <img src="../media/49/492b7e84b3f198edba27e4b420517de70f735606061266edd14cb3d18b07da09.png" alt="cursor on a printed character" width="240"> <img src="../media/c6/c6aca85ecd912b252c6219764d70d4163232d4edf1ad57fb1c43ca78daac09f3.png" alt="cursor on a printed character" width="240"> <img src="../media/5f/5f4da751cc8d8efa312d4026ee402eded8459b41a335aae601ca9cf00d9e2fad.png" alt="cursor on a printed character" width="240"> <img src="../media/e3/e329e2d04e46a9da8e9193bc0470dba65d03f2879724d4e93c1767a7cb2c3729.png" alt="cursor on a printed character" width="240"> <img src="../media/e8/e8050cd3f2df11dd5f61c45150b437a8150ec41c432fc218e447f27812f528f9.png" alt="cursor on a printed character" width="240"> <img src="../media/2a/2a2436436d8339af6e67c07d9c5c38bfef43ef9080876d2f077acc629d9bea2a.png" alt="cursor on a printed character" width="240"> <img src="../media/78/780278ed98a093b7810ee0fbda56ebec0197059345d67b729268660cb7ecbf30.png" alt="cursor on a printed character" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/c5/c5b3a8397e0a185a556d199a4c6efd3e7313a410ba7cf1ba183a7140fce573fe.png" alt="before reading the screen" width="240"> <img src="../media/c5/c5b3a8397e0a185a556d199a4c6efd3e7313a410ba7cf1ba183a7140fce573fe.png" alt="after reading the screen" width="240">

2 required cases still lack a current result. This partial selection cannot establish a pass.

[Compare with the original](../../library/dec-vt102/edit/dch-clamps-at-line-end/README.md)

<sub>`dec-vt102/edit/dch-clamps-at-line-end` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/dch-clamps-at-line-end#past-line-end` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T161051Z-4c9c`, primary cold run of a paired acquisition, recorded 2026-12-22T16:10:51Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `6e591559486051dc60b1e659dd5c1647d94406f9`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 3fff11958d8ff71a8bd693c55e75c1d23e1a8b30ca5ed1823a4e190347387380.
- Note from test `dec-vt102/edit/dch-clamps-at-line-end#past-line-end`: Readback: screen grid

</details>

## The numbers

**Det-score** is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.

**Coverage** is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.

The **measured set** counts every behaviour whose rule can be scored: verified rules, rules still being verified, rules awaiting re-verification and drafts. A measurement records what the terminal did, not how recently the rule was checked. Results for a rule that is disputed or unsettled are shown but never scored. The **verified-only set** counts only the behaviours whose rule is verified today.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

The **by DEC level** tables count the same behaviours again, split by the DEC conformance level at which each first appears: Level 1 is the VT102, Level 2 the VT220, Level 3 the VT320, Level 4 the VT420 and Level 5 the VT520. The cumulative row adds the levels up. This terminal's device attributes claim Level 1; a row above that is marked *not claimed on the wire*. Passes on such a row show a terminal doing more than it claims; ttest reports that and draws no verdict from it.

### Measured set

Statuses counted: verified, verified-provisional, awaiting-reverification, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt102 | — (4/5, n<10) | 83.3% (5/6) | 6 | 4 | 1 | 0 | 0 | 1 | 0 | 0 |
| dec-vt102 (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — (1/1, n<10) | 50% (1/2) | 2 | 1 | 0 | 0 | 0 | 1 | 0 | 0 |
| ecma-48 (own) | — (3/3, n<10) | 100% (3/3) | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |

**Measured set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | — (4/5, n<10) | 83.3% (5/6) | 6 | 4 | 1 | 0 | 0 | 1 | 0 | 0 |
| cumulative L1 | — (4/5, n<10) | 83.3% (5/6) | 6 | 4 | 1 | 0 | 0 | 1 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt102 | — (3/3, n<10) | 100% (3/3) | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt102 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — (3/3, n<10) | 100% (3/3) | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |

**Verified-only set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | — (3/3, n<10) | 100% (3/3) | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |
| cumulative L1 | — (3/3, n<10) | 100% (3/3) | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-22T161051Z-4c9c`: primary cold run of a paired acquisition · no level limit · 4 behaviours
- device attributes (DA1): `?1;2c`
- secondary device attributes (DA2): `>85;95;0c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :text :attributes nil :rows 24 :dumps ("c573d73f0c30b96dba7a825b403265d7ffb2aeff68b365e47bd53aba10c8a8f7" "d6b1220615917165143db37782fc203ba60bc2c376d685b5f0be615f2bed0e02"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Run `2026-12-20T072057Z-a646`: single session with resets between cases · no level limit · 3 behaviours
- device attributes (DA1): `?1;2c`
- secondary device attributes (DA2): `>85;95;0c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :text :attributes nil :rows 24 :dumps ("c573d73f0c30b96dba7a825b403265d7ffb2aeff68b365e47bd53aba10c8a8f7" "d6b1220615917165143db37782fc203ba60bc2c376d685b5f0be615f2bed0e02"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.

</details>
