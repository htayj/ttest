;; What programs use each behaviour for, shown beside its explanation on the
;; pages that compare terminals. Each form gives a common ID prefix and then
;; the rest of the ID with its text. (:in STANDARD) before the text marks the
;; version of a behaviour that a standard changes for itself.

(uses "dec-vt52/cursor/"
  ("cursor-moves-stop-at-edges" "A menu can move its highlight one row at a time and ignore extra key presses at the top or bottom without checking the row first.")
  ("esc-h-homes-cursor" "A program that repaints a whole page goes home first, then writes its lines in order from the top.")
  ("esc-y-addresses-line-and-column" "A data-entry form places each label and field directly, so only the characters that change have to cross a slow line.")
  ("esc-y-ignores-out-of-range-values" "Software written for the VT52 can send a coordinate that is out of range when it wants to change only the other one. An emulator that stops at the edge puts its text on the wrong row.")
  ("esc-i-moves-cursor-up" "An editor can step up a line with this one command and let the terminal scroll when it reaches the top."))

(uses "dec-vt52/erase/"
  ("esc-j-erases-to-end-of-screen" "A program that shows a shorter list than before clears what is left of the old one below it.")
  ("esc-k-erases-to-end-of-line" "A status line that changes from “Reading file” to “Done” needs the leftover letters removed."))

(uses "dec-vt52/"
  ("modes/esc-less-than-returns-to-ansi-mode" "A login session can run one old VT52 program and then return to an editor that sends ANSI commands.")
  ("reports/esc-z-identifies-as-vt52" "Software that supports several terminals asks this when it starts and chooses its command set from the answer.")
  ("scroll/esc-i-at-top-scrolls-down" "A file viewer can show the previous line by scrolling the page down and drawing one new row at the top."))

(uses "dec-vt100/charset/"
  ("special-graphics-draws-lines" "Installers, dialog boxes and file managers draw their frames this way, including on systems where Unicode text is not available.")
  ("scs-uk-set-shows-pound" "An invoice program on a 7-bit line could print prices in pounds by selecting this set, at the cost of the # sign."))

(uses "dec-vt100/cursor/"
  ("cup-clamps-to-screen" "The resize command and many programs on serial lines measure the screen by jumping far past its corner and asking for the position.")
  ("cup-zero-parameter-means-one" "A program that counts rows from 0 may send 0 for the first row. It still draws in the right place when the terminal reads 0 as 1.")
  ("cup-honours-origin-mode" "A program with a fixed header can address the area below it as row 1 onwards and reuse the same drawing code for any region.")
  ("cuu-stops-at-top-margin" "A program can move up by a large number to reach the first row of its region without knowing how far away it is.")
  ("cud-stops-at-bottom-margin" "A chat program can send the cursor to the last row of the message area while its input line below stays untouched.")
  ("cuf-stops-at-right-margin" "A prompt that shows the time on the right can move to the far edge and then step back by the length of the text.")
  ("cub-stops-at-left-margin" "A progress display can return to the first column by moving left further than the line is long.")
  ("cursor-moves-treat-zero-as-one" "Programs that calculate a distance sometimes send 0. Knowing that it moves one step tells their authors to skip the command when no move is wanted.")
  ("cursor-moves-never-scroll" "An editor can place the cursor on the bottom row and move down again without losing the top line of the file.")
  ("bs-stops-at-left-margin" "A line editor that erases a prompt can send a generous number of backspaces and still end up at the start of the same line.")
  ("vt-and-ff-act-as-line-feed" "Source files and reports that contain page breaks remain readable when they are shown on a screen.")
  ("decsc-saves-cursor-position" "A shell prompt can draw a clock in the corner and then return to the place where the user is typing.")
  ("decsc-saves-graphic-rendition" "A routine that updates a status bar can use its own style without changing the text the main program is writing.")
  ("decsc-saves-character-set" "A program drawing a frame can stop to write a title in ordinary letters and then carry on with the next line piece.")
  ("decsc-saves-origin-mode" "A status line update can address the whole screen for a moment and then return to a program working inside its region."))

(uses "dec-vt100/erase/"
  ("ed-leaves-cursor-in-place" "A pager can clear everything below its last line of text and write the prompt straight after it.")
  ("ed-two-leaves-cursor-in-place" "The clear command sends a separate move to the top-left corner. Programs that forget it work on one terminal and draw halfway down on another.")
  ("el-leaves-cursor-in-place" "A download display can clear the old figure and write the new one without another cursor move."))

(uses "dec-vt100/keyboard/"
  ("decckm-selects-cursor-encoding" "Full-screen programs often switch to application mode when they start. The arrow keys fail in them if the terminal keeps sending the other form.")
  ("deckpam-selects-application-keypad" "Editors and spreadsheets can give the keypad keys commands of their own while the digits on the main keyboard still type numbers.")
  ("deckpnm-restores-numeric-keypad" "A program that borrowed the keypad for commands hands it back on exit, so the user can type figures at the shell again."))

(uses "dec-vt100/lines/"
  ("decdwl-halves-line-width" "A program that centres a heading in wide letters has to work with 40 columns on an 80-column screen.")
  ("decdhl-halves-line-width" "Banner and login screens that use tall letters have to wrap and centre their text for the shorter line.")
  ("erase-restores-single-width" "A menu program can show a large title, clear the screen and then draw an ordinary page without resetting each row."))

(uses "dec-vt100/modes/"
  ("deccolm-selects-column-count" "Printed reports were commonly 132 columns wide. Switching the terminal lets the same report be read on screen without wrapping.")
  ("deccolm-clears-screen-and-homes" "A report viewer that changes width can start writing at once, because it knows the page is empty and the cursor is at the top.")
  ("lnm-applies-to-vt-and-ff" "A device that sends only a line feed at the end of each line gets clean left-aligned output, even where its text contains page breaks.")
  ("decscnm-is-a-mode" "Editors flash the screen this way when the user prefers a silent warning, for example in a shared office.")
  ("decanm-reset-enters-vt52-mode" "A site could replace its VT52 terminals with VT100s and go on running software that knew only the older commands."))

(uses "dec-vt100/rendering/"
  ("decscnm-reverses-screen" "Some people read dark text on a light page more easily. The same switch used briefly makes the visual bell.")
  ("decdwl-doubles-glyph-width" "Wide letters set the title of a menu or report apart from the text below it on a terminal with a single font.")
  ("decdhl-draws-two-halves" "Tall letters can be read from across a room, which suits login banners, queue displays and clocks.")
  ("decswl-draws-single-width-again" "A program that replaces a heading with ordinary text needs the row to go back to normal letters.")
  ("erase-draws-single-width-again" "After clearing the screen, the next program's text would appear stretched on some rows if the old heading's width stayed behind."))

