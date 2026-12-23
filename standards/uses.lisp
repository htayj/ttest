;; Concrete software uses for each tested behaviour, displayed beside the
;; rule explanation on standard comparison pages. Each form names a shared ID
;; prefix followed by behaviour suffixes and their prose. (:in STANDARD) marks
;; an overridden version specific to that target.

(uses "dec-vt52/cursor/"
  ("cursor-moves-stop-at-edges" "A menu program can send ESC A each time you press Up. If the first item is on row 1, another press leaves the cursor there.")
  ("esc-h-homes-cursor" "A directory listing can start each new page with its heading in the same place, even if the previous page ended halfway down the screen.")
  ("esc-y-addresses-line-and-column" "A timetable can update a departure at row 12, column 30 without redrawing all the other trains.")
  ("esc-y-ignores-out-of-range-values" "On a 24-line screen, asking for row 25 and column 1 takes you to the start of the current line. A program that expects to reach the bottom could overwrite the wrong entry.")
  ("esc-i-moves-cursor-up" "A form editor can go back to the figure just above a total without working out its column again."))

(uses "dec-vt52/erase/"
  ("esc-j-erases-to-end-of-screen" "If a help viewer replaces twenty lines with eight, two bytes suffice to clear the twelve lines left over.")
  ("esc-k-erases-to-end-of-line" "When a status line changes from “Reading accounts.dat” to “Ready”, the program can clear the old file name in one go."))

(uses "dec-vt52/"
  ("modes/esc-less-than-returns-to-ansi-mode" "A launch script can switch back to ANSI mode after a VT52 program exits. Otherwise the next editor’s cursor commands may appear as text.")
  ("reports/esc-z-identifies-as-vt52" "A login program can use the three-byte reply to choose the right commands for drawing its sign-in screen.")
  ("scroll/esc-i-at-top-scrolls-down" "To show the preceding line of a file, the viewer can shift rows 1 to 23 down and write just the new first line. The old bottom line drops off the screen."))

(uses "dec-vt100/charset/"
  ("special-graphics-draws-lines" "A menu can draw a border with square corners using only characters that fit through a seven-bit connection.")
  ("scs-uk-set-shows-pound" "An invoice program running over a 7-bit link selects the British character set so byte 35 prints pound signs beside sterling totals."))

(uses "dec-vt100/cursor/"
  ("cup-clamps-to-screen" "A program with no other way to find the screen size can ask for row 999, column 999 and read back the actual position. On an 80-column VT100 it gets row 24, column 80.")
  ("cup-zero-parameter-means-one" "An editor can use a zero row number to return to the top of a particular column, for instance to rewrite a table heading.")
  ("cup-honours-origin-mode" "A form viewer that pins a two-row header above a scrolling work area turns on origin mode so its drawing routine can address the work area starting at row 1.")
  ("cuu-stops-at-top-margin" "An editor can move up 99 lines to reach the first line of its text area. The title above that area stays out of reach.")
  ("cud-stops-at-bottom-margin" "A chat program can move down to the last message without taking the cursor into the input line below it.")
  ("cuf-stops-at-right-margin" "To right-align an eight-character clock, a program can move to the last column, step back seven places and write the time.")
  ("cub-stops-at-left-margin" "A progress display can return to column 1 by moving left 200 places, even if the last update printed only ten characters.")
  ("cursor-moves-treat-zero-as-one" "A screen library skips sending a relative cursor move whenever the computed distance is zero because a move count of zero still shifts the cursor by one cell.")
  ("cursor-moves-never-scroll" "At the end of a page an editor can move down once more without losing the first line of text.")
  ("bs-stops-at-left-margin" "An extra backspace at an empty prompt in column 1 leaves the previous line of output alone.")
  ("vt-and-ff-act-as-line-feed" "A page break in a printer report advances the display by one line, so the reader can still see the end of the previous page.")
  ("decsc-saves-cursor-position" "A clock can update in the top corner while you type. Saving and restoring the cursor puts the next letter back in your input field.")
  ("decsc-saves-graphic-rendition" "An editor can interrupt a bold heading to draw a ruler in reverse video. When it restores the cursor, the next letter of the heading is bold again.")
  ("decsc-saves-character-set" "Midway through drawing a bordered box, a window routine can save the cursor, switch to plain letters for the title, and restore the line-drawing set in one step.")
  ("decsc-saves-origin-mode" "An editor can leave its scrolling area to update a status line on row 24. After it restores the cursor, row 1 once again means the first line of the document area."))

(uses "dec-vt100/erase/"
  ("ed-leaves-cursor-in-place" "A file viewer displaying a short ten-line note erases the leftover screen lines below and writes its end-of-file marker right where the cursor already sits.")
  ("ed-two-leaves-cursor-in-place" "A screen-clearing command follows its whole-screen erase with a separate jump to row 1, column 1 because erasing the screen leaves the cursor where the old prompt ended.")
  ("el-leaves-cursor-in-place" "A live download meter erases old digits from the cursor to the end of the row and writes the new speed right at that column."))

(uses "dec-vt100/keyboard/"
  ("decckm-selects-cursor-encoding" "An editor expecting an application-mode Up key may ignore the normal arrow sequence. Both sides need to agree on the mode before the first keypress.")
  ("deckpam-selects-application-keypad" "An editor can assign keypad 1 to “go to the end” while the 1 above the letters still types a digit.")
  ("deckpnm-restores-numeric-keypad" "After a full-screen program exits, you should be able to type a number at the command prompt with the keypad again."))

(uses "dec-vt100/lines/"
  ("decdwl-halves-line-width" "A welcome screen centring a double-width title formats it across 40 columns because an 80-column row holds half as many double-width letters.")
  ("decdhl-halves-line-width" "A station display with 80 columns has room for just 40 characters across a double-height destination. A longer name needs an abbreviation.")
  ("erase-restores-single-width" "When a menu clears a double-height welcome banner with a full-screen erase, every row returns to 80 normal columns without separate line-by-line resets."))

(uses "dec-vt100/modes/"
  ("deccolm-selects-column-count" "A wide ledger formatted for 132-column paper fits across a single screen row once a report viewer switches the display from 80 to 132 columns.")
  ("deccolm-clears-screen-and-homes" "A viewer switching to 132 columns can start writing its top heading straight away because the width change already wiped the screen and moved the cursor home.")
  ("lnm-applies-to-vt-and-ff" "A report viewer can start each section at the left edge even when one page break uses a form feed and another uses a vertical tab.")
  ("decscnm-is-a-mode" "A program that flashes the display for an alert can restore the user’s original screen setting afterwards.")
  ("decanm-reset-enters-vt52-mode" "A launch script can switch the terminal to VT52 mode before starting an older forms program. Its two-byte cursor moves then work as originally written."))

(uses "dec-vt100/rendering/"
  ("decscnm-reverses-screen" "A brief reversal of the screen gives a visible warning when a bell would be hard to hear.")
  ("decdwl-doubles-glyph-width" "An operator console marks an urgent warning row as double width so broad letters stand out across a monochrome screen.")
  ("decdhl-draws-two-halves" "Writing the same text on paired top-half and bottom-half rows produces double-height clock digits or queue numbers readable from across a room.")
  ("decswl-draws-single-width-again" "A menu can reuse the row that held its wide title for a line of ordinary instructions. Otherwise only half the words may fit.")
  ("erase-draws-single-width-again" "Clearing the screen after showing a wide banner returns every cleared row to normal letter width so the next prompt does not appear stretched."))

(uses "dec-vt100/reports/"
  ("cpr-honours-origin-mode" "A form can record the row of an unfinished field and jump back to it later. It needn’t add the height of the fixed header to the number in the reply.")
  ("da1-vt100-parameters" "An editor starting up asks the terminal to identify itself and checks the option list in the reply before combining bold and underline on the same word.")
  ("decreqtparm-reply-shape" "A technician can compare the reported line speed, parity and character size with the settings on the computer’s serial port."))

