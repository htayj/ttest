# DEC VT220 (DEC Level 2)

[About](#about) · [Behaviours](#behaviours) · [Results for 24 terminals](#results)

<a id="about"></a>

## About

The VT220 made room for accented letters alongside ASCII punctuation. It also let a program protect parts of a form when clearing the screen.

### History

In 1983 Digital introduced the VT220 as the text model in its VT200 family. It came with an LK201 keyboard, with a separate editing keypad and arrow keys in an inverted T.

The VT220 supported eight-bit communication and the DEC Multinational Character Set. A host could also define new letter shapes and assign strings of bytes to shifted function keys.

### Why it matters

Several seven-bit national character sets used the positions of brackets and other punctuation for local letters. A document could look right in one country and turn into nonsense elsewhere. The extra bit let the VT220 keep ASCII and add characters such as é.

On a data-entry screen, a program could protect the field labels and erase just the answers. The labels stayed in place for the next customer.

### In use today

Many keyboards still send VT220-style sequences for keys such as Insert and Page Up. The tests also cover a familiar part of a full-screen redraw, hiding the cursor while the program changes the display.

### References

- [Digital’s Video Terminals (vt100.net)](https://vt100.net/dec/vt_history)
- [VT220 Programmer Reference Manual](https://vt100.net/docs/vt220-rm/)

<a id="behaviours"></a>

## Tested behaviours

The tests cover 164 behaviours. Captures come from passing runs. Illustrations show the expected screen or the messages exchanged.

This standard also includes tests from [ECMA-48](#from-ecma-48), [ECMA-35](#from-ecma-35), [VT52](#from-dec-vt52), [VT100](#from-dec-vt100), [VT102](#from-dec-vt102).

<a id="from-dec-vt220"></a>

### Defined in DEC VT220 (DEC Level 2)

[Editing](#from-dec-vt220-area-edit) · [Erasing](#from-dec-vt220-area-erase) · [Keyboard](#from-dec-vt220-area-keyboard) · [Conformance level](#from-dec-vt220-area-level) · [Modes](#from-dec-vt220-area-modes) · [Rendering](#from-dec-vt220-area-rendering) · [Reports](#from-dec-vt220-area-reports) · [Reset](#from-dec-vt220-area-reset)

<a id="from-dec-vt220-area-edit"></a>

#### Editing

- [Making room for characters leaves the cursor where it is](#b-dec-vt220-edit-ich-leaves-cursor-in-place)
- [Making room for "zero" characters makes room for one](#b-dec-vt220-edit-ich-zero-parameter-inserts-one)

<a id="b-dec-vt220-edit-ich-leaves-cursor-in-place"></a>

##### [Making room for characters leaves the cursor where it is](../dec-vt220/edit/ich-leaves-cursor-in-place/README.md)

A program can open a gap of blank spaces at the cursor, pushing the rest of the line to the right, and then type into the gap. That only works if the cursor stays at the start of the gap, which is what DEC terminals do.

**In practice.** An editor opens a four-column blank gap at column 12 and writes a four-letter word straight into columns 12 through 15 without moving the cursor first.

**Expected result.** Row 6 held 0123456789. With the cursor on the 3, a gap of three blanks was opened and then abc was typed. Row 6 must read 012abc3456789: the letters fill the gap exactly. After typing, the terminal was asked where the cursor is; the line "Terminal answered:" must match "Correct answer: row 6, column 7", just after the c. A terminal that sends the cursor to the start of the line shows abc at the beginning of row 6, followed by the gap and 3456789, and answers column 4.

![Correct result for “Making room for characters leaves the cursor where it is”](../dec-vt220/edit/ich-leaves-cursor-in-place/exemplar.png)

*Passing demo with **xterm acting as a VT220** as a stand-in.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-48d926c06fe0)

<a id="b-dec-vt220-edit-ich-zero-parameter-inserts-one"></a>

##### [Making room for "zero" characters makes room for one](../dec-vt220/edit/ich-zero-parameter-inserts-one/README.md)

When a program asks the terminal to open a gap of zero characters, DEC terminals treat the zero as one and open a one-character gap. Programs that compute the size of the gap rely on this being consistent.

**In practice.** If the gap for a new word is already wide enough, a text editor must skip the insertion command. Sending zero would add an unwanted space.

**Expected result.** Row 6 held 0123456789. With the cursor on the 4, a gap of "0" characters was opened. Row 6 must read 0123 456789: one blank before the 4, and the line one character longer. A terminal that takes zero literally leaves 0123456789 unchanged.

![Correct result for “Making room for "zero" characters makes room for one”](../dec-vt220/edit/ich-zero-parameter-inserts-one/exemplar.svg)

*Drawn from screen cells recorded by **libghostty-vt, Ghostty's terminal library (no window)** as a stand-in.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-1142309db5ab)

<a id="from-dec-vt220-area-erase"></a>

#### Erasing

- [Selective erase of the screen spares protected text](#b-dec-vt220-erase-decsed-skips-protected-cells)
- [Selective erase of a line spares protected text](#b-dec-vt220-erase-decsel-skips-protected-cells)
- [Ordinary erasing removes protected text too](#b-dec-vt220-erase-ed-and-el-ignore-protection)
- [Saving the cursor also saves whether new text is protected](#b-dec-vt220-erase-decsc-saves-protection-state)
- [Selective erasing leaves the cursor where it is](#b-dec-vt220-erase-selective-erase-leaves-cursor-in-place)
- [Erasing a few characters leaves the cursor where it is](#b-dec-vt220-erase-ech-leaves-cursor-in-place)
- [Erasing "zero" characters erases one](#b-dec-vt220-erase-ech-zero-parameter-erases-one)

<a id="b-dec-vt220-erase-decsed-skips-protected-cells"></a>

##### [Selective erase of the screen spares protected text](../dec-vt220/erase/decsed-skips-protected-cells/README.md)

A program can mark text as protected as it writes it, for example the labels of a form, and later ask the terminal to erase everything else on the screen. This lets a form-filling program clear the user's answers in one step while the labels stay on screen.

**In practice.** Choosing Clear Form on an order screen runs a selective screen erase that wipes every typed customer entry in one step while protected field labels stay put.

**Expected result.** The title, the explanation and the form labels "Name:" and "City:" were written as protected text; the answers after them were written unprotected. Then the whole screen was selectively erased. Everything protected is still there and the answers are gone, so the two labels stand alone with nothing after the colons. If the answers "Ada Lovelace" and "London" are still visible, the terminal ignored the selective erase; if the screen is blank, it erased the protected text too.

![Correct result for “Selective erase of the screen spares protected text”](../dec-vt220/erase/decsed-skips-protected-cells/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 4 tests](dec-vt220/_tests-1.md#c-effefdafe677)

<a id="b-dec-vt220-erase-decsel-skips-protected-cells"></a>

##### [Selective erase of a line spares protected text](../dec-vt220/erase/decsel-skips-protected-cells/README.md)

Like selective erase of the screen, but limited to the line the cursor is on: unprotected text on that line disappears, protected text on it stays, and other lines are not touched. A form-filling program uses it to clear one answer field without redrawing its label.

**In practice.** Clearing a mistyped postcode row with a selective line erase blanks the entry cells while keeping the protected Postcode label on that same line.

**Expected result.** Rows 6 and 7 each hold a protected label and an unprotected answer. Only row 6 was selectively erased. Row 6 must show just "Name:" and the protected "(required)" after the gap where the answer was; row 7 must still read "City: London", because erasing a line must not touch other lines. If "Ada Lovelace" is still on row 6, the erase did nothing; if "Name:" or "(required)" is gone, it erased protected text; if "London" is gone, it erased more than one line.

![Correct result for “Selective erase of a line spares protected text”](../dec-vt220/erase/decsel-skips-protected-cells/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 4 tests](dec-vt220/_tests-1.md#c-0d8dcb84e38f)

<a id="b-dec-vt220-erase-ed-and-el-ignore-protection"></a>

##### [Ordinary erasing removes protected text too](../dec-vt220/erase/ed-and-el-ignore-protection/README.md)

Protecting text only shields it from the special "selective" erase. The ordinary erase-line and erase-screen commands must still remove everything, protected or not, so a program can always wipe the screen clean.

**In practice.** When a form program exits, an ordinary whole-screen erase wipes protected field labels and unprotected user entries alike to leave a blank page.

**Expected result.** Rows 6 and 8 held protected text. Row 6 was erased with an ordinary erase-line and everything from row 8 down with an ordinary erase-screen; both must be empty now, and only the title and the explanation remain. If you can read "PROTECTED TEXT" on row 6 or row 8, the terminal let the protection block an ordinary erase.

![Correct result for “Ordinary erasing removes protected text too”](../dec-vt220/erase/ed-and-el-ignore-protection/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-a90a37a524dc)

<a id="b-dec-vt220-erase-decsc-saves-protection-state"></a>

##### [Saving the cursor also saves whether new text is protected](../dec-vt220/erase/decsc-saves-protection-state/README.md)

When a program saves the cursor, the terminal also remembers whether text written next should be protected from selective erasing. Restoring the cursor brings that setting back, so a routine that saves the cursor, writes something elsewhere and restores it does not change how the main program's text is protected.

**In practice.** While drawing protected labels, a form can pause to update an unprotected clock. After restoring the cursor it can continue with the next label.

**Expected result.** Two words were written after restoring a saved cursor: KEPT on row 6, where protection was on when the cursor was saved, and "gone" on row 8, where it was off. After a selective erase of both rows, row 6 must still read KEPT and row 8 must be empty. If KEPT vanished, restoring the cursor did not bring protection back; if "gone" is still there, restoring the cursor left protection switched on.

![Correct result for “Saving the cursor also saves whether new text is protected”](../dec-vt220/erase/decsc-saves-protection-state/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-ed68c1eec65d)

<a id="b-dec-vt220-erase-selective-erase-leaves-cursor-in-place"></a>

##### [Selective erasing leaves the cursor where it is](../dec-vt220/erase/selective-erase-leaves-cursor-in-place/README.md)

Erasing parts of the screen must not move the cursor: a program that clears the rest of a form field expects to keep typing at the same place afterwards.

**In practice.** Running a selective line erase from the first cell of a mistyped form field leaves the cursor waiting at the start of that field for fresh input.

**Expected result.** The cursor was put on the dot after "cursor here -&gt;" in row 6, and the rest of the line and then the rest of the screen were selectively erased. A \* was written afterwards and should cover the dot. The line "Terminal answered:" must match the line above it, "Correct answer: row 6, column 40". A terminal whose erase moved the cursor puts the \* somewhere else and answers a different position.

![Correct result for “Selective erasing leaves the cursor where it is”](../dec-vt220/erase/selective-erase-leaves-cursor-in-place/exemplar.png)

*Passing demo with **xterm acting as a VT220** as a stand-in.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-96092f31d983)

<a id="b-dec-vt220-erase-ech-leaves-cursor-in-place"></a>

##### [Erasing a few characters leaves the cursor where it is](../dec-vt220/erase/ech-leaves-cursor-in-place/README.md)

A program can blank out a few characters starting at the cursor, for example to clear the old contents of a short field before typing new ones. The cursor must stay at the start of the blanked area, so the new text goes where the old one was.

**In practice.** A live dashboard blanks an eight-character time field in place and immediately writes the updated digits starting at that same column.

**Expected result.** Row 6 held 0123456789ABCDEF. The cursor was put on the 4, four characters were erased, and then a \* was written. Row 6 must read 0123\*   89ABCDEF: the \* sits where the 4 was, followed by three blanks. After the \* was written the terminal was asked where the cursor is; the line "Terminal answered:" must match "Correct answer: row 6, column 6", just after the \*. A terminal that moved the cursor past the erased characters shows 0123    \*9ABCDEF and answers column 10.

![Correct result for “Erasing a few characters leaves the cursor where it is”](../dec-vt220/erase/ech-leaves-cursor-in-place/exemplar.png)

*Passing demo with **xterm acting as a VT220** as a stand-in.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-57d3ed2c351d)

<a id="b-dec-vt220-erase-ech-zero-parameter-erases-one"></a>

##### [Erasing "zero" characters erases one](../dec-vt220/erase/ech-zero-parameter-erases-one/README.md)

When a program asks to erase zero characters, DEC terminals treat the zero as one and erase the character at the cursor. Programs that compute the count and sometimes produce a zero rely on this being consistent.

**In practice.** An empty selection should be harmless. Sending an erase count of zero would still remove the character under the cursor.

**Expected result.** Row 6 held 0123456789. The cursor was put on the 4 and an erase of "0" characters was sent. Row 6 must read 0123 56789: exactly one blank where the 4 was. A terminal that takes zero literally leaves 0123456789 unchanged; one that misreads it may erase more.

![Correct result for “Erasing "zero" characters erases one”](../dec-vt220/erase/ech-zero-parameter-erases-one/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-47ce5dda13c5)

<a id="from-dec-vt220-area-keyboard"></a>

#### Keyboard

<a id="b-dec-vt220-keyboard-decudk-invokes-loaded-string"></a>

##### [A loaded Shift-function key sends its text](../dec-vt220/keyboard/decudk-invokes-loaded-string/README.md)

The program loads UDK into Shift-F6, presses Shift-F6 and then clears the user-defined keys. Only one unlocked key definition is tested, not the whole programmable keyboard.

**In practice.** An office menu loads a frequent status command into Shift-F6 so pressing Shift-F6 makes the terminal send the entire command line to the host at once.

**Expected result.** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![Correct result for “A loaded Shift-function key sends its text”](../dec-vt220/keyboard/decudk-invokes-loaded-string/exemplar.png)

*Passing demo with **xterm with a VT220 programmable keyboard** as a stand-in.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-e78d3cf7d759)

<a id="from-dec-vt220-area-level"></a>

#### Conformance level

- [Choosing a compatibility level also tidies up the terminal](#b-dec-vt220-level-decscl-performs-soft-reset)
- [Asking for a compatibility level that does not exist changes nothing](#b-dec-vt220-level-decscl-ignores-unsupported-level)
- [In VT100 mode the soft reset is ignored](#b-dec-vt220-level-decstr-ignored-at-level-one)
- [The one-byte form of the command prefix works](#b-dec-vt220-level-c1-csi-byte-starts-control-sequence)
- [Seven-bit replies use a two-byte command prefix](#b-dec-vt220-level-s7c1t-selects-seven-bit-replies)
- [Eight-bit replies use a one-byte command prefix](#b-dec-vt220-level-s8c1t-selects-eight-bit-replies)
- [The compatibility command chooses the reply prefix](#b-dec-vt220-level-decscl-pc-selects-reply-form)

<a id="b-dec-vt220-level-decscl-performs-soft-reset"></a>

##### [Choosing a compatibility level also tidies up the terminal](../dec-vt220/level/decscl-performs-soft-reset/README.md)

A DEC terminal can be told to behave like an older model, or like its full self, by choosing a "conformance level". Choosing a level also resets the terminal's settings to known defaults, so a program that starts by choosing a level knows exactly what state it is in.

**In practice.** A login script can select a terminal level and clear the previous program’s margins and insert mode in the same step.

**Expected result.** Rows 5 to 10 were made a scrolling region with positions counted from its top, then the terminal was told to switch to its own compatibility level. The A covers the dot at the start of row 12 and the B the dot at the start of row 11, because the level switch undid the scrolling region and the relative counting. If the A sits on row 10 instead, or the sentence on row 6 moved up to row 5, the level switch did not reset the terminal.

![Correct result for “Choosing a compatibility level also tidies up the terminal”](../dec-vt220/level/decscl-performs-soft-reset/exemplar.png)

*Passing demo with **xterm acting as a VT220** as a stand-in.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-6e32341ecc05)

<a id="b-dec-vt220-level-decscl-ignores-unsupported-level"></a>

##### [Asking for a compatibility level that does not exist changes nothing](../dec-vt220/level/decscl-ignores-unsupported-level/README.md)

If a program asks a terminal for a compatibility level it does not have, the request must be ignored, not half-obeyed: in particular the terminal must not reset its settings. Programs written for newer terminals can then ask for their level without upsetting older ones.

**In practice.** A script used with several terminal models might request level 4. On a level 2 terminal that request must leave the current layout alone.

**Expected result.** Rows 5 to 10 were made a scrolling region with positions counted from its top, and the terminal was then asked for compatibility level 69, which no terminal has. Nothing should change: the cursor was then sent to "row 24", which inside the region means its last row, row 10, so the A covers the dot on row 10. The line "Terminal answered:" must match "Correct answer: row 6, column 2", the position after A counted from the top of the region. A terminal that reset itself puts the A on row 24 instead and answers row 24.

![Correct result for “Asking for a compatibility level that does not exist changes nothing”](../dec-vt220/level/decscl-ignores-unsupported-level/exemplar.png)

*Passing demo with **xterm acting as a VT220** as a stand-in.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-1efc34e309ab)

<a id="b-dec-vt220-level-decstr-ignored-at-level-one"></a>

##### [In VT100 mode the soft reset is ignored](../dec-vt220/level/decstr-ignored-at-level-one/README.md)

When a VT220 is told to behave like a VT100, it must also ignore the VT220's own commands, because a real VT100 does not know them. The soft reset is one of them, so in VT100 mode it must change nothing.

**In practice.** An older application may be partway through filling a form in VT100 mode. A soft reset intended for a newer terminal must leave its settings alone.

**Expected result.** The terminal was switched to VT100 mode, rows 5 to 10 were made a scrolling region with positions counted from its top, and then a soft reset was sent, which a VT100 does not know. The cursor was then sent to "row 24", which inside the region means row 10, so the A covers the dot on row 10. The line "Terminal answered:" must match "Correct answer: row 6, column 2". A terminal that obeyed the soft reset puts the A on row 24 and answers row 24.

```
 1  In VT100 mode the soft reset is ignored
 3  VT100 mode on; rows 5-10 became a scrolling region counted from its
 4  top; a soft reset was sent; the cursor was sent to "row 24".
10  A <- A covers this dot: row 24 inside the region is row 10
15  Correct answer:      row 6, column 2
16  Terminal answered:   row 6, column 2
```

**Illustration.** Left-hand numbers mark screen rows and omit blank rows. Level 1 ignores DECSTR, keeping the rows 5-to-10 scrolling region and origin mode active so row 24 clamps onto screen row 10.

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-118dc4306101)

<a id="b-dec-vt220-level-c1-csi-byte-starts-control-sequence"></a>

##### [The one-byte form of the command prefix works](../dec-vt220/level/c1-csi-byte-starts-control-sequence/README.md)

Most terminal commands start with the two characters ESC and \[. VT220-class terminals also accept a single special byte that means the same thing, which 8-bit programs use to save a character per command. A terminal with this ability must treat the one-byte form exactly like the two-character one.

**In practice.** An eight-bit program that sends 100 cursor jumps to refresh a display can save 100 bytes by using the shorter prefix.

**Expected result.** The cursor was moved with the one-byte form of the command prefix to row 6, column 40, and a \* was written there, so it covers the dot after "one-byte jump here -&gt;". The line "Terminal answered:" must match "Correct answer: row 6, column 41", the place after the \*. A terminal that does not accept the one-byte form prints the rest of the command as text, "6;40H", near the top-left, and the \* lands next to it.

![Correct result for “The one-byte form of the command prefix works”](../dec-vt220/level/c1-csi-byte-starts-control-sequence/exemplar.png)

*Passing demo with **xterm acting as an eight-bit VT220** as a stand-in.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-7df66c2d3ee5)

<a id="b-dec-vt220-level-s7c1t-selects-seven-bit-replies"></a>

##### [Seven-bit replies use a two-byte command prefix](../dec-vt220/level/s7c1t-selects-seven-bit-replies/README.md)

A terminal can send the same answer with a two-byte command prefix or a one-byte prefix. Programs that expect one form may not understand the other, so the terminal must honor the selected reply format.

**In practice.** On a connection that strips the top bit of each byte, a host can request the two-byte prefix so cursor reports arrive intact.

**Expected result.** The heading and explanation remain on screen. The terminal was asked for the cursor position at row 5, column 17; the answer is displayed below. The scored check also verifies its two-byte ESC \[ prefix, which is not itself a visible mark on the screen. The displayed answer normalizes both prefix forms to ESC \[; only the scored raw-byte check distinguishes them.

![Correct result for “Seven-bit replies use a two-byte command prefix”](../dec-vt220/level/s7c1t-selects-seven-bit-replies/exemplar.png)

*Passing demo with **xterm acting as an eight-bit VT220** as a stand-in.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-5a1bb405b00e)

<a id="b-dec-vt220-level-s8c1t-selects-eight-bit-replies"></a>

##### [Eight-bit replies use a one-byte command prefix](../dec-vt220/level/s8c1t-selects-eight-bit-replies/README.md)

A terminal can send the same answer with a two-byte command prefix or a one-byte prefix. Programs that expect one form may not understand the other, so the terminal must honor the selected reply format.

**In practice.** A host that reads eight-bit control codes can ask the terminal to start its cursor reports with a single byte.

**Expected result.** The heading and explanation remain on screen. The terminal was asked for the cursor position at row 5, column 17; the answer is displayed below. The scored check also verifies its one-byte CSI prefix, which is not itself a visible mark on the screen. The displayed answer normalizes both prefix forms to ESC \[; only the scored raw-byte check distinguishes them.

![Correct result for “Eight-bit replies use a one-byte command prefix”](../dec-vt220/level/s8c1t-selects-eight-bit-replies/exemplar.png)

*Passing demo with **xterm acting as an eight-bit VT220** as a stand-in.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-3835ff8c1130)

<a id="b-dec-vt220-level-decscl-pc-selects-reply-form"></a>

##### [The compatibility command chooses the reply prefix](../dec-vt220/level/decscl-pc-selects-reply-form/README.md)

A terminal can send the same answer with a two-byte command prefix or a one-byte prefix. Programs that expect one form may not understand the other, so the terminal must honor the selected reply format.

**In practice.** A session startup script can pick the operating level and choose 7-bit or 8-bit terminal replies together in a single setup command.

**Expected result.** The heading and explanation remain on screen. The terminal was asked for the cursor position at row 5, column 17; the answer is displayed below. The scored check also verifies its one-byte CSI prefix, which is not itself a visible mark on the screen. The displayed answer normalizes both prefix forms to ESC \[; only the scored raw-byte check distinguishes them.

![Correct result for “The compatibility command chooses the reply prefix”](../dec-vt220/level/decscl-pc-selects-reply-form/exemplar.png)

*Passing demo with **xterm acting as an eight-bit VT220** as a stand-in.*

[Compare terminals on 5 tests](dec-vt220/_tests-1.md#c-cec620954014)

<a id="from-dec-vt220-area-modes"></a>

#### Modes

- [Hiding and showing the cursor](#b-dec-vt220-modes-dectcem-is-a-mode)
- [Switching between national and international alphabets](#b-dec-vt220-modes-decnrcm-is-a-mode)

<a id="b-dec-vt220-modes-dectcem-is-a-mode"></a>

##### [Hiding and showing the cursor](../dec-vt220/modes/dectcem-is-a-mode/README.md)

Programs that draw animations, progress bars or full-screen pictures often hide the blinking cursor so it does not flicker around the screen, and show it again when they are done. The terminal keeps a single on/off switch for this.

**In practice.** A pop-up menu can hide the cursor while it is open. By checking the setting first, it avoids making a previously hidden cursor visible when it closes.

**Expected result.** There should be no cursor block at the end of the arrow on row 6. On a terminal that can report the switch, "Terminal answered:" must say ?25 is reset, matching "Correct answer". A real VT220 cannot send that report, so an unavailable report does not mean hiding failed. The picture shows whether the cursor is hidden; the scored check only reads the switch.

![Correct result for “Hiding and showing the cursor”](../dec-vt220/modes/dectcem-is-a-mode/exemplar.png)

*Passing demo with **xterm acting as a VT220** as a stand-in.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-c47a58630471)

<a id="b-dec-vt220-modes-decnrcm-is-a-mode"></a>

##### [Switching between national and international alphabets](../dec-vt220/modes/decnrcm-is-a-mode/README.md)

VT220s can work with one of several national 7-bit alphabets, in which a few symbols are replaced by letters such as £, Ä or Ø, or with DEC's 8-bit multinational alphabet that has all of them at once. A single switch selects between the two ways of working.

**In practice.** A login script can switch on a national character set for a seven-bit accounting program and switch it off again for international text.

**Expected result.** The terminal was asked to switch to national alphabets. On a terminal that can report this switch, "Terminal answered:" should say ?42 is set, matching "Correct answer". A real VT220 cannot send this report. No alphabet sample is drawn here, so this picture does not demonstrate that any letters changed.

![Correct result for “Switching between national and international alphabets”](../dec-vt220/modes/decnrcm-is-a-mode/exemplar.png)

*Passing demo with **xterm acting as a VT220** as a stand-in.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-c544d451a69e)

<a id="from-dec-vt220-area-rendering"></a>

#### Rendering

- [Hiding the text cursor](#b-dec-vt220-rendering-dectcem-hides-cursor)
- [Drawing a small downloaded hollow box](#b-dec-vt220-rendering-decdld-loads-custom-glyph)

<a id="b-dec-vt220-rendering-dectcem-hides-cursor"></a>

##### [Hiding the text cursor](../dec-vt220/rendering/dectcem-hides-cursor/README.md)

The cursor is positioned between two square brackets and switched off. The letters remain; only the cursor should disappear.

**In practice.** A system monitor hides the cursor while repainting twenty bars across the screen so a blinking block never flickers over half-drawn rows.

**Expected result.** Row 8 reads Cursor target: \[ \]. The blank inside the brackets has no visible cursor block or underline. A mode report alone cannot prove it vanished.

![Correct result for “Hiding the text cursor”](../../results/media/2d/2d1347e883c8b90140fe19aeeb524aeadfea79890a8685442618faa53080fd8d.png)

*Passing demo on **common-term in an isolated X11 window**.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-df560106c4f5)

<a id="b-dec-vt220-rendering-decdld-loads-custom-glyph"></a>

##### [Drawing a small downloaded hollow box](../dec-vt220/rendering/decdld-loads-custom-glyph/README.md)

A program can supply its own tiny letter shapes. This demo supplies a hollow box and draws it three times, then switches back to ordinary letters. It tests one shape, not a complete downloadable font.

**In practice.** A circuit viewer can upload the shape of a resistor and then put a copy anywhere on the screen with a single character.

**Expected result.** Row 6 says ASCII: !!! with ordinary exclamation marks. Row 8 says Custom: followed by three hollow rectangular boxes, not exclamation marks. The boxes have seven dot columns and ten dot rows before the emulator scales them to its font. Row 10 says Back to ASCII: !!! with ordinary punctuation again.

```
 1  Drawing a small downloaded hollow box
 6  ASCII: !!!
 8  Custom: ▯▯▯
10  Back to ASCII: !!!
```

**Illustration.** Left-hand numbers mark screen rows and omit blank rows. Each sample transmits !!!, while row 8 designates the DECDLD soft font mapping exclamation marks to a 7-by-10 hollow rectangle.

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-a48a97ac797f)

<a id="from-dec-vt220-area-reports"></a>

#### Reports

- [Asking the terminal for its model number and version](#b-dec-vt220-reports-da2-reply-shape)
- [Asking whether a printer is attached](#b-dec-vt220-reports-dsr-printer-status-answered)
- [Asking whether the programmable keys are locked](#b-dec-vt220-reports-dsr-udk-status-answered)
- [Asking which keyboard language is set](#b-dec-vt220-reports-dsr-keyboard-language-answered)
- [Identifying as a VT220](#b-dec-vt100-reports-da1-vt100-parameters-in-dec-vt220)

<a id="b-dec-vt220-reports-da2-reply-shape"></a>

##### [Asking the terminal for its model number and version](../dec-vt220/reports/da2-reply-shape/README.md)

Besides asking what kind of device the terminal is, a program can ask a second question: which model it is, which firmware version it runs and which options are fitted. The answer is a short coded reply with a few numbers, which programs use to work around known quirks of particular models.

**In practice.** When a key sequence goes wrong, a diagnostic tool can include the model and firmware version in its report.

**Expected result.** The terminal was asked for its model number and version. The line "Terminal answered:" shows its reply character by character: ESC \[ &gt;, at least two numbers separated by ; and a final c, like the example on the line "Correct answer:" (a VT220 sends 1 as its first number and three numbers in all; the version and options vary). "(no answer)", a reply without the &gt;, or one with fewer than two numbers, is a failure.

![Correct result for “Asking the terminal for its model number and version”](../dec-vt220/reports/da2-reply-shape/exemplar.png)

*Passing demo with **xterm acting as a VT220** as a stand-in.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-6401cbacb521)

<a id="b-dec-vt220-reports-dsr-printer-status-answered"></a>

##### [Asking whether a printer is attached](../dec-vt220/reports/dsr-printer-status-answered/README.md)

A VT220 has a socket for a local printer, and a program can ask the terminal whether a printer is attached and ready before sending it anything to print. The terminal answers with one of three coded replies: ready, not ready, or no printer. (Later DEC terminals that can serve two sessions at once have two more: busy, and in use by the other session.)

**In practice.** Before sending a fifty-page invoice run to the local printer port, a billing program asks the terminal whether a printer is connected and ready.

**Expected result.** The terminal was asked about its printer. The line "Terminal answered:" must show one of the answers listed under it: ESC \[ ? 1 0 n (ready), ESC \[ ? 1 1 n (not ready) or ESC \[ ? 1 3 n (no printer), or the two-session answers ESC \[ ? 1 8 n and ESC \[ ? 1 9 n; a terminal with no printer port at all would normally say ESC \[ ? 1 3 n. "(no answer)" or anything else is a failure.

![Correct result for “Asking whether a printer is attached”](../dec-vt220/reports/dsr-printer-status-answered/exemplar.png)

*Passing demo with **xterm acting as a VT220** as a stand-in.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-de0420cb8b10)

<a id="b-dec-vt220-reports-dsr-udk-status-answered"></a>

##### [Asking whether the programmable keys are locked](../dec-vt220/reports/dsr-udk-status-answered/README.md)

On a VT220 a program can load its own text into the function keys, unless the user has locked them in the terminal's set-up. A program asks first whether the keys are locked, and the terminal answers with one of two coded replies: unlocked or locked.

**In practice.** Before loading shortcut strings into Shift-function keys, a menu asks the terminal whether the user locked programmable keys in setup.

**Expected result.** The terminal was asked whether its programmable keys are locked. The line "Terminal answered:" must show ESC \[ ? 2 0 n (unlocked) or ESC \[ ? 2 1 n (locked), as listed under it. "(no answer)" or anything else is a failure.

![Correct result for “Asking whether the programmable keys are locked”](../dec-vt220/reports/dsr-udk-status-answered/exemplar.png)

*Passing demo with **xterm acting as a VT220** as a stand-in.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-fff2f5cbb0c5)

<a id="b-dec-vt220-reports-dsr-keyboard-language-answered"></a>

##### [Asking which keyboard language is set](../dec-vt220/reports/dsr-keyboard-language-answered/README.md)

DEC keyboards came in many national layouts, and a program can ask the terminal which one it has, for example to know which characters the user can type. The terminal answers with a coded reply that carries a number for the language, such as 1 for North American or 7 for German.

**In practice.** A help screen can choose key labels that match the layout of the keyboard plugged into the terminal.

**Expected result.** The terminal was asked for its keyboard language. The line "Terminal answered:" must start with ESC \[ ? 2 7 ; followed by a language number and end in n, like the example under it (1 is North American); later terminals add more numbers before the n. "(no answer)" or a reply that does not start ESC \[ ? 2 7 is a failure.

![Correct result for “Asking which keyboard language is set”](../dec-vt220/reports/dsr-keyboard-language-answered/exemplar.png)

*Passing demo with **xterm acting as a VT220** as a stand-in.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-5a01df993b36)

<a id="b-dec-vt100-reports-da1-vt100-parameters-in-dec-vt220"></a>

##### [Identifying as a VT220](../dec-vt100/reports/da1-vt100-parameters/README.md#in-dec-vt220)

A VT220 answers a device-identification question with 62, followed by numbers for its optional features. This tells programs which generation of terminal they are using.

**In practice.** A program seeing 62 in the reply can choose VT220 commands and check the accompanying list for options such as programmable keys.

**Expected result.** The terminal's answer starts with ESC \[ ? 6 2, like the correct answer above it. Numbers after 62 describe optional features and may differ.

![Correct result for “Identifying as a VT220”](../dec-vt100/reports/da1-vt100-parameters/in-dec-vt220/exemplar.png)

*Passing demo with **xterm acting as a VT220** as a stand-in.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-b26046403d96)

<a id="from-dec-vt220-area-reset"></a>

#### Reset

- [A soft reset does not move the cursor](#b-dec-vt220-reset-decstr-keeps-cursor-position)
- [A soft reset undoes a scrolling region and relative addressing](#b-dec-vt220-reset-decstr-resets-origin-mode-and-margins)
- [A soft reset turns automatic wrapping off](#b-dec-vt220-reset-decstr-turns-autowrap-off)
- [A soft reset switches typing over back on](#b-dec-vt220-reset-decstr-resets-insert-mode)
- [A soft reset makes new text plain and erasable again](#b-dec-vt220-reset-decstr-resets-character-attributes)
- [A soft reset forgets a saved cursor position](#b-dec-vt220-reset-decstr-resets-saved-cursor)
- [A soft reset brings back ordinary letters](#b-dec-vt220-reset-decstr-resets-character-sets)

<a id="b-dec-vt220-reset-decstr-keeps-cursor-position"></a>

##### [A soft reset does not move the cursor](../dec-vt220/reset/decstr-keeps-cursor-position/README.md)

A program can ask the terminal for a "soft reset", which puts its settings back to their defaults without clearing the screen. Unlike a full reset, it must leave the cursor where it was, so a program can tidy up the terminal's settings in the middle of drawing and carry on writing at the same place.

**In practice.** Before printing a fresh prompt, a shell can send a soft reset to clear stray terminal modes while keeping the cursor on the current line.

**Expected result.** The cursor was put on the dot after "Soft reset here -&gt;" in row 8, and then the terminal got a soft reset. A \* was written straight after the reset, so it should cover that dot. The line "Terminal answered:" must match the line above it, "Correct answer: row 8, column 41", the place just after the \*. A terminal that sends the cursor home on a soft reset puts the \* in the top-left corner over the first letter of the title, and answers row 1, column 2.

![Correct result for “A soft reset does not move the cursor”](../dec-vt220/reset/decstr-keeps-cursor-position/exemplar.png)

*Passing demo with **xterm acting as a VT220** as a stand-in.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-b7fb9c735516)

<a id="b-dec-vt220-reset-decstr-resets-origin-mode-and-margins"></a>

##### [A soft reset undoes a scrolling region and relative addressing](../dec-vt220/reset/decstr-resets-origin-mode-and-margins/README.md)

Programs can fence off a band of rows as a scrolling region and tell the terminal to count cursor positions from the top of that band. A soft reset must undo both, so the next program finds the whole screen scrolling and row numbers counted from the top of the screen.

**In practice.** Sending a soft reset after an interrupted split-screen program removes its scrolling region and origin mode while leaving the error message visible on screen.

**Expected result.** Rows 5 to 10 were made a scrolling region with positions counted from its top, then the terminal got a soft reset. The A covers the dot at the start of row 12 (counted from the top of the screen), and the B covers the dot at the start of row 11, because a line feed from row 10 simply moved down. The sentence on row 6 has not moved. If origin mode survived, the A lands on row 10 instead; if the scrolling region survived, the line feed scrolls rows 5 to 10 up, the sentence moves to row 5 and the B ends up on row 10.

![Correct result for “A soft reset undoes a scrolling region and relative addressing”](../dec-vt220/reset/decstr-resets-origin-mode-and-margins/exemplar.png)

*Passing demo with **xterm acting as a VT220** as a stand-in.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-9ef8490b1f93)

<a id="b-dec-vt220-reset-decstr-turns-autowrap-off"></a>

##### [A soft reset turns automatic wrapping off](../dec-vt220/reset/decstr-turns-autowrap-off/README.md)

With automatic wrapping off, text that reaches the right edge of the screen does not continue on the next line: each further character overwrites the last column. DEC's terminals switch wrapping off on a soft reset, so a program that wants wrapping after a soft reset has to turn it back on.

**In practice.** A shell that expects long commands to continue on the next row needs to turn wrapping back on after a soft reset.

**Expected result.** After the soft reset, the letters ABCDE were written starting in column 77 of row 5. With wrapping off, the row ends in ABCE: D and then E both land in the last column, E on top of D, and the dot at the start of row 6 stays visible. A terminal that leaves wrapping on shows ABCD at the end of row 5 and puts the E over the dot on row 6.

```
 1  A soft reset turns automatic wrapping off
 3  Wrapping was on; after a soft reset ABCDE was written from column 77.
 5  With wrapping off this row ends ABCE, at the far right ->                   ABCE
 6  . <- this dot stays: E must not wrap onto this row
```

**Illustration.** Left-hand numbers mark screen rows and omit blank rows. DECSTR disables auto-wrap, placing D in column 80 and overwriting column 80 with E.

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-b2ce33fdaf52)

<a id="b-dec-vt220-reset-decstr-resets-insert-mode"></a>

##### [A soft reset switches typing over back on](../dec-vt220/reset/decstr-resets-insert-mode/README.md)

In insert mode, each new character pushes the rest of the line to the right; in the normal replace mode it simply overwrites what is there. A soft reset must put the terminal back into replace mode, or every later program would scramble its lines by pushing old text along.

**In practice.** If an editor leaves insert mode on, a soft reset lets a progress display replace its old digits without pushing them to the right.

**Expected result.** Row 7 first held 0123456789. Insert mode was turned on, the terminal got a soft reset, and ABC was written at the start of row 7. Row 7 must read ABC3456789: the letters replaced 0, 1 and 2. If insert mode survived the reset, the row reads ABC0123456789 instead.

![Correct result for “A soft reset switches typing over back on”](../dec-vt220/reset/decstr-resets-insert-mode/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-7b9bfd68ed80)

<a id="b-dec-vt220-reset-decstr-resets-character-attributes"></a>

##### [A soft reset makes new text plain and erasable again](../dec-vt220/reset/decstr-resets-character-attributes/README.md)

Text styles such as reverse video, and the "protected" mark that keeps text safe from selective erasing, apply to everything written after they are switched on. A soft reset must switch both off, so text written after it looks plain and can be erased.

**In practice.** If a build script stops midway through a bold highlighted error banner, a soft reset clears bold and protection settings for new text while keeping the banner readable.

**Expected result.** The word BLINKING on row 14 was written before the soft reset and flashes on and off. Row 6, written after the reset, reads "This line must be plain, not in reverse video." in ordinary, steady characters. Row 8 has been selectively erased and is empty. The reset must clear styles for new text, not change the blinking text already drawn.

![Correct result for “A soft reset makes new text plain and erasable again”](../dec-vt220/reset/decstr-resets-character-attributes/exemplar.gif)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-d213512c8b82)

<a id="b-dec-vt220-reset-decstr-resets-saved-cursor"></a>

##### [A soft reset forgets a saved cursor position](../dec-vt220/reset/decstr-resets-saved-cursor/README.md)

A program can save the cursor position and later jump back to it. A soft reset must forget the saved position, so a later "jump back" goes to the top-left corner instead of to a place some earlier program chose.

**In practice.** A program that restores the cursor before saving its own position starts in the top-left corner after a soft reset. It cannot jump back into a previous program’s form.

**Expected result.** The cursor position was saved on the dot after "saved here -&gt;" in row 5, the terminal got a soft reset, and then the cursor was told to go back to the saved position. It should go to the top-left corner. The line "Terminal answered:" must match the line above it, "Correct answer: row 1, column 1". A terminal that kept the saved position answers row 5, column 30.

![Correct result for “A soft reset forgets a saved cursor position”](../dec-vt220/reset/decstr-resets-saved-cursor/exemplar.png)

*Passing demo with **xterm acting as a VT220** as a stand-in.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-6c12faf2cc02)

<a id="b-dec-vt220-reset-decstr-resets-character-sets"></a>

##### [A soft reset brings back ordinary letters](../dec-vt220/reset/decstr-resets-character-sets/README.md)

Terminals can switch to a line-drawing alphabet, in which letters such as q and x show up as pieces of boxes. A soft reset must switch back to the ordinary alphabet, or a program that crashed while drawing boxes would leave every later letter turned into lines.

**In practice.** After an accidental binary dump, the prompt may look like a string of box corners. A soft reset brings back ordinary letters without erasing the error message.

**Expected result.** Row 2 contains a small box top: the letters lqqk as they look while the line-drawing alphabet is on, before any reset. Rows 4 and 5 must both show the plain letters lqqk. Row 4 was typed after a soft reset that followed redefining the normal alphabet; row 5 after another soft reset that followed switching to a second alphabet. A terminal that keeps the line-drawing alphabet draws box pieces on row 4 or row 5 instead.

![Correct result for “A soft reset brings back ordinary letters”](../../results/media/04/041c3b63e281e4a01908e379516eaac8151e7419d53f375230d534fac740b727.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 4 tests](dec-vt220/_tests-1.md#c-0b82409952c4)

<a id="from-ecma-48"></a>

<details><summary>From ECMA-48 · 39 behaviours</summary>

[Control characters](#from-ecma-48-area-controls) · [Cursor](#from-ecma-48-area-cursor) · [Editing](#from-ecma-48-area-edit) · [Erasing](#from-ecma-48-area-erase) · [Reports](#from-ecma-48-area-reports) · [Scrolling](#from-ecma-48-area-scroll) · [Text styles](#from-ecma-48-area-sgr) · [Tab stops](#from-ecma-48-area-tabs)

<a id="from-ecma-48-area-controls"></a>

#### Control characters

- [Moving back one character](#b-ecma-48-controls-bs-moves-back-one-position)
- [Returning to the start of a line](#b-ecma-48-controls-cr-moves-to-line-home)
- [Moving down without returning left](#b-ecma-48-controls-lf-moves-to-following-line)
- [Keeping the column during a vertical tab](#b-ecma-48-controls-vt-preserves-character-position)
- [Keeping the column during a form feed](#b-ecma-48-controls-ff-preserves-character-position)

<a id="b-ecma-48-controls-bs-moves-back-one-position"></a>

##### [Moving back one character](../ecma-48/controls/bs-moves-back-one-position/README.md)

In this left-to-right example, a backspace moves the cursor left without printing a character. A program can then replace the character it has just written.

**In practice.** A spinner can replace one symbol with the next by stepping back one place between frames.

**Expected result.** A covers the dot at row 8, column 19. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 8, column 19. If the move fails, the dot remains and A lands elsewhere.

![Correct result for “Moving back one character”](../ecma-48/controls/bs-moves-back-one-position/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](dec-vt220/_tests-2.md#c-35f28f8e741c)

<a id="b-ecma-48-controls-cr-moves-to-line-home"></a>

##### [Returning to the start of a line](../ecma-48/controls/cr-moves-to-line-home/README.md)

With the line starting at the left edge, a carriage return sends the cursor back there without moving down. It lets a program rewrite a progress message in place.

**In practice.** A file downloader updates 42% to 43% on one row by sending a carriage return to jump back to column 1 without moving down.

**Expected result.** A covers the dot at row 8, column 1. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 8, column 1. If the move fails, the dot remains and A lands elsewhere.

![Correct result for “Returning to the start of a line”](../ecma-48/controls/cr-moves-to-line-home/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](dec-vt220/_tests-2.md#c-c3c3ead07720)

<a id="b-ecma-48-controls-lf-moves-to-following-line"></a>

##### [Moving down without returning left](../ecma-48/controls/lf-moves-to-following-line/README.md)

A line feed moves the cursor down a line while keeping its column. A program sends a separate carriage return when it also wants to go back to the left edge.

**In practice.** When automatic newline translation is off, a program must pair carriage return with line feed because a bare line feed drops straight down the current column and staggers text.

**Expected result.** A covers the dot at row 9, column 20. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 9, column 20. If the move fails, the dot remains and A lands elsewhere.

![Correct result for “Moving down without returning left”](../ecma-48/controls/lf-moves-to-following-line/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](dec-vt220/_tests-2.md#c-34df4c0c5c92)

<a id="b-ecma-48-controls-vt-preserves-character-position"></a>

##### [Keeping the column during a vertical tab](../ecma-48/controls/vt-preserves-character-position/README.md)

This old printer control asks for the next line tabulation stop. The character position across the line stays the same. Here only that sideways position is checked, not where the terminal moves vertically. DEC terminals instead move down just one row.

**In practice.** A column of figures stays aligned if a report starts each new line with a vertical tab while the cursor is at the start of the column.

**Expected result.** On this DEC reference, A is on row 9 in the column marked by the two vertical bars. The terminal reply below the drawing ends in 20 R, reporting column 20. Only the column is scored; no particular row is required. A wrong column puts A out of line with the bars; the reply then also reports a column other than 20.

![Correct result for “Keeping the column during a vertical tab”](../ecma-48/controls/vt-preserves-character-position/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](dec-vt220/_tests-2.md#c-9c0ee8689b98)

<a id="b-ecma-48-controls-ff-preserves-character-position"></a>

##### [Keeping the column during a form feed](../ecma-48/controls/ff-preserves-character-position/README.md)

This old printer control asks for the page home line of the next form or page. The character position across the line stays the same. Here only that sideways position is checked, not where the terminal moves vertically. DEC terminals instead move down just one row.

**In practice.** A viewer showing a printer file must also send a carriage return if it wants the text after a page break to start at the left edge.

**Expected result.** On this DEC reference, A is on row 9 in the column marked by the two vertical bars. The terminal reply below the drawing ends in 20 R, reporting column 20. Only the column is scored; no particular row is required. A wrong column puts A out of line with the bars; the reply then also reports a column other than 20.

![Correct result for “Keeping the column during a form feed”](../ecma-48/controls/ff-preserves-character-position/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](dec-vt220/_tests-2.md#c-67c71f0da6c1)

<a id="from-ecma-48-area-cursor"></a>

#### Cursor

- [Jumping the cursor to a row and column](#b-ecma-48-cursor-cup)
- [Leaving out the row or column of a cursor jump](#b-ecma-48-cursor-cup-default-parameters)
- [Moving the cursor up](#b-ecma-48-cursor-cuu-moves-cursor-up)
- [Moving the cursor down](#b-ecma-48-cursor-cud-moves-cursor-down)
- [Moving the cursor right](#b-ecma-48-cursor-cuf-moves-cursor-right)
- [Moving the cursor left](#b-ecma-48-cursor-cub-moves-cursor-left)
- [Jumping the cursor to a row and column (second form)](#b-ecma-48-cursor-hvp-moves-cursor-to-line-and-column)

<a id="b-ecma-48-cursor-cup"></a>

##### [Jumping the cursor to a row and column](../ecma-48/cursor/cup/README.md)

A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. Full-screen programs such as text editors, file managers and status bars depend on it to put each piece of text exactly where it belongs.

**In practice.** To change the last digit of a spreadsheet total, the program can jump straight to row 14, column 28 and send one digit.

**Expected result.** A rectangular frame with + corners, - along the top and bottom and | down both sides, with the sentence "This line should be inside the box" inside it, and the cursor resting in the gap of the brackets at the end of "The cursor should rest between these brackets: \[ \]". When jumps go to the wrong place the frame comes out broken or scattered, the sentence lands outside it, and the cursor sits somewhere else.

![Correct result for “Jumping the cursor to a row and column”](../ecma-48/cursor/cup/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](dec-vt220/_tests-2.md#c-0f53f376d8a8)

<a id="b-ecma-48-cursor-cup-default-parameters"></a>

##### [Leaving out the row or column of a cursor jump](../ecma-48/cursor/cup-default-parameters/README.md)

When a program leaves a number out of a cursor jump, the terminal uses 1 in its place: with no numbers at all the cursor goes to the top-left corner, and with no column it goes to column 1. Programs and terminal libraries send these short forms all the time, for example to return to the top-left corner before redrawing the screen.

**In practice.** A system monitor can start every refresh in the top-left corner with three bytes on a seven-bit connection.

**Expected result.** On the top row the letters A and B sit in columns 1 and 7, each covering the dot that marked its place, and the letters C and D sit at the start of rows 10 and 12, covering their dots. A legend explains each jump, and the line "Letters that land here missed their jump:" has nothing after the colon. When a missing number is not taken as 1, a dot stays visible and its letter turns up somewhere else, often after that line.

![Correct result for “Leaving out the row or column of a cursor jump”](../ecma-48/cursor/cup-default-parameters/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 5 tests](dec-vt220/_tests-2.md#c-fe2386148702)

<a id="b-ecma-48-cursor-cuu-moves-cursor-up"></a>

##### [Moving the cursor up](../ecma-48/cursor/cuu-moves-cursor-up/README.md)

A program can move the cursor up a given number of rows while it stays in the same column. Editors use it to step back to an earlier line, and progress displays use it to go back up and redraw what they printed before.

**In practice.** A multi-line build display climbs up five rows in one move to rewrite five parallel progress bars in place.

**Expected result.** Two letters were written after moving the cursor up from row 20: A, moved up 5 rows, covers the dot in row 15, and B, moved up with no number given (meaning 1 row), covers the dot in row 19. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the move goes wrong, a dot stays visible and its letter lands in another row, and the answer names a different row.

![Correct result for “Moving the cursor up”](../ecma-48/cursor/cuu-moves-cursor-up/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-c45199e546cc)

<a id="b-ecma-48-cursor-cud-moves-cursor-down"></a>

##### [Moving the cursor down](../ecma-48/cursor/cud-moves-cursor-down/README.md)

A program can move the cursor down a given number of rows while it stays in the same column. Programs use it to step to a later line without printing anything and without going back to the start of the line.

**In practice.** A screen library steps straight down three rows in column 40 with a single cursor-down command when nothing in between needs changing.

**Expected result.** Two letters were written after moving the cursor down from row 8: A, moved down 7 rows, covers the dot in row 15, and B, moved down with no number given (meaning 1 row), covers the dot in row 9. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the move goes wrong, a dot stays visible and its letter lands in another row, and the answer names a different row.

![Correct result for “Moving the cursor down”](../ecma-48/cursor/cud-moves-cursor-down/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-8929e9012000)

<a id="b-ecma-48-cursor-cuf-moves-cursor-right"></a>

##### [Moving the cursor right](../ecma-48/cursor/cuf-moves-cursor-right/README.md)

A program can move the cursor a given number of columns to the right on the same row without printing anything, so whatever is already on the screen there stays untouched. Programs use it to skip over text they do not want to rewrite.

**In practice.** When you change the quantity and price on an invoice, the program can skip over the unchanged item description between them.

**Expected result.** On row 8, A was written after moving 20 columns right from the bar in column 10 and covers the dot in column 30. On row 12, B was written after moving right with no number given (meaning 1 column) from the bar in column 10 and sits right after the bar, covering the dot. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar.

![Correct result for “Moving the cursor right”](../ecma-48/cursor/cuf-moves-cursor-right/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-edd6751192c0)

<a id="b-ecma-48-cursor-cub-moves-cursor-left"></a>

##### [Moving the cursor left](../ecma-48/cursor/cub-moves-cursor-left/README.md)

A program can move the cursor a given number of columns to the left on the same row. Line editors in shells use it when you press the left arrow key or delete characters, to put the cursor back over text already shown.

**In practice.** A shell can take the cursor back over a mistyped file name so you can correct the first letter without retyping the rest.

**Expected result.** On row 8, A was written after moving 20 columns left from the bar in column 50 and covers the dot in column 30. On row 12, B was written after moving left with no number given (meaning 1 column) from the bar in column 50 and covers the dot just before the bar. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar.

![Correct result for “Moving the cursor left”](../ecma-48/cursor/cub-moves-cursor-left/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-37a81077e369)

<a id="b-ecma-48-cursor-hvp-moves-cursor-to-line-and-column"></a>

##### [Jumping the cursor to a row and column (second form)](../ecma-48/cursor/hvp-moves-cursor-to-line-and-column/README.md)

Besides the usual cursor jump, the standard has a second code that also moves the cursor straight to a given row and column. Older programs and some printers' drivers send this form, so a terminal has to understand both.

**In practice.** A viewer opening a saved text drawing may find both forms of the cursor jump in the file. Missing one can put a whole border in the wrong place.

**Expected result.** Three letters were written after jumps with the second form: A, sent to row 8, column 40, covers the dot there; B, sent with only a row, 12, covers the dot at the start of row 12; C, sent with only a column, 79, covers the dot at the right end of the top row. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the jumps go wrong, dots stay visible and the letters land somewhere else.

![Correct result for “Jumping the cursor to a row and column (second form)”](../ecma-48/cursor/hvp-moves-cursor-to-line-and-column/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 5 tests](dec-vt220/_tests-2.md#c-e433ca270d4a)

<a id="from-ecma-48-area-edit"></a>

#### Editing

- [Opening a gap in a row](#b-ecma-48-edit-ich-inserts-blank-characters)
- [Deleting characters from a row](#b-ecma-48-edit-dch-deletes-characters)
- [Inserting blank rows](#b-ecma-48-edit-il-inserts-blank-lines)
- [Deleting rows](#b-ecma-48-edit-dl-deletes-lines)
- [Typing in insert mode](#b-ecma-48-edit-irm-inserts-written-characters)

<a id="b-ecma-48-edit-ich-inserts-blank-characters"></a>

##### [Opening a gap in a row](../ecma-48/edit/ich-inserts-blank-characters/README.md)

A program can open a gap of blank characters at the cursor, pushing the rest of the row to the right. Editors use it when you type in the middle of a line, so that only the shifted part of the line has to move instead of being redrawn.

**In practice.** An editor opens a six-column blank gap at the cursor in one step before writing a six-letter word into the middle of an existing line.

**Expected result.** The alphabet was written on the "Terminal's result" row and five blanks were inserted in front of the letter J. That row now reads ABCDEFGHI, a five-character gap, then JKLMNOPQRSTUVWXYZ, exactly like the "Correct result" row above it. When insertion fails the alphabet is unbroken; when the gap opens in the wrong place or has the wrong width, the two rows no longer line up.

![Correct result for “Opening a gap in a row”](../ecma-48/edit/ich-inserts-blank-characters/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-3f96e2fd5728)

<a id="b-ecma-48-edit-dch-deletes-characters"></a>

##### [Deleting characters from a row](../ecma-48/edit/dch-deletes-characters/README.md)

A program can delete a given number of characters at the cursor, pulling the rest of the row left to close the gap. Editors and shells use it when you press Delete or Backspace in the middle of a line.

**In practice.** When you delete a letter midway through a 70-character command, the shell sends one delete-character code so the terminal pulls the tail left without re-sending it.

**Expected result.** The alphabet was written on the "Terminal's result" row and five characters were deleted starting at its letter J. That row now reads ABCDEFGHI followed directly by OPQRSTUVWXYZ, exactly like the "Correct result" row above it. When deletion fails the alphabet is complete; when the wrong number of characters goes, or the gap is not closed, the two rows no longer line up.

![Correct result for “Deleting characters from a row”](../ecma-48/edit/dch-deletes-characters/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-dbed14ac45aa)

<a id="b-ecma-48-edit-il-inserts-blank-lines"></a>

##### [Inserting blank rows](../ecma-48/edit/il-inserts-blank-lines/README.md)

A program can open up a given number of empty rows at the cursor's row, pushing the rows below it down. Editors and mail readers use it to make room for new lines in the middle of the screen without redrawing everything below.

**In practice.** When you split a paragraph, an editor can ask the terminal to make room for the new line. It only has to send the text that changed.

**Expected result.** Five numbered lines were written on rows 8 to 12 and two blank rows were inserted at row 10. Line 1 and line 2 stay on rows 8 and 9, rows 10 and 11 are empty, and lines 3, 4 and 5 now sit on rows 12, 13 and 14, each still saying the row it was written on. When insertion fails the five lines are still together on rows 8 to 12; when the wrong number of rows opens, the gap has a different height.

![Correct result for “Inserting blank rows”](../ecma-48/edit/il-inserts-blank-lines/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-ec2e664e31e0)

<a id="b-ecma-48-edit-dl-deletes-lines"></a>

##### [Deleting rows](../ecma-48/edit/dl-deletes-lines/README.md)

A program can delete a given number of rows starting at the cursor's row, pulling the rows below it up and leaving empty rows at the bottom. Editors and mail readers use it to remove lines from the middle of the screen without redrawing everything below.

**In practice.** Cutting a line in an editor sends one delete-line command to pull lower rows up, leaving only the single newly exposed bottom line to transmit.

**Expected result.** Seven numbered lines were written on rows 8 to 14 and two rows were deleted at row 10. Lines 1 and 2 stay on rows 8 and 9, lines 3 and 4 are gone, and lines 5, 6 and 7 now sit on rows 10, 11 and 12, each still saying the row it was written on; rows 13 and 14 are empty. When deletion fails, lines 3 and 4 are still there; when the wrong number of rows goes, a different line follows line 2.

![Correct result for “Deleting rows”](../ecma-48/edit/dl-deletes-lines/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-c7bdceb45172)

<a id="b-ecma-48-edit-irm-inserts-written-characters"></a>

##### [Typing in insert mode](../ecma-48/edit/irm-inserts-written-characters/README.md)

A terminal can be switched between overwriting text, like a typewriter, and inserting it, where whatever is under the cursor moves right to make room. Some editors and line editors switch insert mode on so that typing in the middle of a line does not destroy the rest of it.

**In practice.** On a slow line, the difference can be an entire sentence. Inserting a missing ASCII letter takes just one byte once insert mode is on.

**Expected result.** The alphabet was written on the "Terminal's result" row, insert mode was switched on, and the digits 123 were written at its letter K. That row now reads ABCDEFGHIJ123KLMNOPQRSTUVWXYZ, exactly like the "Correct result" row above it. A terminal without insert mode writes the digits over K, L and M instead, so the row shows ABCDEFGHIJ123NOPQRSTUVWXYZ and is three letters short.

![Correct result for “Typing in insert mode”](../ecma-48/edit/irm-inserts-written-characters/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-bf01e51aa654)

<a id="from-ecma-48-area-erase"></a>

#### Erasing

- [Erasing from the cursor to the end of the screen](#b-ecma-48-erase-ed-zero-erases-to-end-of-screen)
- [Erasing from the top of the screen to the cursor](#b-ecma-48-erase-ed-one-erases-from-start-of-screen)
- [Clearing the whole screen](#b-ecma-48-erase-ed-two-erases-whole-screen)
- [Erasing from the cursor to the end of the row](#b-ecma-48-erase-el-zero-erases-to-end-of-line)
- [Erasing from the start of the row to the cursor](#b-ecma-48-erase-el-one-erases-from-start-of-line)
- [Erasing the whole row](#b-ecma-48-erase-el-two-erases-whole-line)
- [Blanking out a few characters](#b-ecma-48-erase-ech-erases-characters-at-cursor)

<a id="b-ecma-48-erase-ed-zero-erases-to-end-of-screen"></a>

##### [Erasing from the cursor to the end of the screen](../ecma-48/erase/ed-zero-erases-to-end-of-screen/README.md)

A program can wipe everything from the cursor position to the bottom of the screen in one step, including the character under the cursor, while everything before it stays. Full-screen programs use it to clear the rest of the screen before redrawing it.

**In practice.** When you dismiss a list of possible completions, the shell can remove all the suggestions below the prompt in one go.

**Expected result.** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the screen was erased from there to the end. Rows 5 and 6 are still full of E, row 7 keeps exactly 29 E (columns 1 to 29), and rows 8 and 9 are empty, as is everything below. When the erase fails, E is left after column 29 on row 7 or on rows 8 and 9; when it erases too much, rows 5 and 6 or the start of row 7 are missing letters.

![Correct result for “Erasing from the cursor to the end of the screen”](../ecma-48/erase/ed-zero-erases-to-end-of-screen/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-f1a52ca03473)

<a id="b-ecma-48-erase-ed-one-erases-from-start-of-screen"></a>

##### [Erasing from the top of the screen to the cursor](../ecma-48/erase/ed-one-erases-from-start-of-screen/README.md)

A program can wipe everything from the top-left corner of the screen up to the cursor, including the character under the cursor, while everything after it stays. It is the mirror image of erasing to the end of the screen.

**In practice.** A chat program can clear the conversation without losing a half-written message on row 24. It starts the erase at the last column of row 23.

**Expected result.** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the screen was erased from the top down to that position; the explanations were written afterwards. Rows 5 and 6 are empty, row 7 starts with 30 blanks followed by 30 E, and rows 8 and 9 are still full of E. When the erase fails, E is left on rows 5 and 6 or in the first 30 columns of row 7; when it erases too much, letters are missing from column 31 on row 7 or from rows 8 and 9.

![Correct result for “Erasing from the top of the screen to the cursor”](../ecma-48/erase/ed-one-erases-from-start-of-screen/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](dec-vt220/_tests-2.md#c-c87556c4c38f)

<a id="b-ecma-48-erase-ed-two-erases-whole-screen"></a>

##### [Clearing the whole screen](../ecma-48/erase/ed-two-erases-whole-screen/README.md)

A program can wipe the entire screen in one step. This is what the clear command and full-screen programs do when they start, so that they draw on an empty screen.

**In practice.** A repeating status monitor wipes the whole screen every two seconds before drawing a fresh snapshot of system figures.

**Expected result.** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the whole screen was erased; the explanations were written afterwards. No E remains anywhere. When the erase fails or stops short, rows of E (or parts of them) are still visible.

![Correct result for “Clearing the whole screen”](../ecma-48/erase/ed-two-erases-whole-screen/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](dec-vt220/_tests-2.md#c-2feec50f7c94)

<a id="b-ecma-48-erase-el-zero-erases-to-end-of-line"></a>

##### [Erasing from the cursor to the end of the row](../ecma-48/erase/el-zero-erases-to-end-of-line/README.md)

A program can wipe the rest of the row from the cursor onwards, including the character under the cursor, without touching other rows. Shells and editors use it constantly to clear what is left of a line after rewriting its start.

**In practice.** Recalling a short command over a longer one in shell history prints the short command and erases to the end of the row so leftover letters vanish.

**Expected result.** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that row was erased from there to its end. Row 7 keeps exactly 29 E (columns 1 to 29); rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still runs to column 60; when it erases too much, other rows or the start of row 7 lose letters.

![Correct result for “Erasing from the cursor to the end of the row”](../ecma-48/erase/el-zero-erases-to-end-of-line/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-6c5fbb37cdfb)

<a id="b-ecma-48-erase-el-one-erases-from-start-of-line"></a>

##### [Erasing from the start of the row to the cursor](../ecma-48/erase/el-one-erases-from-start-of-line/README.md)

A program can wipe the start of the row up to the cursor, including the character under the cursor, while the rest of the row and the other rows stay. It is the mirror image of erasing to the end of the row.

**In practice.** A time-stamped log can hide the time by erasing back to the start of the row from the last digit. The message stays in place.

**Expected result.** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that row was erased from its start to the cursor. Row 7 shows 30 blanks followed by 30 E; rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still starts with E; when it erases too much, letters are missing after column 30 or from other rows.

![Correct result for “Erasing from the start of the row to the cursor”](../ecma-48/erase/el-one-erases-from-start-of-line/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](dec-vt220/_tests-2.md#c-debfad6e3532)

<a id="b-ecma-48-erase-el-two-erases-whole-line"></a>

##### [Erasing the whole row](../ecma-48/erase/el-two-erases-whole-line/README.md)

A program can wipe the entire row the cursor is on without touching any other row. Programs that update a status line or a progress bar in place use it to clear the old text first.

**In practice.** An installer wipes an entire temporary spinner row clean and returns to column 1 before printing a permanent completion line.

**Expected result.** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that whole row was erased. Row 7 is empty; rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still shows E (all of it, or one side of column 30); when it erases too much, other rows lose letters.

![Correct result for “Erasing the whole row”](../ecma-48/erase/el-two-erases-whole-line/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](dec-vt220/_tests-2.md#c-dd9a07b68140)

<a id="b-ecma-48-erase-ech-erases-characters-at-cursor"></a>

##### [Blanking out a few characters](../ecma-48/erase/ech-erases-characters-at-cursor/README.md)

A program can blank out a given number of characters from the cursor onwards, without moving the rest of the row. Editors and screen libraries use it to clear a short field quickly instead of printing spaces over it.

**In practice.** A form screen blanks an eight-character postcode field in place while leaving the vertical box border in column 9 untouched.

**Expected result.** Rows 5 to 9 were filled with the letter E, and on row 7 ten characters were erased starting at column 20. Row 7 shows 19 E, a gap of 10 blanks, then the remaining 31 E, which have not moved; the other rows are complete. When erasing fails, row 7 has no gap; when the gap has the wrong width, the E after it start in the wrong place or the letters after the gap have moved left.

![Correct result for “Blanking out a few characters”](../ecma-48/erase/ech-erases-characters-at-cursor/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-4dcce9791ce3)

<a id="from-ecma-48-area-reports"></a>

#### Reports

- [Asking the terminal where the cursor is](#b-ecma-48-reports-cpr-reply)
- [Asking the terminal what kind of device it is](#b-ecma-48-reports-da-request-answered)
- [Asking the terminal whether it is working](#b-ecma-48-reports-dsr-five-answered-with-status)

<a id="b-ecma-48-reports-cpr-reply"></a>

##### [Asking the terminal where the cursor is](../ecma-48/reports/cpr-reply/README.md)

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**In practice.** Before printing a fresh prompt, a shell asks where the cursor sits so a column past 1 reveals a previous command whose output lacked a final newline.

**Expected result.** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Correct result for “Asking the terminal where the cursor is”](../ecma-48/reports/cpr-reply/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 4 tests](dec-vt220/_tests-2.md#c-1b369e36860f)

<a id="b-ecma-48-reports-da-request-answered"></a>

##### [Asking the terminal what kind of device it is](../ecma-48/reports/da-request-answered/README.md)

A program can ask the terminal to identify itself, and the terminal answers with a short coded reply describing what kind of device it is. Editors and terminal libraries use the answer to decide which features they can rely on, and some ask while starting up, so a terminal that never answers can leave them waiting.

**In practice.** A program can follow an optional query with an identity request. When the identity reply arrives, it knows it can stop waiting for the earlier answer.

**Expected result.** The terminal was asked to identify itself. The line "Terminal answered:" shows its reply character by character: ESC \[, possibly a mark such as ?, numbers separated by ; and a final c, for example ESC \[ ? 1 ; 0 c from a VT100 without options. "(no answer)", or a reply that does not end in c, means the terminal did not identify itself.

![Correct result for “Asking the terminal what kind of device it is”](../ecma-48/reports/da-request-answered/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-1f00584f0828)

<a id="b-ecma-48-reports-dsr-five-answered-with-status"></a>

##### [Asking the terminal whether it is working](../ecma-48/reports/dsr-five-answered-with-status/README.md)

A program can ask the terminal whether it is in working order, and the terminal answers with a short coded reply, normally meaning "ready, nothing wrong". Programs use it to check that a terminal is connected and responding before sending it more work.

**In practice.** A host can check a serial terminal before sending a login screen. If the reply reports a fault, the host can alert the operator.

**Expected result.** The terminal was asked whether it is working. The line "Terminal answered:" shows its reply character by character, normally ESC \[ 0 n, meaning ready with no malfunction. Replies with 1 or 2 mean busy and replies with 3 or 4 mean a malfunction; these are also valid answers. "(no answer)" means it never replied.

![Correct result for “Asking the terminal whether it is working”](../ecma-48/reports/dsr-five-answered-with-status/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](dec-vt220/_tests-2.md#c-1cc7655397eb)

<a id="from-ecma-48-area-scroll"></a>

#### Scrolling

- [Going to the start of the next row in one step](#b-ecma-48-scroll-nel-moves-to-start-of-next-line)
- [Stepping the cursor up one row](#b-ecma-48-scroll-ri-moves-cursor-up-one-line)

<a id="b-ecma-48-scroll-nel-moves-to-start-of-next-line"></a>

##### [Going to the start of the next row in one step](../ecma-48/scroll/nel-moves-to-start-of-next-line/README.md)

A program can move the cursor to the start of the next row with a single code, doing the work of a carriage return and a line feed together. Some systems end their lines with it instead of the usual pair of characters.

**In practice.** A program displaying one record per line can finish each record with a single control. The next record starts against the left margin.

**Expected result.** A was written after one next-line step from row 5, column 40 and covers the dot at the start of row 6. B was written after two next-line steps from row 10, column 40 and covers the dot at the start of row 12. The line "Terminal answered:" matches the line above it, "Correct answer: row 6, column 1". When the step goes wrong, a dot stays visible and its letter lands elsewhere, often still in column 40 or one row too far.

![Correct result for “Going to the start of the next row in one step”](../ecma-48/scroll/nel-moves-to-start-of-next-line/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-6eb10d8a6a3c)

<a id="b-ecma-48-scroll-ri-moves-cursor-up-one-line"></a>

##### [Stepping the cursor up one row](../ecma-48/scroll/ri-moves-cursor-up-one-line/README.md)

A program can step the cursor up one row in the same column with a single code, the reverse of a line feed. Pagers and editors use it, together with its scrolling at the top of the screen, to show the line above when you scroll backwards.

**In practice.** An editor can revisit the line above without knowing its row number. At the top margin the same command makes room for an earlier line.

**Expected result.** A was written after one step up from row 10, column 40 and covers the dot on row 9. B was written after three steps up from row 20, column 10 and covers the dot on row 17. The line "Terminal answered:" matches the line above it, "Correct answer: row 9, column 40". When the step goes wrong, a dot stays visible and its letter lands in another row or column.

![Correct result for “Stepping the cursor up one row”](../ecma-48/scroll/ri-moves-cursor-up-one-line/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-aeb2d43a9522)

<a id="from-ecma-48-area-sgr"></a>

#### Text styles

- [Bold text](#b-ecma-48-sgr-sgr-one-selects-bold)
- [Underlined text](#b-ecma-48-sgr-sgr-four-selects-underline)
- [Blinking text](#b-ecma-48-sgr-sgr-five-selects-blink)
- [Reverse-video text](#b-ecma-48-sgr-sgr-seven-selects-negative-image)
- [Switching all text styles off at once](#b-ecma-48-sgr-sgr-zero-cancels-all-renditions)
- [Switching one text style off](#b-ecma-48-sgr-sgr-cancel-codes-clear-one-rendition)

<a id="b-ecma-48-sgr-sgr-one-selects-bold"></a>

##### [Bold text](../ecma-48/sgr/sgr-one-selects-bold/README.md)

A program can switch on bold (or brighter) text for whatever it writes next, until it switches it off again. Programs use it for headings, warnings and the names of things you should notice.

**In practice.** A manual page turns bold on for section headings and command flags so key terms stand out on monochrome and colour screens alike.

**Expected result.** The word BOLD between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BOLD is drawn brighter or with thicker strokes, while the surrounding words look ordinary. When the terminal does not support this style, BOLD looks exactly like the words around it.

![Correct result for “Bold text”](../ecma-48/sgr/sgr-one-selects-bold/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 2 tests](dec-vt220/_tests-2.md#c-df6506743ea3)

<a id="b-ecma-48-sgr-sgr-four-selects-underline"></a>

##### [Underlined text](../ecma-48/sgr/sgr-four-selects-underline/README.md)

A program can switch on underlining for whatever it writes next, until it switches it off again. Programs use it to mark links, file names and the current choice in a menu.

**In practice.** A compiler diagnostic underlines the offending variable name directly inside the quoted line of source code.

**Expected result.** The word UNDERLINED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal UNDERLINED has a line under it, while the surrounding words look ordinary. When the terminal does not support this style, UNDERLINED looks exactly like the words around it.

![Correct result for “Underlined text”](../ecma-48/sgr/sgr-four-selects-underline/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 2 tests](dec-vt220/_tests-2.md#c-e14e494d72dc)

<a id="b-ecma-48-sgr-sgr-five-selects-blink"></a>

##### [Blinking text](../ecma-48/sgr/sgr-five-selects-blink/README.md)

A program can make whatever it writes next blink, until it switches blinking off again. It is used sparingly for alarms and urgent messages.

**In practice.** A control panel can flash a pump number until the operator acknowledges the fault. The number then stays visible while the pump is out of service.

**Expected result.** The word BLINKING between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BLINKING flashes on and off, while the surrounding words look ordinary. When the terminal does not support this style, BLINKING looks exactly like the words around it.

![Correct result for “Blinking text”](../ecma-48/sgr/sgr-five-selects-blink/exemplar.gif)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 2 tests](dec-vt220/_tests-2.md#c-f2644fed726f)

<a id="b-ecma-48-sgr-sgr-seven-selects-negative-image"></a>

##### [Reverse-video text](../ecma-48/sgr/sgr-seven-selects-negative-image/README.md)

A program can swap the text and background colours for whatever it writes next, until it switches back. Menus, status bars and selected items are usually drawn this way so they stand out as a solid block.

**In practice.** A file viewer can highlight a search result by exchanging the text and background colours, even on a display with only two colours.

**Expected result.** The word REVERSED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal REVERSED is drawn in negative image, with the text and background colours swapped, while the surrounding words look ordinary. When the terminal does not support this style, REVERSED looks exactly like the words around it.

![Correct result for “Reverse-video text”](../ecma-48/sgr/sgr-seven-selects-negative-image/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 2 tests](dec-vt220/_tests-2.md#c-41b4d5629d78)

<a id="b-ecma-48-sgr-sgr-zero-cancels-all-renditions"></a>

##### [Switching all text styles off at once](../ecma-48/sgr/sgr-zero-cancels-all-renditions/README.md)

A program can switch off bold, underline, blinking and reverse video all at once with a single code, going back to plain text. Nearly every program that uses styled text sends it after each styled word, so a terminal that misses it leaves everything after highlighted.

**In practice.** A shell ends every coloured prompt with a full style reset so commands you type afterwards appear in plain default text.

**Expected result.** Bold, underline, blink and reverse video were all switched on for the words ALL STYLES ON in brackets on row 6, and switched off with one code before the closing bracket. The bracketed words are bold, underlined, blinking and reversed (a solid block with the colours swapped), while the closing bracket and the words plain text after the reset look ordinary. When the reset fails, the text after the brackets is still highlighted.

![Correct result for “Switching all text styles off at once”](../ecma-48/sgr/sgr-zero-cancels-all-renditions/exemplar.gif)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-66c01ab23aa2)

<a id="b-ecma-48-sgr-sgr-cancel-codes-clear-one-rendition"></a>

##### [Switching one text style off](../ecma-48/sgr/sgr-cancel-codes-clear-one-rendition/README.md)

A program can switch off just one style, such as underline, while keeping the others, such as bold. Programs that nest styles, for example an underlined link inside bold text, rely on these codes to end one style without starting over.

**In practice.** Inside a bold heading, a document viewer can underline one linked phrase and switch off the underline alone while keeping the rest of the heading bold.

**Expected result.** Each of rows 5 to 7 switched bold, underline and reverse video on for ALL ON and then switched one of them off: the words NOT BOLD are underlined and reversed but not bold, NOT UNDERLINED is bold and reversed without a line, and NOT REVERSED is bold and underlined on the normal background. On row 8, BLINKING flashes on and off and STEADY does not. When a code is not understood, the words after ALL ON look exactly like ALL ON; when it switches everything off, they look plain.

![Correct result for “Switching one text style off”](../ecma-48/sgr/sgr-cancel-codes-clear-one-rendition/exemplar.gif)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 5 tests](dec-vt220/_tests-2.md#c-6b26cd819e55)

<a id="from-ecma-48-area-tabs"></a>

#### Tab stops

- [Setting a tab stop](#b-ecma-48-tabs-hts-sets-tab-stop)
- [Removing one tab stop](#b-ecma-48-tabs-tbc-zero-clears-stop-at-cursor)
- [Removing one tab stop with the short form](#b-ecma-48-tabs-tbc-no-parameter-means-zero)
- [Removing all tab stops](#b-ecma-48-tabs-tbc-three-clears-all-stops)

<a id="b-ecma-48-tabs-hts-sets-tab-stop"></a>

##### [Setting a tab stop](../ecma-48/tabs/hts-sets-tab-stop/README.md)

Tab stops are columns the terminal remembers, like the stops on a typewriter: the tab character moves the cursor forward to the next one. A program can set a stop at the column where the cursor is, so that later tabs line text up in columns of its choosing.

**In practice.** A tab-setup command steps across the row and plants a tab stop every four columns so tab-indented source files line up at four-space intervals.

**Expected result.** All tab stops were cleared and new ones were set at columns 12, 30 and 51, marked with v on row 6. On row 8, A, B and C were each written after one tab, starting from column 1, and cover the three dots under the marks. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 12", where the first tab ended. When setting stops fails, the letters land at other columns (often 9, 17, 25 — the usual stops every 8 columns) and the dots stay visible.

![Correct result for “Setting a tab stop”](../ecma-48/tabs/hts-sets-tab-stop/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-619ffb7cae51)

<a id="b-ecma-48-tabs-tbc-zero-clears-stop-at-cursor"></a>

##### [Removing one tab stop](../ecma-48/tabs/tbc-zero-clears-stop-at-cursor/README.md)

A program can remove the tab stop at the column where the cursor is, leaving all the other stops in place. Programs that change a table's layout use it to drop one column boundary without resetting the rest.

**In practice.** A report viewer merging two adjacent columns moves to the dividing tab stop and clears that single stop while leaving every other column stop intact.

**Expected result.** Tab stops were set at columns 12, 30 and 51, marked v on row 6, and the one at column 30 was then removed (the x mark). On row 8, A and B were each written after one tab from column 1: A covers the dot at column 12 and B covers the dot at column 51; nothing lands on the x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 51", where the second tab ended. When the stop is not removed, B lands under the x at column 30 and the dot at column 51 stays visible.

![Correct result for “Removing one tab stop”](../ecma-48/tabs/tbc-zero-clears-stop-at-cursor/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](dec-vt220/_tests-2.md#c-6eca0095b912)

<a id="b-ecma-48-tabs-tbc-no-parameter-means-zero"></a>

##### [Removing one tab stop with the short form](../ecma-48/tabs/tbc-no-parameter-means-zero/README.md)

When a program sends the code for removing tab stops without a number, the terminal must treat it as "remove the stop at the cursor" and leave all other stops alone. Terminal libraries usually send this short form, so getting the default wrong removes the wrong stops or none.

**In practice.** A formatter that leaves out the optional number can remove a single unwanted tab stop without losing the layout of the remaining columns.

**Expected result.** Tab stops were set at columns 12, 30 and 51, marked v on row 6, and the one at column 30 was then removed with the short form, which gives no number (the x mark). On row 8, A and B were each written after one tab from column 1: A covers the dot at column 12 and B covers the dot at column 51; nothing lands on the x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 51", where the second tab ended. When the stop is not removed, B lands under the x at column 30 and the dot at column 51 stays visible.

![Correct result for “Removing one tab stop with the short form”](../ecma-48/tabs/tbc-no-parameter-means-zero/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](dec-vt220/_tests-2.md#c-cedce7a77e60)

<a id="b-ecma-48-tabs-tbc-three-clears-all-stops"></a>

##### [Removing all tab stops](../ecma-48/tabs/tbc-three-clears-all-stops/README.md)

A program can remove every tab stop at once, so it can then set exactly the stops it wants. Programs that print tables of their own layout clear the stops first so leftover stops from an earlier program do not get in the way.

**In practice.** Before setting custom column widths for a table, a formatter clears all existing eight-column stops in one command so old stops cannot snag tabs.

**Expected result.** Tab stops were set at the columns marked x on row 6, then all stops were removed and a single new stop was set at column 40, marked v. On row 8, A was written after one tab from column 1 and covers the dot under the v; no letter lands under an x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the old stops survive, A lands under the first x (or at column 9, a usual default stop) and the dot stays visible.

![Correct result for “Removing all tab stops”](../ecma-48/tabs/tbc-three-clears-all-stops/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](dec-vt220/_tests-2.md#c-d11a1e778636)

</details>

<a id="from-ecma-35"></a>

<details><summary>From ECMA-35 · 8 behaviours</summary>

[Designating character sets](#from-ecma-35-area-designation) · [Invoking character sets](#from-ecma-35-area-invocation)

<a id="from-ecma-35-area-designation"></a>

#### Designating character sets

- [Switching the main character set](#b-ecma-35-designation-scs-into-g0-takes-effect-at-once)
- [Loading the second character set does not switch to it](#b-ecma-35-designation-scs-into-g1-waits-for-shift-out)
- [Flipping between the two character sets](#b-ecma-35-designation-locking-shifts-invoke-g0-and-g1)
- [Switching sets does not forget what was loaded](#b-ecma-35-designation-designation-survives-locking-shifts)

<a id="b-ecma-35-designation-scs-into-g0-takes-effect-at-once"></a>

##### [Switching the main character set](../ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md)

A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. A program can put a different set into G0, such as the DEC line-drawing set, and the very next characters it sends are shown from that set; putting ASCII back returns to ordinary letters.

**In practice.** A simple box-drawing routine loads the line-drawing set straight into G0, sends lowercase letters to paint a top border, and loads ASCII back for the text inside.

**Expected result.** Row 6 shows a horizontal line of line-drawing segments followed by the word ascii in ordinary letters: the line was written as the letter q after the line-drawing set was put into G0, and ascii after ASCII was put back. When the switch is ignored, row 6 reads qqqqqqqqqqascii; when it is not undone, the word ascii is garbled into line pieces.

![Correct result for “Switching the main character set”](../ecma-35/designation/scs-into-g0-takes-effect-at-once/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-ff75b1102146)

<a id="b-ecma-35-designation-scs-into-g1-waits-for-shift-out"></a>

##### [Loading the second character set does not switch to it](../ecma-35/designation/scs-into-g1-waits-for-shift-out/README.md)

The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. Loading it changes nothing on its own; the terminal switches to it only when the program sends the "shift out" control. Programs load G1 once at start-up and then flip between the two sets cheaply.

**In practice.** A full-screen program preloads line-drawing pieces into slot G1 during startup while plain startup text continues printing normally from G0.

**Expected result.** Row 6 reads qqqqqqqqqq in ordinary letters: the line-drawing set was loaded into G1 just before, but no shift was sent. Row 8 shows a horizontal line: the same q's written after the shift-out control. When loading G1 switches sets immediately, row 6 is a line too; when shift-out is ignored, row 8 shows q's.

![Correct result for “Loading the second character set does not switch to it”](../ecma-35/designation/scs-into-g1-waits-for-shift-out/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-01872c2c9c20)

<a id="b-ecma-35-designation-locking-shifts-invoke-g0-and-g1"></a>

##### [Flipping between the two character sets](../ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md)

With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. The switch stays in effect for every following character, so a program can draw a whole frame and then return to text with two single-byte controls.

**In practice.** Once slot G1 holds line-drawing pieces, a file manager flips between vertical frame bars and filenames using one shift-out byte and one shift-in byte per span.

**Expected result.** Row 6 alternates: a short line, the word text, another short line, the word text. Each line was written as q's after shift-out and each word after shift-in, with line drawing in G1 and ASCII in G0. When the shifts are ignored, the row reads qqqqtextqqqqtext; when shift-in does not switch back, the words are garbled into line pieces.

![Correct result for “Flipping between the two character sets”](../ecma-35/designation/locking-shifts-invoke-g0-and-g1/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-54472988558f)

<a id="b-ecma-35-designation-designation-survives-locking-shifts"></a>

##### [Switching sets does not forget what was loaded](../ecma-35/designation/designation-survives-locking-shifts/README.md)

Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. Programs load the set once and rely on it staying loaded.

**In practice.** A monitor can alternate between a chart and its labels on every refresh. It only has to load the line-drawing set once.

**Expected result.** Rows 6, 7 and 8 each show a short horizontal line: each was written as q's after a shift-out, with shift-ins and shift-outs in between but the line-drawing set loaded into G1 only once, before row 6. Row 10 reads qqqq in ordinary letters: ASCII was loaded into G1 before it. When a shift forgets the loaded set, rows 7 and 8 show q's.

![Correct result for “Switching sets does not forget what was loaded”](../ecma-35/designation/designation-survives-locking-shifts/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-78b367af22ef)

<a id="from-ecma-35-area-invocation"></a>

#### Invoking character sets

- [Using character slot G2 until switching back](#b-ecma-35-invocation-ls2-invokes-g2-until-shift-in)
- [Using character slot G2 for just one character](#b-ecma-35-invocation-ss2-invokes-g2-for-one-character)
- [Using character slot G3 until switching back](#b-ecma-35-invocation-ls3-invokes-g3-until-shift-in)
- [Using character slot G3 for just one character](#b-ecma-35-invocation-ss3-invokes-g3-for-one-character)

<a id="b-ecma-35-invocation-ls2-invokes-g2-until-shift-in"></a>

##### [Using character slot G2 until switching back](../ecma-35/invocation/ls2-invokes-g2-until-shift-in/README.md)

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**In practice.** A multilingual form keeping plain ASCII in G0 and box pieces in G1 can load accented letters into G2 and switch to G2 across a whole paragraph.

**Expected result.** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Correct result for “Using character slot G2 until switching back”](../../results/media/3d/3d4d718e40e7ef47142fc68949cd947d86680fd6888ba9a063c5578c726abdb8.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](dec-vt220/_tests-2.md#c-065f05b8decc)

<a id="b-ecma-35-invocation-ss2-invokes-g2-for-one-character"></a>

##### [Using character slot G2 for just one character](../ecma-35/invocation/ss2-invokes-g2-for-one-character/README.md)

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**In practice.** With ordinary text selected in G0, a program can borrow one accented letter from G2. The following letter comes from G0 automatically.

**Expected result.** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Correct result for “Using character slot G2 for just one character”](../../results/media/5d/5d83b3c4c62873ade3e4d8696af5ed2a30c3d3dad2b11c697d402c868a6b4bfc.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](dec-vt220/_tests-2.md#c-0df31221b3aa)

<a id="b-ecma-35-invocation-ls3-invokes-g3-until-shift-in"></a>

##### [Using character slot G3 until switching back](../ecma-35/invocation/ls3-invokes-g3-until-shift-in/README.md)

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**In practice.** A technical display holding a custom symbol set in G3 can switch to G3 across a circuit diagram while keeping G0, G1, and G2 undisturbed.

**Expected result.** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Correct result for “Using character slot G3 until switching back”](../../results/media/a9/a93986ca805a516f26610093d238936a9426c5df0b5c880fdeed35152e1e2bcb.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](dec-vt220/_tests-2.md#c-4aa269e54b14)

<a id="b-ecma-35-invocation-ss3-invokes-g3-for-one-character"></a>

##### [Using character slot G3 for just one character](../ecma-35/invocation/ss3-invokes-g3-for-one-character/README.md)

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**In practice.** Printing one special currency or maths symbol from G3 inside plain text takes a single shift before that byte and needs no restore sequence afterwards.

**Expected result.** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Correct result for “Using character slot G3 for just one character”](../../results/media/ea/ea4c5d5d4e6d80bffca8a81feb6410934c4af2b8bad1654f72aaa7c4209d2f21.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](dec-vt220/_tests-2.md#c-586597420c0b)

</details>

<a id="from-dec-vt52"></a>

<details><summary>From VT52 · 10 behaviours</summary>

[Cursor](#from-dec-vt52-area-cursor) · [Erasing](#from-dec-vt52-area-erase) · [Modes](#from-dec-vt52-area-modes) · [Reports](#from-dec-vt52-area-reports) · [Scrolling](#from-dec-vt52-area-scroll)

<a id="from-dec-vt52-area-cursor"></a>

#### Cursor

- [VT52 arrow commands move one step and stop at the edge](#b-dec-vt52-cursor-cursor-moves-stop-at-edges)
- [The VT52 home command](#b-dec-vt52-cursor-esc-h-homes-cursor)
- [The VT52 jump to a row and column](#b-dec-vt52-cursor-esc-y-addresses-line-and-column)
- [A VT52 jump past the edge keeps that coordinate](#b-dec-vt52-cursor-esc-y-ignores-out-of-range-values)
- [The VT52 reverse line feed moves up a row](#b-dec-vt52-cursor-esc-i-moves-cursor-up)

<a id="b-dec-vt52-cursor-cursor-moves-stop-at-edges"></a>

##### [VT52 arrow commands move one step and stop at the edge](../dec-vt52/cursor/cursor-moves-stop-at-edges/README.md)

The VT52 moves the cursor one step at a time with four short commands, one per direction, the same codes its arrow keys send. At the edge of the screen the cursor simply stays put, so a program can push it against an edge without wrapping or scrolling.

**In practice.** A menu program can send ESC A each time you press Up. If the first item is on row 1, another press leaves the cursor there.

**Expected result.** A plus sign marks the middle of a small cross; the letters U, D, R and L cover the dots directly above, below, right and left of it, each written after one VT52 move from the plus sign. The letter E covers the dot in the top-right corner of the screen: it was moved up and right three times each from row 2, column 78, more than there was room for. When the moves do nothing, the letters pile up on the plus sign; when they do not stop at the edge, E is missing from its corner.

![Correct result for “VT52 arrow commands move one step and stop at the edge”](../dec-vt52/cursor/cursor-moves-stop-at-edges/exemplar.png)

*Passing demo with **Genuine VT100 firmware (emulated)** as a stand-in.*

[Compare terminals on 7 tests](dec-vt220/_tests-2.md#c-5c880dcf2967)

<a id="b-dec-vt52-cursor-esc-h-homes-cursor"></a>

##### [The VT52 home command](../dec-vt52/cursor/esc-h-homes-cursor/README.md)

The VT52 has a one-step command that sends the cursor to the top-left corner of the screen. Programs written for it use it before redrawing the screen.

**In practice.** A directory listing can start each new page with its heading in the same place, even if the previous page ended halfway down the screen.

**Expected result.** The letter H covers the dot in the top-left corner: it was written after the VT52 home command, sent with the cursor near the bottom of the screen. When the command is ignored, H appears near the bottom instead and the dot stays visible.

![Correct result for “The VT52 home command”](../dec-vt52/cursor/esc-h-homes-cursor/exemplar.png)

*Passing demo with **Genuine VT100 firmware (emulated)** as a stand-in.*

[Compare terminals on 2 tests](dec-vt220/_tests-2.md#c-c555b5df0904)

<a id="b-dec-vt52-cursor-esc-y-addresses-line-and-column"></a>

##### [The VT52 jump to a row and column](../dec-vt52/cursor/esc-y-addresses-line-and-column/README.md)

The VT52 moves the cursor to a given row and column with ESC Y followed by two characters standing for the numbers: the character's code minus 31, so a space means 1, an exclamation mark 2, and so on. Every full-screen VT52 program relies on it.

**In practice.** A timetable can update a departure at row 12, column 30 without redrawing all the other trains.

**Expected result.** The letters A, B and C cover the dots at row 5, column 20; row 12, column 40; and row 18, column 70. Each was written after a VT52 jump to that position. When the jump is ignored, the letters appear one after another wherever the cursor was, and stray punctuation characters may appear too.

![Correct result for “The VT52 jump to a row and column”](../dec-vt52/cursor/esc-y-addresses-line-and-column/exemplar.png)

*Passing demo with **Genuine VT100 firmware (emulated)** as a stand-in.*

[Compare terminals on 4 tests](dec-vt220/_tests-2.md#c-1309a42ccd49)

<a id="b-dec-vt52-cursor-esc-y-ignores-out-of-range-values"></a>

##### [A VT52 jump past the edge keeps that coordinate](../dec-vt52/cursor/esc-y-ignores-out-of-range-values/README.md)

If a VT52 program asks for a row or column that does not exist, the terminal ignores just that number: a row past the bottom leaves the cursor on its current row but still changes its column, and the other way round. This differs from the ANSI cursor jump, which stops at the edge.

**In practice.** On a 24-line screen, asking for row 25 and column 1 takes you to the start of the current line. A program that expects to reach the bottom could overwrite the wrong entry.

**Expected result.** The letter A covers the dot on row 6, column 30: the cursor was on row 6 when a VT52 jump asked for row 25 (one past the bottom) and column 30, so only the column changed. The letter B covers the dot on row 9, column 31: a jump asked for row 9 and column 81 (one past the right edge), so only the row changed. When the terminal stops at the edge instead, A lands on the bottom row and B in the last column.

![Correct result for “A VT52 jump past the edge keeps that coordinate”](../dec-vt52/cursor/esc-y-ignores-out-of-range-values/exemplar.png)

*Passing demo with **Genuine VT100 firmware (emulated)** as a stand-in.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-c818b335704d)

<a id="b-dec-vt52-cursor-esc-i-moves-cursor-up"></a>

##### [The VT52 reverse line feed moves up a row](../dec-vt52/cursor/esc-i-moves-cursor-up/README.md)

The VT52's reverse line feed moves the cursor up one row, keeping its column; it differs from the plain "cursor up" command only at the top of the screen, where it scrolls instead of stopping.

**In practice.** A form editor can go back to the figure just above a total without working out its column again.

**Expected result.** The letter A covers the dot on row 9, column 20: it was written after one VT52 reverse line feed from row 10. When the command is ignored, A sits on row 10 under the dot.

![Correct result for “The VT52 reverse line feed moves up a row”](../dec-vt52/cursor/esc-i-moves-cursor-up/exemplar.png)

*Passing demo with **Genuine VT100 firmware (emulated)** as a stand-in.*

[Compare terminals on 2 tests](dec-vt220/_tests-2.md#c-0e6ec5d4e578)

<a id="from-dec-vt52-area-erase"></a>

#### Erasing

- [The VT52 erase to the end of the screen](#b-dec-vt52-erase-esc-j-erases-to-end-of-screen)
- [The VT52 erase to the end of the line](#b-dec-vt52-erase-esc-k-erases-to-end-of-line)

<a id="b-dec-vt52-erase-esc-j-erases-to-end-of-screen"></a>

##### [The VT52 erase to the end of the screen](../dec-vt52/erase/esc-j-erases-to-end-of-screen/README.md)

The VT52 clears the rest of the screen from the cursor onwards with one command, leaving everything before the cursor in place, and leaves the cursor where it was. Programs use it to clear the area below a menu before redrawing it.

**In practice.** If a help viewer replaces twenty lines with eight, two bytes suffice to clear the twelve lines left over.

**Expected result.** Rows 1 to 8 still hold their text, row 9 holds x's up to column 39 followed by an A at column 40, and everything below row 9 is empty: the screen was full of x's and was erased from row 9, column 40 with the VT52 command, then A was written. When the command erases nothing, x's remain below row 9; when it moves the cursor, A is elsewhere.

![Correct result for “The VT52 erase to the end of the screen”](../dec-vt52/erase/esc-j-erases-to-end-of-screen/exemplar.png)

*Passing demo with **Genuine VT100 firmware (emulated)** as a stand-in.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-17db99cda5d9)

<a id="b-dec-vt52-erase-esc-k-erases-to-end-of-line"></a>

##### [The VT52 erase to the end of the line](../dec-vt52/erase/esc-k-erases-to-end-of-line/README.md)

The VT52 clears the rest of the current line with one command and leaves the cursor in place, ready to write a new ending. Programs use it to replace a message that may be longer than the new one.

**In practice.** When a status line changes from “Reading accounts.dat” to “Ready”, the program can clear the old file name in one go.

**Expected result.** Row 6 holds x's up to column 39 followed by A at column 40 and then nothing; rows 5 and 7 are still full of x's. Row 6 was erased from column 40 with the VT52 command and A was written straight after. When nothing is erased, x's follow the A; when other rows are erased too, rows 5 or 7 are empty.

![Correct result for “The VT52 erase to the end of the line”](../dec-vt52/erase/esc-k-erases-to-end-of-line/exemplar.png)

*Passing demo with **Genuine VT100 firmware (emulated)** as a stand-in.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-7ad0a4dfc29a)

<a id="from-dec-vt52-area-modes"></a>

#### Modes

<a id="b-dec-vt52-modes-esc-less-than-returns-to-ansi-mode"></a>

##### [Leaving VT52 mode](../dec-vt52/modes/esc-less-than-returns-to-ansi-mode/README.md)

A terminal in VT52 mode returns to its normal command set when it receives a short "enter ANSI mode" command. Without it, a program that switched to VT52 commands could never get the normal commands back.

**In practice.** A launch script can switch back to ANSI mode after a VT52 program exits. Otherwise the next editor’s cursor commands may appear as text.

**Expected result.** The letter A covers the dot on row 6, column 11. The terminal was switched to VT52 commands, the cursor placed on row 6, column 10 with a VT52 jump, the terminal switched back with the VT52 "enter ANSI mode" command, and the cursor moved right one column with the normal command before A was written. When the switch back fails, the normal command shows up as stray characters and A is elsewhere.

![Correct result for “Leaving VT52 mode”](../dec-vt52/modes/esc-less-than-returns-to-ansi-mode/exemplar.png)

*Passing demo with **Genuine VT100 firmware (emulated)** as a stand-in.*

[Compare terminals on 2 tests](dec-vt220/_tests-2.md#c-696760818a2a)

<a id="from-dec-vt52-area-reports"></a>

#### Reports

<a id="b-dec-vt52-reports-esc-z-identifies-as-vt52"></a>

##### [Identifying VT52 compatibility mode](../dec-vt52/reports/esc-z-identifies-as-vt52/README.md)

A program can ask whether a terminal is using the older VT52 commands. A VT100 in that compatibility mode answers with a fixed three-character code. A physical VT52 has a different identifier.

**In practice.** A login program can use the three-byte reply to choose the right commands for drawing its sign-in screen.

**Expected result.** The terminal was switched to VT52 commands and asked to identify itself. The line "Terminal answered:" shows ESC / Z, matching the correct compatibility-mode answer printed above it. "(no answer)" or a different code does not match the VT100's VT52-mode reply.

![Correct result for “Identifying VT52 compatibility mode”](../dec-vt52/reports/esc-z-identifies-as-vt52/exemplar.png)

*Passing demo with **Genuine VT100 firmware (emulated)** as a stand-in.*

[Compare terminals on 2 tests](dec-vt220/_tests-2.md#c-12d354ebac66)

<a id="from-dec-vt52-area-scroll"></a>

#### Scrolling

<a id="b-dec-vt52-scroll-esc-i-at-top-scrolls-down"></a>

##### [The VT52 reverse line feed scrolls back at the top](../dec-vt52/scroll/esc-i-at-top-scrolls-down/README.md)

On the top row, the VT52's reverse line feed pushes the whole screen down one row and opens an empty row at the top, keeping the cursor there. Programs use it to scroll back through text.

**In practice.** To show the preceding line of a file, the viewer can shift rows 1 to 23 down and write just the new first line. The old bottom line drops off the screen.

**Expected result.** The top row is empty except for an S written there after the scroll, and the line "was on row 1" now sits on row 2, "was on row 2" on row 3. When the command does not scroll, the title and those lines stay where they were and S overwrites the title's first letter.

![Correct result for “The VT52 reverse line feed scrolls back at the top”](../dec-vt52/scroll/esc-i-at-top-scrolls-down/exemplar.png)

*Passing demo with **Genuine VT100 firmware (emulated)** as a stand-in.*

[Compare terminals on 2 tests](dec-vt220/_tests-2.md#c-80a40aa156b7)

</details>

<a id="from-dec-vt100"></a>

<details><summary>From VT100 · 59 behaviours</summary>

[Character sets](#from-dec-vt100-area-charset) · [Cursor](#from-dec-vt100-area-cursor) · [Erasing](#from-dec-vt100-area-erase) · [Keyboard](#from-dec-vt100-area-keyboard) · [Line size](#from-dec-vt100-area-lines) · [Modes](#from-dec-vt100-area-modes) · [Rendering](#from-dec-vt100-area-rendering) · [Reports](#from-dec-vt100-area-reports) · [Reset](#from-dec-vt100-area-reset) · [Scrolling](#from-dec-vt100-area-scroll) · [Text styles](#from-dec-vt100-area-sgr) · [Tab stops](#from-dec-vt100-area-tabs) · [Line wrapping](#from-dec-vt100-area-wrap)

<a id="from-dec-vt100-area-charset"></a>

#### Character sets

- [Drawing boxes with the line-drawing characters](#b-dec-vt100-charset-special-graphics-draws-lines)
- [The British character set shows a pound sign for #](#b-dec-vt100-charset-scs-uk-set-shows-pound)

<a id="b-dec-vt100-charset-special-graphics-draws-lines"></a>

##### [Drawing boxes with the line-drawing characters](../dec-vt100/charset/special-graphics-draws-lines/README.md)

DEC terminals have a line-drawing character set. After switching to it, some lowercase letters appear as pieces of lines and corners, which programs use to draw boxes, menus and tables. A terminal that gets the mapping wrong draws broken frames or plain letters.

**In practice.** A menu can draw a border with square corners using only characters that fit through a seven-bit connection.

**Expected result.** A closed rectangular frame with a vertical divider down its middle and a crossing where a horizontal divider meets it, drawn with continuous lines and corners. Below it, the eleven letters j k l m n q t u v w x are each followed by the piece they stand for. When the set is not supported, the frame shows as plain letters such as lqqqk and x.

![Correct result for “Drawing boxes with the line-drawing characters”](../dec-vt100/charset/special-graphics-draws-lines/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-48a6cc25137b)

<a id="b-dec-vt100-charset-scs-uk-set-shows-pound"></a>

##### [The British character set shows a pound sign for #](../dec-vt100/charset/scs-uk-set-shows-pound/README.md)

The VT100 has a British variant of its character set, which is ASCII with one change: the # key and code show the pound sign £. British users and programs written for them select it so that prices come out right.

**In practice.** An invoice program running over a 7-bit link selects the British character set so byte 35 prints pound signs beside sterling totals.

**Expected result.** Row 6 reads "£1ABC": the line was written with the British set selected, using # for the pound sign, and the letters ABC look the same as in ordinary text. When the set is not supported, it reads "#1ABC".

![Correct result for “The British character set shows a pound sign for #”](../dec-vt100/charset/scs-uk-set-shows-pound/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-b7b5096e0512)

<a id="from-dec-vt100-area-cursor"></a>

#### Cursor

- [Jumping past the edge of the screen stops at the edge](#b-dec-vt100-cursor-cup-clamps-to-screen)
- [A zero row or column in a cursor jump means 1](#b-dec-vt100-cursor-cup-zero-parameter-means-one)
- [Cursor jumps inside a scrolling region (origin mode)](#b-dec-vt100-cursor-cup-honours-origin-mode)
- [Moving the cursor up stops at the top of the scrolling region](#b-dec-vt100-cursor-cuu-stops-at-top-margin)
- [Moving the cursor down stops at the bottom of the scrolling region](#b-dec-vt100-cursor-cud-stops-at-bottom-margin)
- [Moving the cursor right stops at the right edge](#b-dec-vt100-cursor-cuf-stops-at-right-margin)
- [Moving the cursor left stops at the left edge](#b-dec-vt100-cursor-cub-stops-at-left-margin)
- [A cursor move of zero steps moves one step](#b-dec-vt100-cursor-cursor-moves-treat-zero-as-one)
- [Moving the cursor never scrolls the screen](#b-dec-vt100-cursor-cursor-moves-never-scroll)
- [Backspace in the first column stays put](#b-dec-vt100-cursor-bs-stops-at-left-margin)
- [Vertical tab and form feed act as a line feed](#b-dec-vt100-cursor-vt-and-ff-act-as-line-feed)
- [Saving and restoring the cursor position](#b-dec-vt100-cursor-decsc-saves-cursor-position)
- [Saving and restoring the text style](#b-dec-vt100-cursor-decsc-saves-graphic-rendition)
- [Saving and restoring the character set](#b-dec-vt100-cursor-decsc-saves-character-set)
- [Saving and restoring origin mode](#b-dec-vt100-cursor-decsc-saves-origin-mode)

<a id="b-dec-vt100-cursor-cup-clamps-to-screen"></a>

##### [Jumping past the edge of the screen stops at the edge](../dec-vt100/cursor/cup-clamps-to-screen/README.md)

If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up.

**In practice.** A file viewer can use the last row number to decide how much text fits above its prompt. On a 24-line screen it shows 23 lines at a time.

**Expected result.** The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear.

![Correct result for “Jumping past the edge of the screen stops at the edge”](../dec-vt100/cursor/cup-clamps-to-screen/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 4 tests](dec-vt220/_tests-1.md#c-583f1431b511)

<a id="b-dec-vt100-cursor-cup-zero-parameter-means-one"></a>

##### [A zero row or column in a cursor jump means 1](../dec-vt100/cursor/cup-zero-parameter-means-one/README.md)

DEC terminals read a 0 in a cursor jump as 1, so row 0 is the top row and column 0 the first column. The first edition of the ECMA-48 standard said the same and later editions dropped the rule, but software written for DEC terminals still sends 0 and expects this.

**In practice.** An editor can use a zero row number to return to the top of a particular column, for instance to rewrite a table heading.

**Expected result.** On the top row the letters A and B sit in columns 1 and 6, each covering the dot that marked its place, and the letter C sits at the start of row 10, covering its dot. A legend explains each jump, and the line "Letters that land here missed their jump:" has nothing after the colon. When 0 is not taken as 1, a dot stays visible and its letter turns up somewhere else, often after that line.

![Correct result for “A zero row or column in a cursor jump means 1”](../dec-vt100/cursor/cup-zero-parameter-means-one/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 4 tests](dec-vt220/_tests-1.md#c-f55d604a4bab)

<a id="b-dec-vt100-cursor-cup-honours-origin-mode"></a>

##### [Cursor jumps inside a scrolling region (origin mode)](../dec-vt100/cursor/cup-honours-origin-mode/README.md)

A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. A program that keeps a fixed header and footer on screen can then draw in the band between them as if it were a small screen of its own.

**In practice.** A form viewer that pins a two-row header above a scrolling work area turns on origin mode so its drawing routine can address the work area starting at row 1.

**Expected result.** Two bars of = mark the scrolling region, rows 5 to 10. Inside it the letter A covers the dot on row 7, column 4 (row 3 of the region), and B covers the dot at the start of row 10, the region's last row, although B was sent to row 99. When origin mode is ignored, A appears on row 3 of the screen and B on the bottom row of the screen, and both dots stay visible.

![Correct result for “Cursor jumps inside a scrolling region (origin mode)”](../dec-vt100/cursor/cup-honours-origin-mode/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-489a35b4136b)

<a id="b-dec-vt100-cursor-cuu-stops-at-top-margin"></a>

##### [Moving the cursor up stops at the top of the scrolling region](../dec-vt100/cursor/cuu-stops-at-top-margin/README.md)

When a program moves the cursor up by more rows than there are, the terminal stops it instead of wrapping around or scrolling. Inside a scrolling region it stops on the region's first row, so a program cannot accidentally leave the area it is drawing in.

**In practice.** An editor can move up 99 lines to reach the first line of its text area. The title above that area stays out of reach.

**Expected result.** Two bars of = mark the scrolling region, rows 8 to 14. The letter A covers the dot on row 8, the region's first row, although it was moved up 20 rows from row 12. The letter B covers the dot at the end of the top row: it started on row 5, above the region, and stopped on row 1. When the region is ignored, A lands on row 1 and overwrites part of the title; when the cursor wraps around, a letter turns up near the bottom of the screen and its dot stays visible.

![Correct result for “Moving the cursor up stops at the top of the scrolling region”](../dec-vt100/cursor/cuu-stops-at-top-margin/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 4 tests](dec-vt220/_tests-1.md#c-6906b486a305)

<a id="b-dec-vt100-cursor-cud-stops-at-bottom-margin"></a>

##### [Moving the cursor down stops at the bottom of the scrolling region](../dec-vt100/cursor/cud-stops-at-bottom-margin/README.md)

When a program moves the cursor down by more rows than there are, the terminal stops it instead of scrolling or wrapping around. Inside a scrolling region it stops on the region's last row, so a status line kept below the region is never overwritten by accident.

**In practice.** A chat program can move down to the last message without taking the cursor into the input line below it.

**Expected result.** Two bars of = mark the scrolling region, rows 8 to 14. The letter A covers the dot on row 14, the region's last row, although it was moved down 20 rows from row 9. The letter B covers the dot on the bottom row of the screen: it started on row 18, below the region. When the region is ignored, A lands on the bottom row next to B; when the screen scrolls, the bars and the title move up.

![Correct result for “Moving the cursor down stops at the bottom of the scrolling region”](../dec-vt100/cursor/cud-stops-at-bottom-margin/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 4 tests](dec-vt220/_tests-1.md#c-1e421c371fb2)

<a id="b-dec-vt100-cursor-cuf-stops-at-right-margin"></a>

##### [Moving the cursor right stops at the right edge](../dec-vt100/cursor/cuf-stops-at-right-margin/README.md)

When a program moves the cursor right by more columns than are left on the line, the terminal stops it at the last column instead of carrying it on to the next line. Programs use this to reach the right edge without knowing how wide the screen is.

**In practice.** To right-align an eight-character clock, a program can move to the last column, step back seven places and write the time.

**Expected result.** The letters A and B sit in the last column of rows 5 and 7, at the far right, each at the end of the arrow that points to its place. A was moved right 200 columns from the start of its row, B 40 columns from column 60. When the cursor wraps instead of stopping, the letters land at the start of rows 6 and 8, under the arrows.

![Correct result for “Moving the cursor right stops at the right edge”](../dec-vt100/cursor/cuf-stops-at-right-margin/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-32e74a62ad08)

<a id="b-dec-vt100-cursor-cub-stops-at-left-margin"></a>

##### [Moving the cursor left stops at the left edge](../dec-vt100/cursor/cub-stops-at-left-margin/README.md)

When a program moves the cursor left by more columns than there are, the terminal stops it in the first column instead of carrying it back to the end of the line above. Programs rely on this to return to the start of a line without counting.

**In practice.** A progress display can return to column 1 by moving left 200 places, even if the last update printed only ten characters.

**Expected result.** The letters A and B cover the dots in the first column of rows 5 and 7. A was moved left 99 columns from column 40, B 3 columns from column 2. When the cursor wraps back instead of stopping, a letter lands at the end of the row above and its dot stays visible.

![Correct result for “Moving the cursor left stops at the left edge”](../dec-vt100/cursor/cub-stops-at-left-margin/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-b04e1b18d6f8)

<a id="b-dec-vt100-cursor-cursor-moves-treat-zero-as-one"></a>

##### [A cursor move of zero steps moves one step](../dec-vt100/cursor/cursor-moves-treat-zero-as-one/README.md)

DEC terminals read a 0 in a cursor-movement command as 1, so "move up 0 rows" moves up one row. Software written for DEC terminals sometimes sends 0, and on a terminal that reads it literally the cursor would not move at all.

**In practice.** A screen library skips sending a relative cursor move whenever the computed distance is zero because a move count of zero still shifts the cursor by one cell.

**Expected result.** A plus sign marks the middle of a small cross on row 10. The letters U, D, R and L cover the dots directly above, below, right and left of it: each was written after moving the cursor 0 steps from the plus sign. When 0 means no movement, the letters all land on the plus sign itself (only the last, L, stays visible there) and the four dots remain.

![Correct result for “A cursor move of zero steps moves one step”](../dec-vt100/cursor/cursor-moves-treat-zero-as-one/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 5 tests](dec-vt220/_tests-1.md#c-f0a46d7dd1bf)

<a id="b-dec-vt100-cursor-cursor-moves-never-scroll"></a>

##### [Moving the cursor never scrolls the screen](../dec-vt100/cursor/cursor-moves-never-scroll/README.md)

Moving the cursor up from the top row or down from the bottom row leaves the text on the screen where it is. Only line feeds and the index commands scroll; full-screen programs depend on this to move around without disturbing what is drawn.

**In practice.** At the end of a page an editor can move down once more without losing the first line of text.

**Expected result.** The title stays on the top row and the line "bottom row: this text must stay on row 24" stays on the bottom row, with the letters T and B covering the dots that mark where the cursor ended after moving 5 rows up from the top and 5 rows down from the bottom. When cursor movement scrolls, the title or the bottom line moves off its row and a blank row appears.

![Correct result for “Moving the cursor never scrolls the screen”](../dec-vt100/cursor/cursor-moves-never-scroll/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-8814f7929c53)

<a id="b-dec-vt100-cursor-bs-stops-at-left-margin"></a>

##### [Backspace in the first column stays put](../dec-vt100/cursor/bs-stops-at-left-margin/README.md)

Backspace moves the cursor one place to the left. In the first column there is nowhere to go, so a DEC terminal leaves the cursor where it is instead of jumping to the end of the line above; programs that send extra backspaces to be sure they reached the start of a line depend on it.

**In practice.** An extra backspace at an empty prompt in column 1 leaves the previous line of output alone.

**Expected result.** The letters A and B cover the dots in the first column of rows 5 and 7. A was written after five backspaces from column 3, B after three backspaces from column 1. When backspace wraps to the line above, a letter turns up at the end of the row above its dot and the dot stays visible.

![Correct result for “Backspace in the first column stays put”](../dec-vt100/cursor/bs-stops-at-left-margin/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-88e401855a0d)

<a id="b-dec-vt100-cursor-vt-and-ff-act-as-line-feed"></a>

##### [Vertical tab and form feed act as a line feed](../dec-vt100/cursor/vt-and-ff-act-as-line-feed/README.md)

Two old printer controls, vertical tab and form feed, mean "skip to the next marked line" and "start a new page" on a printer. A DEC terminal simply moves the cursor down one row for each of them, as for an ordinary line feed, so text meant for a printer still comes out readable on the screen.

**In practice.** A page break in a printer report advances the display by one line, so the reader can still see the end of the previous page.

**Expected result.** The letters V and F cover the dots on rows 6 and 9, column 20: each was written after one vertical tab or form feed sent from the row above, column 20. The legend stays on screen. When form feed clears the screen, everything above F disappears; when either control jumps elsewhere, its letter lands on another row and its dot stays visible.

![Correct result for “Vertical tab and form feed act as a line feed”](../dec-vt100/cursor/vt-and-ff-act-as-line-feed/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-b06097912623)

<a id="b-dec-vt100-cursor-decsc-saves-cursor-position"></a>

##### [Saving and restoring the cursor position](../dec-vt100/cursor/decsc-saves-cursor-position/README.md)

A program can ask the terminal to remember where the cursor is, move away to draw something else, such as a clock in a corner, and then ask for the cursor back exactly where it was. Status bars and full-screen programs do this constantly.

**In practice.** A clock can update in the top corner while you type. Saving and restoring the cursor puts the next letter back in your input field.

**Expected result.** The letter A covers the dot on row 8, column 30, where the cursor was saved before it moved to the bottom-right corner to write "far away". When restoring fails, A appears right after "far away" in the bottom-right corner, or at the top-left corner, and the dot stays visible.

![Correct result for “Saving and restoring the cursor position”](../dec-vt100/cursor/decsc-saves-cursor-position/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-b98a0ad5f2f9)

<a id="b-dec-vt100-cursor-decsc-saves-graphic-rendition"></a>

##### [Saving and restoring the text style](../dec-vt100/cursor/decsc-saves-graphic-rendition/README.md)

Along with the cursor position, the terminal remembers the current text style, such as reverse video, when a program saves the cursor, and brings it back on restore. A program can therefore draw something in a different style elsewhere and return without having to remember how it was writing before.

**In practice.** An editor can interrupt a bold heading to draw a ruler in reverse video. When it restores the cursor, the next letter of the heading is bold again.

**Expected result.** Row 6 shows REVERSE in reversed colours and row 8 shows normal in ordinary letters. Row 10 shows BLINKING flashing on and off. Each word was written after restoring a saved cursor and text style, with a different style selected in between. Missing reverse video, blinking, or plain text means a style was not restored.

![Correct result for “Saving and restoring the text style”](../dec-vt100/cursor/decsc-saves-graphic-rendition/exemplar.gif)

*Passing demo with **xterm acting as a VT102** as a stand-in.*

[Compare terminals on 4 tests](dec-vt220/_tests-1.md#c-8dc3bba7c688)

<a id="b-dec-vt100-cursor-decsc-saves-character-set"></a>

##### [Saving and restoring the character set](../dec-vt100/cursor/decsc-saves-character-set/README.md)

The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. A program can switch to plain letters to write a label and return to drawing lines just by restoring.

**In practice.** Midway through drawing a bordered box, a window routine can save the cursor, switch to plain letters for the title, and restore the line-drawing set in one step.

**Expected result.** Row 6 ends in a horizontal line of four line-drawing segments (────) and row 8 ends in the four letters qqqq. The line was written after restoring a cursor saved while the line-drawing set was selected (plain letters were selected in between); the letters after restoring a cursor saved with plain letters selected. When the set is not restored, row 6 shows qqqq, or row 8 shows a line.

![Correct result for “Saving and restoring the character set”](../../results/media/52/52a35337b17941e2c1a2e771876928317bad8693e32be7296dee92de0bc0e6ed.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-489c499c41b2)

<a id="b-dec-vt100-cursor-decsc-saves-origin-mode"></a>

##### [Saving and restoring origin mode](../dec-vt100/cursor/decsc-saves-origin-mode/README.md)

When origin mode is on, cursor jumps count from the top of the scrolling region. The terminal remembers whether that mode was on when a program saves the cursor and switches it back on restore, so a program that saved its place inside the region can return to it with its counting unchanged.

**In practice.** An editor can leave its scrolling area to update a status line on row 24. After it restores the cursor, row 1 once again means the first line of the document area.

**Expected result.** Two bars of = mark the scrolling region, rows 5 to 10. The letter A covers the dot on row 10, the region's last row: it was written after restoring a cursor saved with origin mode on (origin mode was switched off in between) and jumping to row 99, which stops at the region's bottom only while origin mode is on. When origin mode is not restored, A lands on the bottom row of the screen and the dot stays visible.

![Correct result for “Saving and restoring origin mode”](../dec-vt100/cursor/decsc-saves-origin-mode/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-826f449333b3)

<a id="from-dec-vt100-area-erase"></a>

#### Erasing

- [Erasing part of the screen leaves the cursor where it is](#b-dec-vt100-erase-ed-leaves-cursor-in-place)
- [Clearing the whole screen does not move the cursor](#b-dec-vt100-erase-ed-two-leaves-cursor-in-place)
- [Erasing part of a line leaves the cursor where it is](#b-dec-vt100-erase-el-leaves-cursor-in-place)

<a id="b-dec-vt100-erase-ed-leaves-cursor-in-place"></a>

##### [Erasing part of the screen leaves the cursor where it is](../dec-vt100/erase/ed-leaves-cursor-in-place/README.md)

A program can erase everything after the cursor, or everything before it, to clear part of the screen before redrawing. The cursor does not move, so the program can carry on writing at the same place.

**In practice.** A file viewer displaying a short ten-line note erases the leftover screen lines below and writes its end-of-file marker right where the cursor already sits.

**Expected result.** The rows above row 8 and the start of row 8 were erased, then the letter B was written: it sits right after the arrow on row 8. Rows 9 to 15 still show their x's. Everything after row 16, column 40 was erased, then A was written: it sits right after the arrow on row 16. When an erase moves the cursor, B or A appears somewhere else, often in a corner.

![Correct result for “Erasing part of the screen leaves the cursor where it is”](../dec-vt100/erase/ed-leaves-cursor-in-place/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 4 tests](dec-vt220/_tests-1.md#c-d4463abd592e)

<a id="b-dec-vt100-erase-ed-two-leaves-cursor-in-place"></a>

##### [Clearing the whole screen does not move the cursor](../dec-vt100/erase/ed-two-leaves-cursor-in-place/README.md)

Clearing the whole screen on a DEC terminal does not send the cursor to the top-left corner; programs that want that send a separate "go home" command. Some other terminals (the IBM PC's ANSI.SYS, for one) do move it home, so a program that relies on either behaviour can draw in the wrong place.

**In practice.** A screen-clearing command follows its whole-screen erase with a separate jump to row 1, column 1 because erasing the screen leaves the cursor where the old prompt ended.

**Expected result.** The screen was full of x's and was cleared while the cursor was on row 12, column 40; then the letter A was written. A sits right after the arrow on row 12. When clearing moves the cursor home, A appears in the top-left corner (overwriting the title's first letter) and nothing follows the arrow.

![Correct result for “Clearing the whole screen does not move the cursor”](../dec-vt100/erase/ed-two-leaves-cursor-in-place/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-a6d088770619)

<a id="b-dec-vt100-erase-el-leaves-cursor-in-place"></a>

##### [Erasing part of a line leaves the cursor where it is](../dec-vt100/erase/el-leaves-cursor-in-place/README.md)

A program can erase the rest of a line, the start of it, or all of it, for example to clear an old status message before writing a new one. The cursor stays where it was, so the program can write straight away.

**In practice.** A live download meter erases old digits from the cursor to the end of the row and writes the new speed right at that column.

**Expected result.** Rows 6, 8 and 10 were full of x's. On row 6 everything from column 40 on was erased, on row 8 everything up to column 40, and row 10 completely, each time with the cursor on column 40; then A, B and C were written. A follows the remaining x's on row 6; B and C sit right after their arrows on rows 8 and 10. When an erase moves the cursor, the letter appears at the start or end of its row instead.

![Correct result for “Erasing part of a line leaves the cursor where it is”](../dec-vt100/erase/el-leaves-cursor-in-place/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 4 tests](dec-vt220/_tests-1.md#c-171e1178f9f3)

<a id="from-dec-vt100-area-keyboard"></a>

#### Keyboard

- [Arrow keys switch their reports](#b-dec-vt100-keyboard-decckm-selects-cursor-encoding)
- [The keypad can send application reports](#b-dec-vt100-keyboard-deckpam-selects-application-keypad)
- [The keypad returns to numbers](#b-dec-vt100-keyboard-deckpnm-restores-numeric-keypad)

<a id="b-dec-vt100-keyboard-decckm-selects-cursor-encoding"></a>

##### [Arrow keys switch their reports](../dec-vt100/keyboard/decckm-selects-cursor-encoding/README.md)

The four arrow keys send cursor movements in normal mode and application reports in application mode. The demo taps Up, Down, Right and Left in that order in each mode.

**In practice.** An editor expecting an application-mode Up key may ignore the normal arrow sequence. Both sides need to agree on the mode before the first keypress.

**Expected result.** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![Correct result for “Arrow keys switch their reports”](../../results/media/25/25962afd2e22510436506930154ef175f9a135b7239dc72d9d83acc28b0d66cc.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-d4123b6dc552)

<a id="b-dec-vt100-keyboard-deckpam-selects-application-keypad"></a>

##### [The keypad can send application reports](../dec-vt100/keyboard/deckpam-selects-application-keypad/README.md)

The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting application mode. They send short escape reports instead of a number and carriage return.

**In practice.** An editor can assign keypad 1 to “go to the end” while the 1 above the letters still types a digit.

**Expected result.** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![Correct result for “The keypad can send application reports”](../../results/media/f2/f2c240e51f78f8f0a663d27b5b143647b5028048aa642677c94a0cec6d2ec137.png)

*Passing demo on **common-term in an isolated X11 window**.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-5775a3a57018)

<a id="b-dec-vt100-keyboard-deckpnm-restores-numeric-keypad"></a>

##### [The keypad returns to numbers](../dec-vt100/keyboard/deckpnm-restores-numeric-keypad/README.md)

The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting numeric mode. They send the digit 1 and a carriage return instead of application reports.

**In practice.** After a full-screen program exits, you should be able to type a number at the command prompt with the keypad again.

**Expected result.** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![Correct result for “The keypad returns to numbers”](../../results/media/40/409f8b0d6c5e36cdae3539fcec527ac8033f7875fd299769bc55f5cbaa9f6f07.png)

*Passing demo on **foot on an isolated Wayland display**.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-f7727a38e6b0)

<a id="from-dec-vt100-area-lines"></a>

#### Line size

- [Double-width lines hold half as many characters](#b-dec-vt100-lines-decdwl-halves-line-width)
- [Double-height lines hold half as many characters](#b-dec-vt100-lines-decdhl-halves-line-width)
- [Clearing the screen makes wide lines normal again](#b-dec-vt100-lines-erase-restores-single-width)

<a id="b-dec-vt100-lines-decdwl-halves-line-width"></a>

##### [Double-width lines hold half as many characters](../dec-vt100/lines/decdwl-halves-line-width/README.md)

A DEC terminal can show a whole line in characters twice as wide, for headings. Such a line holds only half as many characters, so the cursor cannot go past its middle; making the line single-width again restores the full width.

**In practice.** A welcome screen centring a double-width title formats it across 40 columns because an 80-column row holds half as many double-width letters.

**Expected result.** Row 5 shows "WIDE LETTERS" in double-width characters, ending in a Z that sits in the line's last position, at the right edge of the screen. Row 7 is an ordinary line whose Z, written in its last column, is also at the right edge. When double width is not supported, row 5 has ordinary letters and its Z sits in the middle of the screen, in column 40.

![Correct result for “Double-width lines hold half as many characters”](../dec-vt100/lines/decdwl-halves-line-width/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 4 tests](dec-vt220/_tests-1.md#c-a3bad24d7565)

<a id="b-dec-vt100-lines-decdhl-halves-line-width"></a>

##### [Double-height lines hold half as many characters](../dec-vt100/lines/decdhl-halves-line-width/README.md)

A DEC terminal can show a heading in characters twice as tall and twice as wide, drawn on two rows: one row shows the top half and the next row the bottom half. Each of those rows holds only half as many characters as an ordinary line.

**In practice.** A station display with 80 columns has room for just 40 characters across a double-height destination. A longer name needs an abbreviation.

**Expected result.** Rows 5 and 6 together show "BIG" in double-height letters (the top halves on row 5, the bottom halves on row 6), each row ending in half of a big Z at the right edge of the screen. When double height is not supported, "BIG" appears twice in ordinary letters and each Z sits in column 40, the middle of the screen.

![Correct result for “Double-height lines hold half as many characters”](../../results/media/b3/b30e5a7fde31c8a16c254625452c0fdd9ff38119846f9921cc040d1b5565dd11.png)

*Passing demo on **common-term in an isolated X11 window**.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-f8211b1b8169)

<a id="b-dec-vt100-lines-erase-restores-single-width"></a>

##### [Clearing the screen makes wide lines normal again](../dec-vt100/lines/erase-restores-single-width/README.md)

When the screen, or the part holding a double-width line, is erased, the line goes back to ordinary width. A program that clears the screen therefore starts with ordinary lines everywhere and does not inherit a heading's double width.

**In practice.** When a menu clears a double-height welcome banner with a full-screen erase, every row returns to 80 normal columns without separate line-by-line resets.

**Expected result.** Row 5 was a double-width line before the screen was cleared. After the clear, "ordinary again" on row 5 is in normal-width letters and a Z, written after a jump to column 999 on that row, is at the far right of the screen. When the line stays double-width, the text is wide and Z sits where column 40 ends.

![Correct result for “Clearing the screen makes wide lines normal again”](../dec-vt100/lines/erase-restores-single-width/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-ae6497bd6e33)

<a id="from-dec-vt100-area-modes"></a>

#### Modes

- [Switching between 80 and 132 columns](#b-dec-vt100-modes-deccolm-selects-column-count)
- [Switching the line width clears the screen](#b-dec-vt100-modes-deccolm-clears-screen-and-homes)
- [New-line mode also applies to vertical tab and form feed](#b-dec-vt100-modes-lnm-applies-to-vt-and-ff)
- [Switching the whole screen to dark-on-light](#b-dec-vt100-modes-decscnm-is-a-mode)
- [Switching to the older VT52 command set](#b-dec-vt100-modes-decanm-reset-enters-vt52-mode)

<a id="b-dec-vt100-modes-deccolm-selects-column-count"></a>

##### [Switching between 80 and 132 columns](../dec-vt100/modes/deccolm-selects-column-count/README.md)

A DEC terminal can show either 80 or 132 characters per line, and programs switch to 132 columns to fit wide tables or listings. After the switch the cursor can reach the 132nd column; switching back gives the usual 80.

**In practice.** A wide ledger formatted for 132-column paper fits across a single screen row once a report viewer switches the display from 80 to 132 columns.

**Expected result.** The screen is in 132-column mode, so the characters are narrower and the ruler of digits along row 5 reaches the right edge. The letter Z sits at the far right of row 7, in column 132, where a jump to column 999 stopped. When the terminal stays at 80 columns, the ruler wraps onto row 6 and Z sits in column 80, in the middle of the line of dots.

![Correct result for “Switching between 80 and 132 columns”](../dec-vt100/modes/deccolm-selects-column-count/exemplar.png)

*Passing demo with **xterm acting as a VT102** as a stand-in.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-a4e728049137)

<a id="b-dec-vt100-modes-deccolm-clears-screen-and-homes"></a>

##### [Switching the line width clears the screen](../dec-vt100/modes/deccolm-clears-screen-and-homes/README.md)

Switching between 80 and 132 columns wipes the screen, cancels any scrolling region and puts the cursor in the top-left corner. Programs that switch width must redraw everything afterwards, and they can rely on starting from a clean screen.

**In practice.** A viewer switching to 132 columns can start writing its top heading straight away because the width change already wiped the screen and moved the cursor home.

**Expected result.** The screen is in 132-column mode and shows only this explanation: the rows of x's drawn before the switch are gone. The letter H is in the top-left corner (written right after the switch, so the cursor was at home), and the letter B is four places to its right on the same top row: it was written after moving up 99 rows from row 7, which shows that the scrolling region set before the switch (rows 5 to 10) is gone. When the screen is not cleared, x's remain; when the cursor stays put, H appears in the middle of the screen; when the scrolling region survives, B stops on row 5.

![Correct result for “Switching the line width clears the screen”](../dec-vt100/modes/deccolm-clears-screen-and-homes/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 4 tests](dec-vt220/_tests-1.md#c-704fa9b9ce25)

<a id="b-dec-vt100-modes-lnm-applies-to-vt-and-ff"></a>

##### [New-line mode also applies to vertical tab and form feed](../dec-vt100/modes/lnm-applies-to-vt-and-ff/README.md)

On a DEC terminal in new-line mode, a line feed also returns the cursor to the start of the line. The terminal treats vertical tab and form feed as line feeds, so in this mode they too go to the start of the next line.

**In practice.** A report viewer can start each section at the left edge even when one page break uses a form feed and another uses a vertical tab.

**Expected result.** The letters V and F cover the dots at the start of rows 6 and 9: each was written after one vertical tab or form feed sent from column 30 of the row above, with new-line mode on. When new-line mode does not apply to them, the letters land in column 30 of those rows and the dots stay visible.

![Correct result for “New-line mode also applies to vertical tab and form feed”](../dec-vt100/modes/lnm-applies-to-vt-and-ff/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-a95d4935eea1)

<a id="b-dec-vt100-modes-decscnm-is-a-mode"></a>

##### [Switching the whole screen to dark-on-light](../dec-vt100/modes/decscnm-is-a-mode/README.md)

A DEC terminal can turn its whole screen to dark letters on a light background and back. Programs use it as a visual bell, flashing the screen instead of beeping. This checks that the terminal keeps track of the setting; how the screen actually looks is checked from the pictures.

**In practice.** A program that flashes the display for an alert can restore the user’s original screen setting afterwards.

**Expected result.** The whole screen is light with dark letters, and the text says so. When the screen stays dark with light letters, the setting was ignored.

![Correct result for “Switching the whole screen to dark-on-light”](../dec-vt100/modes/decscnm-is-a-mode/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-4f5440fdd47d)

<a id="b-dec-vt100-modes-decanm-reset-enters-vt52-mode"></a>

##### [Switching to the older VT52 command set](../dec-vt100/modes/decanm-reset-enters-vt52-mode/README.md)

A VT100 can pretend to be its predecessor, the VT52, which used a different and simpler set of commands, so that older programs keep working. After the switch, a VT52 command such as "cursor up" is obeyed; switching back restores the normal commands.

**In practice.** A launch script can switch the terminal to VT52 mode before starting an older forms program. Its two-byte cursor moves then work as originally written.

**Expected result.** The letter A covers the dot on row 8, column 20. It was written after the switch to VT52 commands, two VT52 "cursor up" commands from row 10, and the switch back. When the switch is ignored, the VT52 commands do nothing and A lands on row 10, under the dot; stray characters may also appear there.

![Correct result for “Switching to the older VT52 command set”](../dec-vt100/modes/decanm-reset-enters-vt52-mode/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-a77266694b62)

<a id="from-dec-vt100-area-rendering"></a>

#### Rendering

- [Reversing the screen colours](#b-dec-vt100-rendering-decscnm-reverses-screen)
- [A line of wider letters](#b-dec-vt100-rendering-decdwl-doubles-glyph-width)
- [Two rows make one tall line](#b-dec-vt100-rendering-decdhl-draws-two-halves)
- [A wide line drawn at normal width again](#b-dec-vt100-rendering-decswl-draws-single-width-again)
- [An erased wide line drawn at normal width again](#b-dec-vt100-rendering-erase-draws-single-width-again)

<a id="b-dec-vt100-rendering-decscnm-reverses-screen"></a>

##### [Reversing the screen colours](../dec-vt100/rendering/decscnm-reverses-screen/README.md)

Screen reversal exchanges the foreground and background for the whole page. This demo draws NORMAL COLOURS and then reverses the screen.

**In practice.** A brief reversal of the screen gives a visible warning when a bell would be hard to hear.

**Expected result.** The page has a light background and dark letters, including NORMAL COLOURS on row 6. The dark default background should have become light across the entire page.

![Correct result for “Reversing the screen colours”](../../results/media/0b/0b6e7f298293922a7d7078129bb4dbe5ab37d4eeb7bf34436f04556e81633b26.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-2e766576fbf9)

<a id="b-dec-vt100-rendering-decdwl-doubles-glyph-width"></a>

##### [A line of wider letters](../dec-vt100/rendering/decdwl-doubles-glyph-width/README.md)

The same ABCDEFGH text is drawn on two rows. The lower row uses double-width letters; its height stays unchanged.

**In practice.** An operator console marks an urgent warning row as double width so broad letters stand out across a monochrome screen.

**Expected result.** ABCDEFGH on row 6 is normal width. ABCDEFGH on row 8 is twice as wide and the same height, beginning at the same left edge.

![Correct result for “A line of wider letters”](../../results/media/48/48480aa4eebed4580807b204c18a76f064d64114cbbd4d60882f24f03cd7e1dd.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-475e8a8ab7a3)

<a id="b-dec-vt100-rendering-decdhl-draws-two-halves"></a>

##### [Two rows make one tall line](../dec-vt100/rendering/decdhl-draws-two-halves/README.md)

A top half and bottom half of the same letters are written on adjacent rows. Together they form letters twice the normal height and width.

**In practice.** Writing the same text on paired top-half and bottom-half rows produces double-height clock digits or queue numbers readable from across a room.

**Expected result.** Normal ABCDEFGH sits on row 6. Rows 8 and 9 join into one tall, wide ABCDEFGH without a mismatched or repeated half.

![Correct result for “Two rows make one tall line”](../../results/media/0d/0d261429fbe1a0da594f58fc06a062320230664e6ad4f62422d1ce9124b48de2.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-86c701bef653)

<a id="b-dec-vt100-rendering-decswl-draws-single-width-again"></a>

##### [A wide line drawn at normal width again](../dec-vt100/rendering/decswl-draws-single-width-again/README.md)

Row 5 is first made double width and BIG is written on it. The row is then switched back to single width and a Z is written at column 30. The letters already on the row and the new Z should now be drawn at normal width.

**In practice.** A menu can reuse the row that held its wide title for a line of ordinary instructions. Otherwise only half the words may fit.

**Expected result.** BIG at normal width at the left edge of row 5, and a normal-width Z at column 30 of the same row. A Z twice as wide, about halfway across the screen, means the row stayed wide.

![Correct result for “A wide line drawn at normal width again”](../../results/media/1f/1fe9caa5c41468ee8167c24cc56f5fac39224fdeeb77077382b750187f749234.png)

*Passing demo on **xterm acting as an eight-bit VT220**.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-32391fc50ca0)

<a id="b-dec-vt100-rendering-erase-draws-single-width-again"></a>

##### [An erased wide line drawn at normal width again](../dec-vt100/rendering/erase-draws-single-width-again/README.md)

Row 5 is first made double width and WIDE is written on it. The screen, or the part from row 4 down, is then erased, which returns every completely erased line to single width. BIG and a Z at column 30 written afterwards should be drawn at normal width.

**In practice.** Clearing the screen after showing a wide banner returns every cleared row to normal letter width so the next prompt does not appear stretched.

**Expected result.** BIG at normal width at the left edge of row 5, and a normal-width Z at column 30 of the same row. Wide letters on row 5 mean the erase did not return the line to single width.

![Correct result for “An erased wide line drawn at normal width again”](../../results/media/40/40d8ccd8096b001cdd996fbfaedbed0a92e174a64c4d60827487e3b3d183ea47.png)

*Passing demo on **xterm acting as an eight-bit VT220**.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-f08e970579a4)

<a id="from-dec-vt100-area-reports"></a>

#### Reports

<a id="b-dec-vt100-reports-cpr-honours-origin-mode"></a>

##### [Cursor reports inside a scrolling region (origin mode)](../dec-vt100/reports/cpr-honours-origin-mode/README.md)

With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. A program working inside the region gets the position back in the terms it used to move there.

**In practice.** A form can record the row of an unfinished field and jump back to it later. It needn’t add the height of the fixed header to the number in the reply.

**Expected result.** Two bars of = mark the scrolling region, rows 5 to 10, and the cursor was moved into the gap of the brackets on row 7 before the terminal was asked where it is. The line "Terminal answered:" matches the line above it, "Correct answer: ESC \[ 3 ; 4 R": row 3 counted from the top of the region, column 4. A terminal that counts from the top of the screen shows ESC \[ 7 ; 4 R instead.

![Correct result for “Cursor reports inside a scrolling region (origin mode)”](../dec-vt100/reports/cpr-honours-origin-mode/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 4 tests](dec-vt220/_tests-1.md#c-d8e5b97d88c6)

<a id="from-dec-vt100-area-reset"></a>

#### Reset

- [How long a full reset keeps the terminal from answering](#b-dec-vt100-reset-ris-reply-timing)
- [A full reset removes the scrolling region](#b-dec-vt100-reset-ris-resets-margins-and-origin-mode)
- [The screen-alignment test pattern](#b-dec-vt100-reset-decaln-fills-screen-with-e)
- [The test pattern also removes the scrolling region](#b-dec-vt100-reset-decaln-resets-margins-and-origin-mode)

<a id="b-dec-vt100-reset-ris-reply-timing"></a>

##### [How long a full reset keeps the terminal from answering](../dec-vt100/reset/ris-reply-timing/README.md)

A full reset makes a VT100 run its power-on self-test, and DEC's guide warns that characters arriving during it are thrown away. This check measures that pause. It resets the terminal, asks for the cursor position on a fixed timetable, notes when the first answer comes back and counts every answer. It then waits for a quiet line before reading the screen state once. The same timetable without the reset is the comparison. This is a measurement for the test suite's own use, not a conformance check.

**In practice.** A login script that sends its prompt too soon after a reset may lose the first few letters while the terminal runs its self-test.

**Expected result.** The top rows explain the check: rows 5 to 10 were a scrolling region with origin mode on, then the terminal was fully reset and left alone for ten seconds before it was asked three times where its cursor was. Row 15 is empty: a line written there before the reset was erased by it. The bottom row starts with the letter A, written after a jump to row 99, and after a gap reads "&lt;- A belongs here". If an answer is missing or the jump does not reach the bottom row, the check stops before the picture is taken and reports why, including how long the terminal stayed silent.

![Correct result for “How long a full reset keeps the terminal from answering”](../../results/media/dd/dd229b95d5bcb71ee3c3a3471b293ba81573ec351ac56daaf37d469607e20984.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 5 tests](dec-vt220/_tests-1.md#c-832cbc6012c2)

<a id="b-dec-vt100-reset-ris-resets-margins-and-origin-mode"></a>

##### [A full reset removes the scrolling region](../dec-vt100/reset/ris-resets-margins-and-origin-mode/README.md)

The full-reset command puts the terminal back as it was at power-on: the screen is cleared, the cursor goes home, any scrolling region is removed and origin mode is switched off. Settings the user chose in the terminal's setup screen (such as automatic wrapping and tab stops) come back from that setup, so they are not checked here.

**In practice.** If a crashed program leaves a three-line scrolling area behind, a reset lets the shell use the whole screen again.

**Expected result.** The screen was reset with a scrolling region (rows 5 to 10) and origin mode on; afterwards this explanation was drawn and the letter A written after a jump to row 99. A covers the dot at the start of the bottom row. When the region or origin mode survives the reset, A lands on row 10 or is mixed into the explanation, and the dot stays visible.

![Correct result for “A full reset removes the scrolling region”](../../results/media/95/95c7c848c218e7a8f07a5471c6a43635582015770ee4c714243d435637c247c8.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-0ad7ab82deeb)

<a id="b-dec-vt100-reset-decaln-fills-screen-with-e"></a>

##### [The screen-alignment test pattern](../dec-vt100/reset/decaln-fills-screen-with-e/README.md)

DEC service engineers used a test pattern that fills the whole screen with the letter E to adjust the picture. Terminal test suites use the same command to fill the screen quickly, so emulators are expected to support it.

**In practice.** On a cathode-ray display, a technician could check the alignment of the letters at the corners against those in the middle.

**Expected result.** The whole screen is filled with the letter E, except for a box in the middle holding this explanation. A star sits in the top-left corner: it was written right after the pattern was drawn, so the cursor was at home. When the pattern is not supported, the screen is empty around the box; when the cursor stays where it was, the star is elsewhere.

![Correct result for “The screen-alignment test pattern”](../dec-vt100/reset/decaln-fills-screen-with-e/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-13e20751e80b)

<a id="b-dec-vt100-reset-decaln-resets-margins-and-origin-mode"></a>

##### [The test pattern also removes the scrolling region](../dec-vt100/reset/decaln-resets-margins-and-origin-mode/README.md)

Drawing the screen-alignment pattern puts the terminal back into whole-screen addressing: any scrolling region is removed and origin mode is switched off. Test programs use the pattern as a quick way to start from a known screen, so the cursor rules afterwards must be the ordinary ones.

**In practice.** A diagnostic program can follow the alignment pattern with a check of all four corners, even if the last application left a narrow scrolling region.

**Expected result.** The screen is full of E's except a box in the middle holding this explanation. The bottom-left corner shows the letter A instead of an E: before the pattern, rows 5 to 10 were a scrolling region with origin mode on, and A was written after a jump to row 99 once the pattern had been drawn. When the region or origin mode survives, A replaces an E at the start of row 10 instead and the bottom-left corner shows E.

![Correct result for “The test pattern also removes the scrolling region”](../dec-vt100/reset/decaln-resets-margins-and-origin-mode/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-3f2850bce549)

<a id="from-dec-vt100-area-scroll"></a>

#### Scrolling

- [Setting a scrolling region sends the cursor home](#b-dec-vt100-scroll-decstbm-homes-cursor)
- [Setting a scrolling region with origin mode on sends the cursor to the top of the region](#b-dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode)
- [A scrolling region must be at least two rows](#b-dec-vt100-scroll-decstbm-rejects-single-line-region)
- [Leaving out the region's limits means the whole screen](#b-dec-vt100-scroll-decstbm-defaults-to-full-screen)
- [Index: moving down one row](#b-dec-vt100-scroll-ind-moves-down-one-line)
- [Moving down at the bottom of the region keeps the cursor there](#b-dec-vt100-scroll-ind-stays-on-bottom-margin)
- [Scrolling up moves only the rows of the scrolling region](#b-dec-vt100-scroll-ind-scrolls-only-the-region)
- [Moving up at the top of the region keeps the cursor there](#b-dec-vt100-scroll-ri-stays-on-top-margin)
- [Scrolling down moves only the rows of the scrolling region](#b-dec-vt100-scroll-ri-scrolls-only-the-region)
- [Outside the scrolling region nothing scrolls](#b-dec-vt100-scroll-index-outside-region-never-scrolls)

<a id="b-dec-vt100-scroll-decstbm-homes-cursor"></a>

##### [Setting a scrolling region sends the cursor home](../dec-vt100/scroll/decstbm-homes-cursor/README.md)

A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. Setting the region also puts the cursor back at the top-left corner, so the program always knows where the cursor is afterwards.

**In practice.** An editor that changes the margins to make room for a help line must then move the cursor back to the insertion point.

**Expected result.** The letter H covers the dot at the very start of the top row, just before the title: it was written right after a scrolling region was set while the cursor was near the bottom-right corner. Two bars of = mark the region, rows 5 to 10. When setting a region leaves the cursor where it was, H appears near the bottom of the screen and the dot stays visible.

![Correct result for “Setting a scrolling region sends the cursor home”](../dec-vt100/scroll/decstbm-homes-cursor/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-281b172e4391)

<a id="b-dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode"></a>

##### [Setting a scrolling region with origin mode on sends the cursor to the top of the region](../dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode/README.md)

Origin mode makes the screen act as if it started at the top of the scrolling region. Setting the region while it is on puts the cursor at the top-left of the region, and the terminal's cursor report then counts rows from the top of the region, so the cursor reads as row 1, column 1 even though it sits on a lower row of the screen.

**In practice.** A mail reader using origin mode can set aside rows 6 to 20 for a message and start writing the first sentence on row 6 without another cursor move.

**Expected result.** Two bars of = mark a region, rows 5 to 10. The letter O covers the dot at the start of row 5, the first row of the region: it was written right after the region was set with origin mode on while the cursor was near the bottom-right corner. When setting a region leaves the cursor where it was, or homes it to the top of the screen, O appears elsewhere and the dot stays visible.

![Correct result for “Setting a scrolling region with origin mode on sends the cursor to the top of the region”](../dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-167bf4a4e1ab)

<a id="b-dec-vt100-scroll-decstbm-rejects-single-line-region"></a>

##### [A scrolling region must be at least two rows](../dec-vt100/scroll/decstbm-rejects-single-line-region/README.md)

The smallest scrolling region a DEC terminal accepts is two rows. A request for a one-row region, or one whose bottom is above its top, is ignored completely: the old region stays and the cursor stays where it was.

**In practice.** When a split pane shrinks to one row, the editor must handle scrolling itself. An attempt to set equal margins leaves the old region in force.

**Expected result.** Two bars of = mark a region, rows 5 to 10. The letter A covers the dot on row 7, where the cursor was when a one-row region (row 8 only) was requested: the request did nothing. B covers the dot on row 10: it was written after moving the cursor down 20 rows from A, which stops at the old region's last row. When the bad request is obeyed, A lands in the top-left corner, and B lands below the bars.

![Correct result for “A scrolling region must be at least two rows”](../dec-vt100/scroll/decstbm-rejects-single-line-region/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-1a75f0283c6a)

<a id="b-dec-vt100-scroll-decstbm-defaults-to-full-screen"></a>

##### [Leaving out the region's limits means the whole screen](../dec-vt100/scroll/decstbm-defaults-to-full-screen/README.md)

When a program sets a scrolling region but leaves out its top or bottom row, the terminal uses the top or bottom of the screen. Sending it with no numbers at all is how programs switch the region off again before they exit.

**In practice.** Before exiting, a pager sends the margin command with no row numbers to restore full-screen scrolling regardless of how tall the window is.

**Expected result.** The letters A and B cover the dots on the bottom row and C covers the dot on row 10. Each was written after moving the cursor down 99 rows: after a region was cleared with no limits (A), after a region with only a top row, 5 (B), and after a region with only a bottom row, 10 (C). When a missing limit is not taken as the edge of the screen, a letter stops on an earlier row and its dot stays visible.

![Correct result for “Leaving out the region's limits means the whole screen”](../dec-vt100/scroll/decstbm-defaults-to-full-screen/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 4 tests](dec-vt220/_tests-1.md#c-419d3ecdf382)

<a id="b-dec-vt100-scroll-ind-moves-down-one-line"></a>

##### [Index: moving down one row](../dec-vt100/scroll/ind-moves-down-one-line/README.md)

With the terminal's new-line setting off, index moves the cursor straight down one row, keeping its column. Later DEC terminals keep that column even with the setting on, but the VT100 is documented as an exception, so this check uses the setting off.

**In practice.** A box-drawing routine can print a vertical bar character, step back one column with backspace, and move straight down the same column with an index command.

**Expected result.** The letters A and B cover the dots on rows 6 and 10, column 20: A was written after one index from row 5, B after two from row 8. When index does not move the cursor, the letters land on rows 5 and 8; when it also returns to the first column, they land at the start of the row.

![Correct result for “Index: moving down one row”](../dec-vt100/scroll/ind-moves-down-one-line/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-44828d952f83)

<a id="b-dec-vt100-scroll-ind-stays-on-bottom-margin"></a>

##### [Moving down at the bottom of the region keeps the cursor there](../dec-vt100/scroll/ind-stays-on-bottom-margin/README.md)

When the cursor is on the last row of the scrolling region and the program moves down a row, the text in the region scrolls up and the cursor stays on that last row. This is how a terminal keeps showing new output at the bottom of a window.

**In practice.** A live log pane sitting on its bottom row sends index commands as new lines arrive, scrolling older rows up while keeping the cursor on that bottom line.

**Expected result.** Two bars of = mark the region, rows 5 to 10. The digits 1, 2 and 3 form a staircase inside the region, ending with 3 on row 10, the region's last row: each digit was written after an index at the bottom row, so the earlier ones moved up with the scroll. Nothing is below the lower bar. When the cursor leaves the region, the digits land below the lower bar.

![Correct result for “Moving down at the bottom of the region keeps the cursor there”](../dec-vt100/scroll/ind-stays-on-bottom-margin/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 5 tests](dec-vt220/_tests-1.md#c-fc12023db9b0)

<a id="b-dec-vt100-scroll-ind-scrolls-only-the-region"></a>

##### [Scrolling up moves only the rows of the scrolling region](../dec-vt100/scroll/ind-scrolls-only-the-region/README.md)

When text scrolls inside a scrolling region, only the rows of the region move up; a header above it and a status line below it stay exactly where they are. Without a region the whole screen scrolls, which is what makes an ordinary command line move up as output arrives.

**In practice.** An installer can leave a progress bar on the bottom row while a list of installed files scrolls above it.

**Expected result.** The line "above the region" stays on row 4 and "below the region" on row 11. Between them the region rows now read "region row 7" to "region row 10", followed by two empty rows, because the region scrolled up twice. When the whole screen scrolls instead, the outside lines move up too or disappear; when nothing scrolls, the rows still start with "region row 5".

![Correct result for “Scrolling up moves only the rows of the scrolling region”](../dec-vt100/scroll/ind-scrolls-only-the-region/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-e8b799b73e8c) · [Next 3 tests](dec-vt220/_tests-2.md#c-8dd79e0aab5e)

<a id="b-dec-vt100-scroll-ri-stays-on-top-margin"></a>

##### [Moving up at the top of the region keeps the cursor there](../dec-vt100/scroll/ri-stays-on-top-margin/README.md)

Reverse index moves the cursor up one row. When the cursor is already on the first row of the scrolling region, the region's text scrolls down instead and the cursor stays on that first row, which is how programs insert a line at the top of a window.

**In practice.** When a reader scrolls back one line, the editor only has to supply the newly exposed text at the top of the page.

**Expected result.** Two bars of = mark the region, rows 5 to 10. The digits 1, 2 and 3 form a staircase inside the region going up to 3 on row 5, the region's first row: each was written after a reverse index on that row, so the earlier ones moved down with the scroll. Nothing is above the upper bar. When the cursor leaves the region, the digits land above the upper bar.

![Correct result for “Moving up at the top of the region keeps the cursor there”](../dec-vt100/scroll/ri-stays-on-top-margin/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-a98097a9f385)

<a id="b-dec-vt100-scroll-ri-scrolls-only-the-region"></a>

##### [Scrolling down moves only the rows of the scrolling region](../dec-vt100/scroll/ri-scrolls-only-the-region/README.md)

Reverse index at the top of a scrolling region pushes the region's rows down by one and opens an empty row at its top; rows outside the region stay where they are. Editors use it to scroll a window backwards while keeping their header and status line fixed.

**In practice.** Scrolling backwards inside a mail reader's message pane shifts only the middle band of rows, holding both the top folder bar and bottom help line steady.

**Expected result.** The line "above the region" stays on row 4 and "below the region" on row 11. Between them rows 5 and 6 are empty and "region row 5" to "region row 8" now sit on rows 7 to 10, because the region scrolled down twice. When the whole screen scrolls instead, the outside lines move down too; when nothing scrolls, the region still starts with "region row 5" on row 5.

![Correct result for “Scrolling down moves only the rows of the scrolling region”](../dec-vt100/scroll/ri-scrolls-only-the-region/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-95d6b8f3f554)

<a id="b-dec-vt100-scroll-index-outside-region-never-scrolls"></a>

##### [Outside the scrolling region nothing scrolls](../dec-vt100/scroll/index-outside-region-never-scrolls/README.md)

Once a scrolling region is set, only the region scrolls. If the cursor has been placed on a row outside the region, for example on a status line at the bottom, line feeds and reverse index move it but never scroll anything: at the edge of the screen the cursor simply stays put.

**In practice.** Writing a notice on a status line below the scrolling region never nudges the document above it even if a stray line feed slips into the text.

**Expected result.** The title stays on the top row and the line "bottom row: must stay on row 24" stays on the bottom row. The letter L covers the dot at the end of the bottom row (written after a line feed there) and R covers the dot at the end of the top row (written after a reverse index there). Two bars of = mark the region, rows 5 to 10, which must be unchanged. When the screen scrolls, the title or the bottom line moves and a letter lands one row away from its dot.

![Correct result for “Outside the scrolling region nothing scrolls”](../dec-vt100/scroll/index-outside-region-never-scrolls/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 4 tests](dec-vt220/_tests-2.md#c-5af0bf24d983)

<a id="from-dec-vt100-area-sgr"></a>

#### Text styles

- [Text styles add up](#b-dec-vt100-sgr-sgr-attributes-combine)
- [A text style stays on when the cursor moves](#b-dec-vt100-sgr-sgr-persists-across-cursor-moves)
- [Erasing leaves plain blanks, whatever the style](#b-dec-vt100-sgr-erase-leaves-cells-unattributed)

<a id="b-dec-vt100-sgr-sgr-attributes-combine"></a>

##### [Text styles add up](../dec-vt100/sgr/sgr-attributes-combine/README.md)

With the Advanced Video Option fitted, bold, underline, blinking and reverse video are separate switches. Turning one on does not turn another off, so a program can show a word both bold and underlined. The base VT100 without that add-on cannot display these combinations.

**In practice.** A manual viewer can turn on bold for a heading and add underline to a filename inside it so that word shows both styles together.

**Expected result.** Row 6 shows ALL bold, underlined and reversed, flashing on and off. Row 8 shows BU bold and underlined, switched on one after the other, and staying steady. If styles replace each other rather than adding up, one or more of these effects is missing.

![Correct result for “Text styles add up”](../dec-vt100/sgr/sgr-attributes-combine/exemplar.gif)

*Passing demo with **xterm acting as a VT102** as a stand-in.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-5dde64890321)

<a id="b-dec-vt100-sgr-sgr-persists-across-cursor-moves"></a>

##### [A text style stays on when the cursor moves](../dec-vt100/sgr/sgr-persists-across-cursor-moves/README.md)

Once a style such as reverse video is on, every character written gets it until the program switches it off, even after the cursor jumps elsewhere or starts a new line. Programs that draw a highlighted block line by line depend on not having to repeat the style each time.

**In practice.** A menu panel turns reverse video on once and jumps across several rows to paint a solid highlighted box without repeating the style code on every line.

**Expected result.** The words one, two and three are all in reverse video: reverse video was switched on once before one, and the cursor then jumped to row 8 for two and started a new line for three. When the style is dropped on a cursor move, two or three comes out in ordinary letters.

![Correct result for “A text style stays on when the cursor moves”](../dec-vt100/sgr/sgr-persists-across-cursor-moves/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-aa7401041aa3)

<a id="b-dec-vt100-sgr-erase-leaves-cells-unattributed"></a>

##### [Erasing leaves plain blanks, whatever the style](../dec-vt100/sgr/erase-leaves-cells-unattributed/README.md)

When part of the screen is erased while a style such as reverse video is on, the erased area becomes ordinary empty space, not a bar of reversed blanks. Programs that erase a line while highlighting is on rely on not leaving coloured bars behind.

**In practice.** A highlighted menu item can shrink from “Save a copy” to “Save”. Erasing the tail removes the rest of the highlight too.

**Expected result.** Rows 6 and 8 each show the word keep followed by empty space: the rest of each row was erased (with an erase-line and an erase-display command) while reverse video was on. When erasing uses the current style, the erased part shows as a long light bar.

![Correct result for “Erasing leaves plain blanks, whatever the style”](../dec-vt100/sgr/erase-leaves-cells-unattributed/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-2a338987290e)

<a id="from-dec-vt100-area-tabs"></a>

#### Tab stops

<a id="b-dec-vt100-tabs-ht-stops-at-last-column"></a>

##### [A tab past the last tab stop stops at the right edge](../dec-vt100/tabs/ht-stops-at-last-column/README.md)

A tab moves the cursor to the next tab stop. When there are no more stops on the line, a DEC terminal moves the cursor to the last column and keeps it there, even with automatic wrapping on; it never continues onto the next line. Programs that line up columns with tabs depend on a tab never breaking a line.

**In practice.** A table writer can use a final tab to reach the right edge. If it still has a field to print, it must check how much room remains.

**Expected result.** On row 6, with tab stops only at columns 20 and 40, the digits 1, 2 and 3 cover the dots at columns 20, 40 and 80 (the far right): each was written after one tab. On row 8 the digit 4 covers the dot at the far right: it was written after three tabs from column 75. Row 9 stays empty. When a tab past the last stop wraps, 3 or 4 turns up at the start of the next row.

![Correct result for “A tab past the last tab stop stops at the right edge”](../dec-vt100/tabs/ht-stops-at-last-column/exemplar.png)

*Passing demo with **xterm acting as a VT102** as a stand-in.*

[Compare terminals on 4 tests](dec-vt220/_tests-2.md#c-89a8b1fcf2df)

<a id="from-dec-vt100-area-wrap"></a>

#### Line wrapping

- [Writing in the last column waits before wrapping](#b-dec-vt100-wrap-decawm-pending-wrap)
- [Moving the cursor away cancels a waiting wrap](#b-dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion)
- [Changing the text style keeps a waiting wrap](#b-dec-vt100-wrap-pending-wrap-survives-sgr)
- [With wrapping off, the last column is overwritten](#b-dec-vt100-wrap-decawm-reset-overwrites-last-column)

<a id="b-dec-vt100-wrap-decawm-pending-wrap"></a>

##### [Writing in the last column waits before wrapping](../dec-vt100/wrap/decawm-pending-wrap/README.md)

With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. This lets a program fill a line right up to its last column, or write in the bottom-right corner of the screen, without the screen jumping to the next line or scrolling.

**In practice.** A full-screen panel can draw a corner piece in row 24, column 80 without scrolling row 1 off the top because the terminal waits for another printable character before wrapping.

**Expected result.** X sits in the last column of row 5, and Y covers the dot at the start of row 6: the wrap happened only when Y arrived. Right after X was written, the terminal was asked where the cursor is; the line "Terminal answered:" must match the line above it, "Correct answer: row 5, column 80", the column X is in. Z sits in the bottom-right corner with the cursor on it, and the title is still on the top row, because writing Z did not scroll the screen. A terminal that moves the cursor off the edge answers column 81 or row 6, column 1, even when the letters land in the right places; a terminal that wraps as soon as it writes in the last column also scrolls everything up one row when Z is written: the title disappears and Z ends up on the second-to-last row.

![Correct result for “Writing in the last column waits before wrapping”](../dec-vt100/wrap/decawm-pending-wrap/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-21d9ac86431f)

<a id="b-dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion"></a>

##### [Moving the cursor away cancels a waiting wrap](../dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion/README.md)

After a character lands in the last column, the terminal waits to wrap until the next character arrives. If the program moves the cursor away from that column in between, for example back to the start of the line, the waiting wrap is cancelled and the next character goes where the cursor now is. Programs that redraw a full-width line rely on this to avoid an unwanted jump to the next line.

**In practice.** After writing an 80-character status bar right into the last column, sending a carriage return cancels the waiting wrap so the next update overwrites the same row.

**Expected result.** Row 5 starts with Y and ends with X: X was written in the last column, the cursor went back to the start of the line, and Y was written there. Row 8 ends with "YX": after X the cursor stepped one place left and Y was written there. The dots at the start of rows 6 and 9 stay uncovered. When the wrap is not cancelled, Y appears on row 6 or row 9 instead.

![Correct result for “Moving the cursor away cancels a waiting wrap”](../dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 4 tests](dec-vt220/_tests-2.md#c-46a26bf434a0)

<a id="b-dec-vt100-wrap-pending-wrap-survives-sgr"></a>

##### [Changing the text style keeps a waiting wrap](../dec-vt100/wrap/pending-wrap-survives-sgr/README.md)

Changing the text style, for example switching reverse video off, does not move the cursor, so it must not cancel a wrap that is waiting in the last column. Programs that write coloured text right up to the edge of the screen depend on the next character still starting the next line.

**In practice.** If a highlighted search result ends in column 80, the first ordinary letter after it belongs at the start of the next line.

**Expected result.** Row 5 ends with X in the last column and row 6 starts with Y, covering the dot there: the style was switched between X and Y. When changing the style cancels the wrap, Y replaces X at the end of row 5 and the dot on row 6 stays visible.

![Correct result for “Changing the text style keeps a waiting wrap”](../dec-vt100/wrap/pending-wrap-survives-sgr/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-5bd80d3791ad)

<a id="b-dec-vt100-wrap-decawm-reset-overwrites-last-column"></a>

##### [With wrapping off, the last column is overwritten](../dec-vt100/wrap/decawm-reset-overwrites-last-column/README.md)

With automatic wrapping switched off, text that runs past the right edge does not continue on the next line: each further character replaces the one in the last column. Programs switch wrapping off to write a long line without disturbing the rows below it.

**In practice.** A process viewer can keep each command on one row, however long its arguments are. It must truncate the text itself if it wants to preserve the first 80 characters.

**Expected result.** Row 5 ends with the letter Z in the last column: "XYZ" was written starting in that column with wrapping off, so Y replaced X and Z replaced Y. Row 6 starts with a dot that nothing covers. When the terminal wraps anyway, Y and Z appear at the start of row 6.

![Correct result for “With wrapping off, the last column is overwritten”](../dec-vt100/wrap/decawm-reset-overwrites-last-column/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](dec-vt220/_tests-2.md#c-4601d99d7e2e)

</details>

<a id="from-dec-vt102"></a>

<details><summary>From VT102 · 15 behaviours</summary>

[Editing](#from-dec-vt102-area-edit) · [Printer port](#from-dec-vt102-area-printer) · [Reset](#from-dec-vt102-area-reset)

<a id="from-dec-vt102-area-edit"></a>

#### Editing

- [Deleting more characters than the line has left](#b-dec-vt102-edit-dch-clamps-at-line-end)
- [Deleting characters leaves the cursor where it was](#b-dec-vt102-edit-dch-leaves-cursor-in-place)
- [A count of zero deletes or inserts one](#b-dec-vt102-edit-dch-il-dl-zero-means-one)
- [Inserting or deleting a line sends the cursor to the start of the line](#b-dec-vt102-edit-il-dl-move-cursor-to-column-one)
- [Inserting lines inside a scrolling region](#b-dec-vt102-edit-il-stays-inside-scrolling-region)
- [Deleting lines inside a scrolling region](#b-dec-vt102-edit-dl-stays-inside-scrolling-region)
- [Inserting or deleting lines outside the scrolling region does nothing](#b-dec-vt102-edit-il-dl-ignored-outside-scrolling-region)
- [Insert mode drops what is pushed off the right edge](#b-dec-vt102-edit-irm-drops-characters-past-right-edge)
- [Insert mode moves the cursor along as it writes](#b-dec-vt102-edit-irm-cursor-advances-as-in-replace)

<a id="b-dec-vt102-edit-dch-clamps-at-line-end"></a>

##### [Deleting more characters than the line has left](../dec-vt102/edit/dch-clamps-at-line-end/README.md)

A program can ask the terminal to delete characters at the cursor and pull the rest of the line left. When it asks for more characters than the line still holds, the terminal deletes only up to the end of the line, leaving the rest of that line blank. Editors rely on this to clear the tail of a line with one large delete without disturbing the line below.

**In practice.** On an 80-column screen, asking to delete 99 characters clears the rest of the current row. The field below it stays intact.

**Expected result.** Row 6 first held ABCD followed by a long run of x's reaching the right edge. The cursor went to the first x and the terminal was told to delete 99 characters, more than the row had left. Row 6 now reads only ABCD, every x is gone, and row 7 underneath is unchanged. A terminal that ignores an oversized count leaves the x's in place; one that carries the deletion onto the next row eats the start of row 7.

![Correct result for “Deleting more characters than the line has left”](../dec-vt102/edit/dch-clamps-at-line-end/exemplar.png)

*Passing demo with **xterm acting as a VT102** as a stand-in.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-25c158098a7a)

<a id="b-dec-vt102-edit-dch-leaves-cursor-in-place"></a>

##### [Deleting characters leaves the cursor where it was](../dec-vt102/edit/dch-leaves-cursor-in-place/README.md)

When a program deletes characters at the cursor, the rest of the line slides left to close the gap and the cursor stays put, now resting on the first character that slid in. Editors depend on this: after deleting a word they type the replacement at the same spot without moving the cursor again.

**In practice.** When replacing a word in place, an editor deletes the old letters at the cursor and immediately sends the new letters at that same unmoved column.

**Expected result.** Row 8 first read "Hello, XXXXworld". The cursor went to the first X, the terminal deleted four characters, and a capital W was then written wherever the cursor had stopped. Row 8 now reads "Hello, World", and the line "Terminal answered:" matches "Correct answer: row 8, column 8" above it. A terminal that moves the cursor while deleting puts the W somewhere else on the row and answers a different position.

![Correct result for “Deleting characters leaves the cursor where it was”](../dec-vt102/edit/dch-leaves-cursor-in-place/exemplar.png)

*Passing demo with **xterm acting as a VT102** as a stand-in.*

[Compare terminals on 4 tests](dec-vt220/_tests-1.md#c-e3f7a9c3320a)

<a id="b-dec-vt102-edit-dch-il-dl-zero-means-one"></a>

##### [A count of zero deletes or inserts one](../dec-vt102/edit/dch-il-dl-zero-means-one/README.md)

Commands that delete characters, insert lines or delete lines take a count. DEC terminals read a count of 0 the same as 1, so the command always does something. Programs that compute the count and send 0 for "just one" rely on this; a terminal that treats 0 as "do nothing" leaves their screens out of date.

**In practice.** A screen library skips sending an insert-line or delete-character command when its computed count is zero because sending zero still shifts one row or cell.

**Expected result.** Each edit below was sent with a count of 0. On row 5 the X has been deleted, so the digits read 1234 without a gap. Under "Insert one blank line above B" a blank row now separates A from B, and C follows B. Under "Delete the X line" the X line is gone, so E sits directly under D. A terminal that treats 0 as "nothing" still shows 12X34, no blank row between A and B, and the X line between D and E.

![Correct result for “A count of zero deletes or inserts one”](../dec-vt102/edit/dch-il-dl-zero-means-one/exemplar.png)

*Passing demo with **xterm acting as a VT102** as a stand-in.*

[Compare terminals on 4 tests](dec-vt220/_tests-1.md#c-ef4d9807103c)

<a id="b-dec-vt102-edit-il-dl-move-cursor-to-column-one"></a>

##### [Inserting or deleting a line sends the cursor to the start of the line](../dec-vt102/edit/il-dl-move-cursor-to-column-one/README.md)

When a program inserts a blank line or deletes a line at the cursor, the cursor stays on that line but moves to its first column, ready for the program to write the new line from the start. A program that assumes this, and writes straight after inserting a line, puts its text in the wrong place on a terminal that leaves the cursor where it was.

**In practice.** An editor can insert a line from the middle of a paragraph. It can then send the new text straight away because the cursor is already at the left edge.

**Expected result.** The cursor was placed in column 40 of row 18 and a blank line was inserted there; the letter I and its label were then written wherever the cursor stood, so they start in column 1 of row 18. Then a line was deleted from column 40 of row 21, and the letter D with its label starts in column 1 of row 21. Both "Terminal answered:" lines match the "Correct answer:" lines above them. A terminal that leaves the cursor in column 40 answers column 40 and writes the I and D lines halfway across the screen.

![Correct result for “Inserting or deleting a line sends the cursor to the start of the line”](../dec-vt102/edit/il-dl-move-cursor-to-column-one/exemplar.png)

*Passing demo with **xterm acting as a VT102** as a stand-in.*

[Compare terminals on 5 tests](dec-vt220/_tests-1.md#c-7b25f0517765)

<a id="b-dec-vt102-edit-il-stays-inside-scrolling-region"></a>

##### [Inserting lines inside a scrolling region](../dec-vt102/edit/il-stays-inside-scrolling-region/README.md)

A program can fence off a band of rows, called the scrolling region, and work inside it while the rows above and below stay fixed, as a status bar or a pane in a split screen does. Inserting blank lines inside the band pushes the band's lower lines down; the ones that reach the bottom of the band disappear rather than spilling onto the fixed rows below.

**In practice.** Opening a blank line inside the upper pane of a horizontal split shifts only that pane's rows down while the lower pane stays still.

**Expected result.** Rows 10 to 15 formed a scrolling region and two blank lines were inserted at row 12. Rows 12 and 13 are now blank. The lines that said "moves down two rows" sit on rows 14 and 15, which is what their text says. The two lines marked "must vanish" are gone, and the lines on rows 9, 10, 11 and 16 have not moved. A terminal that ignores the region pushes the row 16 line down to row 18 and keeps the "must vanish" lines on the screen.

![Correct result for “Inserting lines inside a scrolling region”](../dec-vt102/edit/il-stays-inside-scrolling-region/exemplar.png)

*Passing demo with **xterm acting as a VT102** as a stand-in.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-7155659d8bd7)

<a id="b-dec-vt102-edit-dl-stays-inside-scrolling-region"></a>

##### [Deleting lines inside a scrolling region](../dec-vt102/edit/dl-stays-inside-scrolling-region/README.md)

Inside a scrolling region, the band of rows a program has fenced off, deleting lines pulls the band's lower lines up to close the gap, and blank lines appear at the bottom of the band. Rows below the band, such as a status line, must not be pulled up into it.

**In practice.** Deleting an item in a mail reader's top message list pulls the remaining subject lines up inside that band while leaving the message preview below untouched.

**Expected result.** Rows 10 to 15 formed a scrolling region and two lines were deleted at row 12. The two lines marked "must vanish" are gone. The lines that said "moves up two rows" now sit on rows 12 and 13, which is what their text says, rows 14 and 15 are blank, and the lines on rows 9, 10, 11 and 16 have not moved. A terminal that ignores the region pulls the row 16 line up to row 14 and leaves row 16 empty.

![Correct result for “Deleting lines inside a scrolling region”](../dec-vt102/edit/dl-stays-inside-scrolling-region/exemplar.png)

*Passing demo with **xterm acting as a VT102** as a stand-in.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-17f2abc37373)

<a id="b-dec-vt102-edit-il-dl-ignored-outside-scrolling-region"></a>

##### [Inserting or deleting lines outside the scrolling region does nothing](../dec-vt102/edit/il-dl-ignored-outside-scrolling-region/README.md)

When a program has fenced off a band of rows as its scrolling region, the rows outside the band are fixed, for example a title bar or a status line. Asking to insert or delete lines while the cursor is on one of those fixed rows is ignored, so the fixed rows can never be shifted by accident.

**In practice.** A spreadsheet must move the cursor off the frozen heading and into the data before it can open a gap for a new row.

**Expected result.** Rows 6 to 9 formed a scrolling region and the cursor was on row 12, below it, in column 30. The terminal was told to insert one line and then to delete two. Rows 12, 13 and 14 still say they are on rows 12, 13 and 14, and the line "Terminal answered:" matches "Correct answer: row 12, column 30". A terminal that carries out the commands anyway moves or removes those lines and usually answers column 1.

![Correct result for “Inserting or deleting lines outside the scrolling region does nothing”](../dec-vt102/edit/il-dl-ignored-outside-scrolling-region/exemplar.png)

*Passing demo with **xterm acting as a VT102** as a stand-in.*

[Compare terminals on 5 tests](dec-vt220/_tests-1.md#c-0e7ffedee38d)

<a id="b-dec-vt102-edit-irm-drops-characters-past-right-edge"></a>

##### [Insert mode drops what is pushed off the right edge](../dec-vt102/edit/irm-drops-characters-past-right-edge/README.md)

In insert mode, each new character pushes the rest of its line one place to the right instead of writing over it. Whatever is pushed past the right edge of the screen is thrown away; it does not reappear on the next line. Programs that insert text in the middle of a line count on the line below staying as it was.

**In practice.** When you insert a digit into a full row, the figure at the far right falls off the screen. An editor must save it if it belongs on the next row.

**Expected result.** Row 7 ended in ABCDEFGH at the right edge of the screen. In insert mode, 1234 was written just before the A: the letters slid right, so row 7 now ends in 1234ABCD at the right edge, and EFGH were dropped. Row 8 is unchanged. A terminal without insert mode writes over the letters and shows 1234EFGH; one that wraps the pushed letters shows EFGH at the start of row 8.

![Correct result for “Insert mode drops what is pushed off the right edge”](../dec-vt102/edit/irm-drops-characters-past-right-edge/exemplar.png)

*Passing demo with **xterm acting as a VT102** as a stand-in.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-4a9fc58647db)

<a id="b-dec-vt102-edit-irm-cursor-advances-as-in-replace"></a>

##### [Insert mode moves the cursor along as it writes](../dec-vt102/edit/irm-cursor-advances-as-in-replace/README.md)

In insert mode the terminal makes room for each new character, but the cursor still steps one column to the right after every character, just as when typing over text. Programs rely on this to know where the cursor is after inserting a word, so they can carry on writing without asking.

**In practice.** A line editor can turn insert mode on, send a five-letter word into the middle of a line, and advance its own column count by five without asking where the cursor moved.

**Expected result.** Row 8 read "In insert mode: \[\] &lt;- ..." and the cursor went to the \] before the word "inserted" was written in insert mode. The word now sits between the brackets, the \] and the rest of the sentence moved right, and the line "Terminal answered:" matches "Correct answer: row 8, column 26", the column of the \]. A terminal that does not move the cursor while inserting answers column 18; one without insert mode writes over the \] and the text after it.

![Correct result for “Insert mode moves the cursor along as it writes”](../dec-vt102/edit/irm-cursor-advances-as-in-replace/exemplar.png)

*Passing demo with **xterm acting as a VT102** as a stand-in.*

[Compare terminals on 3 tests](dec-vt220/_tests-1.md#c-067a0418c845)

<a id="from-dec-vt102-area-printer"></a>

#### Printer port

- [Printing the displayed page](#b-dec-vt102-printer-mc-zero-prints-screen)
- [Sending raw text to the printer](#b-dec-vt102-printer-mc-five-routes-to-printer)
- [Returning from the printer to the screen](#b-dec-vt102-printer-mc-four-resumes-display)
- [Printing the margin region or the whole page](#b-dec-vt102-printer-decpex-selects-print-extent)
- [Ending a printed page with form feed](#b-dec-vt102-printer-decpff-controls-form-feed)

<a id="b-dec-vt102-printer-mc-zero-prints-screen"></a>

##### [Printing the displayed page](../dec-vt102/printer/mc-zero-prints-screen/README.md)

The program writes SCREEN at the top of an otherwise blank 24-row page and requests a screen print. The printer sink should receive the displayed text and line endings.

**In practice.** A warehouse operator can print the completed order exactly as it appears on screen. The host needn’t send the order a second time.

**Expected result.** SCREEN stays at the top of the page. Below the explanation, Observed escaped bytes shows what the xterm sink received: a single-width line marker and an attribute reset, SCREEN, another attribute reset and a carriage return with line feed, then a bare carriage return and line feed for each of the 23 empty rows. On a terminal whose print carries plain text only, the expected bytes are SCREEN, a carriage return and a line feed, then a carriage return and line feed for each empty row; a terminal that ends its lines with a line feed alone shows only line feeds there.

![Correct result for “Printing the displayed page”](../../results/media/4c/4cf6cb118c318183907d8c4218992d6dbec04135bd1a2508652724832ae09c99.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-0202cdb83afd)

<a id="b-dec-vt102-printer-mc-five-routes-to-printer"></a>

##### [Sending raw text to the printer](../dec-vt102/printer/mc-five-routes-to-printer/README.md)

Printer-controller mode routes RAW and a carriage-return/line-feed pair to the printer sink instead of treating it as ordinary screen text.

**In practice.** A dispensary program turns printer-controller mode on to stream bottle-label text straight through the terminal to a local label printer without cluttering the screen.

**Expected result.** The printer sink line shows RAW then 0x0D 0x0A, not just a line feed. The explanatory text is drawn only after printer-controller mode is turned off.

![Correct result for “Sending raw text to the printer”](../../results/media/84/8462053c0fa911e8eb4196564ec7bb5836fa7b613cbe5acf5e51a33ab3c75f51.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-91e10a50d705)

<a id="b-dec-vt102-printer-mc-four-resumes-display"></a>

##### [Returning from the printer to the screen](../dec-vt102/printer/mc-four-resumes-display/README.md)

The screen starts with EARLIER. Printer-controller mode sends RAW to the printer without changing that line. After printer-controller mode is turned off, DISPLAY replaces EARLIER on screen and does not go to the printer.

**In practice.** After printing a label, the program can send the prompt for the next item to the screen without wasting another label.

**Expected result.** DISPLAY replaces EARLIER at the top left. The observed printer bytes contain RAW and its carriage-return/line-feed pair, with no DISPLAY text.

![Correct result for “Returning from the printer to the screen”](../../results/media/c4/c43856fbc4b54119f29e82812de3a0909e4529b7bae3d034c05e309564f4633f.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-7462f54fdfd4)

<a id="b-dec-vt102-printer-decpex-selects-print-extent"></a>

##### [Printing the margin region or the whole page](../dec-vt102/printer/decpex-selects-print-extent/README.md)

OUT is outside a two-row margin region and IN is inside. One print selects only the region; the next selects the full page.

**In practice.** Limiting print extent to the scrolling region lets a report viewer print only the table rows in the middle of the screen while leaving out the top menu and bottom key bar.

**Expected result.** OUT and IN remain on rows 1 and 2. The final sink observation contains both words for the full-page print; the separately scored first print contains only IN.

![Correct result for “Printing the margin region or the whole page”](../../results/media/1f/1faee3069c67ddc3002a37e2ad557b978055f6c8bfa7bea9804fbab66832b755.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-62e17314d3a1)

<a id="b-dec-vt102-printer-decpff-controls-form-feed"></a>

##### [Ending a printed page with form feed](../dec-vt102/printer/decpff-controls-form-feed/README.md)

The same page is printed twice. Form-feed mode is off for the first print and on for the second. Only the second print should end with byte 12.

**In practice.** Turning print form-feed mode on appends a page-eject byte after each screen print so continuous paper advances cleanly to the top of the next sheet.

**Expected result.** FORM remains at the top of the screen. The final printer observation ends in 0x0C after the carriage-return and line-feed pairs; the earlier scored print has no 0x0C.

![Correct result for “Ending a printed page with form feed”](../../results/media/3b/3b3bfb201cd3896a78f682a33905ae08286191304cfddf019a57c5597b1f8524.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-ea383c565bda)

<a id="from-dec-vt102-area-reset"></a>

#### Reset

<a id="b-dec-vt102-reset-ris-resets-insert-mode"></a>

##### [A full reset turns insert mode off](../dec-vt102/reset/ris-resets-insert-mode/README.md)

A full reset puts the terminal back to how it was when it was switched on. Insert mode cannot be chosen in the VT102's set-up screen, so after a reset it is always off and new characters type over old ones. A program that resets the terminal before it starts relies on this; if insert mode survived, everything it wrote over old text would push that text along instead.

**In practice.** Sending a full reset after an editor crashes with insert mode switched on restores normal typing over old text so the next prompt stops pushing stale letters right.

**Expected result.** Insert mode was switched on, the terminal was fully reset (which also clears the screen), and then this explanation was drawn. Row 8 first read "XXXXX &lt;- HELLO must replace these five X's"; then HELLO was written at the start of row 8. Row 8 now reads "HELLO &lt;- HELLO must replace these five X's" with no X left. If insert mode survived the reset, the X's are pushed right and row 8 reads "HELLOXXXXX &lt;- ...".

![Correct result for “A full reset turns insert mode off”](../dec-vt102/reset/ris-resets-insert-mode/exemplar.png)

*Passing demo with **xterm acting as a VT102** as a stand-in.*

[Compare terminals on 2 tests](dec-vt220/_tests-1.md#c-90f55f968d6c)

</details>

<a id="results"></a>

## Results

**[Compare individual tests](dec-vt220/_tests-1.md)** · [All targets](../../README.md). Select a terminal for its results or a count to see those tests.

| Terminal | Passed / applicable | Failed | Unsupported | Inconclusive | Blocked |
|---|--:|--:|--:|--:|--:|
| [Alacritty](dec-vt220/alacritty.md) | [288/472](dec-vt220/alacritty.md) | [131](dec-vt220/alacritty.md#tests-failed) | [6](dec-vt220/alacritty.md#tests-unsupported) | [19](dec-vt220/alacritty.md#tests-inconclusive) | [28](dec-vt220/alacritty.md#tests-blocked) |
| [common-term (cross-check)](dec-vt220/common-term.md) | [404/472](dec-vt220/common-term.md) | [40](dec-vt220/common-term.md#tests-failed) | [6](dec-vt220/common-term.md#tests-unsupported) | [10](dec-vt220/common-term.md#tests-inconclusive) | [12](dec-vt220/common-term.md#tests-blocked) |
| [contour](dec-vt220/contour.md) | [395/472](dec-vt220/contour.md) | [61](dec-vt220/contour.md#tests-failed) | 0 | [14](dec-vt220/contour.md#tests-inconclusive) | [2](dec-vt220/contour.md#tests-blocked) |
| [foot](dec-vt220/foot.md) | [335/472](dec-vt220/foot.md) | [81](dec-vt220/foot.md#tests-failed) | [8](dec-vt220/foot.md#tests-unsupported) | [19](dec-vt220/foot.md#tests-inconclusive) | [29](dec-vt220/foot.md#tests-blocked) |
| [Ghostty](dec-vt220/ghostty.md) | [362/472](dec-vt220/ghostty.md) | [67](dec-vt220/ghostty.md#tests-failed) | [6](dec-vt220/ghostty.md#tests-unsupported) | [19](dec-vt220/ghostty.md#tests-inconclusive) | [18](dec-vt220/ghostty.md#tests-blocked) |
| [libghostty-vt (engine)](dec-vt220/ghostty-vt.md) | [346/472](dec-vt220/ghostty-vt.md) | [74](dec-vt220/ghostty-vt.md#tests-failed) | [6](dec-vt220/ghostty-vt.md#tests-unsupported) | [25](dec-vt220/ghostty-vt.md#tests-inconclusive) | [21](dec-vt220/ghostty-vt.md#tests-blocked) |
| [kitty](dec-vt220/kitty.md) | [331/472](dec-vt220/kitty.md) | [95](dec-vt220/kitty.md#tests-failed) | [8](dec-vt220/kitty.md#tests-unsupported) | [19](dec-vt220/kitty.md#tests-inconclusive) | [19](dec-vt220/kitty.md#tests-blocked) |
| [rio](dec-vt220/rio.md) | [287/472](dec-vt220/rio.md) | [124](dec-vt220/rio.md#tests-failed) | [6](dec-vt220/rio.md#tests-unsupported) | [27](dec-vt220/rio.md#tests-inconclusive) | [28](dec-vt220/rio.md#tests-blocked) |
| [st](dec-vt220/st.md) | [299/472](dec-vt220/st.md) | [114](dec-vt220/st.md#tests-failed) | [9](dec-vt220/st.md#tests-unsupported) | [21](dec-vt220/st.md#tests-inconclusive) | [29](dec-vt220/st.md#tests-blocked) |
| [VT100 (emulated)](dec-vt220/terminal-simulator-vt100.md) | [308/470](dec-vt220/terminal-simulator-vt100.md) | [105](dec-vt220/terminal-simulator-vt100.md#tests-failed) | [6](dec-vt220/terminal-simulator-vt100.md#tests-unsupported) | [32](dec-vt220/terminal-simulator-vt100.md#tests-inconclusive) | [19](dec-vt220/terminal-simulator-vt100.md#tests-blocked) |
| [tmux in xterm](dec-vt220/tmux-in-xterm.md) | [302/472](dec-vt220/tmux-in-xterm.md) | [117](dec-vt220/tmux-in-xterm.md#tests-failed) | [8](dec-vt220/tmux-in-xterm.md#tests-unsupported) | [23](dec-vt220/tmux-in-xterm.md#tests-inconclusive) | [22](dec-vt220/tmux-in-xterm.md#tests-blocked) |
| [rxvt-unicode](dec-vt220/urxvt.md) | [335/472](dec-vt220/urxvt.md) | [106](dec-vt220/urxvt.md#tests-failed) | [6](dec-vt220/urxvt.md#tests-unsupported) | [11](dec-vt220/urxvt.md#tests-inconclusive) | [14](dec-vt220/urxvt.md#tests-blocked) |
| [WezTerm](dec-vt220/wezterm.md) | [335/472](dec-vt220/wezterm.md) | [91](dec-vt220/wezterm.md#tests-failed) | [8](dec-vt220/wezterm.md#tests-unsupported) | [22](dec-vt220/wezterm.md#tests-inconclusive) | [16](dec-vt220/wezterm.md#tests-blocked) |
| [WezTerm (kitty keys)](dec-vt220/wezterm-kitty-keyboard.md) | [329/472](dec-vt220/wezterm-kitty-keyboard.md) | [91](dec-vt220/wezterm-kitty-keyboard.md#tests-failed) | [8](dec-vt220/wezterm-kitty-keyboard.md#tests-unsupported) | [28](dec-vt220/wezterm-kitty-keyboard.md#tests-inconclusive) | [16](dec-vt220/wezterm-kitty-keyboard.md#tests-blocked) |
| [xterm](dec-vt220/xterm.md) | [448/472](dec-vt220/xterm.md) | [22](dec-vt220/xterm.md#tests-failed) | 0 | [2](dec-vt220/xterm.md#tests-inconclusive) | 0 |
| [xterm VT102](dec-vt220/xterm-102.md) | [419/470](dec-vt220/xterm-102.md) | [35](dec-vt220/xterm-102.md#tests-failed) | [6](dec-vt220/xterm-102.md#tests-unsupported) | [4](dec-vt220/xterm-102.md#tests-inconclusive) | [6](dec-vt220/xterm-102.md#tests-blocked) |
| [xterm VT220](dec-vt220/xterm-220.md) | [450/472](dec-vt220/xterm-220.md) | [20](dec-vt220/xterm-220.md#tests-failed) | 0 | [2](dec-vt220/xterm-220.md#tests-inconclusive) | 0 |
| [xterm VT220 (8-bit)](dec-vt220/xterm-220-8bit.md) | [453/475](dec-vt220/xterm-220-8bit.md) | [20](dec-vt220/xterm-220-8bit.md#tests-failed) | 0 | [2](dec-vt220/xterm-220-8bit.md#tests-inconclusive) | 0 |
| [xterm VT220 (German)](dec-vt220/xterm-220-nrcs.md) | [447/475](dec-vt220/xterm-220-nrcs.md) | [18](dec-vt220/xterm-220-nrcs.md#tests-failed) | 0 | [10](dec-vt220/xterm-220-nrcs.md#tests-inconclusive) | 0 |
| [xterm VT220 (UDK)](dec-vt220/xterm-220-udk.md) | [450/472](dec-vt220/xterm-220-udk.md) | [12](dec-vt220/xterm-220-udk.md#tests-failed) | 0 | [10](dec-vt220/xterm-220-udk.md#tests-inconclusive) | 0 |
| [xterm VT320](dec-vt220/xterm-320.md) | [448/470](dec-vt220/xterm-320.md) | [20](dec-vt220/xterm-320.md#tests-failed) | 0 | [2](dec-vt220/xterm-320.md#tests-inconclusive) | 0 |
| [xterm VT420](dec-vt220/xterm-420.md) | [448/470](dec-vt220/xterm-420.md) | [20](dec-vt220/xterm-420.md#tests-failed) | 0 | [2](dec-vt220/xterm-420.md#tests-inconclusive) | 0 |
| [xterm VT520](dec-vt220/xterm-520.md) | [448/470](dec-vt220/xterm-520.md) | [20](dec-vt220/xterm-520.md#tests-failed) | 0 | [2](dec-vt220/xterm-520.md#tests-inconclusive) | 0 |
| [xterm VT525](dec-vt220/xterm-525.md) | [442/470](dec-vt220/xterm-525.md) | [18](dec-vt220/xterm-525.md#tests-failed) | 0 | [10](dec-vt220/xterm-525.md#tests-inconclusive) | 0 |

The total includes unsupported, blocked and inconclusive tests. Unsupported applies to the requested feature or report. A blocked test lacked a prerequisite, confirmed input or a usable run. An inconclusive test ran without enough evidence for a verdict. Tests that do not apply to a configuration are excluded.

<details><summary>Compare whole behaviours from direct runs</summary>

A behaviour can involve several tests. This table groups them by behaviour and shows runs made for this standard. The totals above also count identical tests that the same terminal ran for other standards.

Each row is one behaviour that the DEC VT220 (DEC Level 2) scorecard counts, and each column is a terminal with its own scorecard for it, in the order of the [overview](../../README.md). A mark opens that terminal's scorecard at the behaviour; the behaviour's name opens its page in the [behaviour library](../README.md). No result is taken from another terminal or another standard.

✅ passed · ❌ failed · 🚫 not supported · ➖ does not apply · ❔ no definite result, followed by the reason. ‡ cannot be run on this route; opens the scorecard, which names the route gaps. These are not failures and count in neither part of passed/total. A blank cell has no result on that behaviour scorecard. The last row, “gave a definite result”, counts for each terminal how many of the behaviours that apply gave a definite result, out of how many apply.

| behaviour | [Alacritty](../../results/alacritty/dec-vt220.card.md) | [common-term · cross-checks only](../../results/common-term/dec-vt220.card.md) | [contour](../../results/contour/dec-vt220.card.md) | [foot](../../results/foot/dec-vt220.card.md) | [Ghostty](../../results/ghostty/dec-vt220.card.md) | [libghostty-vt](../../results/ghostty-vt/dec-vt220.card.md) | [kitty](../../results/kitty/dec-vt220.card.md) | [rio](../../results/rio/dec-vt220.card.md) | [st](../../results/st/dec-vt220.card.md) | [VT100 (emulated)](../../results/terminal-simulator-vt100/dec-vt220.card.md) | [tmux in xterm](../../results/tmux-in-xterm/dec-vt220.card.md) | [rxvt-unicode](../../results/urxvt/dec-vt220.card.md) | [WezTerm](../../results/wezterm/dec-vt220.card.md) | [wezterm-kitty-keyboard](../../results/wezterm-kitty-keyboard/dec-vt220.card.md) | [xterm](../../results/xterm/dec-vt220.card.md) | [xterm VT102](../../results/xterm-102/dec-vt220.card.md) | [xterm VT220](../../results/xterm-220/dec-vt220.card.md) | [xterm VT220 (8-bit)](../../results/xterm-220-8bit/dec-vt220.card.md) | [xterm VT220 (German)](../../results/xterm-220-nrcs/dec-vt220.card.md) | [xterm VT220 (UDK)](../../results/xterm-220-udk/dec-vt220.card.md) | [xterm VT320](../../results/xterm-320/dec-vt220.card.md) | [xterm VT420](../../results/xterm-420/dec-vt220.card.md) | [xterm VT520](../../results/xterm-520/dec-vt220.card.md) | [xterm VT525](../../results/xterm-525/dec-vt220.card.md) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| [Making room for characters leaves the cursor where it is](../dec-vt220/edit/ich-leaves-cursor-in-place/README.md) <sub>`dec-vt220/edit/ich-leaves-cursor-in-place`</sub> | [✅](../../results/alacritty/dec-vt220.card.md#dec-vt220-edit-ich-leaves-cursor-in-place) | [✅](../../results/common-term/dec-vt220.card.md#dec-vt220-edit-ich-leaves-cursor-in-place) | [✅](../../results/contour/dec-vt220.card.md#dec-vt220-edit-ich-leaves-cursor-in-place) | [✅](../../results/foot/dec-vt220.card.md#dec-vt220-edit-ich-leaves-cursor-in-place) | [✅](../../results/ghostty/dec-vt220.card.md#dec-vt220-edit-ich-leaves-cursor-in-place) | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-edit-ich-leaves-cursor-in-place) | [✅](../../results/kitty/dec-vt220.card.md#dec-vt220-edit-ich-leaves-cursor-in-place) | [✅](../../results/rio/dec-vt220.card.md#dec-vt220-edit-ich-leaves-cursor-in-place) | [✅](../../results/st/dec-vt220.card.md#dec-vt220-edit-ich-leaves-cursor-in-place) | [✅](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt220-edit-ich-leaves-cursor-in-place) | [✅](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt220-edit-ich-leaves-cursor-in-place) | [✅](../../results/urxvt/dec-vt220.card.md#dec-vt220-edit-ich-leaves-cursor-in-place) | [✅](../../results/wezterm/dec-vt220.card.md#dec-vt220-edit-ich-leaves-cursor-in-place) | [✅](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt220-edit-ich-leaves-cursor-in-place) |  | [✅](../../results/xterm-102/dec-vt220.card.md#dec-vt220-edit-ich-leaves-cursor-in-place) | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt220-edit-ich-leaves-cursor-in-place) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-edit-ich-leaves-cursor-in-place) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-edit-ich-leaves-cursor-in-place) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt220-edit-ich-leaves-cursor-in-place) | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt220-edit-ich-leaves-cursor-in-place) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt220-edit-ich-leaves-cursor-in-place) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt220-edit-ich-leaves-cursor-in-place) | [✅](../../results/xterm-525/dec-vt220.card.md#dec-vt220-edit-ich-leaves-cursor-in-place) |
| [Making room for "zero" characters makes room for one](../dec-vt220/edit/ich-zero-parameter-inserts-one/README.md) <sub>`dec-vt220/edit/ich-zero-parameter-inserts-one`</sub> | [✅](../../results/alacritty/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one) | [✅](../../results/common-term/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one) | [✅](../../results/contour/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one) | [✅](../../results/foot/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one) | [✅](../../results/ghostty/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one) | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one) | [✅](../../results/kitty/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one) | [✅](../../results/rio/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one) | [✅](../../results/st/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one) | [❔ blocked by another check](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one) | [✅](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one) | [❌](../../results/urxvt/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one) | [✅](../../results/wezterm/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one) | [✅](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one) |  | [✅](../../results/xterm-102/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one) | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one) | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one) | [✅](../../results/xterm-525/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one) |
| [Selective erase of the screen spares protected text](../dec-vt220/erase/decsed-skips-protected-cells/README.md) <sub>`dec-vt220/erase/decsed-skips-protected-cells`</sub> | [❌](../../results/alacritty/dec-vt220.card.md#dec-vt220-erase-decsed-skips-protected-cells) | [❌](../../results/common-term/dec-vt220.card.md#dec-vt220-erase-decsed-skips-protected-cells) | [✅](../../results/contour/dec-vt220.card.md#dec-vt220-erase-decsed-skips-protected-cells) | [❌](../../results/foot/dec-vt220.card.md#dec-vt220-erase-decsed-skips-protected-cells) | [✅](../../results/ghostty/dec-vt220.card.md#dec-vt220-erase-decsed-skips-protected-cells) | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-erase-decsed-skips-protected-cells) | [❌](../../results/kitty/dec-vt220.card.md#dec-vt220-erase-decsed-skips-protected-cells) | [❌](../../results/rio/dec-vt220.card.md#dec-vt220-erase-decsed-skips-protected-cells) | [❌](../../results/st/dec-vt220.card.md#dec-vt220-erase-decsed-skips-protected-cells) | [❌](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt220-erase-decsed-skips-protected-cells) | [❌](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt220-erase-decsed-skips-protected-cells) | [❌](../../results/urxvt/dec-vt220.card.md#dec-vt220-erase-decsed-skips-protected-cells) | [❌](../../results/wezterm/dec-vt220.card.md#dec-vt220-erase-decsed-skips-protected-cells) | [❌](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt220-erase-decsed-skips-protected-cells) |  | [✅](../../results/xterm-102/dec-vt220.card.md#dec-vt220-erase-decsed-skips-protected-cells) | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt220-erase-decsed-skips-protected-cells) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-erase-decsed-skips-protected-cells) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-erase-decsed-skips-protected-cells) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt220-erase-decsed-skips-protected-cells) | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt220-erase-decsed-skips-protected-cells) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt220-erase-decsed-skips-protected-cells) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt220-erase-decsed-skips-protected-cells) | [✅](../../results/xterm-525/dec-vt220.card.md#dec-vt220-erase-decsed-skips-protected-cells) |
| [Selective erase of a line spares protected text](../dec-vt220/erase/decsel-skips-protected-cells/README.md) <sub>`dec-vt220/erase/decsel-skips-protected-cells`</sub> | [❌](../../results/alacritty/dec-vt220.card.md#dec-vt220-erase-decsel-skips-protected-cells) | [❌](../../results/common-term/dec-vt220.card.md#dec-vt220-erase-decsel-skips-protected-cells) | [✅](../../results/contour/dec-vt220.card.md#dec-vt220-erase-decsel-skips-protected-cells) | [❌](../../results/foot/dec-vt220.card.md#dec-vt220-erase-decsel-skips-protected-cells) | [✅](../../results/ghostty/dec-vt220.card.md#dec-vt220-erase-decsel-skips-protected-cells) | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-erase-decsel-skips-protected-cells) | [❌](../../results/kitty/dec-vt220.card.md#dec-vt220-erase-decsel-skips-protected-cells) | [❌](../../results/rio/dec-vt220.card.md#dec-vt220-erase-decsel-skips-protected-cells) | [❌](../../results/st/dec-vt220.card.md#dec-vt220-erase-decsel-skips-protected-cells) | [❌](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt220-erase-decsel-skips-protected-cells) | [❌](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt220-erase-decsel-skips-protected-cells) | [❌](../../results/urxvt/dec-vt220.card.md#dec-vt220-erase-decsel-skips-protected-cells) | [❌](../../results/wezterm/dec-vt220.card.md#dec-vt220-erase-decsel-skips-protected-cells) | [❌](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt220-erase-decsel-skips-protected-cells) |  | [✅](../../results/xterm-102/dec-vt220.card.md#dec-vt220-erase-decsel-skips-protected-cells) | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt220-erase-decsel-skips-protected-cells) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-erase-decsel-skips-protected-cells) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-erase-decsel-skips-protected-cells) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt220-erase-decsel-skips-protected-cells) | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt220-erase-decsel-skips-protected-cells) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt220-erase-decsel-skips-protected-cells) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt220-erase-decsel-skips-protected-cells) | [✅](../../results/xterm-525/dec-vt220.card.md#dec-vt220-erase-decsel-skips-protected-cells) |
| [Ordinary erasing removes protected text too](../dec-vt220/erase/ed-and-el-ignore-protection/README.md) <sub>`dec-vt220/erase/ed-and-el-ignore-protection`</sub> | [✅](../../results/alacritty/dec-vt220.card.md#dec-vt220-erase-ed-and-el-ignore-protection) | [✅](../../results/common-term/dec-vt220.card.md#dec-vt220-erase-ed-and-el-ignore-protection) | [✅](../../results/contour/dec-vt220.card.md#dec-vt220-erase-ed-and-el-ignore-protection) | [✅](../../results/foot/dec-vt220.card.md#dec-vt220-erase-ed-and-el-ignore-protection) | [✅](../../results/ghostty/dec-vt220.card.md#dec-vt220-erase-ed-and-el-ignore-protection) | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-erase-ed-and-el-ignore-protection) | [✅](../../results/kitty/dec-vt220.card.md#dec-vt220-erase-ed-and-el-ignore-protection) | [✅](../../results/rio/dec-vt220.card.md#dec-vt220-erase-ed-and-el-ignore-protection) | [✅](../../results/st/dec-vt220.card.md#dec-vt220-erase-ed-and-el-ignore-protection) | [✅](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt220-erase-ed-and-el-ignore-protection) | [✅](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt220-erase-ed-and-el-ignore-protection) | [✅](../../results/urxvt/dec-vt220.card.md#dec-vt220-erase-ed-and-el-ignore-protection) | [✅](../../results/wezterm/dec-vt220.card.md#dec-vt220-erase-ed-and-el-ignore-protection) | [✅](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt220-erase-ed-and-el-ignore-protection) |  | [✅](../../results/xterm-102/dec-vt220.card.md#dec-vt220-erase-ed-and-el-ignore-protection) | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt220-erase-ed-and-el-ignore-protection) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-erase-ed-and-el-ignore-protection) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-erase-ed-and-el-ignore-protection) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt220-erase-ed-and-el-ignore-protection) | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt220-erase-ed-and-el-ignore-protection) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt220-erase-ed-and-el-ignore-protection) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt220-erase-ed-and-el-ignore-protection) | [✅](../../results/xterm-525/dec-vt220.card.md#dec-vt220-erase-ed-and-el-ignore-protection) |
| [Saving the cursor also saves whether new text is protected](../dec-vt220/erase/decsc-saves-protection-state/README.md) <sub>`dec-vt220/erase/decsc-saves-protection-state`</sub> | [❔ blocked by another check](../../results/alacritty/dec-vt220.card.md#dec-vt220-erase-decsc-saves-protection-state) | [❔ blocked by another check](../../results/common-term/dec-vt220.card.md#dec-vt220-erase-decsc-saves-protection-state) | [✅](../../results/contour/dec-vt220.card.md#dec-vt220-erase-decsc-saves-protection-state) | [❔ blocked by another check](../../results/foot/dec-vt220.card.md#dec-vt220-erase-decsc-saves-protection-state) | [✅](../../results/ghostty/dec-vt220.card.md#dec-vt220-erase-decsc-saves-protection-state) | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-erase-decsc-saves-protection-state) | [❔ blocked by another check](../../results/kitty/dec-vt220.card.md#dec-vt220-erase-decsc-saves-protection-state) | [❔ blocked by another check](../../results/rio/dec-vt220.card.md#dec-vt220-erase-decsc-saves-protection-state) | [❔ blocked by another check](../../results/st/dec-vt220.card.md#dec-vt220-erase-decsc-saves-protection-state) | [❔ blocked by another check](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt220-erase-decsc-saves-protection-state) | [❔ blocked by another check](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt220-erase-decsc-saves-protection-state) | [❔ blocked by another check](../../results/urxvt/dec-vt220.card.md#dec-vt220-erase-decsc-saves-protection-state) | [❔ blocked by another check](../../results/wezterm/dec-vt220.card.md#dec-vt220-erase-decsc-saves-protection-state) | [❔ blocked by another check](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt220-erase-decsc-saves-protection-state) |  | [✅](../../results/xterm-102/dec-vt220.card.md#dec-vt220-erase-decsc-saves-protection-state) | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt220-erase-decsc-saves-protection-state) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-erase-decsc-saves-protection-state) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-erase-decsc-saves-protection-state) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt220-erase-decsc-saves-protection-state) | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt220-erase-decsc-saves-protection-state) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt220-erase-decsc-saves-protection-state) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt220-erase-decsc-saves-protection-state) | [✅](../../results/xterm-525/dec-vt220.card.md#dec-vt220-erase-decsc-saves-protection-state) |
| [Selective erasing leaves the cursor where it is](../dec-vt220/erase/selective-erase-leaves-cursor-in-place/README.md) <sub>`dec-vt220/erase/selective-erase-leaves-cursor-in-place`</sub> | [✅](../../results/alacritty/dec-vt220.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | [✅](../../results/common-term/dec-vt220.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | [✅](../../results/contour/dec-vt220.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | [✅](../../results/foot/dec-vt220.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | [✅](../../results/ghostty/dec-vt220.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | [✅](../../results/kitty/dec-vt220.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | [✅](../../results/rio/dec-vt220.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | [✅](../../results/st/dec-vt220.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | [✅](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | [✅](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | [✅](../../results/urxvt/dec-vt220.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | [✅](../../results/wezterm/dec-vt220.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | [✅](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) |  | [✅](../../results/xterm-102/dec-vt220.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | [✅](../../results/xterm-525/dec-vt220.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) |
| [Erasing a few characters leaves the cursor where it is](../dec-vt220/erase/ech-leaves-cursor-in-place/README.md) <sub>`dec-vt220/erase/ech-leaves-cursor-in-place`</sub> | [✅](../../results/alacritty/dec-vt220.card.md#dec-vt220-erase-ech-leaves-cursor-in-place) | [✅](../../results/common-term/dec-vt220.card.md#dec-vt220-erase-ech-leaves-cursor-in-place) | [✅](../../results/contour/dec-vt220.card.md#dec-vt220-erase-ech-leaves-cursor-in-place) | [✅](../../results/foot/dec-vt220.card.md#dec-vt220-erase-ech-leaves-cursor-in-place) | [✅](../../results/ghostty/dec-vt220.card.md#dec-vt220-erase-ech-leaves-cursor-in-place) | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-erase-ech-leaves-cursor-in-place) | [✅](../../results/kitty/dec-vt220.card.md#dec-vt220-erase-ech-leaves-cursor-in-place) | [✅](../../results/rio/dec-vt220.card.md#dec-vt220-erase-ech-leaves-cursor-in-place) | [✅](../../results/st/dec-vt220.card.md#dec-vt220-erase-ech-leaves-cursor-in-place) | [❌](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt220-erase-ech-leaves-cursor-in-place) | [✅](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt220-erase-ech-leaves-cursor-in-place) | [✅](../../results/urxvt/dec-vt220.card.md#dec-vt220-erase-ech-leaves-cursor-in-place) | [✅](../../results/wezterm/dec-vt220.card.md#dec-vt220-erase-ech-leaves-cursor-in-place) | [✅](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt220-erase-ech-leaves-cursor-in-place) |  | [✅](../../results/xterm-102/dec-vt220.card.md#dec-vt220-erase-ech-leaves-cursor-in-place) | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt220-erase-ech-leaves-cursor-in-place) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-erase-ech-leaves-cursor-in-place) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-erase-ech-leaves-cursor-in-place) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt220-erase-ech-leaves-cursor-in-place) | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt220-erase-ech-leaves-cursor-in-place) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt220-erase-ech-leaves-cursor-in-place) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt220-erase-ech-leaves-cursor-in-place) | [✅](../../results/xterm-525/dec-vt220.card.md#dec-vt220-erase-ech-leaves-cursor-in-place) |
| [Erasing "zero" characters erases one](../dec-vt220/erase/ech-zero-parameter-erases-one/README.md) <sub>`dec-vt220/erase/ech-zero-parameter-erases-one`</sub> | [✅](../../results/alacritty/dec-vt220.card.md#dec-vt220-erase-ech-zero-parameter-erases-one) | [✅](../../results/common-term/dec-vt220.card.md#dec-vt220-erase-ech-zero-parameter-erases-one) | [✅](../../results/contour/dec-vt220.card.md#dec-vt220-erase-ech-zero-parameter-erases-one) | [✅](../../results/foot/dec-vt220.card.md#dec-vt220-erase-ech-zero-parameter-erases-one) | [✅](../../results/ghostty/dec-vt220.card.md#dec-vt220-erase-ech-zero-parameter-erases-one) | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-erase-ech-zero-parameter-erases-one) | [✅](../../results/kitty/dec-vt220.card.md#dec-vt220-erase-ech-zero-parameter-erases-one) | [✅](../../results/rio/dec-vt220.card.md#dec-vt220-erase-ech-zero-parameter-erases-one) | [✅](../../results/st/dec-vt220.card.md#dec-vt220-erase-ech-zero-parameter-erases-one) | [❔ blocked by another check](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt220-erase-ech-zero-parameter-erases-one) | [✅](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt220-erase-ech-zero-parameter-erases-one) | [❌](../../results/urxvt/dec-vt220.card.md#dec-vt220-erase-ech-zero-parameter-erases-one) | [✅](../../results/wezterm/dec-vt220.card.md#dec-vt220-erase-ech-zero-parameter-erases-one) | [✅](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt220-erase-ech-zero-parameter-erases-one) |  | [✅](../../results/xterm-102/dec-vt220.card.md#dec-vt220-erase-ech-zero-parameter-erases-one) | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt220-erase-ech-zero-parameter-erases-one) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-erase-ech-zero-parameter-erases-one) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-erase-ech-zero-parameter-erases-one) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt220-erase-ech-zero-parameter-erases-one) | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt220-erase-ech-zero-parameter-erases-one) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt220-erase-ech-zero-parameter-erases-one) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt220-erase-ech-zero-parameter-erases-one) | [✅](../../results/xterm-525/dec-vt220.card.md#dec-vt220-erase-ech-zero-parameter-erases-one) |
| [A loaded Shift-function key sends its text](../dec-vt220/keyboard/decudk-invokes-loaded-string/README.md) <sub>`dec-vt220/keyboard/decudk-invokes-loaded-string`</sub> | [❌](../../results/alacritty/dec-vt220.card.md#dec-vt220-keyboard-decudk-invokes-loaded-string) | [❌](../../results/common-term/dec-vt220.card.md#dec-vt220-keyboard-decudk-invokes-loaded-string) | [❌](../../results/contour/dec-vt220.card.md#dec-vt220-keyboard-decudk-invokes-loaded-string) | [❌](../../results/foot/dec-vt220.card.md#dec-vt220-keyboard-decudk-invokes-loaded-string) | [❌](../../results/ghostty/dec-vt220.card.md#dec-vt220-keyboard-decudk-invokes-loaded-string) | [❌](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-keyboard-decudk-invokes-loaded-string) | [❌](../../results/kitty/dec-vt220.card.md#dec-vt220-keyboard-decudk-invokes-loaded-string) | [❌](../../results/rio/dec-vt220.card.md#dec-vt220-keyboard-decudk-invokes-loaded-string) | [❌](../../results/st/dec-vt220.card.md#dec-vt220-keyboard-decudk-invokes-loaded-string) | [❔ not checked yet](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt220-keyboard-decudk-invokes-loaded-string) | [❌](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt220-keyboard-decudk-invokes-loaded-string) | [❌](../../results/urxvt/dec-vt220.card.md#dec-vt220-keyboard-decudk-invokes-loaded-string) | [❌](../../results/wezterm/dec-vt220.card.md#dec-vt220-keyboard-decudk-invokes-loaded-string) | [❌](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt220-keyboard-decudk-invokes-loaded-string) |  | [❌](../../results/xterm-102/dec-vt220.card.md#dec-vt220-keyboard-decudk-invokes-loaded-string) | [❌](../../results/xterm-220/dec-vt220.card.md#dec-vt220-keyboard-decudk-invokes-loaded-string) | [❌](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-keyboard-decudk-invokes-loaded-string) | [❌](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-keyboard-decudk-invokes-loaded-string) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt220-keyboard-decudk-invokes-loaded-string) | [❌](../../results/xterm-320/dec-vt220.card.md#dec-vt220-keyboard-decudk-invokes-loaded-string) | [❌](../../results/xterm-420/dec-vt220.card.md#dec-vt220-keyboard-decudk-invokes-loaded-string) | [❌](../../results/xterm-520/dec-vt220.card.md#dec-vt220-keyboard-decudk-invokes-loaded-string) | [❌](../../results/xterm-525/dec-vt220.card.md#dec-vt220-keyboard-decudk-invokes-loaded-string) |
| [Choosing a compatibility level also tidies up the terminal](../dec-vt220/level/decscl-performs-soft-reset/README.md) <sub>`dec-vt220/level/decscl-performs-soft-reset`</sub> | [❔ blocked by another check](../../results/alacritty/dec-vt220.card.md#dec-vt220-level-decscl-performs-soft-reset) | [❌](../../results/common-term/dec-vt220.card.md#dec-vt220-level-decscl-performs-soft-reset) | [❔ blocked by another check](../../results/contour/dec-vt220.card.md#dec-vt220-level-decscl-performs-soft-reset) | [❌](../../results/foot/dec-vt220.card.md#dec-vt220-level-decscl-performs-soft-reset) | [❌](../../results/ghostty/dec-vt220.card.md#dec-vt220-level-decscl-performs-soft-reset) | [❌](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-level-decscl-performs-soft-reset) | [❌](../../results/kitty/dec-vt220.card.md#dec-vt220-level-decscl-performs-soft-reset) | [❔ blocked by another check](../../results/rio/dec-vt220.card.md#dec-vt220-level-decscl-performs-soft-reset) | [❔ blocked by another check](../../results/st/dec-vt220.card.md#dec-vt220-level-decscl-performs-soft-reset) | [❌](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt220-level-decscl-performs-soft-reset) | [❔ blocked by another check](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt220-level-decscl-performs-soft-reset) | [❔ blocked by another check](../../results/urxvt/dec-vt220.card.md#dec-vt220-level-decscl-performs-soft-reset) | [❌](../../results/wezterm/dec-vt220.card.md#dec-vt220-level-decscl-performs-soft-reset) | [❌](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt220-level-decscl-performs-soft-reset) |  | [❌](../../results/xterm-102/dec-vt220.card.md#dec-vt220-level-decscl-performs-soft-reset) | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt220-level-decscl-performs-soft-reset) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-level-decscl-performs-soft-reset) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-level-decscl-performs-soft-reset) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt220-level-decscl-performs-soft-reset) | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt220-level-decscl-performs-soft-reset) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt220-level-decscl-performs-soft-reset) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt220-level-decscl-performs-soft-reset) | [✅](../../results/xterm-525/dec-vt220.card.md#dec-vt220-level-decscl-performs-soft-reset) |
| [Asking for a compatibility level that does not exist changes nothing](../dec-vt220/level/decscl-ignores-unsupported-level/README.md) <sub>`dec-vt220/level/decscl-ignores-unsupported-level`</sub> | [❔ blocked by another check](../../results/alacritty/dec-vt220.card.md#dec-vt220-level-decscl-ignores-unsupported-level) | [❔ blocked by another check](../../results/common-term/dec-vt220.card.md#dec-vt220-level-decscl-ignores-unsupported-level) | [❔ blocked by another check](../../results/contour/dec-vt220.card.md#dec-vt220-level-decscl-ignores-unsupported-level) | [❔ blocked by another check](../../results/foot/dec-vt220.card.md#dec-vt220-level-decscl-ignores-unsupported-level) | [❔ blocked by another check](../../results/ghostty/dec-vt220.card.md#dec-vt220-level-decscl-ignores-unsupported-level) | [❔ blocked by another check](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-level-decscl-ignores-unsupported-level) | [❔ blocked by another check](../../results/kitty/dec-vt220.card.md#dec-vt220-level-decscl-ignores-unsupported-level) | [❔ blocked by another check](../../results/rio/dec-vt220.card.md#dec-vt220-level-decscl-ignores-unsupported-level) | [❔ blocked by another check](../../results/st/dec-vt220.card.md#dec-vt220-level-decscl-ignores-unsupported-level) | [❔ blocked by another check](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt220-level-decscl-ignores-unsupported-level) | [❔ blocked by another check](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt220-level-decscl-ignores-unsupported-level) | [❔ blocked by another check](../../results/urxvt/dec-vt220.card.md#dec-vt220-level-decscl-ignores-unsupported-level) | [❔ blocked by another check](../../results/wezterm/dec-vt220.card.md#dec-vt220-level-decscl-ignores-unsupported-level) | [❔ blocked by another check](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt220-level-decscl-ignores-unsupported-level) |  | [❔ blocked by another check](../../results/xterm-102/dec-vt220.card.md#dec-vt220-level-decscl-ignores-unsupported-level) | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt220-level-decscl-ignores-unsupported-level) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-level-decscl-ignores-unsupported-level) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-level-decscl-ignores-unsupported-level) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt220-level-decscl-ignores-unsupported-level) | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt220-level-decscl-ignores-unsupported-level) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt220-level-decscl-ignores-unsupported-level) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt220-level-decscl-ignores-unsupported-level) | [✅](../../results/xterm-525/dec-vt220.card.md#dec-vt220-level-decscl-ignores-unsupported-level) |
| [In VT100 mode the soft reset is ignored](../dec-vt220/level/decstr-ignored-at-level-one/README.md) <sub>`dec-vt220/level/decstr-ignored-at-level-one`</sub> | [❔ blocked by another check](../../results/alacritty/dec-vt220.card.md#dec-vt220-level-decstr-ignored-at-level-one) | [❔ blocked by another check](../../results/common-term/dec-vt220.card.md#dec-vt220-level-decstr-ignored-at-level-one) | [❔ blocked by another check](../../results/contour/dec-vt220.card.md#dec-vt220-level-decstr-ignored-at-level-one) | [❔ blocked by another check](../../results/foot/dec-vt220.card.md#dec-vt220-level-decstr-ignored-at-level-one) | [❔ blocked by another check](../../results/ghostty/dec-vt220.card.md#dec-vt220-level-decstr-ignored-at-level-one) | [❔ blocked by another check](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-level-decstr-ignored-at-level-one) | [❔ blocked by another check](../../results/kitty/dec-vt220.card.md#dec-vt220-level-decstr-ignored-at-level-one) | [❔ blocked by another check](../../results/rio/dec-vt220.card.md#dec-vt220-level-decstr-ignored-at-level-one) | [❔ blocked by another check](../../results/st/dec-vt220.card.md#dec-vt220-level-decstr-ignored-at-level-one) | [❔ blocked by another check](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt220-level-decstr-ignored-at-level-one) | [❔ blocked by another check](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt220-level-decstr-ignored-at-level-one) | [❔ blocked by another check](../../results/urxvt/dec-vt220.card.md#dec-vt220-level-decstr-ignored-at-level-one) | [❔ blocked by another check](../../results/wezterm/dec-vt220.card.md#dec-vt220-level-decstr-ignored-at-level-one) | [❔ blocked by another check](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt220-level-decstr-ignored-at-level-one) |  | [❔ blocked by another check](../../results/xterm-102/dec-vt220.card.md#dec-vt220-level-decstr-ignored-at-level-one) | [❌](../../results/xterm-220/dec-vt220.card.md#dec-vt220-level-decstr-ignored-at-level-one) | [❌](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-level-decstr-ignored-at-level-one) | [❌](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-level-decstr-ignored-at-level-one) | [❌](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt220-level-decstr-ignored-at-level-one) |  | [❌](../../results/xterm-420/dec-vt220.card.md#dec-vt220-level-decstr-ignored-at-level-one) |  | [❌](../../results/xterm-525/dec-vt220.card.md#dec-vt220-level-decstr-ignored-at-level-one) |
| [The one-byte form of the command prefix works](../dec-vt220/level/c1-csi-byte-starts-control-sequence/README.md) <sub>`dec-vt220/level/c1-csi-byte-starts-control-sequence`</sub> |  |  |  |  |  | [➖](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) |  |  |  |  |  |  |  |  |  |  | [➖](../../results/xterm-220/dec-vt220.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) |  | [➖](../../results/xterm-320/dec-vt220.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) | [➖](../../results/xterm-420/dec-vt220.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) | [➖](../../results/xterm-520/dec-vt220.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) |  |
| [Seven-bit replies use a two-byte command prefix](../dec-vt220/level/s7c1t-selects-seven-bit-replies/README.md) <sub>`dec-vt220/level/s7c1t-selects-seven-bit-replies`</sub> | [❔ blocked by another check](../../results/alacritty/dec-vt220.card.md#dec-vt220-level-s7c1t-selects-seven-bit-replies) | [❔ blocked by another check](../../results/common-term/dec-vt220.card.md#dec-vt220-level-s7c1t-selects-seven-bit-replies) | [✅](../../results/contour/dec-vt220.card.md#dec-vt220-level-s7c1t-selects-seven-bit-replies) | [❔ blocked by another check](../../results/foot/dec-vt220.card.md#dec-vt220-level-s7c1t-selects-seven-bit-replies) | [❔ blocked by another check](../../results/ghostty/dec-vt220.card.md#dec-vt220-level-s7c1t-selects-seven-bit-replies) | [❔ blocked by another check](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-level-s7c1t-selects-seven-bit-replies) | [❔ blocked by another check](../../results/kitty/dec-vt220.card.md#dec-vt220-level-s7c1t-selects-seven-bit-replies) | [❔ blocked by another check](../../results/rio/dec-vt220.card.md#dec-vt220-level-s7c1t-selects-seven-bit-replies) | [❔ blocked by another check](../../results/st/dec-vt220.card.md#dec-vt220-level-s7c1t-selects-seven-bit-replies) | [❔ blocked by another check](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt220-level-s7c1t-selects-seven-bit-replies) | [❔ blocked by another check](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt220-level-s7c1t-selects-seven-bit-replies) | [❔ blocked by another check](../../results/urxvt/dec-vt220.card.md#dec-vt220-level-s7c1t-selects-seven-bit-replies) | [❔ blocked by another check](../../results/wezterm/dec-vt220.card.md#dec-vt220-level-s7c1t-selects-seven-bit-replies) | [❔ blocked by another check](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt220-level-s7c1t-selects-seven-bit-replies) |  | [❔ blocked by another check](../../results/xterm-102/dec-vt220.card.md#dec-vt220-level-s7c1t-selects-seven-bit-replies) | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt220-level-s7c1t-selects-seven-bit-replies) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-level-s7c1t-selects-seven-bit-replies) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-level-s7c1t-selects-seven-bit-replies) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt220-level-s7c1t-selects-seven-bit-replies) | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt220-level-s7c1t-selects-seven-bit-replies) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt220-level-s7c1t-selects-seven-bit-replies) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt220-level-s7c1t-selects-seven-bit-replies) | [✅](../../results/xterm-525/dec-vt220.card.md#dec-vt220-level-s7c1t-selects-seven-bit-replies) |
| [Eight-bit replies use a one-byte command prefix](../dec-vt220/level/s8c1t-selects-eight-bit-replies/README.md) <sub>`dec-vt220/level/s8c1t-selects-eight-bit-replies`</sub> | [❌](../../results/alacritty/dec-vt220.card.md#dec-vt220-level-s8c1t-selects-eight-bit-replies) | [❌](../../results/common-term/dec-vt220.card.md#dec-vt220-level-s8c1t-selects-eight-bit-replies) | [✅](../../results/contour/dec-vt220.card.md#dec-vt220-level-s8c1t-selects-eight-bit-replies) | [❌](../../results/foot/dec-vt220.card.md#dec-vt220-level-s8c1t-selects-eight-bit-replies) | [❌](../../results/ghostty/dec-vt220.card.md#dec-vt220-level-s8c1t-selects-eight-bit-replies) | [❌](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-level-s8c1t-selects-eight-bit-replies) | [❌](../../results/kitty/dec-vt220.card.md#dec-vt220-level-s8c1t-selects-eight-bit-replies) | [❌](../../results/rio/dec-vt220.card.md#dec-vt220-level-s8c1t-selects-eight-bit-replies) | [❌](../../results/st/dec-vt220.card.md#dec-vt220-level-s8c1t-selects-eight-bit-replies) | [❌](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt220-level-s8c1t-selects-eight-bit-replies) | [❌](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt220-level-s8c1t-selects-eight-bit-replies) | [❌](../../results/urxvt/dec-vt220.card.md#dec-vt220-level-s8c1t-selects-eight-bit-replies) | [❌](../../results/wezterm/dec-vt220.card.md#dec-vt220-level-s8c1t-selects-eight-bit-replies) | [❌](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt220-level-s8c1t-selects-eight-bit-replies) |  | [❌](../../results/xterm-102/dec-vt220.card.md#dec-vt220-level-s8c1t-selects-eight-bit-replies) | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt220-level-s8c1t-selects-eight-bit-replies) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-level-s8c1t-selects-eight-bit-replies) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-level-s8c1t-selects-eight-bit-replies) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt220-level-s8c1t-selects-eight-bit-replies) | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt220-level-s8c1t-selects-eight-bit-replies) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt220-level-s8c1t-selects-eight-bit-replies) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt220-level-s8c1t-selects-eight-bit-replies) | [✅](../../results/xterm-525/dec-vt220.card.md#dec-vt220-level-s8c1t-selects-eight-bit-replies) |
| [The compatibility command chooses the reply prefix](../dec-vt220/level/decscl-pc-selects-reply-form/README.md) <sub>`dec-vt220/level/decscl-pc-selects-reply-form`</sub> | [❌](../../results/alacritty/dec-vt220.card.md#dec-vt220-level-decscl-pc-selects-reply-form) | [❌](../../results/common-term/dec-vt220.card.md#dec-vt220-level-decscl-pc-selects-reply-form) | [✅](../../results/contour/dec-vt220.card.md#dec-vt220-level-decscl-pc-selects-reply-form) | [❌](../../results/foot/dec-vt220.card.md#dec-vt220-level-decscl-pc-selects-reply-form) | [❌](../../results/ghostty/dec-vt220.card.md#dec-vt220-level-decscl-pc-selects-reply-form) | [❌](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-level-decscl-pc-selects-reply-form) | [❌](../../results/kitty/dec-vt220.card.md#dec-vt220-level-decscl-pc-selects-reply-form) | [❌](../../results/rio/dec-vt220.card.md#dec-vt220-level-decscl-pc-selects-reply-form) | [❌](../../results/st/dec-vt220.card.md#dec-vt220-level-decscl-pc-selects-reply-form) | [❌](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt220-level-decscl-pc-selects-reply-form) | [❌](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt220-level-decscl-pc-selects-reply-form) | [❌](../../results/urxvt/dec-vt220.card.md#dec-vt220-level-decscl-pc-selects-reply-form) | [❌](../../results/wezterm/dec-vt220.card.md#dec-vt220-level-decscl-pc-selects-reply-form) | [❌](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt220-level-decscl-pc-selects-reply-form) |  | [❌](../../results/xterm-102/dec-vt220.card.md#dec-vt220-level-decscl-pc-selects-reply-form) | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt220-level-decscl-pc-selects-reply-form) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-level-decscl-pc-selects-reply-form) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-level-decscl-pc-selects-reply-form) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt220-level-decscl-pc-selects-reply-form) | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt220-level-decscl-pc-selects-reply-form) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt220-level-decscl-pc-selects-reply-form) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt220-level-decscl-pc-selects-reply-form) | [✅](../../results/xterm-525/dec-vt220.card.md#dec-vt220-level-decscl-pc-selects-reply-form) |
| [Hiding and showing the cursor](../dec-vt220/modes/dectcem-is-a-mode/README.md) <sub>`dec-vt220/modes/dectcem-is-a-mode`</sub> | [✅](../../results/alacritty/dec-vt220.card.md#dec-vt220-modes-dectcem-is-a-mode) | [✅](../../results/common-term/dec-vt220.card.md#dec-vt220-modes-dectcem-is-a-mode) | [✅](../../results/contour/dec-vt220.card.md#dec-vt220-modes-dectcem-is-a-mode) | [✅](../../results/foot/dec-vt220.card.md#dec-vt220-modes-dectcem-is-a-mode) | [✅](../../results/ghostty/dec-vt220.card.md#dec-vt220-modes-dectcem-is-a-mode) | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-modes-dectcem-is-a-mode) | [✅](../../results/kitty/dec-vt220.card.md#dec-vt220-modes-dectcem-is-a-mode) | [✅](../../results/rio/dec-vt220.card.md#dec-vt220-modes-dectcem-is-a-mode) | [❔ not checked yet](../../results/st/dec-vt220.card.md#dec-vt220-modes-dectcem-is-a-mode) | [❔ not checked yet](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt220-modes-dectcem-is-a-mode) | [✅](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt220-modes-dectcem-is-a-mode) | [✅](../../results/urxvt/dec-vt220.card.md#dec-vt220-modes-dectcem-is-a-mode) | [✅](../../results/wezterm/dec-vt220.card.md#dec-vt220-modes-dectcem-is-a-mode) | [✅](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt220-modes-dectcem-is-a-mode) |  | [✅](../../results/xterm-102/dec-vt220.card.md#dec-vt220-modes-dectcem-is-a-mode) | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt220-modes-dectcem-is-a-mode) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-modes-dectcem-is-a-mode) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-modes-dectcem-is-a-mode) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt220-modes-dectcem-is-a-mode) | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt220-modes-dectcem-is-a-mode) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt220-modes-dectcem-is-a-mode) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt220-modes-dectcem-is-a-mode) | [✅](../../results/xterm-525/dec-vt220.card.md#dec-vt220-modes-dectcem-is-a-mode) |
| [Switching between national and international alphabets](../dec-vt220/modes/decnrcm-is-a-mode/README.md) <sub>`dec-vt220/modes/decnrcm-is-a-mode`</sub> | [❌](../../results/alacritty/dec-vt220.card.md#dec-vt220-modes-decnrcm-is-a-mode) | [❌](../../results/common-term/dec-vt220.card.md#dec-vt220-modes-decnrcm-is-a-mode) | [✅](../../results/contour/dec-vt220.card.md#dec-vt220-modes-decnrcm-is-a-mode) | [❌](../../results/foot/dec-vt220.card.md#dec-vt220-modes-decnrcm-is-a-mode) | [❌](../../results/ghostty/dec-vt220.card.md#dec-vt220-modes-decnrcm-is-a-mode) | [❌](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-modes-decnrcm-is-a-mode) | [❌](../../results/kitty/dec-vt220.card.md#dec-vt220-modes-decnrcm-is-a-mode) | [❌](../../results/rio/dec-vt220.card.md#dec-vt220-modes-decnrcm-is-a-mode) | [❔ not checked yet](../../results/st/dec-vt220.card.md#dec-vt220-modes-decnrcm-is-a-mode) | [❔ not checked yet](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt220-modes-decnrcm-is-a-mode) | [❌](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt220-modes-decnrcm-is-a-mode) | [❌](../../results/urxvt/dec-vt220.card.md#dec-vt220-modes-decnrcm-is-a-mode) | [❌](../../results/wezterm/dec-vt220.card.md#dec-vt220-modes-decnrcm-is-a-mode) | [❌](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt220-modes-decnrcm-is-a-mode) |  | [❌](../../results/xterm-102/dec-vt220.card.md#dec-vt220-modes-decnrcm-is-a-mode) | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt220-modes-decnrcm-is-a-mode) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-modes-decnrcm-is-a-mode) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-modes-decnrcm-is-a-mode) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt220-modes-decnrcm-is-a-mode) |  | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt220-modes-decnrcm-is-a-mode) |  | [✅](../../results/xterm-525/dec-vt220.card.md#dec-vt220-modes-decnrcm-is-a-mode) |
| [Hiding the text cursor](../dec-vt220/rendering/dectcem-hides-cursor/README.md) <sub>`dec-vt220/rendering/dectcem-hides-cursor`</sub> | [❔ not checked yet](../../results/alacritty/dec-vt220.card.md#dec-vt220-rendering-dectcem-hides-cursor) | [✅](../../results/common-term/dec-vt220.card.md#dec-vt220-rendering-dectcem-hides-cursor) | [❔ not checked yet](../../results/contour/dec-vt220.card.md#dec-vt220-rendering-dectcem-hides-cursor) | [❔ not checked yet](../../results/foot/dec-vt220.card.md#dec-vt220-rendering-dectcem-hides-cursor) | [❔ not checked yet](../../results/ghostty/dec-vt220.card.md#dec-vt220-rendering-dectcem-hides-cursor) | [❔ cannot be checked here](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-rendering-dectcem-hides-cursor) | [❔ not checked yet](../../results/kitty/dec-vt220.card.md#dec-vt220-rendering-dectcem-hides-cursor) | [❔ not checked yet](../../results/rio/dec-vt220.card.md#dec-vt220-rendering-dectcem-hides-cursor) | [❔ not checked yet](../../results/st/dec-vt220.card.md#dec-vt220-rendering-dectcem-hides-cursor) | [❔ not checked yet](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt220-rendering-dectcem-hides-cursor) | [❔ not checked yet](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt220-rendering-dectcem-hides-cursor) | [❔ not checked yet](../../results/urxvt/dec-vt220.card.md#dec-vt220-rendering-dectcem-hides-cursor) | [❔ not checked yet](../../results/wezterm/dec-vt220.card.md#dec-vt220-rendering-dectcem-hides-cursor) | [❔ not checked yet](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt220-rendering-dectcem-hides-cursor) |  | [❔ not checked yet](../../results/xterm-102/dec-vt220.card.md#dec-vt220-rendering-dectcem-hides-cursor) | [❔ not checked yet](../../results/xterm-220/dec-vt220.card.md#dec-vt220-rendering-dectcem-hides-cursor) | [❔ not checked yet](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-rendering-dectcem-hides-cursor) | [❔ not checked yet](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-rendering-dectcem-hides-cursor) | [❔ not checked yet](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt220-rendering-dectcem-hides-cursor) |  | [❔ not checked yet](../../results/xterm-420/dec-vt220.card.md#dec-vt220-rendering-dectcem-hides-cursor) |  | [❔ not checked yet](../../results/xterm-525/dec-vt220.card.md#dec-vt220-rendering-dectcem-hides-cursor) |
| [Drawing a small downloaded hollow box](../dec-vt220/rendering/decdld-loads-custom-glyph/README.md) <sub>`dec-vt220/rendering/decdld-loads-custom-glyph`</sub> | [❔ not checked yet](../../results/alacritty/dec-vt220.card.md#dec-vt220-rendering-decdld-loads-custom-glyph) | [❌](../../results/common-term/dec-vt220.card.md#dec-vt220-rendering-decdld-loads-custom-glyph) | [❔ not checked yet](../../results/contour/dec-vt220.card.md#dec-vt220-rendering-decdld-loads-custom-glyph) | [❔ not checked yet](../../results/foot/dec-vt220.card.md#dec-vt220-rendering-decdld-loads-custom-glyph) | [❔ not checked yet](../../results/ghostty/dec-vt220.card.md#dec-vt220-rendering-decdld-loads-custom-glyph) | [❔ cannot be checked here](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-rendering-decdld-loads-custom-glyph) | [❔ not checked yet](../../results/kitty/dec-vt220.card.md#dec-vt220-rendering-decdld-loads-custom-glyph) | [❌](../../results/rio/dec-vt220.card.md#dec-vt220-rendering-decdld-loads-custom-glyph) | [❔ not checked yet](../../results/st/dec-vt220.card.md#dec-vt220-rendering-decdld-loads-custom-glyph) | [❔ not checked yet](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt220-rendering-decdld-loads-custom-glyph) | [❔ not checked yet](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt220-rendering-decdld-loads-custom-glyph) | [❔ not checked yet](../../results/urxvt/dec-vt220.card.md#dec-vt220-rendering-decdld-loads-custom-glyph) | [❔ not checked yet](../../results/wezterm/dec-vt220.card.md#dec-vt220-rendering-decdld-loads-custom-glyph) | [❔ not checked yet](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt220-rendering-decdld-loads-custom-glyph) |  | [❔ not checked yet](../../results/xterm-102/dec-vt220.card.md#dec-vt220-rendering-decdld-loads-custom-glyph) | [❌](../../results/xterm-220/dec-vt220.card.md#dec-vt220-rendering-decdld-loads-custom-glyph) | [❌](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-rendering-decdld-loads-custom-glyph) | [❔ not checked yet](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-rendering-decdld-loads-custom-glyph) | [❔ not checked yet](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt220-rendering-decdld-loads-custom-glyph) |  | [❌](../../results/xterm-420/dec-vt220.card.md#dec-vt220-rendering-decdld-loads-custom-glyph) |  | [❔ not checked yet](../../results/xterm-525/dec-vt220.card.md#dec-vt220-rendering-decdld-loads-custom-glyph) |
| [Asking the terminal for its model number and version](../dec-vt220/reports/da2-reply-shape/README.md) <sub>`dec-vt220/reports/da2-reply-shape`</sub> | [✅](../../results/alacritty/dec-vt220.card.md#dec-vt220-reports-da2-reply-shape) | [✅](../../results/common-term/dec-vt220.card.md#dec-vt220-reports-da2-reply-shape) | [✅](../../results/contour/dec-vt220.card.md#dec-vt220-reports-da2-reply-shape) | [✅](../../results/foot/dec-vt220.card.md#dec-vt220-reports-da2-reply-shape) | [✅](../../results/ghostty/dec-vt220.card.md#dec-vt220-reports-da2-reply-shape) | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-reports-da2-reply-shape) | [✅](../../results/kitty/dec-vt220.card.md#dec-vt220-reports-da2-reply-shape) | [✅](../../results/rio/dec-vt220.card.md#dec-vt220-reports-da2-reply-shape) | [🚫](../../results/st/dec-vt220.card.md#dec-vt220-reports-da2-reply-shape) | [❌](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt220-reports-da2-reply-shape) | [✅](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt220-reports-da2-reply-shape) | [✅](../../results/urxvt/dec-vt220.card.md#dec-vt220-reports-da2-reply-shape) | [✅](../../results/wezterm/dec-vt220.card.md#dec-vt220-reports-da2-reply-shape) | [✅](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt220-reports-da2-reply-shape) | [✅](../../results/xterm/dec-vt220.card.md#dec-vt220-reports-da2-reply-shape) | [✅](../../results/xterm-102/dec-vt220.card.md#dec-vt220-reports-da2-reply-shape) | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt220-reports-da2-reply-shape) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-reports-da2-reply-shape) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-reports-da2-reply-shape) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt220-reports-da2-reply-shape) | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt220-reports-da2-reply-shape) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt220-reports-da2-reply-shape) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt220-reports-da2-reply-shape) | [✅](../../results/xterm-525/dec-vt220.card.md#dec-vt220-reports-da2-reply-shape) |
| [Asking whether a printer is attached](../dec-vt220/reports/dsr-printer-status-answered/README.md) <sub>`dec-vt220/reports/dsr-printer-status-answered`</sub> | [🚫](../../results/alacritty/dec-vt220.card.md#dec-vt220-reports-dsr-printer-status-answered) | [🚫](../../results/common-term/dec-vt220.card.md#dec-vt220-reports-dsr-printer-status-answered) | [✅](../../results/contour/dec-vt220.card.md#dec-vt220-reports-dsr-printer-status-answered) | [🚫](../../results/foot/dec-vt220.card.md#dec-vt220-reports-dsr-printer-status-answered) | [🚫](../../results/ghostty/dec-vt220.card.md#dec-vt220-reports-dsr-printer-status-answered) | [🚫](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-reports-dsr-printer-status-answered) | [🚫](../../results/kitty/dec-vt220.card.md#dec-vt220-reports-dsr-printer-status-answered) | [🚫](../../results/rio/dec-vt220.card.md#dec-vt220-reports-dsr-printer-status-answered) | [🚫](../../results/st/dec-vt220.card.md#dec-vt220-reports-dsr-printer-status-answered) | [🚫](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt220-reports-dsr-printer-status-answered) | [🚫](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt220-reports-dsr-printer-status-answered) | [🚫](../../results/urxvt/dec-vt220.card.md#dec-vt220-reports-dsr-printer-status-answered) | [🚫](../../results/wezterm/dec-vt220.card.md#dec-vt220-reports-dsr-printer-status-answered) | [🚫](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt220-reports-dsr-printer-status-answered) |  | [🚫](../../results/xterm-102/dec-vt220.card.md#dec-vt220-reports-dsr-printer-status-answered) | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt220-reports-dsr-printer-status-answered) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-reports-dsr-printer-status-answered) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-reports-dsr-printer-status-answered) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt220-reports-dsr-printer-status-answered) | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt220-reports-dsr-printer-status-answered) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt220-reports-dsr-printer-status-answered) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt220-reports-dsr-printer-status-answered) | [✅](../../results/xterm-525/dec-vt220.card.md#dec-vt220-reports-dsr-printer-status-answered) |
| [Asking whether the programmable keys are locked](../dec-vt220/reports/dsr-udk-status-answered/README.md) <sub>`dec-vt220/reports/dsr-udk-status-answered`</sub> | [🚫](../../results/alacritty/dec-vt220.card.md#dec-vt220-reports-dsr-udk-status-answered) | [🚫](../../results/common-term/dec-vt220.card.md#dec-vt220-reports-dsr-udk-status-answered) | [✅](../../results/contour/dec-vt220.card.md#dec-vt220-reports-dsr-udk-status-answered) | [🚫](../../results/foot/dec-vt220.card.md#dec-vt220-reports-dsr-udk-status-answered) | [🚫](../../results/ghostty/dec-vt220.card.md#dec-vt220-reports-dsr-udk-status-answered) | [🚫](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-reports-dsr-udk-status-answered) | [🚫](../../results/kitty/dec-vt220.card.md#dec-vt220-reports-dsr-udk-status-answered) | [🚫](../../results/rio/dec-vt220.card.md#dec-vt220-reports-dsr-udk-status-answered) | [🚫](../../results/st/dec-vt220.card.md#dec-vt220-reports-dsr-udk-status-answered) | [🚫](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt220-reports-dsr-udk-status-answered) | [🚫](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt220-reports-dsr-udk-status-answered) | [🚫](../../results/urxvt/dec-vt220.card.md#dec-vt220-reports-dsr-udk-status-answered) | [🚫](../../results/wezterm/dec-vt220.card.md#dec-vt220-reports-dsr-udk-status-answered) | [🚫](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt220-reports-dsr-udk-status-answered) |  | [🚫](../../results/xterm-102/dec-vt220.card.md#dec-vt220-reports-dsr-udk-status-answered) | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt220-reports-dsr-udk-status-answered) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-reports-dsr-udk-status-answered) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-reports-dsr-udk-status-answered) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt220-reports-dsr-udk-status-answered) | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt220-reports-dsr-udk-status-answered) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt220-reports-dsr-udk-status-answered) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt220-reports-dsr-udk-status-answered) | [✅](../../results/xterm-525/dec-vt220.card.md#dec-vt220-reports-dsr-udk-status-answered) |
| [Asking which keyboard language is set](../dec-vt220/reports/dsr-keyboard-language-answered/README.md) <sub>`dec-vt220/reports/dsr-keyboard-language-answered`</sub> | [🚫](../../results/alacritty/dec-vt220.card.md#dec-vt220-reports-dsr-keyboard-language-answered) | [🚫](../../results/common-term/dec-vt220.card.md#dec-vt220-reports-dsr-keyboard-language-answered) | [✅](../../results/contour/dec-vt220.card.md#dec-vt220-reports-dsr-keyboard-language-answered) | [🚫](../../results/foot/dec-vt220.card.md#dec-vt220-reports-dsr-keyboard-language-answered) | [🚫](../../results/ghostty/dec-vt220.card.md#dec-vt220-reports-dsr-keyboard-language-answered) | [🚫](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-reports-dsr-keyboard-language-answered) | [🚫](../../results/kitty/dec-vt220.card.md#dec-vt220-reports-dsr-keyboard-language-answered) | [🚫](../../results/rio/dec-vt220.card.md#dec-vt220-reports-dsr-keyboard-language-answered) | [🚫](../../results/st/dec-vt220.card.md#dec-vt220-reports-dsr-keyboard-language-answered) | [🚫](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt220-reports-dsr-keyboard-language-answered) | [🚫](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt220-reports-dsr-keyboard-language-answered) | [🚫](../../results/urxvt/dec-vt220.card.md#dec-vt220-reports-dsr-keyboard-language-answered) | [🚫](../../results/wezterm/dec-vt220.card.md#dec-vt220-reports-dsr-keyboard-language-answered) | [🚫](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt220-reports-dsr-keyboard-language-answered) |  | [🚫](../../results/xterm-102/dec-vt220.card.md#dec-vt220-reports-dsr-keyboard-language-answered) | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt220-reports-dsr-keyboard-language-answered) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-reports-dsr-keyboard-language-answered) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-reports-dsr-keyboard-language-answered) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt220-reports-dsr-keyboard-language-answered) | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt220-reports-dsr-keyboard-language-answered) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt220-reports-dsr-keyboard-language-answered) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt220-reports-dsr-keyboard-language-answered) | [✅](../../results/xterm-525/dec-vt220.card.md#dec-vt220-reports-dsr-keyboard-language-answered) |
| [A soft reset does not move the cursor](../dec-vt220/reset/decstr-keeps-cursor-position/README.md) <sub>`dec-vt220/reset/decstr-keeps-cursor-position`</sub> | [❔ blocked by another check](../../results/alacritty/dec-vt220.card.md#dec-vt220-reset-decstr-keeps-cursor-position) | [✅](../../results/common-term/dec-vt220.card.md#dec-vt220-reset-decstr-keeps-cursor-position) | [❔ blocked by another check](../../results/contour/dec-vt220.card.md#dec-vt220-reset-decstr-keeps-cursor-position) | [✅](../../results/foot/dec-vt220.card.md#dec-vt220-reset-decstr-keeps-cursor-position) | [✅](../../results/ghostty/dec-vt220.card.md#dec-vt220-reset-decstr-keeps-cursor-position) | [❔ blocked by another check](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-reset-decstr-keeps-cursor-position) | [✅](../../results/kitty/dec-vt220.card.md#dec-vt220-reset-decstr-keeps-cursor-position) | [❔ blocked by another check](../../results/rio/dec-vt220.card.md#dec-vt220-reset-decstr-keeps-cursor-position) | [❔ blocked by another check](../../results/st/dec-vt220.card.md#dec-vt220-reset-decstr-keeps-cursor-position) | [❌](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt220-reset-decstr-keeps-cursor-position) | [❔ blocked by another check](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt220-reset-decstr-keeps-cursor-position) | [❔ blocked by another check](../../results/urxvt/dec-vt220.card.md#dec-vt220-reset-decstr-keeps-cursor-position) | [✅](../../results/wezterm/dec-vt220.card.md#dec-vt220-reset-decstr-keeps-cursor-position) | [✅](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt220-reset-decstr-keeps-cursor-position) |  | [✅](../../results/xterm-102/dec-vt220.card.md#dec-vt220-reset-decstr-keeps-cursor-position) | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt220-reset-decstr-keeps-cursor-position) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-reset-decstr-keeps-cursor-position) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-reset-decstr-keeps-cursor-position) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt220-reset-decstr-keeps-cursor-position) | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt220-reset-decstr-keeps-cursor-position) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt220-reset-decstr-keeps-cursor-position) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt220-reset-decstr-keeps-cursor-position) | [✅](../../results/xterm-525/dec-vt220.card.md#dec-vt220-reset-decstr-keeps-cursor-position) |
| [A soft reset undoes a scrolling region and relative addressing](../dec-vt220/reset/decstr-resets-origin-mode-and-margins/README.md) <sub>`dec-vt220/reset/decstr-resets-origin-mode-and-margins`</sub> | [❔ blocked by another check](../../results/alacritty/dec-vt220.card.md#dec-vt220-reset-decstr-resets-origin-mode-and-margins) | [✅](../../results/common-term/dec-vt220.card.md#dec-vt220-reset-decstr-resets-origin-mode-and-margins) | [❔ blocked by another check](../../results/contour/dec-vt220.card.md#dec-vt220-reset-decstr-resets-origin-mode-and-margins) | [✅](../../results/foot/dec-vt220.card.md#dec-vt220-reset-decstr-resets-origin-mode-and-margins) | [✅](../../results/ghostty/dec-vt220.card.md#dec-vt220-reset-decstr-resets-origin-mode-and-margins) | [❌](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-reset-decstr-resets-origin-mode-and-margins) | [✅](../../results/kitty/dec-vt220.card.md#dec-vt220-reset-decstr-resets-origin-mode-and-margins) | [❔ blocked by another check](../../results/rio/dec-vt220.card.md#dec-vt220-reset-decstr-resets-origin-mode-and-margins) | [❔ blocked by another check](../../results/st/dec-vt220.card.md#dec-vt220-reset-decstr-resets-origin-mode-and-margins) | [❌](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt220-reset-decstr-resets-origin-mode-and-margins) | [❔ blocked by another check](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt220-reset-decstr-resets-origin-mode-and-margins) | [❔ blocked by another check](../../results/urxvt/dec-vt220.card.md#dec-vt220-reset-decstr-resets-origin-mode-and-margins) | [✅](../../results/wezterm/dec-vt220.card.md#dec-vt220-reset-decstr-resets-origin-mode-and-margins) | [✅](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt220-reset-decstr-resets-origin-mode-and-margins) |  | [✅](../../results/xterm-102/dec-vt220.card.md#dec-vt220-reset-decstr-resets-origin-mode-and-margins) | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt220-reset-decstr-resets-origin-mode-and-margins) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-reset-decstr-resets-origin-mode-and-margins) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-reset-decstr-resets-origin-mode-and-margins) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt220-reset-decstr-resets-origin-mode-and-margins) | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt220-reset-decstr-resets-origin-mode-and-margins) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt220-reset-decstr-resets-origin-mode-and-margins) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt220-reset-decstr-resets-origin-mode-and-margins) | [✅](../../results/xterm-525/dec-vt220.card.md#dec-vt220-reset-decstr-resets-origin-mode-and-margins) |
| [A soft reset turns automatic wrapping off](../dec-vt220/reset/decstr-turns-autowrap-off/README.md) <sub>`dec-vt220/reset/decstr-turns-autowrap-off`</sub> | [❌](../../results/alacritty/dec-vt220.card.md#dec-vt220-reset-decstr-turns-autowrap-off) | [❌](../../results/common-term/dec-vt220.card.md#dec-vt220-reset-decstr-turns-autowrap-off) | [❌](../../results/contour/dec-vt220.card.md#dec-vt220-reset-decstr-turns-autowrap-off) | [❌](../../results/foot/dec-vt220.card.md#dec-vt220-reset-decstr-turns-autowrap-off) | [❌](../../results/ghostty/dec-vt220.card.md#dec-vt220-reset-decstr-turns-autowrap-off) | [❌](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-reset-decstr-turns-autowrap-off) | [❌](../../results/kitty/dec-vt220.card.md#dec-vt220-reset-decstr-turns-autowrap-off) | [❌](../../results/rio/dec-vt220.card.md#dec-vt220-reset-decstr-turns-autowrap-off) | [❌](../../results/st/dec-vt220.card.md#dec-vt220-reset-decstr-turns-autowrap-off) | [❌](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt220-reset-decstr-turns-autowrap-off) | [❌](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt220-reset-decstr-turns-autowrap-off) | [❌](../../results/urxvt/dec-vt220.card.md#dec-vt220-reset-decstr-turns-autowrap-off) | [❌](../../results/wezterm/dec-vt220.card.md#dec-vt220-reset-decstr-turns-autowrap-off) | [❌](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt220-reset-decstr-turns-autowrap-off) |  | [❌](../../results/xterm-102/dec-vt220.card.md#dec-vt220-reset-decstr-turns-autowrap-off) | [❌](../../results/xterm-220/dec-vt220.card.md#dec-vt220-reset-decstr-turns-autowrap-off) | [❌](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-reset-decstr-turns-autowrap-off) | [❌](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-reset-decstr-turns-autowrap-off) | [❌](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt220-reset-decstr-turns-autowrap-off) |  | [❌](../../results/xterm-420/dec-vt220.card.md#dec-vt220-reset-decstr-turns-autowrap-off) |  | [❌](../../results/xterm-525/dec-vt220.card.md#dec-vt220-reset-decstr-turns-autowrap-off) |
| [A soft reset switches typing over back on](../dec-vt220/reset/decstr-resets-insert-mode/README.md) <sub>`dec-vt220/reset/decstr-resets-insert-mode`</sub> | [❌](../../results/alacritty/dec-vt220.card.md#dec-vt220-reset-decstr-resets-insert-mode) | [✅](../../results/common-term/dec-vt220.card.md#dec-vt220-reset-decstr-resets-insert-mode) | [✅](../../results/contour/dec-vt220.card.md#dec-vt220-reset-decstr-resets-insert-mode) | [✅](../../results/foot/dec-vt220.card.md#dec-vt220-reset-decstr-resets-insert-mode) | [✅](../../results/ghostty/dec-vt220.card.md#dec-vt220-reset-decstr-resets-insert-mode) | [❌](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-reset-decstr-resets-insert-mode) | [✅](../../results/kitty/dec-vt220.card.md#dec-vt220-reset-decstr-resets-insert-mode) | [❌](../../results/rio/dec-vt220.card.md#dec-vt220-reset-decstr-resets-insert-mode) | [❌](../../results/st/dec-vt220.card.md#dec-vt220-reset-decstr-resets-insert-mode) | [❔ blocked by another check](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt220-reset-decstr-resets-insert-mode) | [❌](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt220-reset-decstr-resets-insert-mode) | [✅](../../results/urxvt/dec-vt220.card.md#dec-vt220-reset-decstr-resets-insert-mode) | [✅](../../results/wezterm/dec-vt220.card.md#dec-vt220-reset-decstr-resets-insert-mode) | [✅](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt220-reset-decstr-resets-insert-mode) |  | [✅](../../results/xterm-102/dec-vt220.card.md#dec-vt220-reset-decstr-resets-insert-mode) | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt220-reset-decstr-resets-insert-mode) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-reset-decstr-resets-insert-mode) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-reset-decstr-resets-insert-mode) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt220-reset-decstr-resets-insert-mode) |  | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt220-reset-decstr-resets-insert-mode) |  | [✅](../../results/xterm-525/dec-vt220.card.md#dec-vt220-reset-decstr-resets-insert-mode) |
| [A soft reset makes new text plain and erasable again](../dec-vt220/reset/decstr-resets-character-attributes/README.md) <sub>`dec-vt220/reset/decstr-resets-character-attributes`</sub> | [❌](../../results/alacritty/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-attributes) | [❔ blocked by another check](../../results/common-term/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-attributes) | [✅](../../results/contour/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-attributes) | [❔ blocked by another check](../../results/foot/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-attributes) | [✅](../../results/ghostty/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-attributes) | [❌](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-attributes) | [❔ blocked by another check](../../results/kitty/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-attributes) | [❌](../../results/rio/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-attributes) | [❌](../../results/st/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-attributes) | [❌](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-attributes) | [❌](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-attributes) | [❌](../../results/urxvt/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-attributes) | [❔ blocked by another check](../../results/wezterm/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-attributes) | [❔ blocked by another check](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-attributes) |  | [✅](../../results/xterm-102/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-attributes) | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-attributes) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-attributes) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-attributes) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-attributes) | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-attributes) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-attributes) |  | [✅](../../results/xterm-525/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-attributes) |
| [A soft reset forgets a saved cursor position](../dec-vt220/reset/decstr-resets-saved-cursor/README.md) <sub>`dec-vt220/reset/decstr-resets-saved-cursor`</sub> | [❌](../../results/alacritty/dec-vt220.card.md#dec-vt220-reset-decstr-resets-saved-cursor) | [✅](../../results/common-term/dec-vt220.card.md#dec-vt220-reset-decstr-resets-saved-cursor) | [✅](../../results/contour/dec-vt220.card.md#dec-vt220-reset-decstr-resets-saved-cursor) | [❌](../../results/foot/dec-vt220.card.md#dec-vt220-reset-decstr-resets-saved-cursor) | [✅](../../results/ghostty/dec-vt220.card.md#dec-vt220-reset-decstr-resets-saved-cursor) | [❌](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-reset-decstr-resets-saved-cursor) | [✅](../../results/kitty/dec-vt220.card.md#dec-vt220-reset-decstr-resets-saved-cursor) | [❌](../../results/rio/dec-vt220.card.md#dec-vt220-reset-decstr-resets-saved-cursor) | [❌](../../results/st/dec-vt220.card.md#dec-vt220-reset-decstr-resets-saved-cursor) | [❌](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt220-reset-decstr-resets-saved-cursor) | [❌](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt220-reset-decstr-resets-saved-cursor) | [❌](../../results/urxvt/dec-vt220.card.md#dec-vt220-reset-decstr-resets-saved-cursor) | [✅](../../results/wezterm/dec-vt220.card.md#dec-vt220-reset-decstr-resets-saved-cursor) | [✅](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt220-reset-decstr-resets-saved-cursor) |  | [✅](../../results/xterm-102/dec-vt220.card.md#dec-vt220-reset-decstr-resets-saved-cursor) | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt220-reset-decstr-resets-saved-cursor) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-reset-decstr-resets-saved-cursor) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-reset-decstr-resets-saved-cursor) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt220-reset-decstr-resets-saved-cursor) | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt220-reset-decstr-resets-saved-cursor) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt220-reset-decstr-resets-saved-cursor) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt220-reset-decstr-resets-saved-cursor) | [✅](../../results/xterm-525/dec-vt220.card.md#dec-vt220-reset-decstr-resets-saved-cursor) |
| [A soft reset brings back ordinary letters](../dec-vt220/reset/decstr-resets-character-sets/README.md) <sub>`dec-vt220/reset/decstr-resets-character-sets`</sub> | [❌](../../results/alacritty/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-sets) | [✅](../../results/common-term/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-sets) | [❌](../../results/contour/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-sets) | [✅](../../results/foot/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-sets) | [✅](../../results/ghostty/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-sets) | [❌](../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-sets) | [✅](../../results/kitty/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-sets) | [❌](../../results/rio/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-sets) | [❌](../../results/st/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-sets) | [❌](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-sets) | [❌](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-sets) | [❌](../../results/urxvt/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-sets) | [❌](../../results/wezterm/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-sets) | [❌](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-sets) |  | [✅](../../results/xterm-102/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-sets) | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-sets) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-sets) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-sets) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-sets) | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-sets) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-sets) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-sets) | [✅](../../results/xterm-525/dec-vt220.card.md#dec-vt220-reset-decstr-resets-character-sets) |
| [Deleting more characters than the line has left](../dec-vt102/edit/dch-clamps-at-line-end/README.md) <sub>`dec-vt102/edit/dch-clamps-at-line-end`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt102-edit-dch-clamps-at-line-end) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt102-edit-dch-clamps-at-line-end) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt102-edit-dch-clamps-at-line-end) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt102-edit-dch-clamps-at-line-end) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt102-edit-dch-clamps-at-line-end) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt102-edit-dch-clamps-at-line-end) |  |
| [Deleting characters leaves the cursor where it was](../dec-vt102/edit/dch-leaves-cursor-in-place/README.md) <sub>`dec-vt102/edit/dch-leaves-cursor-in-place`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt102-edit-dch-leaves-cursor-in-place) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt102-edit-dch-leaves-cursor-in-place) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt102-edit-dch-leaves-cursor-in-place) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt102-edit-dch-leaves-cursor-in-place) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt102-edit-dch-leaves-cursor-in-place) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt102-edit-dch-leaves-cursor-in-place) |  |
| [A count of zero deletes or inserts one](../dec-vt102/edit/dch-il-dl-zero-means-one/README.md) <sub>`dec-vt102/edit/dch-il-dl-zero-means-one`</sub> |  |  |  |  |  | [❌](../../results/ghostty-vt/dec-vt220.card.md#dec-vt102-edit-dch-il-dl-zero-means-one) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt102-edit-dch-il-dl-zero-means-one) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt102-edit-dch-il-dl-zero-means-one) |  |  |  | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt102-edit-dch-il-dl-zero-means-one) |  |  |
| [Inserting or deleting a line sends the cursor to the start of the line](../dec-vt102/edit/il-dl-move-cursor-to-column-one/README.md) <sub>`dec-vt102/edit/il-dl-move-cursor-to-column-one`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt102-edit-il-dl-move-cursor-to-column-one) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt102-edit-il-dl-move-cursor-to-column-one) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt102-edit-il-dl-move-cursor-to-column-one) |  |  |  | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt102-edit-il-dl-move-cursor-to-column-one) |  |  |
| [Inserting lines inside a scrolling region](../dec-vt102/edit/il-stays-inside-scrolling-region/README.md) <sub>`dec-vt102/edit/il-stays-inside-scrolling-region`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt102-edit-il-stays-inside-scrolling-region) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt102-edit-il-stays-inside-scrolling-region) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt102-edit-il-stays-inside-scrolling-region) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt102-edit-il-stays-inside-scrolling-region) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt102-edit-il-stays-inside-scrolling-region) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt102-edit-il-stays-inside-scrolling-region) |  |
| [Deleting lines inside a scrolling region](../dec-vt102/edit/dl-stays-inside-scrolling-region/README.md) <sub>`dec-vt102/edit/dl-stays-inside-scrolling-region`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt102-edit-dl-stays-inside-scrolling-region) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt102-edit-dl-stays-inside-scrolling-region) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt102-edit-dl-stays-inside-scrolling-region) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt102-edit-dl-stays-inside-scrolling-region) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt102-edit-dl-stays-inside-scrolling-region) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt102-edit-dl-stays-inside-scrolling-region) |  |
| [Inserting or deleting lines outside the scrolling region does nothing](../dec-vt102/edit/il-dl-ignored-outside-scrolling-region/README.md) <sub>`dec-vt102/edit/il-dl-ignored-outside-scrolling-region`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt102-edit-il-dl-ignored-outside-scrolling-region) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt102-edit-il-dl-ignored-outside-scrolling-region) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt102-edit-il-dl-ignored-outside-scrolling-region) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt102-edit-il-dl-ignored-outside-scrolling-region) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt102-edit-il-dl-ignored-outside-scrolling-region) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt102-edit-il-dl-ignored-outside-scrolling-region) |  |
| [Insert mode drops what is pushed off the right edge](../dec-vt102/edit/irm-drops-characters-past-right-edge/README.md) <sub>`dec-vt102/edit/irm-drops-characters-past-right-edge`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt102-edit-irm-drops-characters-past-right-edge) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt102-edit-irm-drops-characters-past-right-edge) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt102-edit-irm-drops-characters-past-right-edge) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt102-edit-irm-drops-characters-past-right-edge) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt102-edit-irm-drops-characters-past-right-edge) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt102-edit-irm-drops-characters-past-right-edge) |  |
| [Insert mode moves the cursor along as it writes](../dec-vt102/edit/irm-cursor-advances-as-in-replace/README.md) <sub>`dec-vt102/edit/irm-cursor-advances-as-in-replace`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt102-edit-irm-cursor-advances-as-in-replace) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt102-edit-irm-cursor-advances-as-in-replace) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt102-edit-irm-cursor-advances-as-in-replace) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt102-edit-irm-cursor-advances-as-in-replace) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt102-edit-irm-cursor-advances-as-in-replace) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt102-edit-irm-cursor-advances-as-in-replace) |  |
| [Printing the displayed page](../dec-vt102/printer/mc-zero-prints-screen/README.md) <sub>`dec-vt102/printer/mc-zero-prints-screen`</sub> |  |  |  |  |  | [❔ cannot be checked here](../../results/ghostty-vt/dec-vt220.card.md#dec-vt102-printer-mc-zero-prints-screen) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt102-printer-mc-zero-prints-screen) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt102-printer-mc-zero-prints-screen) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt102-printer-mc-zero-prints-screen) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt102-printer-mc-zero-prints-screen) |  |  |
| [Sending raw text to the printer](../dec-vt102/printer/mc-five-routes-to-printer/README.md) <sub>`dec-vt102/printer/mc-five-routes-to-printer`</sub> |  |  |  |  |  | [❔ cannot be checked here](../../results/ghostty-vt/dec-vt220.card.md#dec-vt102-printer-mc-five-routes-to-printer) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt102-printer-mc-five-routes-to-printer) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt102-printer-mc-five-routes-to-printer) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt102-printer-mc-five-routes-to-printer) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt102-printer-mc-five-routes-to-printer) |  |  |
| [Returning from the printer to the screen](../dec-vt102/printer/mc-four-resumes-display/README.md) <sub>`dec-vt102/printer/mc-four-resumes-display`</sub> |  |  |  |  |  | [❌](../../results/ghostty-vt/dec-vt220.card.md#dec-vt102-printer-mc-four-resumes-display) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt102-printer-mc-four-resumes-display) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt102-printer-mc-four-resumes-display) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt102-printer-mc-four-resumes-display) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt102-printer-mc-four-resumes-display) |  |  |
| [Printing the margin region or the whole page](../dec-vt102/printer/decpex-selects-print-extent/README.md) <sub>`dec-vt102/printer/decpex-selects-print-extent`</sub> |  |  |  |  |  | [❔ cannot be checked here](../../results/ghostty-vt/dec-vt220.card.md#dec-vt102-printer-decpex-selects-print-extent) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt102-printer-decpex-selects-print-extent) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt102-printer-decpex-selects-print-extent) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt102-printer-decpex-selects-print-extent) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt102-printer-decpex-selects-print-extent) |  |  |
| [Ending a printed page with form feed](../dec-vt102/printer/decpff-controls-form-feed/README.md) <sub>`dec-vt102/printer/decpff-controls-form-feed`</sub> |  |  |  |  |  | [❔ cannot be checked here](../../results/ghostty-vt/dec-vt220.card.md#dec-vt102-printer-decpff-controls-form-feed) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt102-printer-decpff-controls-form-feed) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt102-printer-decpff-controls-form-feed) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt102-printer-decpff-controls-form-feed) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt102-printer-decpff-controls-form-feed) |  |  |
| [A full reset turns insert mode off](../dec-vt102/reset/ris-resets-insert-mode/README.md) <sub>`dec-vt102/reset/ris-resets-insert-mode`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt102-reset-ris-resets-insert-mode) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt102-reset-ris-resets-insert-mode) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt102-reset-ris-resets-insert-mode) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt102-reset-ris-resets-insert-mode) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt102-reset-ris-resets-insert-mode) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt102-reset-ris-resets-insert-mode) |  |
| [Drawing boxes with the line-drawing characters](../dec-vt100/charset/special-graphics-draws-lines/README.md) <sub>`dec-vt100/charset/special-graphics-draws-lines`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-charset-special-graphics-draws-lines) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt100-charset-special-graphics-draws-lines) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-charset-special-graphics-draws-lines) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-charset-special-graphics-draws-lines) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-charset-special-graphics-draws-lines) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-charset-special-graphics-draws-lines) |  |
| [The British character set shows a pound sign for #](../dec-vt100/charset/scs-uk-set-shows-pound/README.md) <sub>`dec-vt100/charset/scs-uk-set-shows-pound`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-charset-scs-uk-set-shows-pound) |  |  |  |  |  |  |  |  |  |  | [❔ not checked yet](../../results/xterm-220/dec-vt220.card.md#dec-vt100-charset-scs-uk-set-shows-pound) | [❔ not checked yet](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-charset-scs-uk-set-shows-pound) |  |  | [❌](../../results/xterm-320/dec-vt220.card.md#dec-vt100-charset-scs-uk-set-shows-pound) | [❌](../../results/xterm-420/dec-vt220.card.md#dec-vt100-charset-scs-uk-set-shows-pound) | [❌](../../results/xterm-520/dec-vt220.card.md#dec-vt100-charset-scs-uk-set-shows-pound) |  |
| [Jumping past the edge of the screen stops at the edge](../dec-vt100/cursor/cup-clamps-to-screen/README.md) <sub>`dec-vt100/cursor/cup-clamps-to-screen`</sub> | [✅](../../results/alacritty/dec-vt220.card.md#dec-vt100-cursor-cup-clamps-to-screen) | [✅](../../results/common-term/dec-vt220.card.md#dec-vt100-cursor-cup-clamps-to-screen) | [✅](../../results/contour/dec-vt220.card.md#dec-vt100-cursor-cup-clamps-to-screen) | [✅](../../results/foot/dec-vt220.card.md#dec-vt100-cursor-cup-clamps-to-screen) | [✅](../../results/ghostty/dec-vt220.card.md#dec-vt100-cursor-cup-clamps-to-screen) | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-cursor-cup-clamps-to-screen) | [✅](../../results/kitty/dec-vt220.card.md#dec-vt100-cursor-cup-clamps-to-screen) | [✅](../../results/rio/dec-vt220.card.md#dec-vt100-cursor-cup-clamps-to-screen) | [✅](../../results/st/dec-vt220.card.md#dec-vt100-cursor-cup-clamps-to-screen) | [✅](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt100-cursor-cup-clamps-to-screen) | [✅](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt100-cursor-cup-clamps-to-screen) | [✅](../../results/urxvt/dec-vt220.card.md#dec-vt100-cursor-cup-clamps-to-screen) | [❌](../../results/wezterm/dec-vt220.card.md#dec-vt100-cursor-cup-clamps-to-screen) | [❌](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt100-cursor-cup-clamps-to-screen) |  | [✅](../../results/xterm-102/dec-vt220.card.md#dec-vt100-cursor-cup-clamps-to-screen) | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt100-cursor-cup-clamps-to-screen) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-cursor-cup-clamps-to-screen) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt100-cursor-cup-clamps-to-screen) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt100-cursor-cup-clamps-to-screen) | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-cursor-cup-clamps-to-screen) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-cursor-cup-clamps-to-screen) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-cursor-cup-clamps-to-screen) | [✅](../../results/xterm-525/dec-vt220.card.md#dec-vt100-cursor-cup-clamps-to-screen) |
| [A zero row or column in a cursor jump means 1](../dec-vt100/cursor/cup-zero-parameter-means-one/README.md) <sub>`dec-vt100/cursor/cup-zero-parameter-means-one`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-cursor-cup-zero-parameter-means-one) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt100-cursor-cup-zero-parameter-means-one) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-cursor-cup-zero-parameter-means-one) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-cursor-cup-zero-parameter-means-one) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-cursor-cup-zero-parameter-means-one) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-cursor-cup-zero-parameter-means-one) |  |
| [Cursor jumps inside a scrolling region (origin mode)](../dec-vt100/cursor/cup-honours-origin-mode/README.md) <sub>`dec-vt100/cursor/cup-honours-origin-mode`</sub> | [❔ blocked by another check](../../results/alacritty/dec-vt220.card.md#dec-vt100-cursor-cup-honours-origin-mode) | [✅](../../results/common-term/dec-vt220.card.md#dec-vt100-cursor-cup-honours-origin-mode) | [❔ blocked by another check](../../results/contour/dec-vt220.card.md#dec-vt100-cursor-cup-honours-origin-mode) | [✅](../../results/foot/dec-vt220.card.md#dec-vt100-cursor-cup-honours-origin-mode) | [✅](../../results/ghostty/dec-vt220.card.md#dec-vt100-cursor-cup-honours-origin-mode) | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-cursor-cup-honours-origin-mode) | [✅](../../results/kitty/dec-vt220.card.md#dec-vt100-cursor-cup-honours-origin-mode) | [❔ blocked by another check](../../results/rio/dec-vt220.card.md#dec-vt100-cursor-cup-honours-origin-mode) | [❔ blocked by another check](../../results/st/dec-vt220.card.md#dec-vt100-cursor-cup-honours-origin-mode) | [✅](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt100-cursor-cup-honours-origin-mode) | [❔ blocked by another check](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt100-cursor-cup-honours-origin-mode) | [❔ blocked by another check](../../results/urxvt/dec-vt220.card.md#dec-vt100-cursor-cup-honours-origin-mode) | [✅](../../results/wezterm/dec-vt220.card.md#dec-vt100-cursor-cup-honours-origin-mode) | [✅](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt100-cursor-cup-honours-origin-mode) |  | [✅](../../results/xterm-102/dec-vt220.card.md#dec-vt100-cursor-cup-honours-origin-mode) | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt100-cursor-cup-honours-origin-mode) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-cursor-cup-honours-origin-mode) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt100-cursor-cup-honours-origin-mode) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt100-cursor-cup-honours-origin-mode) | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-cursor-cup-honours-origin-mode) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-cursor-cup-honours-origin-mode) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-cursor-cup-honours-origin-mode) | [✅](../../results/xterm-525/dec-vt220.card.md#dec-vt100-cursor-cup-honours-origin-mode) |
| [Moving the cursor up stops at the top of the scrolling region](../dec-vt100/cursor/cuu-stops-at-top-margin/README.md) <sub>`dec-vt100/cursor/cuu-stops-at-top-margin`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-cursor-cuu-stops-at-top-margin) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt100-cursor-cuu-stops-at-top-margin) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-cursor-cuu-stops-at-top-margin) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-cursor-cuu-stops-at-top-margin) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-cursor-cuu-stops-at-top-margin) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-cursor-cuu-stops-at-top-margin) |  |
| [Moving the cursor down stops at the bottom of the scrolling region](../dec-vt100/cursor/cud-stops-at-bottom-margin/README.md) <sub>`dec-vt100/cursor/cud-stops-at-bottom-margin`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-cursor-cud-stops-at-bottom-margin) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt100-cursor-cud-stops-at-bottom-margin) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-cursor-cud-stops-at-bottom-margin) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-cursor-cud-stops-at-bottom-margin) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-cursor-cud-stops-at-bottom-margin) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-cursor-cud-stops-at-bottom-margin) |  |
| [Moving the cursor right stops at the right edge](../dec-vt100/cursor/cuf-stops-at-right-margin/README.md) <sub>`dec-vt100/cursor/cuf-stops-at-right-margin`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-cursor-cuf-stops-at-right-margin) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt100-cursor-cuf-stops-at-right-margin) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-cursor-cuf-stops-at-right-margin) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-cursor-cuf-stops-at-right-margin) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-cursor-cuf-stops-at-right-margin) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-cursor-cuf-stops-at-right-margin) |  |
| [Moving the cursor left stops at the left edge](../dec-vt100/cursor/cub-stops-at-left-margin/README.md) <sub>`dec-vt100/cursor/cub-stops-at-left-margin`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-cursor-cub-stops-at-left-margin) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt100-cursor-cub-stops-at-left-margin) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-cursor-cub-stops-at-left-margin) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-cursor-cub-stops-at-left-margin) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-cursor-cub-stops-at-left-margin) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-cursor-cub-stops-at-left-margin) |  |
| [A cursor move of zero steps moves one step](../dec-vt100/cursor/cursor-moves-treat-zero-as-one/README.md) <sub>`dec-vt100/cursor/cursor-moves-treat-zero-as-one`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-cursor-cursor-moves-treat-zero-as-one) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt100-cursor-cursor-moves-treat-zero-as-one) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-cursor-cursor-moves-treat-zero-as-one) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-cursor-cursor-moves-treat-zero-as-one) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-cursor-cursor-moves-treat-zero-as-one) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-cursor-cursor-moves-treat-zero-as-one) |  |
| [Moving the cursor never scrolls the screen](../dec-vt100/cursor/cursor-moves-never-scroll/README.md) <sub>`dec-vt100/cursor/cursor-moves-never-scroll`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-cursor-cursor-moves-never-scroll) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt100-cursor-cursor-moves-never-scroll) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-cursor-cursor-moves-never-scroll) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-cursor-cursor-moves-never-scroll) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-cursor-cursor-moves-never-scroll) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-cursor-cursor-moves-never-scroll) |  |
| [Backspace in the first column stays put](../dec-vt100/cursor/bs-stops-at-left-margin/README.md) <sub>`dec-vt100/cursor/bs-stops-at-left-margin`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-cursor-bs-stops-at-left-margin) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt100-cursor-bs-stops-at-left-margin) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-cursor-bs-stops-at-left-margin) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-cursor-bs-stops-at-left-margin) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-cursor-bs-stops-at-left-margin) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-cursor-bs-stops-at-left-margin) |  |
| [Vertical tab and form feed act as a line feed](../dec-vt100/cursor/vt-and-ff-act-as-line-feed/README.md) <sub>`dec-vt100/cursor/vt-and-ff-act-as-line-feed`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-cursor-vt-and-ff-act-as-line-feed) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt100-cursor-vt-and-ff-act-as-line-feed) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-cursor-vt-and-ff-act-as-line-feed) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-cursor-vt-and-ff-act-as-line-feed) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-cursor-vt-and-ff-act-as-line-feed) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-cursor-vt-and-ff-act-as-line-feed) |  |
| [Saving and restoring the cursor position](../dec-vt100/cursor/decsc-saves-cursor-position/README.md) <sub>`dec-vt100/cursor/decsc-saves-cursor-position`</sub> | [✅](../../results/alacritty/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-cursor-position) | [✅](../../results/common-term/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-cursor-position) | [✅](../../results/contour/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-cursor-position) | [✅](../../results/foot/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-cursor-position) | [✅](../../results/ghostty/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-cursor-position) | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-cursor-position) | [✅](../../results/kitty/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-cursor-position) | [✅](../../results/rio/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-cursor-position) | [✅](../../results/st/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-cursor-position) | [✅](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-cursor-position) | [✅](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-cursor-position) | [✅](../../results/urxvt/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-cursor-position) | [✅](../../results/wezterm/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-cursor-position) | [✅](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-cursor-position) |  | [✅](../../results/xterm-102/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-cursor-position) | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-cursor-position) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-cursor-position) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-cursor-position) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-cursor-position) | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-cursor-position) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-cursor-position) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-cursor-position) | [✅](../../results/xterm-525/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-cursor-position) |
| [Saving and restoring the text style](../dec-vt100/cursor/decsc-saves-graphic-rendition/README.md) <sub>`dec-vt100/cursor/decsc-saves-graphic-rendition`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-graphic-rendition) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-graphic-rendition) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-graphic-rendition) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-graphic-rendition) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-graphic-rendition) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-graphic-rendition) |  |
| [Saving and restoring the character set](../dec-vt100/cursor/decsc-saves-character-set/README.md) <sub>`dec-vt100/cursor/decsc-saves-character-set`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-character-set) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-character-set) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-character-set) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-character-set) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-character-set) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-character-set) |  |
| [Saving and restoring origin mode](../dec-vt100/cursor/decsc-saves-origin-mode/README.md) <sub>`dec-vt100/cursor/decsc-saves-origin-mode`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-origin-mode) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-origin-mode) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-origin-mode) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-origin-mode) | [❔ not every required step measured](../../results/xterm-420/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-origin-mode) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-cursor-decsc-saves-origin-mode) |  |
| [Erasing part of the screen leaves the cursor where it is](../dec-vt100/erase/ed-leaves-cursor-in-place/README.md) <sub>`dec-vt100/erase/ed-leaves-cursor-in-place`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-erase-ed-leaves-cursor-in-place) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt100-erase-ed-leaves-cursor-in-place) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-erase-ed-leaves-cursor-in-place) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-erase-ed-leaves-cursor-in-place) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-erase-ed-leaves-cursor-in-place) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-erase-ed-leaves-cursor-in-place) |  |
| [Clearing the whole screen does not move the cursor](../dec-vt100/erase/ed-two-leaves-cursor-in-place/README.md) <sub>`dec-vt100/erase/ed-two-leaves-cursor-in-place`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-erase-ed-two-leaves-cursor-in-place) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt100-erase-ed-two-leaves-cursor-in-place) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-erase-ed-two-leaves-cursor-in-place) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-erase-ed-two-leaves-cursor-in-place) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-erase-ed-two-leaves-cursor-in-place) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-erase-ed-two-leaves-cursor-in-place) |  |
| [Erasing part of a line leaves the cursor where it is](../dec-vt100/erase/el-leaves-cursor-in-place/README.md) <sub>`dec-vt100/erase/el-leaves-cursor-in-place`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-erase-el-leaves-cursor-in-place) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt100-erase-el-leaves-cursor-in-place) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-erase-el-leaves-cursor-in-place) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-erase-el-leaves-cursor-in-place) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-erase-el-leaves-cursor-in-place) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-erase-el-leaves-cursor-in-place) |  |
| [Arrow keys switch their reports](../dec-vt100/keyboard/decckm-selects-cursor-encoding/README.md) <sub>`dec-vt100/keyboard/decckm-selects-cursor-encoding`</sub> |  |  |  |  | [‡](../../results/ghostty/dec-vt220.card.md) | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-keyboard-decckm-selects-cursor-encoding) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [The keypad can send application reports](../dec-vt100/keyboard/deckpam-selects-application-keypad/README.md) <sub>`dec-vt100/keyboard/deckpam-selects-application-keypad`</sub> |  |  |  |  | [‡](../../results/ghostty/dec-vt220.card.md) | [❌](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-keyboard-deckpam-selects-application-keypad) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [The keypad returns to numbers](../dec-vt100/keyboard/deckpnm-restores-numeric-keypad/README.md) <sub>`dec-vt100/keyboard/deckpnm-restores-numeric-keypad`</sub> |  |  |  |  | [‡](../../results/ghostty/dec-vt220.card.md) | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-keyboard-deckpnm-restores-numeric-keypad) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Double-width lines hold half as many characters](../dec-vt100/lines/decdwl-halves-line-width/README.md) <sub>`dec-vt100/lines/decdwl-halves-line-width`</sub> |  |  |  |  |  | [❌](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-lines-decdwl-halves-line-width) |  |  |  |  |  |  |  |  |  |  | [❌](../../results/xterm-220/dec-vt220.card.md#dec-vt100-lines-decdwl-halves-line-width) | [❌](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-lines-decdwl-halves-line-width) |  |  | [❌](../../results/xterm-320/dec-vt220.card.md#dec-vt100-lines-decdwl-halves-line-width) | [❌](../../results/xterm-420/dec-vt220.card.md#dec-vt100-lines-decdwl-halves-line-width) | [❌](../../results/xterm-520/dec-vt220.card.md#dec-vt100-lines-decdwl-halves-line-width) |  |
| [Double-height lines hold half as many characters](../dec-vt100/lines/decdhl-halves-line-width/README.md) <sub>`dec-vt100/lines/decdhl-halves-line-width`</sub> |  |  |  |  |  | [❌](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-lines-decdhl-halves-line-width) |  |  |  |  |  |  |  |  |  |  | [❌](../../results/xterm-220/dec-vt220.card.md#dec-vt100-lines-decdhl-halves-line-width) | [❌](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-lines-decdhl-halves-line-width) |  |  | [❌](../../results/xterm-320/dec-vt220.card.md#dec-vt100-lines-decdhl-halves-line-width) | [❌](../../results/xterm-420/dec-vt220.card.md#dec-vt100-lines-decdhl-halves-line-width) | [❌](../../results/xterm-520/dec-vt220.card.md#dec-vt100-lines-decdhl-halves-line-width) |  |
| [Clearing the screen makes wide lines normal again](../dec-vt100/lines/erase-restores-single-width/README.md) <sub>`dec-vt100/lines/erase-restores-single-width`</sub> |  |  |  |  |  | [❔ blocked by another check](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-lines-erase-restores-single-width) |  |  |  |  |  |  |  |  |  |  | [❔ blocked by another check](../../results/xterm-220/dec-vt220.card.md#dec-vt100-lines-erase-restores-single-width) | [❔ blocked by another check](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-lines-erase-restores-single-width) |  |  | [❔ blocked by another check](../../results/xterm-320/dec-vt220.card.md#dec-vt100-lines-erase-restores-single-width) | [❔ blocked by another check](../../results/xterm-420/dec-vt220.card.md#dec-vt100-lines-erase-restores-single-width) | [❔ blocked by another check](../../results/xterm-520/dec-vt220.card.md#dec-vt100-lines-erase-restores-single-width) |  |
| [Switching between 80 and 132 columns](../dec-vt100/modes/deccolm-selects-column-count/README.md) <sub>`dec-vt100/modes/deccolm-selects-column-count`</sub> |  |  |  |  |  | [❌](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-modes-deccolm-selects-column-count) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt100-modes-deccolm-selects-column-count) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-modes-deccolm-selects-column-count) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-modes-deccolm-selects-column-count) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-modes-deccolm-selects-column-count) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-modes-deccolm-selects-column-count) |  |
| [Switching the line width clears the screen](../dec-vt100/modes/deccolm-clears-screen-and-homes/README.md) <sub>`dec-vt100/modes/deccolm-clears-screen-and-homes`</sub> |  |  |  |  |  | [❔ blocked by another check](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-modes-deccolm-clears-screen-and-homes) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt100-modes-deccolm-clears-screen-and-homes) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-modes-deccolm-clears-screen-and-homes) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-modes-deccolm-clears-screen-and-homes) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-modes-deccolm-clears-screen-and-homes) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-modes-deccolm-clears-screen-and-homes) |  |
| [New-line mode also applies to vertical tab and form feed](../dec-vt100/modes/lnm-applies-to-vt-and-ff/README.md) <sub>`dec-vt100/modes/lnm-applies-to-vt-and-ff`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-modes-lnm-applies-to-vt-and-ff) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt100-modes-lnm-applies-to-vt-and-ff) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-modes-lnm-applies-to-vt-and-ff) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-modes-lnm-applies-to-vt-and-ff) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-modes-lnm-applies-to-vt-and-ff) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-modes-lnm-applies-to-vt-and-ff) |  |
| [Switching the whole screen to dark-on-light](../dec-vt100/modes/decscnm-is-a-mode/README.md) <sub>`dec-vt100/modes/decscnm-is-a-mode`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-modes-decscnm-is-a-mode) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt100-modes-decscnm-is-a-mode) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-modes-decscnm-is-a-mode) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-modes-decscnm-is-a-mode) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-modes-decscnm-is-a-mode) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-modes-decscnm-is-a-mode) |  |
| [Switching to the older VT52 command set](../dec-vt100/modes/decanm-reset-enters-vt52-mode/README.md) <sub>`dec-vt100/modes/decanm-reset-enters-vt52-mode`</sub> |  |  |  |  |  | [❌](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-modes-decanm-reset-enters-vt52-mode) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt100-modes-decanm-reset-enters-vt52-mode) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-modes-decanm-reset-enters-vt52-mode) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-modes-decanm-reset-enters-vt52-mode) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-modes-decanm-reset-enters-vt52-mode) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-modes-decanm-reset-enters-vt52-mode) |  |
| [Reversing the screen colours](../dec-vt100/rendering/decscnm-reverses-screen/README.md) <sub>`dec-vt100/rendering/decscnm-reverses-screen`</sub> |  |  |  |  |  | [❔ cannot be checked here](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-rendering-decscnm-reverses-screen) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt100-rendering-decscnm-reverses-screen) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-rendering-decscnm-reverses-screen) |  |  |  | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-rendering-decscnm-reverses-screen) |  |  |
| [A line of wider letters](../dec-vt100/rendering/decdwl-doubles-glyph-width/README.md) <sub>`dec-vt100/rendering/decdwl-doubles-glyph-width`</sub> |  |  |  |  |  | [❔ not checked yet](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-rendering-decdwl-doubles-glyph-width) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt100-rendering-decdwl-doubles-glyph-width) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-rendering-decdwl-doubles-glyph-width) |  |  |  | [❔ not every required step measured](../../results/xterm-420/dec-vt220.card.md#dec-vt100-rendering-decdwl-doubles-glyph-width) |  |  |
| [Two rows make one tall line](../dec-vt100/rendering/decdhl-draws-two-halves/README.md) <sub>`dec-vt100/rendering/decdhl-draws-two-halves`</sub> |  |  |  |  |  | [❔ not checked yet](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-rendering-decdhl-draws-two-halves) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt100-rendering-decdhl-draws-two-halves) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-rendering-decdhl-draws-two-halves) |  |  |  | [❔ not every required step measured](../../results/xterm-420/dec-vt220.card.md#dec-vt100-rendering-decdhl-draws-two-halves) |  |  |
| [A wide line drawn at normal width again](../dec-vt100/rendering/decswl-draws-single-width-again/README.md) <sub>`dec-vt100/rendering/decswl-draws-single-width-again`</sub> |  |  |  |  |  | [❔ not checked yet](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-rendering-decswl-draws-single-width-again) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [An erased wide line drawn at normal width again](../dec-vt100/rendering/erase-draws-single-width-again/README.md) <sub>`dec-vt100/rendering/erase-draws-single-width-again`</sub> |  |  |  |  |  | [❔ not checked yet](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-rendering-erase-draws-single-width-again) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Cursor reports inside a scrolling region (origin mode)](../dec-vt100/reports/cpr-honours-origin-mode/README.md) <sub>`dec-vt100/reports/cpr-honours-origin-mode`</sub> | [❌](../../results/alacritty/dec-vt220.card.md#dec-vt100-reports-cpr-honours-origin-mode) | [✅](../../results/common-term/dec-vt220.card.md#dec-vt100-reports-cpr-honours-origin-mode) | [❌](../../results/contour/dec-vt220.card.md#dec-vt100-reports-cpr-honours-origin-mode) | [✅](../../results/foot/dec-vt220.card.md#dec-vt100-reports-cpr-honours-origin-mode) | [✅](../../results/ghostty/dec-vt220.card.md#dec-vt100-reports-cpr-honours-origin-mode) | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-reports-cpr-honours-origin-mode) | [✅](../../results/kitty/dec-vt220.card.md#dec-vt100-reports-cpr-honours-origin-mode) | [❌](../../results/rio/dec-vt220.card.md#dec-vt100-reports-cpr-honours-origin-mode) | [❌](../../results/st/dec-vt220.card.md#dec-vt100-reports-cpr-honours-origin-mode) | [✅](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt100-reports-cpr-honours-origin-mode) | [❌](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt100-reports-cpr-honours-origin-mode) | [❌](../../results/urxvt/dec-vt220.card.md#dec-vt100-reports-cpr-honours-origin-mode) | [✅](../../results/wezterm/dec-vt220.card.md#dec-vt100-reports-cpr-honours-origin-mode) | [✅](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt100-reports-cpr-honours-origin-mode) |  | [✅](../../results/xterm-102/dec-vt220.card.md#dec-vt100-reports-cpr-honours-origin-mode) | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt100-reports-cpr-honours-origin-mode) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-reports-cpr-honours-origin-mode) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt100-reports-cpr-honours-origin-mode) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt100-reports-cpr-honours-origin-mode) | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-reports-cpr-honours-origin-mode) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-reports-cpr-honours-origin-mode) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-reports-cpr-honours-origin-mode) | [✅](../../results/xterm-525/dec-vt220.card.md#dec-vt100-reports-cpr-honours-origin-mode) |
| [Identifying as a VT220](../dec-vt100/reports/da1-vt100-parameters/README.md) <sub>`dec-vt100/reports/da1-vt100-parameters`</sub> | [❌](../../results/alacritty/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters) | [❌](../../results/common-term/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters) | [❌](../../results/contour/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters) | [✅](../../results/foot/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters) | [✅](../../results/ghostty/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters) | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters) | [✅](../../results/kitty/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters) | [✅](../../results/rio/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters) | [❌](../../results/st/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters) |  | [❌](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters) | [❌](../../results/urxvt/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters) | [❌](../../results/wezterm/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters) | [❌](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters) | [❌](../../results/xterm/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters) |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters) | [➖](../../results/xterm-320/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters) | [➖](../../results/xterm-420/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters) | [➖](../../results/xterm-520/dec-vt220.card.md#dec-vt100-reports-da1-vt100-parameters) |  |
| [How long a full reset keeps the terminal from answering](../dec-vt100/reset/ris-reply-timing/README.md) <sub>`dec-vt100/reset/ris-reply-timing`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-reset-ris-reply-timing) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [A full reset removes the scrolling region](../dec-vt100/reset/ris-resets-margins-and-origin-mode/README.md) <sub>`dec-vt100/reset/ris-resets-margins-and-origin-mode`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-reset-ris-resets-margins-and-origin-mode) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt100-reset-ris-resets-margins-and-origin-mode) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-reset-ris-resets-margins-and-origin-mode) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-reset-ris-resets-margins-and-origin-mode) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-reset-ris-resets-margins-and-origin-mode) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-reset-ris-resets-margins-and-origin-mode) |  |
| [The screen-alignment test pattern](../dec-vt100/reset/decaln-fills-screen-with-e/README.md) <sub>`dec-vt100/reset/decaln-fills-screen-with-e`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-reset-decaln-fills-screen-with-e) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt100-reset-decaln-fills-screen-with-e) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-reset-decaln-fills-screen-with-e) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-reset-decaln-fills-screen-with-e) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-reset-decaln-fills-screen-with-e) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-reset-decaln-fills-screen-with-e) |  |
| [The test pattern also removes the scrolling region](../dec-vt100/reset/decaln-resets-margins-and-origin-mode/README.md) <sub>`dec-vt100/reset/decaln-resets-margins-and-origin-mode`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-reset-decaln-resets-margins-and-origin-mode) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt100-reset-decaln-resets-margins-and-origin-mode) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-reset-decaln-resets-margins-and-origin-mode) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-reset-decaln-resets-margins-and-origin-mode) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-reset-decaln-resets-margins-and-origin-mode) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-reset-decaln-resets-margins-and-origin-mode) |  |
| [Setting a scrolling region sends the cursor home](../dec-vt100/scroll/decstbm-homes-cursor/README.md) <sub>`dec-vt100/scroll/decstbm-homes-cursor`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-scroll-decstbm-homes-cursor) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt100-scroll-decstbm-homes-cursor) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-scroll-decstbm-homes-cursor) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-scroll-decstbm-homes-cursor) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-scroll-decstbm-homes-cursor) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-scroll-decstbm-homes-cursor) |  |
| [Setting a scrolling region with origin mode on sends the cursor to the top of the region](../dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode/README.md) <sub>`dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode) |  |
| [A scrolling region must be at least two rows](../dec-vt100/scroll/decstbm-rejects-single-line-region/README.md) <sub>`dec-vt100/scroll/decstbm-rejects-single-line-region`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-scroll-decstbm-rejects-single-line-region) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt100-scroll-decstbm-rejects-single-line-region) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-scroll-decstbm-rejects-single-line-region) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-scroll-decstbm-rejects-single-line-region) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-scroll-decstbm-rejects-single-line-region) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-scroll-decstbm-rejects-single-line-region) |  |
| [Leaving out the region's limits means the whole screen](../dec-vt100/scroll/decstbm-defaults-to-full-screen/README.md) <sub>`dec-vt100/scroll/decstbm-defaults-to-full-screen`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-scroll-decstbm-defaults-to-full-screen) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt100-scroll-decstbm-defaults-to-full-screen) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-scroll-decstbm-defaults-to-full-screen) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-scroll-decstbm-defaults-to-full-screen) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-scroll-decstbm-defaults-to-full-screen) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-scroll-decstbm-defaults-to-full-screen) |  |
| [Index: moving down one row](../dec-vt100/scroll/ind-moves-down-one-line/README.md) <sub>`dec-vt100/scroll/ind-moves-down-one-line`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-scroll-ind-moves-down-one-line) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt100-scroll-ind-moves-down-one-line) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-scroll-ind-moves-down-one-line) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-scroll-ind-moves-down-one-line) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-scroll-ind-moves-down-one-line) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-scroll-ind-moves-down-one-line) |  |
| [Moving down at the bottom of the region keeps the cursor there](../dec-vt100/scroll/ind-stays-on-bottom-margin/README.md) <sub>`dec-vt100/scroll/ind-stays-on-bottom-margin`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-scroll-ind-stays-on-bottom-margin) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt100-scroll-ind-stays-on-bottom-margin) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-scroll-ind-stays-on-bottom-margin) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-scroll-ind-stays-on-bottom-margin) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-scroll-ind-stays-on-bottom-margin) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-scroll-ind-stays-on-bottom-margin) |  |
| [Scrolling up moves only the rows of the scrolling region](../dec-vt100/scroll/ind-scrolls-only-the-region/README.md) <sub>`dec-vt100/scroll/ind-scrolls-only-the-region`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-scroll-ind-scrolls-only-the-region) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt100-scroll-ind-scrolls-only-the-region) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-scroll-ind-scrolls-only-the-region) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-scroll-ind-scrolls-only-the-region) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-scroll-ind-scrolls-only-the-region) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-scroll-ind-scrolls-only-the-region) |  |
| [Moving up at the top of the region keeps the cursor there](../dec-vt100/scroll/ri-stays-on-top-margin/README.md) <sub>`dec-vt100/scroll/ri-stays-on-top-margin`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-scroll-ri-stays-on-top-margin) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt100-scroll-ri-stays-on-top-margin) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-scroll-ri-stays-on-top-margin) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-scroll-ri-stays-on-top-margin) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-scroll-ri-stays-on-top-margin) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-scroll-ri-stays-on-top-margin) |  |
| [Scrolling down moves only the rows of the scrolling region](../dec-vt100/scroll/ri-scrolls-only-the-region/README.md) <sub>`dec-vt100/scroll/ri-scrolls-only-the-region`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-scroll-ri-scrolls-only-the-region) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt100-scroll-ri-scrolls-only-the-region) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-scroll-ri-scrolls-only-the-region) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-scroll-ri-scrolls-only-the-region) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-scroll-ri-scrolls-only-the-region) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-scroll-ri-scrolls-only-the-region) |  |
| [Outside the scrolling region nothing scrolls](../dec-vt100/scroll/index-outside-region-never-scrolls/README.md) <sub>`dec-vt100/scroll/index-outside-region-never-scrolls`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-scroll-index-outside-region-never-scrolls) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt100-scroll-index-outside-region-never-scrolls) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-scroll-index-outside-region-never-scrolls) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-scroll-index-outside-region-never-scrolls) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-scroll-index-outside-region-never-scrolls) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-scroll-index-outside-region-never-scrolls) |  |
| [Text styles add up](../dec-vt100/sgr/sgr-attributes-combine/README.md) <sub>`dec-vt100/sgr/sgr-attributes-combine`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-sgr-sgr-attributes-combine) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt100-sgr-sgr-attributes-combine) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-sgr-sgr-attributes-combine) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-sgr-sgr-attributes-combine) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-sgr-sgr-attributes-combine) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-sgr-sgr-attributes-combine) |  |
| [A text style stays on when the cursor moves](../dec-vt100/sgr/sgr-persists-across-cursor-moves/README.md) <sub>`dec-vt100/sgr/sgr-persists-across-cursor-moves`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-sgr-sgr-persists-across-cursor-moves) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt100-sgr-sgr-persists-across-cursor-moves) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-sgr-sgr-persists-across-cursor-moves) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-sgr-sgr-persists-across-cursor-moves) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-sgr-sgr-persists-across-cursor-moves) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-sgr-sgr-persists-across-cursor-moves) |  |
| [Erasing leaves plain blanks, whatever the style](../dec-vt100/sgr/erase-leaves-cells-unattributed/README.md) <sub>`dec-vt100/sgr/erase-leaves-cells-unattributed`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-sgr-erase-leaves-cells-unattributed) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt100-sgr-erase-leaves-cells-unattributed) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-sgr-erase-leaves-cells-unattributed) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-sgr-erase-leaves-cells-unattributed) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-sgr-erase-leaves-cells-unattributed) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-sgr-erase-leaves-cells-unattributed) |  |
| [A tab past the last tab stop stops at the right edge](../dec-vt100/tabs/ht-stops-at-last-column/README.md) <sub>`dec-vt100/tabs/ht-stops-at-last-column`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-tabs-ht-stops-at-last-column) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt100-tabs-ht-stops-at-last-column) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-tabs-ht-stops-at-last-column) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-tabs-ht-stops-at-last-column) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-tabs-ht-stops-at-last-column) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-tabs-ht-stops-at-last-column) |  |
| [Writing in the last column waits before wrapping](../dec-vt100/wrap/decawm-pending-wrap/README.md) <sub>`dec-vt100/wrap/decawm-pending-wrap`</sub> | [✅](../../results/alacritty/dec-vt220.card.md#dec-vt100-wrap-decawm-pending-wrap) | [✅](../../results/common-term/dec-vt220.card.md#dec-vt100-wrap-decawm-pending-wrap) | [✅](../../results/contour/dec-vt220.card.md#dec-vt100-wrap-decawm-pending-wrap) | [✅](../../results/foot/dec-vt220.card.md#dec-vt100-wrap-decawm-pending-wrap) | [✅](../../results/ghostty/dec-vt220.card.md#dec-vt100-wrap-decawm-pending-wrap) | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-wrap-decawm-pending-wrap) | [❌](../../results/kitty/dec-vt220.card.md#dec-vt100-wrap-decawm-pending-wrap) | [✅](../../results/rio/dec-vt220.card.md#dec-vt100-wrap-decawm-pending-wrap) | [✅](../../results/st/dec-vt220.card.md#dec-vt100-wrap-decawm-pending-wrap) | [✅](../../results/terminal-simulator-vt100/dec-vt220.card.md#dec-vt100-wrap-decawm-pending-wrap) | [❌](../../results/tmux-in-xterm/dec-vt220.card.md#dec-vt100-wrap-decawm-pending-wrap) | [✅](../../results/urxvt/dec-vt220.card.md#dec-vt100-wrap-decawm-pending-wrap) | [✅](../../results/wezterm/dec-vt220.card.md#dec-vt100-wrap-decawm-pending-wrap) | [✅](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#dec-vt100-wrap-decawm-pending-wrap) |  | [✅](../../results/xterm-102/dec-vt220.card.md#dec-vt100-wrap-decawm-pending-wrap) | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt100-wrap-decawm-pending-wrap) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-wrap-decawm-pending-wrap) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#dec-vt100-wrap-decawm-pending-wrap) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#dec-vt100-wrap-decawm-pending-wrap) | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-wrap-decawm-pending-wrap) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-wrap-decawm-pending-wrap) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-wrap-decawm-pending-wrap) | [✅](../../results/xterm-525/dec-vt220.card.md#dec-vt100-wrap-decawm-pending-wrap) |
| [Moving the cursor away cancels a waiting wrap](../dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion/README.md) <sub>`dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion) |  |
| [Changing the text style keeps a waiting wrap](../dec-vt100/wrap/pending-wrap-survives-sgr/README.md) <sub>`dec-vt100/wrap/pending-wrap-survives-sgr`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-wrap-pending-wrap-survives-sgr) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt100-wrap-pending-wrap-survives-sgr) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-wrap-pending-wrap-survives-sgr) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-wrap-pending-wrap-survives-sgr) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-wrap-pending-wrap-survives-sgr) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-wrap-pending-wrap-survives-sgr) |  |
| [With wrapping off, the last column is overwritten](../dec-vt100/wrap/decawm-reset-overwrites-last-column/README.md) <sub>`dec-vt100/wrap/decawm-reset-overwrites-last-column`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-wrap-decawm-reset-overwrites-last-column) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt100-wrap-decawm-reset-overwrites-last-column) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt100-wrap-decawm-reset-overwrites-last-column) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt100-wrap-decawm-reset-overwrites-last-column) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt100-wrap-decawm-reset-overwrites-last-column) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt100-wrap-decawm-reset-overwrites-last-column) |  |
| [Moving back one character](../ecma-48/controls/bs-moves-back-one-position/README.md) <sub>`ecma-48/controls/bs-moves-back-one-position`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-controls-bs-moves-back-one-position) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-controls-bs-moves-back-one-position) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-controls-bs-moves-back-one-position) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-controls-bs-moves-back-one-position) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-controls-bs-moves-back-one-position) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-controls-bs-moves-back-one-position) |  |
| [Returning to the start of a line](../ecma-48/controls/cr-moves-to-line-home/README.md) <sub>`ecma-48/controls/cr-moves-to-line-home`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-controls-cr-moves-to-line-home) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-controls-cr-moves-to-line-home) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-controls-cr-moves-to-line-home) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-controls-cr-moves-to-line-home) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-controls-cr-moves-to-line-home) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-controls-cr-moves-to-line-home) |  |
| [Moving down without returning left](../ecma-48/controls/lf-moves-to-following-line/README.md) <sub>`ecma-48/controls/lf-moves-to-following-line`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-controls-lf-moves-to-following-line) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-controls-lf-moves-to-following-line) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-controls-lf-moves-to-following-line) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-controls-lf-moves-to-following-line) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-controls-lf-moves-to-following-line) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-controls-lf-moves-to-following-line) |  |
| [Keeping the column during a vertical tab](../ecma-48/controls/vt-preserves-character-position/README.md) <sub>`ecma-48/controls/vt-preserves-character-position`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-controls-vt-preserves-character-position) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-controls-vt-preserves-character-position) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-controls-vt-preserves-character-position) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-controls-vt-preserves-character-position) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-controls-vt-preserves-character-position) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-controls-vt-preserves-character-position) |  |
| [Keeping the column during a form feed](../ecma-48/controls/ff-preserves-character-position/README.md) <sub>`ecma-48/controls/ff-preserves-character-position`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-controls-ff-preserves-character-position) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-controls-ff-preserves-character-position) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-controls-ff-preserves-character-position) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-controls-ff-preserves-character-position) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-controls-ff-preserves-character-position) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-controls-ff-preserves-character-position) |  |
| [Jumping the cursor to a row and column](../ecma-48/cursor/cup/README.md) <sub>`ecma-48/cursor/cup`</sub> | [✅](../../results/alacritty/dec-vt220.card.md#ecma-48-cursor-cup) | [✅](../../results/common-term/dec-vt220.card.md#ecma-48-cursor-cup) | [✅](../../results/contour/dec-vt220.card.md#ecma-48-cursor-cup) | [✅](../../results/foot/dec-vt220.card.md#ecma-48-cursor-cup) | [✅](../../results/ghostty/dec-vt220.card.md#ecma-48-cursor-cup) | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-cursor-cup) | [✅](../../results/kitty/dec-vt220.card.md#ecma-48-cursor-cup) | [✅](../../results/rio/dec-vt220.card.md#ecma-48-cursor-cup) | [✅](../../results/st/dec-vt220.card.md#ecma-48-cursor-cup) | [✅](../../results/terminal-simulator-vt100/dec-vt220.card.md#ecma-48-cursor-cup) | [✅](../../results/tmux-in-xterm/dec-vt220.card.md#ecma-48-cursor-cup) | [✅](../../results/urxvt/dec-vt220.card.md#ecma-48-cursor-cup) | [✅](../../results/wezterm/dec-vt220.card.md#ecma-48-cursor-cup) | [✅](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#ecma-48-cursor-cup) |  | [✅](../../results/xterm-102/dec-vt220.card.md#ecma-48-cursor-cup) | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-cursor-cup) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-cursor-cup) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#ecma-48-cursor-cup) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#ecma-48-cursor-cup) | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-cursor-cup) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-cursor-cup) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-cursor-cup) | [✅](../../results/xterm-525/dec-vt220.card.md#ecma-48-cursor-cup) |
| [Leaving out the row or column of a cursor jump](../ecma-48/cursor/cup-default-parameters/README.md) <sub>`ecma-48/cursor/cup-default-parameters`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-cursor-cup-default-parameters) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-cursor-cup-default-parameters) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-cursor-cup-default-parameters) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-cursor-cup-default-parameters) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-cursor-cup-default-parameters) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-cursor-cup-default-parameters) |  |
| [Moving the cursor up](../ecma-48/cursor/cuu-moves-cursor-up/README.md) <sub>`ecma-48/cursor/cuu-moves-cursor-up`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-cursor-cuu-moves-cursor-up) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-cursor-cuu-moves-cursor-up) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-cursor-cuu-moves-cursor-up) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-cursor-cuu-moves-cursor-up) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-cursor-cuu-moves-cursor-up) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-cursor-cuu-moves-cursor-up) |  |
| [Moving the cursor down](../ecma-48/cursor/cud-moves-cursor-down/README.md) <sub>`ecma-48/cursor/cud-moves-cursor-down`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-cursor-cud-moves-cursor-down) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-cursor-cud-moves-cursor-down) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-cursor-cud-moves-cursor-down) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-cursor-cud-moves-cursor-down) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-cursor-cud-moves-cursor-down) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-cursor-cud-moves-cursor-down) |  |
| [Moving the cursor right](../ecma-48/cursor/cuf-moves-cursor-right/README.md) <sub>`ecma-48/cursor/cuf-moves-cursor-right`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-cursor-cuf-moves-cursor-right) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-cursor-cuf-moves-cursor-right) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-cursor-cuf-moves-cursor-right) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-cursor-cuf-moves-cursor-right) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-cursor-cuf-moves-cursor-right) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-cursor-cuf-moves-cursor-right) |  |
| [Moving the cursor left](../ecma-48/cursor/cub-moves-cursor-left/README.md) <sub>`ecma-48/cursor/cub-moves-cursor-left`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-cursor-cub-moves-cursor-left) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-cursor-cub-moves-cursor-left) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-cursor-cub-moves-cursor-left) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-cursor-cub-moves-cursor-left) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-cursor-cub-moves-cursor-left) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-cursor-cub-moves-cursor-left) |  |
| [Jumping the cursor to a row and column (second form)](../ecma-48/cursor/hvp-moves-cursor-to-line-and-column/README.md) <sub>`ecma-48/cursor/hvp-moves-cursor-to-line-and-column`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-cursor-hvp-moves-cursor-to-line-and-column) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-cursor-hvp-moves-cursor-to-line-and-column) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-cursor-hvp-moves-cursor-to-line-and-column) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-cursor-hvp-moves-cursor-to-line-and-column) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-cursor-hvp-moves-cursor-to-line-and-column) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-cursor-hvp-moves-cursor-to-line-and-column) |  |
| [Opening a gap in a row](../ecma-48/edit/ich-inserts-blank-characters/README.md) <sub>`ecma-48/edit/ich-inserts-blank-characters`</sub> | [✅](../../results/alacritty/dec-vt220.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/common-term/dec-vt220.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/contour/dec-vt220.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/foot/dec-vt220.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/ghostty/dec-vt220.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/kitty/dec-vt220.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/rio/dec-vt220.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/st/dec-vt220.card.md#ecma-48-edit-ich-inserts-blank-characters) | [❌](../../results/terminal-simulator-vt100/dec-vt220.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/tmux-in-xterm/dec-vt220.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/urxvt/dec-vt220.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/wezterm/dec-vt220.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#ecma-48-edit-ich-inserts-blank-characters) |  | [✅](../../results/xterm-102/dec-vt220.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/xterm-525/dec-vt220.card.md#ecma-48-edit-ich-inserts-blank-characters) |
| [Deleting characters from a row](../ecma-48/edit/dch-deletes-characters/README.md) <sub>`ecma-48/edit/dch-deletes-characters`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-edit-dch-deletes-characters) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-edit-dch-deletes-characters) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-edit-dch-deletes-characters) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-edit-dch-deletes-characters) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-edit-dch-deletes-characters) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-edit-dch-deletes-characters) |  |
| [Inserting blank rows](../ecma-48/edit/il-inserts-blank-lines/README.md) <sub>`ecma-48/edit/il-inserts-blank-lines`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-edit-il-inserts-blank-lines) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-edit-il-inserts-blank-lines) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-edit-il-inserts-blank-lines) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-edit-il-inserts-blank-lines) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-edit-il-inserts-blank-lines) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-edit-il-inserts-blank-lines) |  |
| [Deleting rows](../ecma-48/edit/dl-deletes-lines/README.md) <sub>`ecma-48/edit/dl-deletes-lines`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-edit-dl-deletes-lines) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-edit-dl-deletes-lines) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-edit-dl-deletes-lines) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-edit-dl-deletes-lines) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-edit-dl-deletes-lines) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-edit-dl-deletes-lines) |  |
| [Typing in insert mode](../ecma-48/edit/irm-inserts-written-characters/README.md) <sub>`ecma-48/edit/irm-inserts-written-characters`</sub> | [✅](../../results/alacritty/dec-vt220.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/common-term/dec-vt220.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/contour/dec-vt220.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/foot/dec-vt220.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/ghostty/dec-vt220.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/kitty/dec-vt220.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/rio/dec-vt220.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/st/dec-vt220.card.md#ecma-48-edit-irm-inserts-written-characters) | [❌](../../results/terminal-simulator-vt100/dec-vt220.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/tmux-in-xterm/dec-vt220.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/urxvt/dec-vt220.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/wezterm/dec-vt220.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#ecma-48-edit-irm-inserts-written-characters) |  | [✅](../../results/xterm-102/dec-vt220.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/xterm-525/dec-vt220.card.md#ecma-48-edit-irm-inserts-written-characters) |
| [Erasing from the cursor to the end of the screen](../ecma-48/erase/ed-zero-erases-to-end-of-screen/README.md) <sub>`ecma-48/erase/ed-zero-erases-to-end-of-screen`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-erase-ed-zero-erases-to-end-of-screen) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-erase-ed-zero-erases-to-end-of-screen) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-erase-ed-zero-erases-to-end-of-screen) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-erase-ed-zero-erases-to-end-of-screen) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-erase-ed-zero-erases-to-end-of-screen) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-erase-ed-zero-erases-to-end-of-screen) |  |
| [Erasing from the top of the screen to the cursor](../ecma-48/erase/ed-one-erases-from-start-of-screen/README.md) <sub>`ecma-48/erase/ed-one-erases-from-start-of-screen`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-erase-ed-one-erases-from-start-of-screen) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-erase-ed-one-erases-from-start-of-screen) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-erase-ed-one-erases-from-start-of-screen) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-erase-ed-one-erases-from-start-of-screen) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-erase-ed-one-erases-from-start-of-screen) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-erase-ed-one-erases-from-start-of-screen) |  |
| [Clearing the whole screen](../ecma-48/erase/ed-two-erases-whole-screen/README.md) <sub>`ecma-48/erase/ed-two-erases-whole-screen`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-erase-ed-two-erases-whole-screen) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-erase-ed-two-erases-whole-screen) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-erase-ed-two-erases-whole-screen) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-erase-ed-two-erases-whole-screen) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-erase-ed-two-erases-whole-screen) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-erase-ed-two-erases-whole-screen) |  |
| [Erasing from the cursor to the end of the row](../ecma-48/erase/el-zero-erases-to-end-of-line/README.md) <sub>`ecma-48/erase/el-zero-erases-to-end-of-line`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-erase-el-zero-erases-to-end-of-line) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-erase-el-zero-erases-to-end-of-line) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-erase-el-zero-erases-to-end-of-line) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-erase-el-zero-erases-to-end-of-line) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-erase-el-zero-erases-to-end-of-line) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-erase-el-zero-erases-to-end-of-line) |  |
| [Erasing from the start of the row to the cursor](../ecma-48/erase/el-one-erases-from-start-of-line/README.md) <sub>`ecma-48/erase/el-one-erases-from-start-of-line`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-erase-el-one-erases-from-start-of-line) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-erase-el-one-erases-from-start-of-line) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-erase-el-one-erases-from-start-of-line) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-erase-el-one-erases-from-start-of-line) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-erase-el-one-erases-from-start-of-line) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-erase-el-one-erases-from-start-of-line) |  |
| [Erasing the whole row](../ecma-48/erase/el-two-erases-whole-line/README.md) <sub>`ecma-48/erase/el-two-erases-whole-line`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-erase-el-two-erases-whole-line) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-erase-el-two-erases-whole-line) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-erase-el-two-erases-whole-line) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-erase-el-two-erases-whole-line) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-erase-el-two-erases-whole-line) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-erase-el-two-erases-whole-line) |  |
| [Blanking out a few characters](../ecma-48/erase/ech-erases-characters-at-cursor/README.md) <sub>`ecma-48/erase/ech-erases-characters-at-cursor`</sub> | [✅](../../results/alacritty/dec-vt220.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/common-term/dec-vt220.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/contour/dec-vt220.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/foot/dec-vt220.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/ghostty/dec-vt220.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/kitty/dec-vt220.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/rio/dec-vt220.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/st/dec-vt220.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [❌](../../results/terminal-simulator-vt100/dec-vt220.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/tmux-in-xterm/dec-vt220.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/urxvt/dec-vt220.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/wezterm/dec-vt220.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#ecma-48-erase-ech-erases-characters-at-cursor) |  | [✅](../../results/xterm-102/dec-vt220.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/xterm-525/dec-vt220.card.md#ecma-48-erase-ech-erases-characters-at-cursor) |
| [Asking the terminal where the cursor is](../ecma-48/reports/cpr-reply/README.md) <sub>`ecma-48/reports/cpr-reply`</sub> | [✅](../../results/alacritty/dec-vt220.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/common-term/dec-vt220.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/contour/dec-vt220.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/foot/dec-vt220.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/ghostty/dec-vt220.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/kitty/dec-vt220.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/rio/dec-vt220.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/st/dec-vt220.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/terminal-simulator-vt100/dec-vt220.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/tmux-in-xterm/dec-vt220.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/urxvt/dec-vt220.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/wezterm/dec-vt220.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#ecma-48-reports-cpr-reply) |  | [✅](../../results/xterm-102/dec-vt220.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/xterm-525/dec-vt220.card.md#ecma-48-reports-cpr-reply) |
| [Asking the terminal what kind of device it is](../ecma-48/reports/da-request-answered/README.md) <sub>`ecma-48/reports/da-request-answered`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-reports-da-request-answered) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-reports-da-request-answered) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-reports-da-request-answered) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-reports-da-request-answered) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-reports-da-request-answered) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-reports-da-request-answered) |  |
| [Asking the terminal whether it is working](../ecma-48/reports/dsr-five-answered-with-status/README.md) <sub>`ecma-48/reports/dsr-five-answered-with-status`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-reports-dsr-five-answered-with-status) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-reports-dsr-five-answered-with-status) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-reports-dsr-five-answered-with-status) |  |
| [Going to the start of the next row in one step](../ecma-48/scroll/nel-moves-to-start-of-next-line/README.md) <sub>`ecma-48/scroll/nel-moves-to-start-of-next-line`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) |  |
| [Stepping the cursor up one row](../ecma-48/scroll/ri-moves-cursor-up-one-line/README.md) <sub>`ecma-48/scroll/ri-moves-cursor-up-one-line`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-scroll-ri-moves-cursor-up-one-line) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-scroll-ri-moves-cursor-up-one-line) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-scroll-ri-moves-cursor-up-one-line) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-scroll-ri-moves-cursor-up-one-line) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-scroll-ri-moves-cursor-up-one-line) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-scroll-ri-moves-cursor-up-one-line) |  |
| [Bold text](../ecma-48/sgr/sgr-one-selects-bold/README.md) <sub>`ecma-48/sgr/sgr-one-selects-bold`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-sgr-sgr-one-selects-bold) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-sgr-sgr-one-selects-bold) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-sgr-sgr-one-selects-bold) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-sgr-sgr-one-selects-bold) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-sgr-sgr-one-selects-bold) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-sgr-sgr-one-selects-bold) |  |
| [Underlined text](../ecma-48/sgr/sgr-four-selects-underline/README.md) <sub>`ecma-48/sgr/sgr-four-selects-underline`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-sgr-sgr-four-selects-underline) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-sgr-sgr-four-selects-underline) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-sgr-sgr-four-selects-underline) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-sgr-sgr-four-selects-underline) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-sgr-sgr-four-selects-underline) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-sgr-sgr-four-selects-underline) |  |
| [Blinking text](../ecma-48/sgr/sgr-five-selects-blink/README.md) <sub>`ecma-48/sgr/sgr-five-selects-blink`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-sgr-sgr-five-selects-blink) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-sgr-sgr-five-selects-blink) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-sgr-sgr-five-selects-blink) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-sgr-sgr-five-selects-blink) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-sgr-sgr-five-selects-blink) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-sgr-sgr-five-selects-blink) |  |
| [Reverse-video text](../ecma-48/sgr/sgr-seven-selects-negative-image/README.md) <sub>`ecma-48/sgr/sgr-seven-selects-negative-image`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-sgr-sgr-seven-selects-negative-image) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-sgr-sgr-seven-selects-negative-image) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-sgr-sgr-seven-selects-negative-image) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-sgr-sgr-seven-selects-negative-image) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-sgr-sgr-seven-selects-negative-image) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-sgr-sgr-seven-selects-negative-image) |  |
| [Switching all text styles off at once](../ecma-48/sgr/sgr-zero-cancels-all-renditions/README.md) <sub>`ecma-48/sgr/sgr-zero-cancels-all-renditions`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-sgr-sgr-zero-cancels-all-renditions) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-sgr-sgr-zero-cancels-all-renditions) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-sgr-sgr-zero-cancels-all-renditions) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-sgr-sgr-zero-cancels-all-renditions) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-sgr-sgr-zero-cancels-all-renditions) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-sgr-sgr-zero-cancels-all-renditions) |  |
| [Switching one text style off](../ecma-48/sgr/sgr-cancel-codes-clear-one-rendition/README.md) <sub>`ecma-48/sgr/sgr-cancel-codes-clear-one-rendition`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) |  |
| [Setting a tab stop](../ecma-48/tabs/hts-sets-tab-stop/README.md) <sub>`ecma-48/tabs/hts-sets-tab-stop`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-tabs-hts-sets-tab-stop) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-tabs-hts-sets-tab-stop) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-tabs-hts-sets-tab-stop) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-tabs-hts-sets-tab-stop) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-tabs-hts-sets-tab-stop) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-tabs-hts-sets-tab-stop) |  |
| [Removing one tab stop](../ecma-48/tabs/tbc-zero-clears-stop-at-cursor/README.md) <sub>`ecma-48/tabs/tbc-zero-clears-stop-at-cursor`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) |  |
| [Removing one tab stop with the short form](../ecma-48/tabs/tbc-no-parameter-means-zero/README.md) <sub>`ecma-48/tabs/tbc-no-parameter-means-zero`</sub> |  |  |  |  |  | [❌](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) |  |
| [Removing all tab stops](../ecma-48/tabs/tbc-three-clears-all-stops/README.md) <sub>`ecma-48/tabs/tbc-three-clears-all-stops`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-48-tabs-tbc-three-clears-all-stops) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-48-tabs-tbc-three-clears-all-stops) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-48-tabs-tbc-three-clears-all-stops) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-48-tabs-tbc-three-clears-all-stops) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-48-tabs-tbc-three-clears-all-stops) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-48-tabs-tbc-three-clears-all-stops) |  |
| [Switching the main character set](../ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md) <sub>`ecma-35/designation/scs-into-g0-takes-effect-at-once`</sub> | [✅](../../results/alacritty/dec-vt220.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/common-term/dec-vt220.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/contour/dec-vt220.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/foot/dec-vt220.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/ghostty/dec-vt220.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/kitty/dec-vt220.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/rio/dec-vt220.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/st/dec-vt220.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/terminal-simulator-vt100/dec-vt220.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/tmux-in-xterm/dec-vt220.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/urxvt/dec-vt220.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/wezterm/dec-vt220.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) |  | [✅](../../results/xterm-102/dec-vt220.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/xterm-525/dec-vt220.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) |
| [Loading the second character set does not switch to it](../ecma-35/designation/scs-into-g1-waits-for-shift-out/README.md) <sub>`ecma-35/designation/scs-into-g1-waits-for-shift-out`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-35-designation-scs-into-g1-waits-for-shift-out) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#ecma-35-designation-scs-into-g1-waits-for-shift-out) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-35-designation-scs-into-g1-waits-for-shift-out) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-35-designation-scs-into-g1-waits-for-shift-out) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-35-designation-scs-into-g1-waits-for-shift-out) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-35-designation-scs-into-g1-waits-for-shift-out) |  |
| [Flipping between the two character sets](../ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md) <sub>`ecma-35/designation/locking-shifts-invoke-g0-and-g1`</sub> | [✅](../../results/alacritty/dec-vt220.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/common-term/dec-vt220.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/contour/dec-vt220.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/foot/dec-vt220.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/ghostty/dec-vt220.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/kitty/dec-vt220.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/rio/dec-vt220.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/st/dec-vt220.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/terminal-simulator-vt100/dec-vt220.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/tmux-in-xterm/dec-vt220.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/urxvt/dec-vt220.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/wezterm/dec-vt220.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/wezterm-kitty-keyboard/dec-vt220.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) |  | [✅](../../results/xterm-102/dec-vt220.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/xterm-220/dec-vt220.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/xterm-220-nrcs/dec-vt220.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/xterm-220-udk/dec-vt220.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/xterm-525/dec-vt220.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) |
| [Switching sets does not forget what was loaded](../ecma-35/designation/designation-survives-locking-shifts/README.md) <sub>`ecma-35/designation/designation-survives-locking-shifts`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-35-designation-designation-survives-locking-shifts) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#ecma-35-designation-designation-survives-locking-shifts) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#ecma-35-designation-designation-survives-locking-shifts) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#ecma-35-designation-designation-survives-locking-shifts) | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-35-designation-designation-survives-locking-shifts) | [✅](../../results/xterm-520/dec-vt220.card.md#ecma-35-designation-designation-survives-locking-shifts) |  |
| [Using character slot G2 until switching back](../ecma-35/invocation/ls2-invokes-g2-until-shift-in/README.md) <sub>`ecma-35/invocation/ls2-invokes-g2-until-shift-in`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-35-invocation-ls2-invokes-g2-until-shift-in) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-35-invocation-ls2-invokes-g2-until-shift-in) |  |  |
| [Using character slot G2 for just one character](../ecma-35/invocation/ss2-invokes-g2-for-one-character/README.md) <sub>`ecma-35/invocation/ss2-invokes-g2-for-one-character`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-35-invocation-ss2-invokes-g2-for-one-character) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-35-invocation-ss2-invokes-g2-for-one-character) |  |  |
| [Using character slot G3 until switching back](../ecma-35/invocation/ls3-invokes-g3-until-shift-in/README.md) <sub>`ecma-35/invocation/ls3-invokes-g3-until-shift-in`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-35-invocation-ls3-invokes-g3-until-shift-in) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-35-invocation-ls3-invokes-g3-until-shift-in) |  |  |
| [Using character slot G3 for just one character](../ecma-35/invocation/ss3-invokes-g3-for-one-character/README.md) <sub>`ecma-35/invocation/ss3-invokes-g3-for-one-character`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/dec-vt220.card.md#ecma-35-invocation-ss3-invokes-g3-for-one-character) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-420/dec-vt220.card.md#ecma-35-invocation-ss3-invokes-g3-for-one-character) |  |  |
| [VT52 arrow commands move one step and stop at the edge](../dec-vt52/cursor/cursor-moves-stop-at-edges/README.md) <sub>`dec-vt52/cursor/cursor-moves-stop-at-edges`</sub> |  |  |  |  |  | [❌](../../results/ghostty-vt/dec-vt220.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) |  |
| [The VT52 home command](../dec-vt52/cursor/esc-h-homes-cursor/README.md) <sub>`dec-vt52/cursor/esc-h-homes-cursor`</sub> |  |  |  |  |  | [❌](../../results/ghostty-vt/dec-vt220.card.md#dec-vt52-cursor-esc-h-homes-cursor) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt52-cursor-esc-h-homes-cursor) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt52-cursor-esc-h-homes-cursor) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt52-cursor-esc-h-homes-cursor) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt52-cursor-esc-h-homes-cursor) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt52-cursor-esc-h-homes-cursor) |  |
| [The VT52 jump to a row and column](../dec-vt52/cursor/esc-y-addresses-line-and-column/README.md) <sub>`dec-vt52/cursor/esc-y-addresses-line-and-column`</sub> |  |  |  |  |  | [❌](../../results/ghostty-vt/dec-vt220.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) |  |
| [A VT52 jump past the edge keeps that coordinate](../dec-vt52/cursor/esc-y-ignores-out-of-range-values/README.md) <sub>`dec-vt52/cursor/esc-y-ignores-out-of-range-values`</sub> |  |  |  |  |  | [❔ blocked by another check](../../results/ghostty-vt/dec-vt220.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) |  |
| [The VT52 reverse line feed moves up a row](../dec-vt52/cursor/esc-i-moves-cursor-up/README.md) <sub>`dec-vt52/cursor/esc-i-moves-cursor-up`</sub> |  |  |  |  |  | [❌](../../results/ghostty-vt/dec-vt220.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) |  |  |  |  |  |  |  |  |  |  | [❔ not every required step measured](../../results/xterm-220/dec-vt220.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | [❔ not every required step measured](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) |  |
| [The VT52 erase to the end of the screen](../dec-vt52/erase/esc-j-erases-to-end-of-screen/README.md) <sub>`dec-vt52/erase/esc-j-erases-to-end-of-screen`</sub> |  |  |  |  |  | [❌](../../results/ghostty-vt/dec-vt220.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) |  |  |  | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) |  |  |
| [The VT52 erase to the end of the line](../dec-vt52/erase/esc-k-erases-to-end-of-line/README.md) <sub>`dec-vt52/erase/esc-k-erases-to-end-of-line`</sub> |  |  |  |  |  | [❌](../../results/ghostty-vt/dec-vt220.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) |  |  |  | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) |  |  |
| [Leaving VT52 mode](../dec-vt52/modes/esc-less-than-returns-to-ansi-mode/README.md) <sub>`dec-vt52/modes/esc-less-than-returns-to-ansi-mode`</sub> |  |  |  |  |  | [❔ blocked by another check](../../results/ghostty-vt/dec-vt220.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) |  |
| [Identifying VT52 compatibility mode](../dec-vt52/reports/esc-z-identifies-as-vt52/README.md) <sub>`dec-vt52/reports/esc-z-identifies-as-vt52`</sub> |  |  |  |  |  | [❌](../../results/ghostty-vt/dec-vt220.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) |  |
| [The VT52 reverse line feed scrolls back at the top](../dec-vt52/scroll/esc-i-at-top-scrolls-down/README.md) <sub>`dec-vt52/scroll/esc-i-at-top-scrolls-down`</sub> |  |  |  |  |  | [❌](../../results/ghostty-vt/dec-vt220.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) |  |  |  |  |  |  |  |  |  |  | [✅](../../results/xterm-220/dec-vt220.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) | [✅](../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) |  |  | [✅](../../results/xterm-320/dec-vt220.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) | [✅](../../results/xterm-420/dec-vt220.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) | [✅](../../results/xterm-520/dec-vt220.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) |  |
| gave a definite result | 34 of 164 | 39 of 164 | 36 of 164 | 37 of 164 | 39 of 164 | 144 of 163 | 37 of 164 | 35 of 164 | 32 of 164 | 31 of 164 | 34 of 164 | 34 of 164 | 37 of 164 | 37 of 164 | 2 of 164 | 38 of 164 | 113 of 163 | 114 of 164 | 43 of 164 | 42 of 164 | 138 of 162 | 151 of 162 | 132 of 162 | 41 of 164 |

See also: [the behaviours of DEC VT220 (DEC Level 2)](../README.md#dec-vt220) · [overview](../../README.md) · [test coverage](../coverage.md)

</details>