(uses "dec-vt100/reports/"
  ("cpr-honours-origin-mode" "A program can ask where it is inside its region, save the answer and later jump back with the same numbers.")
  ("da1-vt100-parameters" "An application can check for the Advanced Video Option before it depends on bold or blinking text.")
  ("decreqtparm-reply-shape" "File transfer and terminal set-up tools could compare the line's parity and speed with what they expected."))

(uses "dec-vt100/reset/"
  ("ris-reply-timing" "A script that resets a terminal needs to know how long to wait before it sends more, because text sent too early is lost.")
  ("ris-resets-margins-and-origin-mode" "The reset command uses this to rescue a terminal after a crashed program leaves only part of the screen scrolling.")
  ("decaln-fills-screen-with-e" "A technician could judge focus and geometry from a screen full of one letter. Test programs use it to see exactly which cells a later command changes.")
  ("decaln-resets-margins-and-origin-mode" "A test can draw the pattern and then place its marks using ordinary screen positions."))

(uses "dec-vt100/scroll/"
  ("decstbm-homes-cursor" "Programs move the cursor again straight after setting a region. A program that expects its old position to survive writes in the wrong place.")
  ("decstbm-homes-cursor-in-origin-mode" "A program that works in relative positions can set its region and start writing in its first row at once.")
  ("decstbm-rejects-single-line-region" "When a window is made very small, a program may calculate a region with no room to scroll. Ignoring the request keeps the screen usable.")
  ("decstbm-defaults-to-full-screen" "Editors send the short form on exit so that the shell scrolls the whole screen again, whatever its size.")
  ("ind-moves-down-one-line" "A program drawing a vertical line can write a character, step back and move down without returning to the left edge.")
  ("ind-stays-on-bottom-margin" "A log viewer can keep adding lines at the bottom of its window with the same command each time.")
  ("ind-scrolls-only-the-region" "Package managers use a region to scroll their messages while a progress bar stays on the bottom row.")
  ("ri-stays-on-top-margin" "A pager can go back one line at a time and draw each earlier line in the same top row.")
  ("ri-scrolls-only-the-region" "An editor scrolling backwards sends one new line of text while its title and status rows stay where they are.")
  ("index-outside-region-never-scrolls" "A program can write a message on a status line below the region and end it with a line feed without disturbing the text above."))

(uses "dec-vt100/sgr/"
  ("sgr-attributes-combine" "A help page can show a heading that is bold and underlined, and a menu can reverse an entry that is already bold.")
  ("sgr-persists-across-cursor-moves" "A menu can switch reverse video on once and then draw a box of several rows.")
  ("erase-leaves-cells-unattributed" "A program can clear the rest of a line after a highlighted word and leave plain space. Terminals with colour may treat the background differently, so libraries check for this."))

(uses "dec-vt100/tabs/"
  ("ht-stops-at-last-column" "A listing with more tabs than the screen has room for stays on its own row, so the rows below still line up."))

(uses "dec-vt100/wrap/"
  ("decawm-pending-wrap" "An editor can fill all 80 columns of a row, or draw the bottom-right corner of a frame, without causing a blank line or a scroll.")
  ("pending-wrap-cleared-by-cursor-motion" "A program that writes a full-width status bar and then returns to its first column can draw over it again.")
  ("pending-wrap-survives-sgr" "A coloured line that ends exactly at the edge continues correctly even though the program resets the colour before the next word.")
  ("decawm-reset-overwrites-last-column" "A process viewer can cut long command lines at the edge so that each process keeps to one row."))

(uses "ecma-48/controls/"
  ("bs-moves-back-one-position" "A shell rubs out the last character by moving back, writing a space and moving back again. Spinners redraw one character in the same way.")
  ("cr-moves-to-line-home" "Download tools rewrite “40%” as “41%” by returning to the start of the line and printing it again.")
  ("lf-moves-to-following-line" "Unix normally adds the carriage return for ordinary output. In raw mode an editor sends both itself, and output that forgets one forms a staircase.")
  ("vt-preserves-character-position" "Text prepared for a printer can use it to skip down a form while staying in the same column.")
  ("ff-preserves-character-position" "Reports use it to start a new sheet on a printer. The column is checked here because a screen has no sheet to change."))

(uses "ecma-48/cursor/"
  ("cup" "An editor can change one word in the middle of the screen by jumping to it and writing only that word.")
  ("cup-default-parameters" "Many programs begin a redraw with the shortest form, ESC [ H, to reach the top-left corner.")
  ("cuu-moves-cursor-up" "Build tools that show several progress lines move up over them and print the updated set in place.")
  ("cud-moves-cursor-down" "A form can step from one field to the field directly below it without touching the labels in between.")
  ("cuf-moves-cursor-right" "A screen library can skip an unchanged word on a row and continue with the part that differs.")
  ("cub-moves-cursor-left" "When you press the left arrow three times in a shell, it can move the cursor back three places and leave the command as it is.")
  ("hvp-moves-cursor-to-line-and-column" "Older bulletin board art and some DOS programs use this form for every jump, so their screens collapse without it.")
  ("cha-moves-cursor-to-column" "A listing can start its size column at column 40 on each row, however long the file name was.")
  ("hpa-moves-cursor-to-column" "The curses library picks whichever form the terminal's description names, and several descriptions name this one.")
  ("vpa-moves-cursor-to-line" "A program drawing a vertical border can write a line piece, step back one column and move to the next row by number.")
  ("cnl-moves-to-start-of-later-line" "A program can skip the blank rows between two paragraphs and start writing at the left edge.")
  ("cpl-moves-to-start-of-earlier-line" "A test runner that shows five status lines can return to the first of them with one command before each update.")
  ("hpr-moves-cursor-right" "Software written directly from the standard may use it to skip over a field, treating position as a place on a page.")
  ("vpr-moves-cursor-down" "Software written directly from the standard may use it to leave a fixed number of lines for a picture or a signature.")
  ("cht-moves-to-later-tab-stop" "A table can leave two columns empty with one command where it would otherwise send several tab characters.")
  ("cbt-moves-to-earlier-tab-stop" "A dialog can move back to the previous column of fields with one command. The curses library uses it when it is the shortest way to go left."))