(uses "dec-vt100/reset/"
  ("ris-reply-timing" "A login script that sends its prompt too soon after a reset may lose the first few letters while the terminal runs its self-test.")
  ("ris-resets-margins-and-origin-mode" "If a crashed program leaves a three-line scrolling area behind, a reset lets the shell use the whole screen again.")
  ("decaln-fills-screen-with-e" "On a cathode-ray display, a technician could check the alignment of the letters at the corners against those in the middle.")
  ("decaln-resets-margins-and-origin-mode" "A diagnostic program can follow the alignment pattern with a check of all four corners, even if the last application left a narrow scrolling region."))

(uses "dec-vt100/scroll/"
  ("decstbm-homes-cursor" "An editor that changes the margins to make room for a help line must then move the cursor back to the insertion point.")
  ("decstbm-homes-cursor-in-origin-mode" "Setting a scrolling region while origin mode is on places the cursor straight on the first cell of the new band, ready to write its top line.")
  ("decstbm-rejects-single-line-region" "When a split pane shrinks to one row, the editor must handle scrolling itself. An attempt to set equal margins leaves the old region in force.")
  ("decstbm-defaults-to-full-screen" "Before exiting, a pager sends the margin command with no row numbers to restore full-screen scrolling regardless of how tall the window is.")
  ("ind-moves-down-one-line" "A box-drawing routine can print a vertical bar character, step back one column with backspace, and move straight down the same column with an index command.")
  ("ind-stays-on-bottom-margin" "A live log pane sitting on its bottom row sends index commands as new lines arrive, scrolling older rows up while keeping the cursor on that bottom line.")
  ("ind-scrolls-only-the-region" "An installer can leave a progress bar on the bottom row while a list of installed files scrolls above it.")
  ("ri-stays-on-top-margin" "When a reader scrolls back one line, the editor only has to supply the newly exposed text at the top of the page.")
  ("ri-scrolls-only-the-region" "Scrolling backwards inside a mail reader's message pane shifts only the middle band of rows, holding both the top folder bar and bottom help line steady.")
  ("index-outside-region-never-scrolls" "Writing a notice on a status line below the scrolling region never nudges the document above it even if a stray line feed slips into the text."))

(uses "dec-vt100/sgr/"
  ("sgr-attributes-combine" "A manual viewer can turn on bold for a heading and add underline to a filename inside it so that word shows both styles together.")
  ("sgr-persists-across-cursor-moves" "A menu panel turns reverse video on once and jumps across several rows to paint a solid highlighted box without repeating the style code on every line.")
  ("erase-leaves-cells-unattributed" "A highlighted menu item can shrink from “Save a copy” to “Save”. Erasing the tail removes the rest of the highlight too."))

(uses "dec-vt100/tabs/"
  ("ht-stops-at-last-column" "A table writer can use a final tab to reach the right edge. If it still has a field to print, it must check how much room remains."))

(uses "dec-vt100/wrap/"
  ("decawm-pending-wrap" "A full-screen panel can draw a corner piece in row 24, column 80 without scrolling row 1 off the top because the terminal waits for another printable character before wrapping.")
  ("pending-wrap-cleared-by-cursor-motion" "After writing an 80-character status bar right into the last column, sending a carriage return cancels the waiting wrap so the next update overwrites the same row.")
  ("pending-wrap-survives-sgr" "If a highlighted search result ends in column 80, the first ordinary letter after it belongs at the start of the next line.")
  ("decawm-reset-overwrites-last-column" "A process viewer can keep each command on one row, however long its arguments are. It must truncate the text itself if it wants to preserve the first 80 characters."))

(uses "ecma-48/controls/"
  ("bs-moves-back-one-position" "A spinner can replace one symbol with the next by stepping back one place between frames.")
  ("cr-moves-to-line-home" "A file downloader updates 42% to 43% on one row by sending a carriage return to jump back to column 1 without moving down.")
  ("lf-moves-to-following-line" "When automatic newline translation is off, a program must pair carriage return with line feed because a bare line feed drops straight down the current column and staggers text.")
  ("vt-preserves-character-position" "A column of figures stays aligned if a report starts each new line with a vertical tab while the cursor is at the start of the column.")
  ("ff-preserves-character-position" "A viewer showing a printer file must also send a carriage return if it wants the text after a page break to start at the left edge."))

(uses "ecma-48/cursor/"
  ("cup" "To change the last digit of a spreadsheet total, the program can jump straight to row 14, column 28 and send one digit.")
  ("cup-default-parameters" "A system monitor can start every refresh in the top-left corner with three bytes on a seven-bit connection.")
  ("cuu-moves-cursor-up" "A multi-line build display climbs up five rows in one move to rewrite five parallel progress bars in place.")
  ("cud-moves-cursor-down" "A screen library steps straight down three rows in column 40 with a single cursor-down command when nothing in between needs changing.")
  ("cuf-moves-cursor-right" "When you change the quantity and price on an invoice, the program can skip over the unchanged item description between them.")
  ("cub-moves-cursor-left" "When you move left across an edited command line, the shell sends a cursor-left command to back the cursor up over existing text without reprinting the row.")
  ("hvp-moves-cursor-to-line-and-column" "A viewer opening a saved text drawing may find both forms of the cursor jump in the file. Missing one can put a whole border in the wrong place.")
  ("cha-moves-cursor-to-column" "A directory listing or build log jumps straight to column 48 on the current row so right-hand timestamps line up regardless of filename length.")
  ("hpa-moves-cursor-to-column" "A print preview can start each amount at the same column, however long its label is.")
  ("vpa-moves-cursor-to-line" "A table viewer editing one column of numbers can jump straight to row 18 while keeping its current horizontal column unchanged.")
  ("cnl-moves-to-start-of-later-line" "A table renderer skips two blank spacer rows and lands at column 1 in a single move before printing the next section.")
  ("cpl-moves-to-start-of-earlier-line" "A multi-line test runner rewinds four rows and lands at column 1 in one command before rewriting its worker status lines.")
  ("hpr-moves-cursor-right" "An invoice program can move past the units field to fill in the price without having to know where the row starts.")
  ("vpr-moves-cursor-down" "To compare Monday’s sales with Friday’s in the same column, a spreadsheet can move down four rows without calculating Friday’s row number.")
  ("cht-moves-to-later-tab-stop" "A table formatter can reach the fourth field from the first in one move, even if the three intervening gaps have different widths.")
  ("cbt-moves-to-earlier-tab-stop" "When you press Shift-Tab on a data-entry screen, the form program sends one backward-tab command to jump the cursor to the previous field boundary."))

(uses "ecma-48/erase/"
  ("ed-zero-erases-to-end-of-screen" "When you dismiss a list of possible completions, the shell can remove all the suggestions below the prompt in one go.")
  ("ed-one-erases-from-start-of-screen" "A chat program can clear the conversation without losing a half-written message on row 24. It starts the erase at the last column of row 23.")
  ("ed-two-erases-whole-screen" "A repeating status monitor wipes the whole screen every two seconds before drawing a fresh snapshot of system figures.")
  ("el-zero-erases-to-end-of-line" "Recalling a short command over a longer one in shell history prints the short command and erases to the end of the row so leftover letters vanish.")
  ("el-one-erases-from-start-of-line" "A time-stamped log can hide the time by erasing back to the start of the row from the last digit. The message stays in place.")
  ("el-two-erases-whole-line" "An installer wipes an entire temporary spinner row clean and returns to column 1 before printing a permanent completion line.")
  ("ech-erases-characters-at-cursor" "A form screen blanks an eight-character postcode field in place while leaving the vertical box border in column 9 untouched."))

(uses "ecma-48/edit/"
  ("dch-deletes-characters" "When you delete a letter midway through a 70-character command, the shell sends one delete-character code so the terminal pulls the tail left without re-sending it.")
  ("il-inserts-blank-lines" "When you split a paragraph, an editor can ask the terminal to make room for the new line. It only has to send the text that changed.")
  ("dl-deletes-lines" "Cutting a line in an editor sends one delete-line command to pull lower rows up, leaving only the single newly exposed bottom line to transmit.")
  ("irm-inserts-written-characters" "On a slow line, the difference can be an entire sentence. Inserting a missing ASCII letter takes just one byte once insert mode is on.")
  ("ich-inserts-blank-characters" "An editor opens a six-column blank gap at the cursor in one step before writing a six-letter word into the middle of an existing line."))

(uses "ecma-48/reports/"
  ("cpr-reply" "Before printing a fresh prompt, a shell asks where the cursor sits so a column past 1 reveals a previous command whose output lacked a final newline.")
  ("da-request-answered" "A program can follow an optional query with an identity request. When the identity reply arrives, it knows it can stop waiting for the earlier answer.")
  ("dsr-five-answered-with-status" "A serial line monitor asks the terminal whether it is ready and waits for the working-order reply before sending a login screen."))

(uses "ecma-48/scroll/"
  ("nel-moves-to-start-of-next-line" "A program displaying one record per line can finish each record with a single control. The next record starts against the left margin.")
  ("ri-moves-cursor-up-one-line" "An editor can revisit the line above without knowing its row number. At the top margin the same command makes room for an earlier line.")
  ("su-moves-content-up" "Paging forward twelve lines in an editor slides existing screen rows up twelve places in one command so only the bottom twelve rows need drawing.")
  ("sd-moves-content-down" "Rolling a scroll wheel upwards by three lines tells the editor to shift screen rows down three places in one command and fill in the top three lines.")
  ("su-sd-leave-cursor-in-place" "A log viewer can leave the cursor at the bottom left and scroll up one row. It is already in position to write the next entry."))

(uses "ecma-48/sgr/"
  ("sgr-one-selects-bold" "A manual page turns bold on for section headings and command flags so key terms stand out on monochrome and colour screens alike.")
  ("sgr-four-selects-underline" "A compiler diagnostic underlines the offending variable name directly inside the quoted line of source code.")
  ("sgr-five-selects-blink" "An operator alarm board turns blinking on sparingly for unacknowledged fault rows that demand immediate attention.")
  ("sgr-seven-selects-negative-image" "A file viewer can highlight a search result by exchanging the text and background colours, even on a display with only two colours.")
  ("sgr-zero-cancels-all-renditions" "A shell ends every coloured prompt with a full style reset so commands you type afterwards appear in plain default text.")
  ("sgr-cancel-codes-clear-one-rendition" "Inside a bold heading, a document viewer can underline one linked phrase and switch off the underline alone while keeping the rest of the heading bold."))

(uses "ecma-48/tabs/"
  ("hts-sets-tab-stop" "A tab-setup command steps across the row and plants a tab stop every four columns so tab-indented source files line up at four-space intervals.")
  ("tbc-zero-clears-stop-at-cursor" "A report viewer merging two adjacent columns moves to the dividing tab stop and clears that single stop while leaving every other column stop intact.")
  ("tbc-no-parameter-means-zero" "A formatter that leaves out the optional number can remove a single unwanted tab stop without losing the layout of the remaining columns.")
  ("tbc-three-clears-all-stops" "Before setting custom column widths for a table, a formatter clears all existing eight-column stops in one command so old stops cannot snag tabs."))

(uses "ecma-35/designation/"
  ("scs-into-g0-takes-effect-at-once" "A simple box-drawing routine loads the line-drawing set straight into G0, sends lowercase letters to paint a top border, and loads ASCII back for the text inside.")
  ("scs-into-g1-waits-for-shift-out" "A full-screen program preloads line-drawing pieces into slot G1 during startup while plain startup text continues printing normally from G0.")
  ("locking-shifts-invoke-g0-and-g1" "Once slot G1 holds line-drawing pieces, a file manager flips between vertical frame bars and filenames using one shift-out byte and one shift-in byte per span.")
  ("designation-survives-locking-shifts" "A monitor can alternate between a chart and its labels on every refresh. It only has to load the line-drawing set once."))

(uses "ecma-35/invocation/"
  ("ls2-invokes-g2-until-shift-in" "A multilingual form keeping plain ASCII in G0 and box pieces in G1 can load accented letters into G2 and switch to G2 across a whole paragraph.")
  ("ss2-invokes-g2-for-one-character" "With ordinary text selected in G0, a program can borrow one accented letter from G2. The following letter comes from G0 automatically.")
  ("ls3-invokes-g3-until-shift-in" "A technical display holding a custom symbol set in G3 can switch to G3 across a circuit diagram while keeping G0, G1, and G2 undisturbed.")
  ("ss3-invokes-g3-for-one-character" "Printing one special currency or maths symbol from G3 inside plain text takes a single shift before that byte and needs no restore sequence afterwards."))

(uses "dec-vt102/edit/"
  ("dch-clamps-at-line-end" "On an 80-column screen, asking to delete 99 characters clears the rest of the current row. The field below it stays intact.")
  ("dch-leaves-cursor-in-place" "When replacing a word in place, an editor deletes the old letters at the cursor and immediately sends the new letters at that same unmoved column.")
  ("dch-il-dl-zero-means-one" "A screen library skips sending an insert-line or delete-character command when its computed count is zero because sending zero still shifts one row or cell.")
  ("il-dl-move-cursor-to-column-one" "An editor can insert a line from the middle of a paragraph. It can then send the new text straight away because the cursor is already at the left edge.")
  ("il-stays-inside-scrolling-region" "Opening a blank line inside the upper pane of a horizontal split shifts only that pane's rows down while the lower pane stays still.")
  ("dl-stays-inside-scrolling-region" "Deleting an item in a mail reader's top message list pulls the remaining subject lines up inside that band while leaving the message preview below untouched.")
  ("il-dl-ignored-outside-scrolling-region" "If a stray insert-line or delete-line code arrives while a program is updating a fixed top title bar outside the scrolling region, nothing on screen shifts.")
  ("irm-drops-characters-past-right-edge" "When you insert a digit into a full row, the figure at the far right falls off the screen. An editor must save it if it belongs on the next row.")
  ("irm-cursor-advances-as-in-replace" "A line editor can turn insert mode on, send a five-letter word into the middle of a line, and advance its own column count by five without asking where the cursor moved."))

(uses "dec-vt102/printer/"
  ("mc-zero-prints-screen" "A warehouse operator can print the completed order exactly as it appears on screen. The host needn’t send the order a second time.")
  ("mc-five-routes-to-printer" "A dispensary program turns printer-controller mode on to stream bottle-label text straight through the terminal to a local label printer without cluttering the screen.")
  ("mc-four-resumes-display" "After printing a label, the program can send the prompt for the next item to the screen without wasting another label.")
  ("decpex-selects-print-extent" "Limiting print extent to the scrolling region lets a report viewer print only the table rows in the middle of the screen while leaving out the top menu and bottom key bar.")
  ("decpff-controls-form-feed" "Turning print form-feed mode on appends a page-eject byte after each screen print so continuous paper advances cleanly to the top of the next sheet."))

(uses "dec-vt102/reset/"
  ("ris-resets-insert-mode" "Sending a full reset after an editor crashes with insert mode switched on restores normal typing over old text so the next prompt stops pushing stale letters right."))