(uses "ecma-48/erase/"
  ("ed-zero-erases-to-end-of-screen" "After a completion menu closes, a shell clears everything below the command line this way.")
  ("ed-one-erases-from-start-of-screen" "A program that keeps its input at the bottom can wipe the finished output above it.")
  ("ed-two-erases-whole-screen" "A monitoring tool that refreshes every few seconds can start each page empty.")
  ("el-zero-erases-to-end-of-line" "When you choose a shorter command from the shell's history, the end of the longer one has to disappear.")
  ("el-one-erases-from-start-of-line" "A line editor can clear everything typed before the cursor, as Control-U does in some shells, before redrawing the rest.")
  ("el-two-erases-whole-line" "A download tool can remove its progress bar completely before printing the final message.")
  ("ech-erases-characters-at-cursor" "A dialog can empty a ten-character field while the frame to its right stays where it is."))

(uses "ecma-48/edit/"
  ("dch-deletes-characters" "Pressing Delete in the middle of a long command closes the gap without the shell sending the rest of the line again.")
  ("il-inserts-blank-lines" "When you open a new line in an editor, the terminal moves the rest of the file down and the editor sends just the new row.")
  ("dl-deletes-lines" "Deleting a line in an editor needs only this command and one new row at the bottom of the window.")
  ("irm-inserts-written-characters" "Adding a missing letter in the middle of a command then costs one character on a slow connection.")
  ("ich-inserts-blank-characters" "An editor can open a gap the size of a pasted word and fill it in one go."))

(uses "ecma-48/reports/"
  ("cpr-reply" "A shell that finds the cursor away from the first column knows the last program's output had no final line break.")
  ("da-request-answered" "Programs often send this last after a group of other questions. Its answer tells them that no more replies are coming.")
  ("dsr-five-answered-with-status" "A script on a serial line can use it to find out whether a terminal is listening before it draws a screen."))

(uses "ecma-48/scroll/"
  ("nel-moves-to-start-of-next-line" "Software from systems whose text files end lines with one combined control can pass that control straight to the terminal.")
  ("ri-moves-cursor-up-one-line" "The less pager uses it to reveal earlier lines when you press the up arrow at the top of the page.")
  ("su-moves-content-up" "A terminal multiplexer can scroll a full-width pane by several lines at once and then draw only the new ones.")
  ("sd-moves-content-down" "Turning the mouse wheel up in an editor can move three lines at a time with one command and three new rows.")
  ("su-sd-leave-cursor-in-place" "An editor can scroll the text and leave its own record of the cursor position unchanged."))

(uses "ecma-48/sgr/"
  ("sgr-one-selects-bold" "Manual pages show command names and options in bold so that they can be found at a glance.")
  ("sgr-four-selects-underline" "Manual pages underline the words a reader has to replace, such as a file name.")
  ("sgr-five-selects-blink" "The ls command can mark a broken link this way, and monitoring screens can mark an alarm nobody has acknowledged.")
  ("sgr-seven-selects-negative-image" "Editors mark a selection or the current search match with it because it stands out in every colour scheme.")
  ("sgr-zero-cancels-all-renditions" "A shell prompt ends its coloured part with this code so that the command you type appears in ordinary text.")
  ("sgr-cancel-codes-clear-one-rendition" "A help text can underline one word inside a bold sentence and carry on in bold after it."))

(uses "ecma-48/tabs/"
  ("hts-sets-tab-stop" "The tabs command uses it to give source code a stop every four columns.")
  ("tbc-zero-clears-stop-at-cursor" "A form can merge two columns by moving to the boundary between them and removing that stop.")
  ("tbc-no-parameter-means-zero" "A program that sends the short form to remove one stop would wreck its whole layout if the terminal removed them all.")
  ("tbc-three-clears-all-stops" "Terminal set-up commands clear every stop first and then place the ones the user asked for."))

(uses "ecma-35/designation/"
  ("scs-into-g0-takes-effect-at-once" "Programs that draw a box switch the main set to line drawing, write the border and switch back to ASCII.")
  ("scs-into-g1-waits-for-shift-out" "A program can load line drawing during start-up while it is still printing ordinary messages.")
  ("locking-shifts-invoke-g0-and-g1" "A window border made of many short pieces needs one extra byte at each change between lines and letters.")
  ("designation-survives-locking-shifts" "A file manager redraws its frames all day with the set it loaded once when it started."))

(uses "ecma-35/invocation/"
  ("ls2-invokes-g2-until-shift-in" "A terminal can keep letters, accents and line drawing loaded together, with a program calling on the third set for a longer stretch of text.")
  ("ss2-invokes-g2-for-one-character" "Text with an occasional accented letter can fetch that letter from another set. Japanese EUC text uses the same idea for some characters.")
  ("ls3-invokes-g3-until-shift-in" "A fourth set can hold symbols for a table or formula while the other three stay as they are.")
  ("ss3-invokes-g3-for-one-character" "A program can print one special symbol in the middle of a word without switching the following letters."))

(uses "dec-vt102/edit/"
  ("dch-clamps-at-line-end" "An editor can delete to the end of a line by asking for more characters than any line has.")
  ("dch-leaves-cursor-in-place" "Replacing a word with a longer one becomes a delete followed by an insert at the same position.")
  ("dch-il-dl-zero-means-one" "A program with nothing to delete has to leave the command out. Its author can rely on the same result on every DEC-style terminal.")
  ("il-dl-move-cursor-to-column-one" "Editors usually send a carriage return after these commands because some emulators leave the cursor in its old column.")
  ("il-stays-inside-scrolling-region" "A split-screen editor can add a line in the upper window without moving the lower one.")
  ("dl-stays-inside-scrolling-region" "A mail reader can remove a message from its list while the message shown below the list stays in place.")
  ("il-dl-ignored-outside-scrolling-region" "If a program sends an insert while its cursor is on the title row, the title survives.")
  ("irm-drops-characters-past-right-edge" "Typing into the middle of a full row of a table changes that row only.")
  ("irm-cursor-advances-as-in-replace" "A shell can insert a pasted word with one mode switch and still know its position by counting letters."))