(uses "dec-vt100/reports/da1-vt100-parameters"
  ("" (:in "dec-vt102") "An editor starting up checks for the VT102 identity code before using character-delete and line-insert commands in place of full-screen redraws.")
  ("" (:in "dec-vt220") "A program seeing 62 in the reply can choose VT220 commands and check the accompanying list for options such as programmable keys.")
  ("" (:in "dec-vt320") "A program that sees 63 at the start of the reply can select VT320 operation before asking which modes and margins are active.")
  ("" (:in "dec-vt420") "A split-screen program can look for 64 in the reply before trying to set separate left and right margins.")
  ("" (:in "dec-vt520") "A setup utility can recognise a level 5 terminal by the initial 65 and show the options it reports alongside that number."))

(uses "dec-vt220/edit/"
  ("ich-leaves-cursor-in-place" "An editor opens a four-column blank gap at column 12 and writes a four-letter word straight into columns 12 through 15 without moving the cursor first.")
  ("ich-zero-parameter-inserts-one" "If the gap for a new word is already wide enough, a text editor must skip the insertion command. Sending zero would add an unwanted space."))

(uses "dec-vt220/erase/"
  ("decsed-skips-protected-cells" "Choosing Clear Form on an order screen runs a selective screen erase that wipes every typed customer entry in one step while protected field labels stay put.")
  ("decsel-skips-protected-cells" "Clearing a mistyped postcode row with a selective line erase blanks the entry cells while keeping the protected Postcode label on that same line.")
  ("ed-and-el-ignore-protection" "When a form program exits, an ordinary whole-screen erase wipes protected field labels and unprotected user entries alike to leave a blank page.")
  ("decsc-saves-protection-state" "While drawing protected labels, a form can pause to update an unprotected clock. After restoring the cursor it can continue with the next label.")
  ("selective-erase-leaves-cursor-in-place" "Running a selective line erase from the first cell of a mistyped form field leaves the cursor waiting at the start of that field for fresh input.")
  ("ech-leaves-cursor-in-place" "A live dashboard blanks an eight-character time field in place and immediately writes the updated digits starting at that same column.")
  ("ech-zero-parameter-erases-one" "An empty selection should be harmless. Sending an erase count of zero would still remove the character under the cursor."))

(uses "dec-vt220/keyboard/"
  ("decudk-invokes-loaded-string" "An office menu loads a frequent status command into Shift-F6 so pressing Shift-F6 makes the terminal send the entire command line to the host at once."))

(uses "dec-vt220/level/"
  ("decscl-performs-soft-reset" "A login script can select a terminal level and clear the previous program’s margins and insert mode in the same step.")
  ("decscl-ignores-unsupported-level" "A script used with several terminal models might request level 4. On a level 2 terminal that request must leave the current layout alone.")
  ("decstr-ignored-at-level-one" "An older application may be partway through filling a form in VT100 mode. A soft reset intended for a newer terminal must leave its settings alone.")
  ("c1-csi-byte-starts-control-sequence" "An eight-bit program that sends 100 cursor jumps to refresh a display can save 100 bytes by using the shorter prefix.")
  ("s7c1t-selects-seven-bit-replies" "On a connection that strips the top bit of each byte, a host can request the two-byte prefix so cursor reports arrive intact.")
  ("s8c1t-selects-eight-bit-replies" "A host that reads eight-bit control codes can ask the terminal to start its cursor reports with a single byte.")
  ("decscl-pc-selects-reply-form" "A session startup script can pick the operating level and choose 7-bit or 8-bit terminal replies together in a single setup command."))

(uses "dec-vt220/modes/"
  ("dectcem-is-a-mode" "A pop-up menu can hide the cursor while it is open. By checking the setting first, it avoids making a previously hidden cursor visible when it closes.")
  ("decnrcm-is-a-mode" "A login script can switch on a national character set for a seven-bit accounting program and switch it off again for international text."))

(uses "dec-vt220/rendering/"
  ("dectcem-hides-cursor" "A system monitor hides the cursor while repainting twenty bars across the screen so a blinking block never flickers over half-drawn rows.")
  ("decdld-loads-custom-glyph" "A circuit viewer can upload the shape of a resistor and then put a copy anywhere on the screen with a single character."))

(uses "dec-vt220/reports/"
  ("da2-reply-shape" "When a key sequence goes wrong, a diagnostic tool can include the model and firmware version in its report.")
  ("dsr-printer-status-answered" "Before sending a fifty-page invoice run to the local printer port, a billing program asks the terminal whether a printer is connected and ready.")
  ("dsr-udk-status-answered" "Before loading shortcut strings into Shift-function keys, a menu asks the terminal whether the user locked programmable keys in setup.")
  ("dsr-keyboard-language-answered" "A help screen can choose key labels that match the layout of the keyboard plugged into the terminal."))

(uses "dec-vt220/reset/"
  ("decstr-keeps-cursor-position" "Before printing a fresh prompt, a shell can send a soft reset to clear stray terminal modes while keeping the cursor on the current line.")
  ("decstr-resets-origin-mode-and-margins" "Sending a soft reset after an interrupted split-screen program removes its scrolling region and origin mode while leaving the error message visible on screen.")
  ("decstr-turns-autowrap-off" "A shell that expects long commands to continue on the next row needs to turn wrapping back on after a soft reset.")
  ("decstr-resets-insert-mode" "If an editor leaves insert mode on, a soft reset lets a progress display replace its old digits without pushing them to the right.")
  ("decstr-resets-character-attributes" "If a build script stops midway through a bold highlighted error banner, a soft reset clears bold and protection settings for new text while keeping the banner readable.")
  ("decstr-resets-saved-cursor" "A program that restores the cursor before saving its own position starts in the top-left corner after a soft reset. It cannot jump back into a previous program’s form.")
  ("decstr-resets-character-sets" "After an accidental binary dump, the prompt may look like a string of box corners. A soft reset brings back ordinary letters without erasing the error message."))

(uses "dec-vt320/keyboard/"
  ("decnkm-selects-keypad-encoding" "A calculator opened inside an editor can switch to a numeric keypad while it is active. Reading the original setting lets it put the keypad back afterwards."))

(uses "dec-vt320/level/"
  ("da1-keeps-level-three-after-decscl" "Even after an older tool switches a VT320 down into VT100 mode, the next program asking what device is connected still sees level 3 and can turn full features back on.")
  ("da1-keeps-level-three-after-decscl" (:in "dec-vt420") "After a legacy script leaves a VT420 running in VT100 mode, the next split-screen program still sees code 64 in the identity reply and restores level-4 margins.")
  ("da1-keeps-level-three-after-decscl" (:in "dec-vt520") "A program starting after an older VT100-mode utility still reads code 65 in the identity reply and raises the VT520 back to level 5.")
  ("decscl-sixty-one-drops-vt300-reports" "Staying silent on newer mode and cursor queries while imitating a VT100 stops unexpected reply bytes from spilling into an older program's input field."))

(uses "dec-vt320/reports/"
  ("decrqm-ansi-mode-reports-set-or-reset" "An embedded input prompt asks whether insert mode is on so it can switch insert mode off while drawing and restore the caller's setting afterwards.")
  ("decrqm-dec-mode-reports-set-or-reset" "A wide-table viewer asks whether automatic line wrapping is on before turning wrapping off, letting it restore the user's original setting on exit.")
  ("decrqm-unknown-mode-answers-zero" "When a terminal answers 0, an editor can skip the optional feature immediately and carry on starting up.")
  ("decrqm-hem-answers-permanently-reset" "A settings panel can offer to turn on a mode that reports 2. If it reports 4 the control should stay disabled.")
  ("decrqss-reports-top-and-bottom-margins" "A pop-up alert asks where the active scrolling region sits, borrows the whole screen briefly, and puts the editor's exact top and bottom margins back.")
  ("decrqss-reports-graphic-rendition" "An editor about to draw a status bar can find out whether the surrounding text is bold or underlined, then put those styles back afterwards.")
  ("decrqss-reports-conformance-level" "A diagnostic tool can tell the difference between a terminal that only supports VT100 commands and a newer one temporarily running in VT100 mode by checking both the model and the active level.")
  ("decrqss-reports-character-protection" "A pop-up helper drawing over a data-entry form asks whether character protection is currently on so it leaves protection in the exact state the form expects.")
  ("decrqss-unknown-request-has-no-data" "When a program asks about an unfamiliar setting, an empty reply lets it move on to the next question without waiting for a timeout.")
  ("decrpss-valid-flag-is-zero" "A reader written for the VT320 could discard a valid setting from a later terminal if it checked only the first digit. It can also look for the setting itself in the reply.")
  ("deccir-reports-cursor-position" "A session switcher asks for the full cursor report to record the exact cursor row and column before swapping another program onto the screen.")
  ("deccir-reports-origin-and-wrap-flags" "Suspend an editor just after it fills column 80. To put the next letter on the right line when you return, the editor needs to know whether a wrap was pending.")
  ("deccir-reports-graphic-rendition" "Restoring text-style flags from a saved cursor report returns each switched session to its own bold, underline, or reverse-video state.")
  ("deccir-reports-character-sets" "Recording which character sets sit in G0 through G3 before switching sessions keeps a paused box-drawing screen from turning plain text into border pieces.")
  ("dectabsr-lists-tab-stops" "A report viewer can save the current tab positions before setting its own. Otherwise it has no way to reconstruct a layout the user arranged by hand.")
  ("decrsps-restores-tab-stops" "Sending the saved tab-stop list back to the terminal restores every previous stop in one message when the table viewer closes.")
  ("decrqupss-reports-supplemental-set" "An editor needs to know which character set the user selected before it can choose the right byte for an accented letter.")
  ("deccir-reports-character-protection" "Keeping the protection flag from the full cursor report ensures a resumed form screen carries on marking newly drawn field labels as protected."))

(uses "dec-vt420/checksum/"
  ("decrqcra-echoes-request-id" "A diagnostic program can check a header, a footer and a table in one batch. The number in each reply tells it which part of the screen the answer describes.")
  ("decrqcra-same-text-same-sum" "A test can compare a copied heading with the original without reading back the letters. Different sums would show that something changed in the copy.")
  ("decrqcra-one-cell-changes-sum" "If a status indicator changes from A to B, a monitor can detect the change by asking for a new sum over that area."))

(uses "dec-vt420/edit/"
  ("decic-inserts-columns" "Adding a narrow column into a visible spreadsheet sends one insert-column command to push existing columns right across every row inside the margins.")
  ("decdc-deletes-columns" "Panning right across unwrapped log lines deletes the leftmost column in one step so the viewer transmits only the newly exposed column at the right edge."))

(uses "dec-vt420/geometry/"
  ("decscpp-selects-132-columns" "An operator widens the page to 132 columns with this request to read a wide log line while keeping the text already on screen intact.")
  ("decslpp-sets-lines-per-page" "A document viewer asks for a 36-line page so a taller sheet of figures fits onto a single page in terminal memory.")
  ("decsnls-sets-lines-per-screen" "A code viewer asks the terminal to show 36 lines on screen at once in a compact font so a full taller page stays visible without scrolling."))

(uses "dec-vt420/keyboard/"
  ("decbkm-selects-backarrow-byte" "A login profile sets backarrow mode to match the host's erase character so pressing the Backspace key sends byte 8 or byte 127 from the terminal as expected."))

(uses "dec-vt420/level/"
  ("decscl-sixty-four-selects-level-four" "A split-screen program selects level-4 operation at startup so left-and-right margins and rectangular screen fills become active."))

(uses "dec-vt420/margins/"
  ("declrmm-gates-left-right-margins" "In the wrong mode a save-cursor command can be read as a change of margins. A program that needs side margins can switch the meaning deliberately.")
  ("decslrm-sets-left-and-right-margins" "A build log can scroll in columns 1 to 40 while the editor on the right stays still.")
  ("decslrm-homes-cursor" "After you move a pane divider, the editor must return the cursor to your text. Changing the side margins has moved it home.")
  ("decslrm-ignores-invalid-margins" "If a window shrinks until its right margin would fall to the left of its left margin, an editor still has the previous pair of settings to work with.")
  ("cup-honours-left-right-margins" "A drawing routine can start at row 1, column 1 in either pane of a split screen. The terminal adds the offset for that pane.")
  ("decawm-wraps-at-right-margin" "Long chat lines streaming into a 50-column left pane wrap at column 50 back to that pane's left edge without spilling over a member list in column 52.")
  ("cr-returns-to-left-margin" "A progress bar in the right pane can use a carriage return for each update without writing over the left pane.")
  ("ind-scrolls-only-margin-box" "Streaming log lines inside a right-hand margin box scrolls only columns 42 to 80 on each new line while source code in columns 1 to 40 stands still.")
  ("ich-dch-stay-inside-margins" "Inserting or deleting letters on a line in the left half of a side-by-side comparison never pushes or pulls text belonging to the right half.")
  ("il-dl-stay-inside-margins" "Opening a blank row inside a left-hand pane shifts down only the left half of the screen while lines in the right pane stay aligned."))

(uses "dec-vt420/pages/"
  ("np-moves-to-home-of-next-page" "An operator console pre-draws a help summary on page 2 of terminal memory and flips straight to its top-left corner in one next-page command.")
  ("pp-moves-to-home-of-preceding-page" "Closing the help screen on page 2 with one previous-page command flips straight back to the live order form waiting on page 1 without redrawing a single field."))

(uses "dec-vt420/rectangles/"
  ("deccra-copies-rectangle" "A program moving a panel can copy its contents four columns to the right and clear just the strip left behind.")
  ("decfra-fills-rectangle" "A dashboard shades a background panel or fills a solid bar-chart column by naming the rectangle and its fill character once.")
  ("decera-erases-rectangle" "Closing a pop-up menu in the middle of the screen blanks its exact 20-by-8 box in one step while text on either side stays untouched.")
  ("decsera-skips-protected-cells" "Running a selective rectangle erase over the left column of a two-column form clears its typed answers while sparing every protected field caption.")
  ("deccara-changes-attributes" "An arrow key can move a menu highlight from row 4 to row 5. The program changes the style of two rows without sending the menu text again.")
  ("decrara-reverses-attributes" "Flipping reverse video across a rectangular block selection in an editor highlights the block while keeping each letter's own bold or underline state intact.")
  ("decsace-selects-rectangle-or-stream" "Flipping this switch lets the same highlight command mark either a strict vertical table column or a sentence that wraps from one line to the next."))

(uses "dec-vt420/reports/"
  ("decrqde-reports-displayed-extent" "When a tall 36-row page scrolls inside a 24-row screen view, an editor asks which top row is currently showing so pop-up notices land in view.")
  ("decxcpr-reports-page" "A multi-page form program asks for the extended cursor report to check which memory page holds the cursor before clearing a field.")
  ("da3-reports-unit-id" "A technician can check which terminal is plugged into each serial port by reading its eight-digit hexadecimal identifier."))

(uses "dec-vt420/scroll/"
  ("decfi-scrolls-left-at-right-margin" "Stepping right at the right edge of an unwrapped 200-column table slides the visible columns one place left so the program draws only the newly revealed column.")
  ("decbi-scrolls-right-at-left-margin" "Stepping left at the left edge of a panned table slides the visible columns one place right so the program fills in only the column coming back into view."))

(uses "dec-vt520/colour/"
  ("decac-assigns-normal-text-colours" "A distinctive background can warn an operator that a session is connected to a production machine, even when the running program never selects colours.")
  ("decatc-assigns-attribute-colours" "Assigning cyan to bold text and yellow to underlined text gives an older monochrome data-entry screen clear colour cues without changing the program itself."))