(uses "dec-vt102/printer/"
  ("mc-zero-prints-screen" "An operator could keep a paper copy of an order or an error screen by pressing one key in the application.")
  ("mc-five-routes-to-printer" "A pharmacy or warehouse system can print a label on a printer at the user's desk through the same terminal connection.")
  ("mc-four-resumes-display" "The application has to regain the screen after a label or receipt, or everything that follows would go to paper.")
  ("decpex-selects-print-extent" "A program can print the table in its scrolling region and leave out the menu and status rows around it.")
  ("decpff-controls-form-feed" "Turning it on puts each printed screen on its own sheet. Turning it off lets several short screens share one."))

(uses "dec-vt102/reset/"
  ("ris-resets-insert-mode" "After an editor crashes in insert mode, the reset command stops the shell's text from pushing old output sideways."))

(uses "dec-vt100/reports/da1-vt100-parameters"
  ("" (:in "dec-vt102") "An editor can insert and delete lines when it sees a VT102 and fall back to redrawing the rows on a plain VT100.")
  ("" (:in "dec-vt220") "A program that sees 62 can go on to use the soft reset, downloaded characters and programmable keys.")
  ("" (:in "dec-vt320") "A program that sees 63 knows it can read the terminal's settings before changing them.")
  ("" (:in "dec-vt420") "A program that sees 64 can use rectangle commands and side margins to draw windows with less traffic.")
  ("" (:in "dec-vt520") "A program that sees 65 can offer cursor shapes and, from the option list, check for features such as colour."))

(uses "dec-vt220/edit/"
  ("ich-leaves-cursor-in-place" "A form can open five spaces in the middle of a line and type a five-letter word directly into them.")
  ("ich-zero-parameter-inserts-one" "A program that calculates the size of a gap must skip the command when no gap is needed."))

(uses "dec-vt220/erase/"
  ("decsed-skips-protected-cells" "An order-entry clerk can clear a finished form with one key and start the next order under the same labels.")
  ("decsel-skips-protected-cells" "A “clear field” key can remove a wrong address line while “Address” stays beside it.")
  ("ed-and-el-ignore-protection" "When the user leaves the form for another screen, an ordinary clear removes the labels as well.")
  ("decsc-saves-protection-state" "A clock drawn in the corner of a form can be left unprotected without making the form's next label erasable.")
  ("selective-erase-leaves-cursor-in-place" "The user can clear a field and type the correct value without the program moving the cursor back.")
  ("ech-leaves-cursor-in-place" "A clock can blank its eight characters and write the new time in the same place.")
  ("ech-zero-parameter-erases-one" "A program that has nothing to erase has to leave the command out, or it loses the character under the cursor."))

(uses "dec-vt220/keyboard/"
  ("decudk-invokes-loaded-string" "An application can load a whole command such as a login or print request into one key for its users."))

(uses "dec-vt220/level/"
  ("decscl-performs-soft-reset" "A host can select a level at login and know that modes left by the previous user are gone.")
  ("decscl-ignores-unsupported-level" "The same login script can ask for the newest level on every terminal and leave older ones working.")
  ("decstr-ignored-at-level-one" "Old software can send a sequence that meant nothing on a VT100 without resetting the terminal by surprise.")
  ("c1-csi-byte-starts-control-sequence" "On a slow 8-bit line, a screen with hundreds of cursor moves is shorter by a byte for each one.")
  ("s7c1t-selects-seven-bit-replies" "A connection that uses the eighth bit for parity can carry only this form.")
  ("s8c1t-selects-eight-bit-replies" "Software on an 8-bit line can recognise the start of a function key from one byte that no typed letter produces.")
  ("decscl-pc-selects-reply-form" "A host can choose the terminal's level and the form of its answers in one command during login."))

(uses "dec-vt220/modes/"
  ("dectcem-is-a-mode" "A program that asks for the current state can leave the cursor hidden or visible as the user had it.")
  ("decnrcm-is-a-mode" "A German site could run older 7-bit programs with Ä, Ö and Ü on the keyboard and switch back for newer 8-bit ones."))

(uses "dec-vt220/rendering/"
  ("dectcem-hides-cursor" "Games, slide shows and progress bars hide the cursor so that it does not jump about over the picture.")
  ("decdld-loads-custom-glyph" "Applications could add a company logo, chemistry symbols or an alphabet that the terminal did not have."))

(uses "dec-vt220/reports/"
  ("da2-reply-shape" "Vim reads this reply to recognise the terminal and choose settings such as its mouse protocol.")
  ("dsr-printer-status-answered" "An application can tell the user to switch the printer on before it sends a label that would be lost.")
  ("dsr-udk-status-answered" "A program can explain that the keys are locked when it would otherwise load shortcuts that never work.")
  ("dsr-keyboard-language-answered" "An application can show help for the keys the user really has, such as Z and Y in their German positions."))

(uses "dec-vt220/reset/"
  ("decstr-keeps-cursor-position" "A shell can clean up after another program without its own prompt jumping to a different place.")
  ("decstr-resets-origin-mode-and-margins" "After an editor crashes, the shell's output uses the full height of the window again.")
  ("decstr-turns-autowrap-off" "Programs that use the soft reset have to turn wrapping on again. Many emulators keep it on, which hides the mistake until a stricter terminal is used.")
  ("decstr-resets-insert-mode" "Typing over old text at the prompt works again after a program leaves insert mode on.")
  ("decstr-resets-character-attributes" "A program that stops in the middle of a highlighted word does not turn the rest of the session into reverse video.")
  ("decstr-resets-saved-cursor" "A new program that restores the cursor before saving it gets a predictable position.")
  ("decstr-resets-character-sets" "Showing a binary file by accident can leave a terminal printing line pieces for letters. This brings the letters back without clearing the screen."))

(uses "dec-vt320/keyboard/"
  ("decnkm-selects-keypad-encoding" "Because this setting is a mode, a program can read its state first and restore the keypad as it found it."))

(uses "dec-vt320/level/"
  ("da1-keeps-level-three-after-decscl" "A new program can learn that the full feature set is available even if the previous one left the terminal in VT100 mode.")
  ("da1-keeps-level-three-after-decscl" (:in "dec-vt420") "An editor started after an old application can recognise a VT420 and switch its full features back on.")
  ("da1-keeps-level-three-after-decscl" (:in "dec-vt520") "A login script can recognise a VT520 and restore level 5 for the next program.")
  ("decscl-sixty-one-drops-vt300-reports" "A VT100 program does not receive replies it cannot read, which would otherwise appear as typed text."))