(uses "dec-vt520/cursor/"
  ("decscusr-zero-selects-blinking-block" "Before exiting, an editor asks for cursor style 0 to hand the standard blinking block cursor back to the shell prompt.")
  ("decscusr-selects-block-styles" "A modal editor switches to a solid block cursor in command mode so you can see clearly which character cell a motion or delete will act upon.")
  ("decscusr-selects-underline-styles" "Switching to overwrite mode in an editor turns the cursor into a thin underline beneath the character that the next keystroke will replace."))

(uses "dec-vt520/"
  ("level/decscl-sixty-five-selects-level-five" "If a previous program left a VT520 in a compatibility mode, the next program can request level 5 and check that it took effect.")
  ("modes/decncsm-keeps-screen-on-column-change" "A viewer can widen a table to 132 columns without losing the first 80 columns it has already drawn.")
  ("rendering/decscusr-selects-visible-shape" "In an editor that uses a block for navigation and an underline for overwrite, the cursor tells you what the next key will do.")
  ("reports/dectid-selects-primary-da-answer" "Telling a newer terminal to answer basic identity queries as a VT102 lets an older program that rejects unknown model codes start up normally.")
  ("reports/da2-identifies-vt520" "Reading model number 64 in the detailed model report lets a terminal library tell a VT520 apart from an older VT420.")
  ("tabs/decst8c-sets-stops-every-eight-columns" "When a table viewer exits, one command can put tab stops back at eight-column intervals. The next program’s listings then line up as usual."))

(uses "xterm/"
  ("queries/da2-has-three-parameters" "A program asking xterm for its model and version reads the middle number of the three-field reply to check which release is running.")
  ("queries/da3-uses-zero-unit-id" "A script polling connected terminals for their factory unit number receives eight zeros from an xterm window, showing that no hardware serial number is attached.")
  ("modes/xtsave-xtrestore-private-modes" "A file picker opened at the command prompt can save the current mouse and wrap settings, use its own and restore both before returning to the shell.")
  ("queries/xtsmgraphics-answers-in-same-form" "An image previewer asks the terminal how many picture colour slots are available before reducing a photograph's palette to fit.")
  ("queries/xtqallowed-lists-allowed-features" "An editor starting up asks which restricted feature groups the user permits so it can skip clipboard or window-title queries right away when they are disallowed.")
  ("sgr/xtpushsgr-xtpopsgr-restore-attributes" "A spellchecker can underline a word halfway through a coloured line. Restoring the saved style removes the underline and preserves the colour.")
  ("wrap/xtrevwrap-backspace-returns-to-wrapped-line" "When you rub out a 120-character command that wrapped onto a second row, the host sends backspace bytes that step from column 1 back onto column 80 of the row above."))

(uses "xterm-mouse/events/"
  ("normal-reports-press-release" "A file manager can open a folder on release only if the pointer is still over the folder where the press began.")
  ("highlight-handshake-completes" "In cooperative selection mode, a multi-pane program replies to a button press with the top and bottom rows of the clicked pane so the terminal highlights text only inside that box.")
  ("button-motion-requires-button" "A split pane needs to follow the pointer as you drag the divider. Once you let go, ordinary movement no longer needs to reach the program.")
  ("any-motion-reports-movement" "A chart can show a bar’s value as soon as you move the pointer over it, without waiting for a click.")
  ("utf8-encodes-coordinates" "On a 120-column window using UTF-8 mouse encoding, clicking at column 100 makes the terminal encode the column offset as a two-byte UTF-8 character.")
  ("sgr-encodes-press-release" "A spreadsheet on a wide screen can read clicks beyond column 223 and tell which mouse button you released.")
  ("urxvt-encodes-coordinates" "A program using the urxvt mouse format can read the column and row as decimal numbers, even beyond the range of the original one-byte coordinates.")
  ("sgr-pixel-uses-text-pixels" "A drawing canvas or image viewer turns pixel mouse reporting on so clicks and drags report exact pixel coordinates inside the text area for smooth panning.")
  ("focus-reports-transitions" "An editor turns focus reporting on so switching back to the terminal window delivers a focus-in report that prompts it to check whether open files changed on disk."))

(uses "xterm-mouse/modes/"
  ("mouse-tracking-modes-are-stored" "A system monitor can check that tracking is off before it exits. Otherwise clicks at the shell prompt may insert fragments of mouse reports into a command.")
  ("mouse-protocols-are-mutually-exclusive" "Opening a hover menu lets a program switch from click-only reporting to all-motion reporting and back again on close with only the latest choice active.")
  ("mouse-encodings-are-mutually-exclusive" "When a screen library enables one mouse coordinate format and then selects a newer decimal format, the second choice replaces the first so report styles never mix.")
  ("focus-event-mode-is-stored" "Switching focus notifications off before returning to the shell stops window switches from typing stray focus codes into your next command."))

(uses "xterm-modified-keys/"
  ("encoding/modify-other-keys-level-one" "A tabbed editor can assign Ctrl-1 to its first tab and keep the plain 1 key for typing a digit.")
  ("encoding/modify-other-keys-level-two" "A completion menu can use Ctrl-Space as a shortcut without taking over the zero byte a user might want to insert in a file.")
  ("encoding/format-other-keys-selects-csi-u" "Choosing the alternate report spelling makes the terminal end modified-key reports with lowercase u so an editor can read modified keys through a single parser.")
  ("modes/xtmodkeys-sets-modify-other-keys" "An editor can turn on more detailed key reports for its own shortcuts, then restore the terminal’s initial setting for the next program.")
  ("modes/xtqmodkeys-answers-through-decrqss" "A pop-up tool launched inside an editor asks for the current extended-keyboard setting through the general settings query so it can put the editor's level back on exit."))

(uses "bracketed-paste/"
  ("events/paste-wraps-when-enabled" "With both paste markers, a shell can leave all three lines of a pasted command at the prompt for review. The first two newlines needn’t run anything.")
  ("events/paste-unwrapped-when-disabled" "A program expecting plain input would take the extra marker bytes as part of the answer. Switching the markers off lets it accept a pasted reference number.")
  ("modes/bracketed-paste-mode-is-stored" "A shell switches paste markers off right before starting a child program and turns them back on before drawing the next prompt."))

(uses "osc-52-clipboard/clipboard/"
  ("osc-fifty-two-sets-and-reads-selection" "If the terminal permits it, a remote editor can copy an error message to your desktop clipboard and read it back to check the transfer."))

(uses "xterm-color-control/colour/"
  ("osc-four-reports-palette-colour" "Before loading a temporary colour scheme, a theme tool asks the terminal for the red, green, and blue values of its numbered palette entries so it can restore them later.")
  ("osc-four-sets-palette-colour" "A daylight theme can change what a program’s choice of “blue” looks like without editing the program’s colour settings.")
  ("osc-ten-eleven-set-default-colours" "A remote login can tint the background and choose a contrasting text colour, making the remote session easier to pick out among several windows."))

(uses "xterm-extended-sgr-color/colour/"
  ("sgr-38-5-selects-indexed-colour" "A status bar or syntax theme picks muted greys and accent shades by number from the 256-colour palette for both text and backgrounds.")
  ("sgr-38-2-semicolon-direct-colour" "A colour picker can preview a particular shade by sending its three components, even when the current palette has no exact match.")
  ("sgr-colon-forms-select-colours" "In a colour such as red 4, green 5 and blue 80, the first two numbers also mean underline and blink. Colons tell the parser that all three belong to the colour."))

(uses "xterm-alt-screen/alt-screen/"
  ("1049-saves-and-restores-cursor" "After a manual viewer closes, the shell can write its next prompt where the viewer started, even if you quit from the middle of a page.")
  ("1049-clears-alternate-screen-on-entry" "Opening a short five-line note in a pager starts on a freshly wiped second screen with no leftover lines from an earlier editor session.")
  ("1049-restores-normal-screen-on-exit" "Closing an editor after fixing a file brings back the compiler error lines you were reading on the main screen a moment earlier.")
  ("1047-clears-alternate-screen-on-exit" "An editor can clear the second screen as it leaves. A later program that draws just a few lines there won’t show a leftover page of the previous file.")
  ("1048-saves-and-restores-cursor" "A prompt helper can save the cursor, add a right-aligned clock and return to the input field without switching screens.")
  ("ed-three-erases-saved-lines" "A long build log can still be visible above a cleared prompt. A separate erase removes it from the terminal’s saved lines."))

(uses "xterm-title/title/"
  ("osc-two-sets-window-title" "A shell updates the window title with the current project folder before each prompt so you can spot the right build window in your desktop window list.")
  ("osc-zero-sets-title-and-icon-label" "A prompt script updates both the main window title bar and the minimised taskbar label together in a single command.")
  ("title-stack-push-and-pop" "An editor saves the shell's window title onto the terminal's title stack on startup, shows the open filename while running, and pops the shell's title back on exit.")
  ("xtsmtitle-reports-title-in-hexadecimal" "A script can read a title containing accented letters as pairs of hexadecimal digits and decode the original bytes without losing a letter."))

(uses "xterm-queries/"
  ("checksum/xtchecksum-bit-one-stops-negation" "A test program that adds up character codes itself can compare the total directly with xterm’s reply once it switches off the usual minus sign.")
  ("queries/xtversion-reports-name-and-version" "Over a remote connection where the environment variable says only a generic terminal type, a multiplexer asks the terminal for its exact program name and version number.")
  ("queries/xtgettcap-answers-known-capability" "An editor running on a remote host can ask how many colours the terminal supports, even if the host’s terminal database is out of date.")
  ("queries/xtgettcap-rejects-unknown-capability" "Answering an unknown capability name promptly with a not-found reply lets a program send several capability questions at startup without waiting on a timeout.")
  ("queries/xtreportsgr-reports-common-attributes" "An automated display check asks which text styles apply across a heading row to confirm every letter is bold and underlined without taking a screenshot."))

(uses "xterm-winops/winops/"
  ("xtwinops-18-reports-text-area-in-characters" "A program using a serial connection may get a window size of zero from the operating system. It can ask the terminal directly before laying out a form.")
  ("xtwinops-19-reports-screen-in-characters" "Before asking to widen a window, a dashboard asks how many rows and columns of text would fit across the user's whole monitor.")
  ("xtwinops-14-16-report-pixel-sizes" "An inline image viewer asks for the pixel size of the text area and of a single character cell so it can scale a photograph to an exact grid of rows and columns.")
  ("xtwinops-11-reports-window-state" "A live chart monitor asks whether the terminal window is open or minimised so it can pause heavy redraws while nobody can see the window."))

(uses "kitty/sgr/"
  ("sgr-221-resets-only-bold" "A log viewer printing a bold error code inside a faint timestamp line turns off bold alone afterwards so the rest of the timestamp stays faint.")
  ("sgr-222-resets-only-faint" "Inside a bold section heading, a viewer dims a bracketed revision number and cancels only the faintness afterwards so the closing words stay bold."))

(uses "kitty-keyboard-protocol/keyboard/"
  ("all-keys-as-escape" "A game can use the same kind of key report for the arrow keys and for letters such as W, A, S and D.")
  ("alternate-key-identity" "Including both the unshifted and shifted letter codes in a Ctrl-Shift-I report lets an editor match a user shortcut written in either form.")
  ("associated-text" "Asking for typed text inside each key report lets an input box insert accented letters straight from the report while still spotting raw key shortcuts.")
  ("base-layout-alternate-key" "A shortcut defined by the position of a key on a US keyboard can stay under the same finger when you switch to a Cyrillic layout.")
  ("clear-selected-flags" "When leaving a drawing tool, a program turns off key-release reporting alone while keeping shortcut disambiguation switched on.")
  ("detect-before-da1" "An editor can ask about keyboard support and then request a terminal identity. If only the identity comes back, it can keep using traditional key sequences.")
  ("disambiguated-ascii-chords" "A shortcut recorder can capture Ctrl-Space and Ctrl-Shift combinations separately while letting ordinary letters pass straight into a text field.")
  ("disambiguated-control-i" "With disambiguation on, an editor can bind Ctrl-I to jump forward in navigation history while keeping the Tab key free for indentation or completion.")
  ("disambiguated-escape" "A modal editor can leave insert mode as soon as you press Escape. It no longer has to wait to see whether the byte starts an arrow-key sequence.")
  ("editing-key-release-gated" "An editor that asks for release events can still read ordinary Tab and Enter bytes. To follow a held Backspace all the way to release, it has to request reports for every key as well.")
  ("functional-key-codes" "A terminal music player binds Play, Pause, and Volume keys alongside high function keys using their dedicated key numbers.")
  ("functional-key-table" "Using a tilde ending for F3 reports keeps modified F3 presses distinct from cursor-position replies, which end with capital R.")
  ("independent-screen-stacks" "A shell can use simple key reports on the main screen while a game saves several combinations on the alternate screen. Restoring one set of choices leaves the other alone.")
  ("keypad-distinct-identity" "A 3D viewer or game binds number-pad keys 1, 3, and 7 to camera angles while top-row digits 1, 3, and 7 choose tools, regardless of Num Lock.")
  ("legacy-c0-keys" "At a plain login prompt, Tab and Enter still arrive as single bytes. The program can read them without a keyboard protocol parser.")
  ("legacy-ctrl-ascii-map" "With extra keyboard features turned off, pressing Ctrl-C or Ctrl-I still sends the traditional single control byte that older programs and terminal drivers expect.")
  ("legacy-cursor-key-mode" "An older menu can recognise the familiar three-byte arrow sequences after it switches the cursor keys to application mode.")
  ("legacy-enter-exception" "Keeping plain Enter, Tab, and Backspace as single bytes under basic disambiguation lets you type a command and press Enter normally if an editor crashes before cleaning up.")
  ("legacy-functional-cursor-keys" "A command line can use Right to advance one letter and Ctrl-Right to skip a word, even with the newer key reports switched off.")
  ("legacy-functional-editing-keys" "At the default legacy setting, pressing Insert or Page Up still sends the familiar number-and-tilde report that pagers and shells look for.")
  ("legacy-functional-f1-f12" "An older file manager can still offer F1 for help and F5 for copy without negotiating a keyboard protocol first.")
  ("legacy-keypad-equivalence" "Typing figures on the number pad with Num Lock on in legacy mode produces the exact same digit characters as the number row at the top of the keyboard.")
  ("legacy-text-modifier-matrix" "In legacy mode, pressing Alt with a letter still adds an escape byte in front so shell word-motion shortcuts work as usual.")
  ("lock-modifier-bits" "A password prompt reads the Caps Lock bit on incoming key reports to warn you straight away before you submit a mistyped passphrase.")
  ("modifier-as-key" "A push-to-talk program can open the microphone when you press Left Shift on its own and mute it when you release the key.")
  ("modifier-mask" "Combining held modifier bits into one number lets an editor bind Ctrl-Shift-I to an inspector panel while keeping Ctrl-I for another action.")
  ("multi-pop" "Closing two nested pop-up panels at once restores the underlying editor's keyboard settings in a single two-level pop command.")
  ("nested-stack" "A file manager can open an editor that wants different key reports. Closing the editor restores the file manager’s shortcuts.")
  ("or-flags" "An embedded key-shortcut recorder adds release reporting on top of the active settings without switching off features the surrounding application already enabled.")
  ("pop-default-one" "An editor that saved the keyboard settings once can omit the count when it asks for them back.")
  ("push-default-zero" "An editor can give an older utility traditional key sequences for the duration of one command, then return to its own shortcuts.")
  ("query-current-flags" "After asking for enhanced keyboard features, a library asks the terminal which settings are currently active to check what was accepted.")
  ("release-event" "A game keeps a vehicle accelerating smoothly from the initial key-press report until the matching key-release report arrives.")
  ("repeat-event" "An editor can let a held arrow key move through a line while treating a long press on Undo as a single edit.")
  ("replace-flags" "A program switching between a text-entry box and a game canvas replaces its active keyboard settings in one step without growing the saved stack.")
  ("shifted-alternate-key" "Reporting both the unshifted and shifted characters when Ctrl and Shift are held lets shortcuts such as Ctrl-Shift-I or Ctrl-Plus match reliably across layouts.")
  ("stack-full-evicts-oldest" "If a program keeps saving settings without restoring them, the most recent eight are still available. A caller several levels back may have to set its preferences again.")
  ("stack-underflow" "A recovery script that pops far more levels than were saved leaves the keyboard cleanly reset to zero with all extra reporting turned off.")
  ("super-hyper-meta-mask" "A shortcut editor can assign Super-T, Hyper-T and Meta-T to three different commands if the desktop passes the keys through."))