(uses "dec-vt320/reports/"
  ("decrqm-ansi-mode-reports-set-or-reset" "A plug-in can turn insert mode off for its own drawing and turn it back on only if it was on before.")
  ("decrqm-dec-mode-reports-set-or-reset" "A program that needs wrapping off for a table can put the user's choice back afterwards.")
  ("decrqm-unknown-mode-answers-zero" "Editors and interface libraries probe for synchronized output and other new modes this way and skip what the terminal does not know.")
  ("decrqm-hem-answers-permanently-reset" "A set-up tool can grey out an option that the terminal recognises but can never enable.")
  ("decrqss-reports-top-and-bottom-margins" "A pop-up notifier can scroll the whole screen briefly and then restore the region an editor was using.")
  ("decrqss-reports-graphic-rendition" "Programs test for direct colour by setting an unusual colour and reading the style back.")
  ("decrqss-reports-conformance-level" "A program can decide whether it needs to raise the level before it uses rectangle or report commands.")
  ("decrqss-reports-character-protection" "A library that adds a message to a form can leave protection set the way the form expects.")
  ("decrqss-unknown-request-has-no-data" "A program can try a setting such as cursor shape and move on at once if the terminal cannot report it.")
  ("decrpss-valid-flag-is-zero" "A library that supports both DEC terminals and xterm has to accept either digit and look at the rest of the reply.")
  ("deccir-reports-cursor-position" "A session manager can record where the cursor was before it shows its own screen and later put it back.")
  ("deccir-reports-origin-and-wrap-flags" "Restoring a session at the end of a full line needs the waiting wrap as well, or the next letter lands in the wrong place.")
  ("deccir-reports-graphic-rendition" "A session manager can switch between two programs and give each one back its own bold or underlined state.")
  ("deccir-reports-character-sets" "Switching sessions while one of them is drawing a box must not leave the other printing line pieces.")
  ("dectabsr-lists-tab-stops" "A table editor can save the user's stops before it sets one at each column of the table.")
  ("decrsps-restores-tab-stops" "When the table editor closes, listings that depend on the old stops line up again.")
  ("decrqupss-reports-supplemental-set" "A program can send é using the right code for the user's choice, since the two sets differ at some positions.")
  ("deccir-reports-character-protection" "A form that is interrupted and resumed can continue writing labels that survive a selective erase."))

(uses "dec-vt420/checksum/"
  ("decrqcra-echoes-request-id" "A test tool can request many checksums in one go and sort the answers by number as they arrive.")
  ("decrqcra-same-text-same-sum" "A test can print a reference line and compare it with the line under test without anyone looking at the screen.")
  ("decrqcra-one-cell-changes-sum" "A regression test can notice that one character of a drawn screen is wrong."))

(uses "dec-vt420/edit/"
  ("decic-inserts-columns" "A spreadsheet can add a column by sending one command and then only the new column's values.")
  ("decdc-deletes-columns" "An editor without line wrapping can scroll sideways by deleting columns at the left and drawing the new ones at the right."))

(uses "dec-vt420/geometry/"
  ("decscpp-selects-132-columns" "A log viewer can widen the page for a long line and return to 80 columns with the text still in place.")
  ("decslpp-sets-lines-per-page" "An editor can keep 72 lines of a file in the terminal and let the user move through them without sending more text.")
  ("decsnls-sets-lines-per-screen" "A programmer can see twice as much of a file at once when small letters are acceptable."))

(uses "dec-vt420/keyboard/"
  ("decbkm-selects-backarrow-byte" "Systems disagree about which byte erases a character. A login script can switch the key when users see ^H or ^? appear."))

(uses "dec-vt420/level/"
  ("decscl-sixty-four-selects-level-four" "A program that finds a VT420 imitating a VT100 can turn its side margins and rectangle commands on."))

(uses "dec-vt420/margins/"
  ("declrmm-gates-left-right-margins" "Without the switch, a program that uses the same code to save the cursor would set margins by accident.")
  ("decslrm-sets-left-and-right-margins" "tmux can scroll one of two side-by-side panes with this and avoid redrawing every row of both.")
  ("decslrm-homes-cursor" "A split-screen program sends its own cursor move after each change of margins and never depends on the old position.")
  ("decslrm-ignores-invalid-margins" "Dragging a pane divider too far can produce a pane with no width. The text keeps its earlier layout when the request is ignored.")
  ("cup-honours-left-right-margins" "The same routine can draw a list in the left or the right pane, because both start at row 1 and column 1.")
  ("decawm-wraps-at-right-margin" "A chat window beside a list of names can let the terminal wrap long messages.")
  ("cr-returns-to-left-margin" "Output from an ordinary program can appear inside a pane without each line being indented by hand.")
  ("ind-scrolls-only-margin-box" "A build log can scroll in the right pane while the source file in the left pane stays still.")
  ("ich-dch-stay-inside-margins" "Typing in the left file of a side-by-side comparison leaves the right file in line.")
  ("il-dl-stay-inside-margins" "An editor can open a new line in one of two vertical splits and send only that pane's text."))

(uses "dec-vt420/pages/"
  ("np-moves-to-home-of-next-page" "A program can prepare a help page out of sight and turn to it at once when the user asks.")
  ("pp-moves-to-home-of-preceding-page" "Leaving the help page brings the user's form back without the host sending it again."))

(uses "dec-vt420/rectangles/"
  ("deccra-copies-rectangle" "Dragging a dialog box or scrolling the inside of a window becomes one copy inside the terminal.")
  ("decfra-fills-rectangle" "A program can shade the desktop behind its windows, or draw a bar in a chart, with one command.")
  ("decera-erases-rectangle" "Closing a drop-down menu can clear its area while the text on both sides stays on the same rows.")
  ("decsera-skips-protected-cells" "A form with two groups side by side can clear the answers in one of them and keep every label.")
  ("deccara-changes-attributes" "Moving a menu highlight takes two short commands, with none of the menu's words sent again.")
  ("decrara-reverses-attributes" "An editor can show and then remove a block selection while each letter keeps its own underline or bold.")
  ("decsace-selects-rectangle-or-stream" "An editor can highlight a sentence that runs over three lines or one column of a table with the same command."))

(uses "dec-vt420/reports/"
  ("decrqde-reports-displayed-extent" "An editor can find out that 24 lines of a 72-line page are visible and place its messages where the user can see them.")
  ("decxcpr-reports-page" "A program that works on several pages can confirm which one it is on before it erases anything.")
  ("da3-reports-unit-id" "A support tool could list which terminals were connected and match a fault report to one device."))

(uses "dec-vt420/scroll/"
  ("decfi-scrolls-left-at-right-margin" "An editor can move along a very long line and let the terminal shift the view when the cursor reaches the edge.")
  ("decbi-scrolls-right-at-left-margin" "Moving back towards the start of a long line needs one new column at the left for each step."))

(uses "dec-vt520/colour/"
  ("decac-assigns-normal-text-colours" "A site can give its production system a red background so that nobody mistakes it for the test system.")
  ("decatc-assigns-attribute-colours" "Software that knows only bold and underline gains colour headings and links without being changed."))

(uses "dec-vt520/cursor/"
  ("decscusr-zero-selects-blinking-block" "Editors send it on exit so that the shell gets the ordinary cursor back.")
  ("decscusr-selects-block-styles" "Vim users often choose a block for command mode, where the cursor stands on a character.")
  ("decscusr-selects-underline-styles" "Vim users often choose an underline for replace mode, where the next key overwrites a character."))

(uses "dec-vt520/"
  ("level/decscl-sixty-five-selects-level-five" "A login script can put the terminal into its fullest mode and confirm that the request worked.")
  ("modes/decncsm-keeps-screen-on-column-change" "A user reading a long log line can widen the display and still see the lines around it.")
  ("rendering/decscusr-selects-visible-shape" "The shape tells the user whether typing will insert text or run commands, without looking at a status line.")
  ("reports/dectid-selects-primary-da-answer" "An old application that rejects terminals it does not recognise can be told it is talking to a VT102.")
  ("reports/da2-identifies-vt520" "A program can choose a workaround for one model without applying it to every level 5 terminal.")
  ("tabs/decst8c-sets-stops-every-eight-columns" "Unix listings and source files assume stops every 8 columns, so a program can repair the layout before it exits."))

(uses "xterm/"
  ("queries/da2-has-three-parameters" "Vim reads the version number in this answer to decide which xterm features it can turn on.")
  ("queries/da3-uses-zero-unit-id" "Inventory tools written for real terminals get a well-formed answer and can recognise that it carries no serial number.")
  ("modes/xtsave-xtrestore-private-modes" "A small tool can turn the mouse off while it runs and hand it back to the program that started it.")
  ("queries/xtsmgraphics-answers-in-same-form" "An image converter can reduce a photograph to the number of colours the terminal really has.")
  ("queries/xtqallowed-lists-allowed-features" "An editor can hide its “copy to clipboard” command when the user has switched that access off.")
  ("sgr/xtpushsgr-xtpopsgr-restore-attributes" "A spell checker can underline one word inside text coloured by a syntax highlighter and leave the colour as it was.")
  ("wrap/xtrevwrap-backspace-returns-to-wrapped-line" "At a simple prompt with no line editor, a user can rub out a mistake on the previous row of a long command."))

(uses "xterm-mouse/events/"
  ("normal-reports-press-release" "A file manager can open a folder when the user clicks its name and act only after the button is released.")
  ("highlight-handshake-completes" "A program can limit a text selection to the lines of its own window. Few programs use this mode, because a program that fails to answer leaves the terminal waiting.")
  ("button-motion-requires-button" "tmux uses drag reports to resize panes and select text, and is spared a report for every idle movement.")
  ("any-motion-reports-movement" "An interface can highlight a button as the pointer passes over it or show a tooltip.")
  ("utf8-encodes-coordinates" "This was an early way to click beyond column 223 on a wide window. New programs choose decimal reports.")
  ("sgr-encodes-press-release" "Editors and multiplexers prefer this form because it works on any window size and says which button was released.")
  ("urxvt-encodes-coordinates" "Programs that already parse this form can use the mouse across the full width of a rxvt-unicode window.")
  ("sgr-pixel-uses-text-pixels" "A drawing program or an image viewer can follow the pointer more finely than one character cell.")
  ("focus-reports-transitions" "Vim can check whether a file has changed on disk when the user comes back to its window."))

(uses "xterm-mouse/modes/"
  ("mouse-tracking-modes-are-stored" "If a program exits without turning reports off, each click types odd characters at the shell. A reliable switch prevents that.")
  ("mouse-protocols-are-mutually-exclusive" "An editor can ask for all movement while a menu is open and return to clicks only when it closes.")
  ("mouse-encodings-are-mutually-exclusive" "A program can request every spelling it understands in order and know that the last supported one is in use.")
  ("focus-event-mode-is-stored" "A program that turns the setting off on exit keeps stray focus codes from appearing at the prompt."))

(uses "xterm-modified-keys/"
  ("encoding/modify-other-keys-level-one" "Emacs can bind a command to Control-1, which many terminals otherwise send as a plain 1.")
  ("encoding/modify-other-keys-level-two" "An editor can offer Control-Space for completion and still tell it from Control-@.")
  ("encoding/format-other-keys-selects-csi-u" "A program that already reads the CSI u spelling can use xterm's reports with the same parser.")
  ("modes/xtmodkeys-sets-modify-other-keys" "Vim turns the setting on when it starts and off when it exits, so shell shortcuts keep working.")
  ("modes/xtqmodkeys-answers-through-decrqss" "A program started inside an editor can find out how keys are being sent before it changes anything."))

(uses "bracketed-paste/"
  ("events/paste-wraps-when-enabled" "A shell can put several copied commands on the prompt and wait for Enter before it runs any of them.")
  ("events/paste-unwrapped-when-disabled" "Programs that do not know the markers, such as a simple password prompt, must receive exactly the text the user copied.")
  ("modes/bracketed-paste-mode-is-stored" "A shell turns marking off before it starts a command and on again at the next prompt."))

(uses "osc-52-clipboard/clipboard/"
  ("osc-fifty-two-sets-and-reads-selection" "A person editing on a server over SSH can copy a line there and paste it into a browser on their own computer."))

(uses "xterm-color-control/colour/"
  ("osc-four-reports-palette-colour" "A theme tool can save the user's palette before it applies a new one and restore it later.")
  ("osc-four-sets-palette-colour" "A script can switch every open terminal between a daytime and an evening colour scheme without restarting programs.")
  ("osc-ten-eleven-set-default-colours" "Vim can choose light or dark syntax colours by asking for the background. An SSH wrapper can tint the window for a production server."))