(uses "kitty-graphics-protocol/graphics/"
  ("opaque-rgb-placement" "A file browser can put a thumbnail beside each file name. Even a one-cell offset could make a picture appear beside the wrong file.")
  ("query-rgb-replies" "At startup, a file manager sends a tiny one-pixel trial image with the query action to check whether inline graphics work before falling back to block characters.")
  ("conflicting-identifiers-error-prefix" "If a picture request contains two conflicting identifiers, the error tells the viewer to correct the request before trying again.")
  ("query-does-not-store" "A thumbnail viewer can try out the protocol without leaving a test image in the terminal. It must upload the real picture before asking to show it.")
  ("transmission-acknowledged" "A slide viewer can upload the next picture in advance and wait for confirmation before changing slides.")
  ("placement-acknowledged" "A program can put the same status icon in four pane headers. The placement number tells it which copy each reply refers to.")
  ("missing-image-enoent" "If the terminal discarded an older cached thumbnail to free memory, a missing-image reply tells the file manager to upload those pixels again.")
  ("delete-frees-image" "After you scroll past a directory of large photographs, a file viewer deletes the stored images by ID so the terminal frees their pixel memory."))

(uses "wcwidth-spec/width/"
  ("exceptions" "In text copied from a manual, a soft hyphen can be hard to spot. An editor following this convention still leaves room for one cell when it places the cursor.")
  ("hangul" "A file list can line up the sizes of Korean files even when a name stores the parts of a Hangul syllable separately.")
  ("indic" "If a table formatter and terminal count a group of joined Devanagari consonants differently, the next column starts in the wrong place.")
  ("marks" "In a column headed “café”, an accent added to the final e needs no space of its own. The heading still fits in four cells.")
  ("modifiers" "A chat window showing a thumbs-up followed by a skin-tone modifier aligns the timestamp after the message by counting the pair together as two cells.")
  ("narrow" "Every aligned column in a file listing or process table relies on plain Latin, Greek, and Cyrillic letters advancing the cursor by one cell each.")
  ("regional" "A country selector can reserve two cells per flag and start every country name in the same column.")
  ("spacing-marks" "An editor handling a vowel sign on its own needs to know whether it advances the cursor before placing the next letter.")
  ("vs15" "A narrow status bar can use the text form of the watch symbol and reserve one cell for it under this convention.")
  ("vs16" "A shell prompt adding an emoji-style selector after a heart or warning sign keeps the typing cursor aligned when both prompt and terminal widen the symbol to two cells.")
  ("wide" "Side-by-side panes showing Chinese, Japanese, or Korean log lines keep their vertical divider straight because each wide character spans two cells.")
  ("zwj" "A directory showing a family emoji beside a name can leave two cells for the whole sequence, however many people the symbol depicts."))

(uses "terminal-unicode-core/width/"
  ("clusters" "An editor can place the next letter after an accented character without counting each of three stacked accents as a separate column.")
  ("disable" "Before handing the screen to a program that measures one code point at a time, an editor can check that cluster mode is off.")
  ("enable" "A table formatter can check that the terminal accepted cluster mode before relying on it to line up names containing emoji.")
  ("overwrite" "Correcting an accented letter to a plain B in a name should remove the accent too. Otherwise the new letter inherits a mark from the old one.")
  ("vs15" "A clock in a status bar must reserve two cells for a watch symbol even when it requests the text version. Reserving one would put the next field in the middle of the symbol.")
  ("vs16" "In a chat message, asking for the emoji version of a heart makes it two cells wide. The next word must start beyond both cells.")
  ("zwj" "A chat client can put the time beside a joined family emoji without leaving a gap for each family member."))

(uses "osc8-hyperlinks/"
  ("cells/close-already-closed" "A log formatter can end every row with the same close command. It needn’t remember whether that row contained a link.")
  ("cells/direct-switch-changes-target" "A file listing can give adjacent names different destinations. Opening the second link is enough to end the first.")
  ("cells/linked-cell-and-unlinked-neighbor" "A compiler can make the file name clickable and leave the comma immediately after it as ordinary punctuation.")
  ("cells/overwrite-clears-link" "When a status display overwrites an old clickable web address row with plain status words, clicking those new words no longer opens the old link.")
  ("parser/st-keeps-control-text-invisible" "A compiler can keep a diagnostic legible on a terminal that understands the control string but offers no way to open a link. Only the file name should appear."))

(uses "synchronized-output-2026/"
  ("modes/sync-mode-is-stored" "Before grouping several screen changes together, a program can check whether the terminal remembers that it was asked to hold the display.")
  ("reports/sync-keeps-parser-running" "An editor can ask for the cursor position while it is still laying out a screen. If the reply waited for the final update, each side could be waiting for the other.")
  ("rendering/sync-holds-until-explicit-release" "Holding visible updates while an editor clears and redraws split panes prevents half-drawn borders or blank flashes from appearing between refreshes."))

(uses "in-band-resize-2048/"
  ("modes/resize-mode-is-stored" "A program can check that size reports are enabled before it starts waiting for them. Otherwise it may miss the next window change.")
  ("reports/resize-enable-notifies" "A remote program can lay out its first screen as soon as it enables size reports, without a second trip across the network.")
  ("reports/resize-reenable-notifies" "When a paused full-screen program resumes in the foreground, turning resize messages on again triggers a fresh size report that reveals any resize missed while suspended.")
  ("reports/resize-completion-notifies" "As you drag a window corner, an image viewer can use the new row and pixel counts together to resize a photograph and the caption beneath it.")
  ("reports/resize-reset-suppresses" "Switching resize messages off on exit stops later window size changes from typing raw size-report codes onto your shell command line."))

(uses "telnet-nvt/"
  ("negotiation/refuses-unsupported-option" "If a server asks for an option the client lacks, an explicit refusal lets the server decide whether the session can continue without it.")
  ("input/return-sends-nvt-newline" "When you press Return at a remote login prompt, the client sends the network's carriage-return and line-feed pair so the remote server accepts the finished line.")
  ("input/doubles-iac-in-binary-data" "A file might contain a run of white pixels encoded with byte 255. The receiving program must get the original pixel values even though Telnet also uses 255 to introduce a command."))

(uses "dumb/output/"
  ("auto-margin-wraps" "A 140-character compiler warning on an 80-column display continues on the next row. The program printing the warning can leave the line break to the display.")
  ("unknown-controls-have-no-effect" "A progress indicator that tries to step back and replace its last letter leaves both letters visible on a display with no cursor commands."))