(uses "xterm-extended-sgr-color/colour/"
  ("sgr-38-5-selects-indexed-colour" "Syntax highlighters and prompts can use softer shades than the eight basic colours and still work on many terminals.")
  ("sgr-38-2-semicolon-direct-colour" "An editor theme can match the exact colours it uses in a graphical window, and a chart can use a smooth gradient.")
  ("sgr-colon-forms-select-colours" "A terminal that does not know the colour can skip it as one unit. With semicolons it might turn on blinking or another unrelated style."))

(uses "xterm-alt-screen/alt-screen/"
  ("1049-saves-and-restores-cursor" "After leaving a manual page, the next prompt appears directly below the command that opened it.")
  ("1049-clears-alternate-screen-on-entry" "A pager that shows a three-line file does not have the previous editor's text underneath.")
  ("1049-restores-normal-screen-on-exit" "You can look up a file name in earlier output after closing the editor that covered it.")
  ("1047-clears-alternate-screen-on-exit" "A letter or password list viewed in one program does not show up briefly when the next one starts.")
  ("1048-saves-and-restores-cursor" "Older terminal descriptions send this together with the plain screen switch, so both have to work for the cursor to return.")
  ("ed-three-erases-saved-lines" "The clear command uses it to remove earlier output that could contain private text, or to start a clean log before a test."))

(uses "xterm-title/title/"
  ("osc-two-sets-window-title" "A shell can title each window with its directory, so the right one is easy to find in the task list.")
  ("osc-zero-sets-title-and-icon-label" "A prompt that shows user, host and directory in the title usually sends this form.")
  ("title-stack-push-and-pop" "Vim can show a file name while it runs, and the shell's directory returns when it closes.")
  ("xtsmtitle-reports-title-in-hexadecimal" "A script can save a title that contains accents or control characters and restore it exactly."))

(uses "xterm-queries/"
  ("checksum/xtchecksum-bit-one-stops-negation" "A test suite can use one calculation for terminals that report the plain total and for those that report it negated.")
  ("queries/xtversion-reports-name-and-version" "tmux and editors can recognise a terminal over SSH, where the environment may say only xterm.")
  ("queries/xtgettcap-answers-known-capability" "Vim can ask what a function key sends. Other programs ask whether direct colour is available.")
  ("queries/xtgettcap-rejects-unknown-capability" "A program that starts with ten questions stays quick when the terminal knows the answer to only three.")
  ("queries/xtreportsgr-reports-common-attributes" "A test can confirm that a whole heading was drawn bold without comparing pictures."))

(uses "xterm-winops/winops/"
  ("xtwinops-18-reports-text-area-in-characters" "A program on a serial console can lay out its screen even though the operating system has no size on record.")
  ("xtwinops-19-reports-screen-in-characters" "A dashboard can choose between a compact and a wide layout before it asks for a larger window.")
  ("xtwinops-14-16-report-pixel-sizes" "An image viewer can work out that a 400-pixel picture covers 40 cells and leave exactly that much room.")
  ("xtwinops-11-reports-window-state" "A system monitor can refresh less often while its window is minimised."))

(uses "kitty/sgr/"
  ("sgr-221-resets-only-bold" "A dim comment with one bold word can return to dim text without the program repeating the faint code.")
  ("sgr-222-resets-only-faint" "A bold heading can contain a dimmed version number and continue in full brightness."))

(uses "kitty-keyboard-protocol/keyboard/"
  ("all-keys-as-escape" "A game can treat the A key as “move left” on every keyboard event and never see it as typed text.")
  ("alternate-key-identity" "An editor can match a shortcut written either as Control-Shift-I or by the shifted letter it produces.")
  ("associated-text" "A text field can insert what the user typed while a shortcut handler reads the key from the same report.")
  ("base-layout-alternate-key" "Someone typing in a Russian or German layout can still use shortcuts such as Control-C at their usual key positions.")
  ("clear-selected-flags" "An editor can stop asking for key releases when a mode that needed them ends and keep its other settings.")
  ("detect-before-da1" "A program can send both questions at start-up and decide at once, with no guess about how long to wait.")
  ("disambiguated-ascii-chords" "An editor can use Control-Space, Alt with a letter or a lone Escape as separate commands.")
  ("disambiguated-control-i" "In Vim, Control-I moves forward through earlier positions. This report frees Tab for a different command.")
  ("disambiguated-escape" "A modal editor can leave insert mode the moment Escape is pressed, even over a slow connection.")
  ("editing-key-release-gated" "If a program crashes with release reports on, the user can still press Enter at the shell without extra bytes appearing.")
  ("functional-key-codes" "A music player in the terminal can respond to the play and volume keys as well as to F6.")
  ("functional-key-table" "F3's old code could be confused with a cursor report. The new ending lets a program read both.")
  ("independent-screen-stacks" "If an editor exits without cleaning up, the shell on the main screen still has its own keyboard settings.")
  ("keypad-distinct-identity" "A 3D editor can use keypad 1, 3 and 7 for camera views while the top-row digits do something else.")
  ("legacy-c0-keys" "Shells and older programs depend on these bytes, for example Tab for completion and Enter to run a command.")
  ("legacy-ctrl-ascii-map" "Control-C must still send byte 3 so that the system interrupts a running program.")
  ("legacy-cursor-key-mode" "Less and other curses programs switch this mode on and then look for exactly these codes.")
  ("legacy-enter-exception" "A user can type reset and press Enter to recover after a program leaves the protocol switched on.")
  ("legacy-functional-cursor-keys" "A shell can recognise Control-Right and move the cursor by a whole word.")
  ("legacy-functional-editing-keys" "Page Up scrolls a pager, and Shift with Insert can paste, only if these codes match what programs expect.")
  ("legacy-functional-f1-f12" "Midnight Commander puts its main commands on F1 to F10 and relies on these reports.")
  ("legacy-keypad-equivalence" "Someone entering a column of figures gets digits from the keypad in any program.")
  ("legacy-text-modifier-matrix" "Alt with B or F moves by a word in Bash because the terminal sends Escape before the letter.")
  ("lock-modifier-bits" "A program can show a Caps Lock warning beside a password field or ignore Num Lock when it compares shortcuts.")
  ("modifier-as-key" "A drawing program can constrain a line while Shift alone is held, and a game can use Control to crouch.")
  ("modifier-mask" "A terminal program can offer Control-Shift shortcuts that are separate from the Control ones.")
  ("multi-pop" "A program that opened several nested dialogs can close them all and restore the keyboard in one step.")
  ("nested-stack" "An editor can start a file picker that changes the keyboard settings and get its own back afterwards.")
  ("or-flags" "A plug-in can ask for key releases and leave the editor's existing settings on.")
  ("pop-default-one" "Most programs send this short form once when they exit to undo the one setting they saved.")
  ("push-default-zero" "An editor that opens a shell can give it the traditional keyboard and later take its own settings back.")
  ("query-current-flags" "A program can check which of the features it requested the terminal actually turned on.")
  ("release-event" "A game can keep a character walking until the key comes up. A voice tool can offer push-to-talk.")
  ("repeat-event" "An editor can scroll while a key is held and refuse to repeat a dangerous command such as delete.")
  ("replace-flags" "A program that knows exactly which features it wants can set them in one command, whatever was on before.")
  ("shifted-alternate-key" "A program can accept Control with + on layouts where the plus sign needs Shift.")
  ("stack-full-evicts-oldest" "A program that saves settings in a loop by mistake cannot use up the terminal's memory.")
  ("stack-underflow" "A clean-up script can restore more levels than were saved and be sure the keyboard is back to normal.")
  ("super-hyper-meta-mask" "An editor can accept shortcuts on the Super key, often marked with a logo, where the desktop does not already use them."))

(uses "kitty-graphics-protocol/graphics/"
  ("opaque-rgb-placement" "Image previews, plots and page views depend on each colour arriving in the right place and order.")
  ("query-rgb-replies" "A file manager can test for picture support at start-up and show text descriptions when there is none.")
  ("conflicting-identifiers-error-prefix" "A clear error name lets a library point its author to the mistake when a request makes no sense.")
  ("query-does-not-store" "Testing for support leaves no unwanted picture in the terminal's memory.")
  ("transmission-acknowledged" "A slide viewer can send the next page while the current one is being read and then show it at once.")
  ("placement-acknowledged" "A program showing one icon in several places can tell which of them the terminal accepted.")
  ("missing-image-enoent" "The terminal may drop old pictures to save memory. A viewer that gets this error can send the picture again.")
  ("delete-frees-image" "A photo browser can free each large picture after the user moves on."))

(uses "wcwidth-spec/width/"
  ("exceptions" "Text copied from web pages can contain soft hyphens. An editor that gives them no width would draw its cursor one cell too far left.")
  ("hangul" "Korean text can be stored as separate consonants and vowels. File names from macOS often are, and listings must still line up.")
  ("indic" "Hindi and related scripts join several letters into one shape. Tables and prompts need the same count for it as the terminal uses.")
  ("marks" "The letter é may be stored as e followed by an accent. A box around such text has a crooked edge if the accent is counted.")
  ("modifiers" "Chat messages often contain a thumbs-up with a skin tone, which should take the room of one emoji.")
  ("narrow" "Ordinary Latin, Greek and Cyrillic text must take one cell per letter for any column layout to work.")
  ("regional" "A flag is stored as two letter-like symbols. A list of countries lines up only if both sides count the pair as two cells.")
  ("spacing-marks" "An editor that moves through Indic text one stored character at a time needs to know that a vowel sign on its own adds no cell.")
  ("vs15" "A program can ask for a plain text symbol where a wide emoji would push the rest of the line along.")
  ("vs16" "A heart or warning sign in a status line often carries this selector, and shells misplace the cursor when it is counted as one cell.")
  ("wide" "Chinese, Japanese and Korean text fills two cells per character. File listings and editors rely on that to keep columns straight.")
  ("zwj" "A family or profession emoji is several emoji joined together. Counting each part would leave a large gap after it."))

(uses "terminal-unicode-core/width/"
  ("clusters" "An editor can keep the cursor beside an accented letter however many accents are stacked on it.")
  ("disable" "A program can switch clustering off on exit and confirm that older programs will find the usual rules.")
  ("enable" "A chat client can confirm the setting before it measures messages by whole clusters.")
  ("overwrite" "Redrawing a letter over an accented one must not leave the old accent on the new letter.")
  ("vs15" "A program using this mode can count a watch emoji as two cells even when text style is requested.")
  ("vs16" "A heart with emoji style is counted as two cells, so the text after it starts in the right place.")
  ("zwj" "A list of names with profession emoji keeps its columns when each joined emoji takes two cells."))

(uses "osc8-hyperlinks/"
  ("cells/close-already-closed" "A program can close links at the end of every line as a precaution without affecting later text.")
  ("cells/direct-switch-changes-target" "A directory listing can link each name to its own file without closing the link in between.")
  ("cells/linked-cell-and-unlinked-neighbor" "A click on the comma after a linked file name should not open the file.")
  ("cells/overwrite-clears-link" "When a full-screen program replaces a list entry, a click on the new text must not open the old address.")
  ("parser/st-keeps-control-text-invisible" "Tools can print links by default, because a terminal that ignores them still shows clean text."))

(uses "synchronized-output-2026/"
  ("modes/sync-mode-is-stored" "A program finds out whether the terminal supports the feature by asking for this switch before its first frame.")
  ("reports/sync-keeps-parser-running" "A program can send a frame and a question together. Waiting for the answer must not lock both sides.")
  ("rendering/sync-holds-until-explicit-release" "A video player or editor can clear and redraw the whole window with no blank flash between frames."))

(uses "in-band-resize-2048/"
  ("modes/resize-mode-is-stored" "A program can check for support, turn the messages on and leave them off again for the shell.")
  ("reports/resize-enable-notifies" "The first message gives a program its starting size, so it needs no separate question.")
  ("reports/resize-reenable-notifies" "A program that returns from the background can ask again and learn whether the window changed meanwhile.")
  ("reports/resize-completion-notifies" "An editor can lay out its text for the new size when the message arrives, and an image viewer gets the size in pixels.")
  ("reports/resize-reset-suppresses" "After a program exits, resizing the window must not type size reports at the shell prompt."))

(uses "telnet-nvt/"
  ("negotiation/refuses-unsupported-option" "A server can offer newer features to every client and carry on with plain text when one refuses.")
  ("input/return-sends-nvt-newline" "Commands typed into a remote system are accepted only if the end of each line arrives in the form the server expects.")
  ("input/doubles-iac-in-binary-data" "A file transfer or text in an 8-bit character set can contain byte 255 without being taken for a command."))

(uses "dumb/output/"
  ("auto-margin-wraps" "Build logs and simple scripts print long lines and rely on the display to continue them on the next row.")
  ("unknown-controls-have-no-effect" "Programs check for a terminal named dumb and send plain text. This confirms that nothing more should be expected from it."))
