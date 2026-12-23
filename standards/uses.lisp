;; Concrete software uses for each tested behaviour, displayed beside the
;; rule explanation on standard comparison pages. Each form names a shared ID
;; prefix followed by behaviour suffixes and their prose. (:in STANDARD) marks
;; an overridden version specific to that target.

(uses "dec-vt52/cursor/"
  ("cursor-moves-stop-at-edges" "A menu program can send ESC A to move the cursor up to the top choice and rely on the display stopping at row 1 without wrapping or scrolling.")
  ("esc-h-homes-cursor" "Before redrawing a directory listing, a program sends the home command so its heading starts cleanly at row 1, column 1.")
  ("esc-y-addresses-line-and-column" "An order form can jump straight to row 12, column 30 in four bytes and overwrite a single price field while leaving the rest of the screen untouched.")
  ("esc-y-ignores-out-of-range-values" "A program sending an out-of-range row number keeps the cursor on its current row while moving to the new column, whereas clamping would drag text to the bottom row.")
  ("esc-i-moves-cursor-up" "A form editor can step up one row in the same column to revise the figure directly above a total without sending a full row-and-column jump."))

(uses "dec-vt52/erase/"
  ("esc-j-erases-to-end-of-screen" "When a help viewer replaces a twenty-line page with an eight-line summary, erasing to the end of the screen wipes the twelve leftover lines in two bytes.")
  ("esc-k-erases-to-end-of-line" "Updating a status line from a long filename notice to Ready erases to the end of the row so old trailing letters disappear without padding spaces to column 80."))

(uses "dec-vt52/"
  ("modes/esc-less-than-returns-to-ansi-mode" "After an older VT52 utility exits, a session script sends the return-to-ANSI command so the next full-screen program can use standard cursor jumps again.")
  ("reports/esc-z-identifies-as-vt52" "A login script probing an unknown serial line can ask the VT52 identity question when newer queries go unanswered and choose VT52 screen codes from the three-byte reply.")
  ("scroll/esc-i-at-top-scrolls-down" "When you scroll backwards one line at the top of a file viewer, the program sends a reverse line feed at row 1 so the display shifts all 23 lower lines down and only the new top line has to be sent."))

(uses "dec-vt100/charset/"
  ("special-graphics-draws-lines" "A menu or mixer screen switches to the line-drawing set so ordinary lowercase letters paint crisp box corners and borders over a 7-bit connection.")
  ("scs-uk-set-shows-pound" "An invoice program running over a 7-bit link selects the British character set so byte 35 prints pound signs beside sterling totals."))

(uses "dec-vt100/cursor/"
  ("cup-clamps-to-screen" "A screen-sizing tool can jump the cursor to row 999, column 999 and ask where it landed so the clamped position reveals the window's true height and width.")
  ("cup-zero-parameter-means-one" "A program that counts screen coordinates from zero and sends row 0, column 0 still lands cleanly in the top-left corner at row 1, column 1.")
  ("cup-honours-origin-mode" "A form viewer that pins a two-row header above a scrolling work area turns on origin mode so its drawing routine can address the work area starting at row 1.")
  ("cuu-stops-at-top-margin" "Moving the cursor up by 99 rows inside a split pane parks it reliably on the pane's top row without invading a fixed title bar above.")
  ("cud-stops-at-bottom-margin" "A chat window keeping messages in a scrolling band above its input line can move the cursor down freely without overwriting the prompt row below.")
  ("cuf-stops-at-right-margin" "A shell drawing a clock at the right edge can push the cursor far to the right and step back by eight columns, knowing it stopped cleanly at the last column.")
  ("cub-stops-at-left-margin" "A progress bar can ask to move left by 200 columns to snap straight back to column 1 regardless of how many characters printed so far.")
  ("cursor-moves-treat-zero-as-one" "A screen library skips sending a relative cursor move whenever the computed distance is zero because a move count of zero still shifts the cursor by one cell.")
  ("cursor-moves-never-scroll" "Moving the cursor down on the bottom row of an editor leaves the top line of the file anchored on screen because plain cursor moves never scroll.")
  ("bs-stops-at-left-margin" "A simple prompt loop rubbing out characters can send extra backspaces and stay safely in column 1 without wrapping onto the line above.")
  ("vt-and-ff-act-as-line-feed" "Streaming a plain-text report that embeds printer form-feed breaks advances cleanly by one row on screen so nothing jumps or vanishes.")
  ("decsc-saves-cursor-position" "A status bar timer can tell the terminal to save the typing position, jump to the top corner to update the time, and put the cursor straight back where you were typing.")
  ("decsc-saves-graphic-rendition" "When an editor writing bold text saves the cursor to draw a reverse-video ruler on the bottom row, restoring the cursor brings bold text back for the next letter.")
  ("decsc-saves-character-set" "Midway through drawing a bordered box, a window routine can save the cursor, switch to plain letters for the title, and restore the line-drawing set in one step.")
  ("decsc-saves-origin-mode" "A status routine can save the cursor from inside a region-relative pane, switch to whole-screen rows to update row 24, and restore region-relative counting on return."))

(uses "dec-vt100/erase/"
  ("ed-leaves-cursor-in-place" "A file viewer displaying a short ten-line note erases the leftover screen lines below and writes its end-of-file marker right where the cursor already sits.")
  ("ed-two-leaves-cursor-in-place" "A screen-clearing command follows its whole-screen erase with a separate jump to row 1, column 1 because erasing the screen leaves the cursor where the old prompt ended.")
  ("el-leaves-cursor-in-place" "A live download meter erases old digits from the cursor to the end of the row and writes the new speed right at that column."))

(uses "dec-vt100/keyboard/"
  ("decckm-selects-cursor-encoding" "A full-screen editor switches arrow keys into application mode on startup and listens for those specific reports from the terminal, so arrow keys stop working if normal codes arrive.")
  ("deckpam-selects-application-keypad" "An editor can put the numeric keypad into application mode so keypad keys send distinct command reports from the terminal while top-row number keys still type digits.")
  ("deckpnm-restores-numeric-keypad" "Before exiting, a full-screen program switches the keypad back to numeric mode so pressing keypad digits and Enter at the shell sends plain numbers and a carriage return again."))

(uses "dec-vt100/lines/"
  ("decdwl-halves-line-width" "A welcome screen centring a double-width title formats it across 40 columns because an 80-column row holds half as many double-width letters.")
  ("decdhl-halves-line-width" "A shop-floor display printing two-row double-height order numbers wraps them at column 40 so digits past the midpoint do not get clipped.")
  ("erase-restores-single-width" "When a menu clears a double-height welcome banner with a full-screen erase, every row returns to 80 normal columns without separate line-by-line resets."))

(uses "dec-vt100/modes/"
  ("deccolm-selects-column-count" "A wide ledger formatted for 132-column paper fits across a single screen row once a report viewer switches the display from 80 to 132 columns.")
  ("deccolm-clears-screen-and-homes" "A viewer switching to 132 columns can start writing its top heading straight away because the width change already wiped the screen and moved the cursor home.")
  ("lnm-applies-to-vt-and-ff" "A data logger streaming bare line feeds and form feeds with new-line mode on returns to column 1 on every page break as well as every line break.")
  ("decscnm-is-a-mode" "An editor can flash a silent visual alert by turning dark-on-light screen mode on briefly and switching it off again, relying on the terminal to track both changes.")
  ("decanm-reset-enters-vt52-mode" "A wrapper script running an older VT52 form program switches the terminal out of ANSI mode before launch so two-byte VT52 cursor commands take effect."))

(uses "dec-vt100/rendering/"
  ("decscnm-reverses-screen" "Someone reading in a bright room can flip the whole page to dark letters on a light background, and a program can pulse the same setting for a silent visual bell.")
  ("decdwl-doubles-glyph-width" "An operator console marks an urgent warning row as double width so broad letters stand out across a monochrome screen.")
  ("decdhl-draws-two-halves" "Writing the same text on paired top-half and bottom-half rows produces double-height clock digits or queue numbers readable from across a room.")
  ("decswl-draws-single-width-again" "When a plain paragraph scrolls onto row 5 where a double-width heading sat, marking row 5 single-width again shrinks its letters back to normal proportions.")
  ("erase-draws-single-width-again" "Clearing the screen after showing a wide banner returns every cleared row to normal letter width so the next prompt does not appear stretched."))

(uses "dec-vt100/reports/"
  ("cpr-honours-origin-mode" "A form routine working inside an origin-mode region asks the terminal for the cursor row and feeds that region-relative row number straight back into a later cursor jump.")
  ("da1-vt100-parameters" "An editor starting up asks the terminal to identify itself and checks the option list in the reply before combining bold and underline on the same word.")
  ("decreqtparm-reply-shape" "A serial communications tool can ask the terminal for its parity, character size, and line speed so the host port settings match."))

(uses "dec-vt100/reset/"
  ("ris-reply-timing" "A terminal reset command waits briefly after sending a full reset to hardware so fresh setup sequences are not dropped during the power-on self-test.")
  ("ris-resets-margins-and-origin-mode" "Sending a full reset after a crashed full-screen program clears any stranded three-row scrolling band and restores whole-screen output at the top-left corner.")
  ("decaln-fills-screen-with-e" "Technicians used the full-screen grid of capital E letters to square up CRT geometry, and test tools use the same fill to spot off-by-one erase mistakes.")
  ("decaln-resets-margins-and-origin-mode" "After stamping the screen-alignment grid of E letters, a test program can jump directly to rows 1 through 24 because the pattern also clears custom margins and origin mode."))

(uses "dec-vt100/scroll/"
  ("decstbm-homes-cursor" "A screen library follows every margin change with an explicit cursor jump because setting a scrolling region always sends the cursor back to the top-left corner.")
  ("decstbm-homes-cursor-in-origin-mode" "Setting a scrolling region while origin mode is on places the cursor straight on the first cell of the new band, ready to write its top line.")
  ("decstbm-rejects-single-line-region" "If you shrink a split window until one pane asks for equal top and bottom margins, the terminal ignores the one-row request and leaves the previous layout intact.")
  ("decstbm-defaults-to-full-screen" "Before exiting, a pager sends the margin command with no row numbers to restore full-screen scrolling regardless of how tall the window is.")
  ("ind-moves-down-one-line" "A box-drawing routine can print a vertical bar character, step back one column with backspace, and move straight down the same column with an index command.")
  ("ind-stays-on-bottom-margin" "A live log pane sitting on its bottom row sends index commands as new lines arrive, scrolling older rows up while keeping the cursor on that bottom line.")
  ("ind-scrolls-only-the-region" "An installer pins a progress bar to the bottom row and sets a scrolling region above it so streaming build output scrolls smoothly while the bar stays put.")
  ("ri-stays-on-top-margin" "When you scroll up one line at the top of an editor, the program sends reverse index at the top margin so visible lines slide down and open a blank row under the cursor.")
  ("ri-scrolls-only-the-region" "Scrolling backwards inside a mail reader's message pane shifts only the middle band of rows, holding both the top folder bar and bottom help line steady.")
  ("index-outside-region-never-scrolls" "Writing a notice on a status line below the scrolling region never nudges the document above it even if a stray line feed slips into the text."))

(uses "dec-vt100/sgr/"
  ("sgr-attributes-combine" "A manual viewer can turn on bold for a heading and add underline to a filename inside it so that word shows both styles together.")
  ("sgr-persists-across-cursor-moves" "A menu panel turns reverse video on once and jumps across several rows to paint a solid highlighted box without repeating the style code on every line.")
  ("erase-leaves-cells-unattributed" "On a classic monochrome terminal, erasing to the end of the line while reverse video is on leaves plain dark blanks behind a highlighted title."))

(uses "dec-vt100/tabs/"
  ("ht-stops-at-last-column" "Printing a wide tab-separated table clamps extra tabs at the final column, keeping each record on its own row."))

(uses "dec-vt100/wrap/"
  ("decawm-pending-wrap" "A full-screen panel can draw a corner piece in row 24, column 80 without scrolling row 1 off the top because the terminal waits for another printable character before wrapping.")
  ("pending-wrap-cleared-by-cursor-motion" "After writing an 80-character status bar right into the last column, sending a carriage return cancels the waiting wrap so the next update overwrites the same row.")
  ("pending-wrap-survives-sgr" "If a search tool highlights a match ending in column 80 and resets text styling before printing column 81, that next character still wraps cleanly onto the row below.")
  ("decawm-reset-overwrites-last-column" "A process viewer turns automatic wrapping off so 200-character command lines stop at the right edge while keeping strictly one process per row."))

(uses "ecma-48/controls/"
  ("bs-moves-back-one-position" "A command prompt rubs out a mistyped letter by sending backspace, space, and backspace, while a spinner animates in place by stepping back one column on each tick.")
  ("cr-moves-to-line-home" "A file downloader updates 42% to 43% on one row by sending a carriage return to jump back to column 1 without moving down.")
  ("lf-moves-to-following-line" "When automatic newline translation is off, a program must pair carriage return with line feed because a bare line feed drops straight down the current column and staggers text.")
  ("vt-preserves-character-position" "A pre-formatted report that uses vertical tabs to skip between sections keeps its horizontal column indentation across each vertical move.")
  ("ff-preserves-character-position" "A paginated printout containing form-feed bytes keeps its current horizontal column position when streamed to a screen."))

(uses "ecma-48/cursor/"
  ("cup" "Changing a single digit at row 14, column 28 in a spreadsheet sends one cursor jump and the new digit while leaving the other 1,919 cells untouched.")
  ("cup-default-parameters" "A monitor dashboard begins each full-screen refresh with the short three-byte cursor jump that omits both numbers to land at row 1, column 1.")
  ("cuu-moves-cursor-up" "A multi-line build display climbs up five rows in one move to rewrite five parallel progress bars in place.")
  ("cud-moves-cursor-down" "A screen library steps straight down three rows in column 40 with a single cursor-down command when nothing in between needs changing.")
  ("cuf-moves-cursor-right" "When the first and third words on a line change around an unchanged twelve-letter middle word, an editor skips across the middle word with one cursor-right move.")
  ("cub-moves-cursor-left" "When you move left across an edited command line, the shell sends a cursor-left command to back the cursor up over existing text without reprinting the row.")
  ("hvp-moves-cursor-to-line-and-column" "Older form drivers and text-art viewers position every cell with this second row-and-column jump code, so layouts break if a terminal handles only the common form.")
  ("cha-moves-cursor-to-column" "A directory listing or build log jumps straight to column 48 on the current row so right-hand timestamps line up regardless of filename length.")
  ("hpa-moves-cursor-to-column" "A program whose terminal description picks this second column-jump code uses it to line up table figures horizontally on the active row.")
  ("vpa-moves-cursor-to-line" "A table viewer editing one column of numbers can jump straight to row 18 while keeping its current horizontal column unchanged.")
  ("cnl-moves-to-start-of-later-line" "A table renderer skips two blank spacer rows and lands at column 1 in a single move before printing the next section.")
  ("cpl-moves-to-start-of-earlier-line" "A multi-line test runner rewinds four rows and lands at column 1 in one command before rewriting its worker status lines.")
  ("hpr-moves-cursor-right" "A forms package built for strict standard conformance uses this relative horizontal step to move right across unchanged fields on the same row.")
  ("vpr-moves-cursor-down" "A forms package built for strict standard conformance uses this relative vertical step to move down to a lower field in the same column.")
  ("cht-moves-to-later-tab-stop" "A spreadsheet or table formatter hops forward across three tab stops in one command to land cleanly on the fourth column.")
  ("cbt-moves-to-earlier-tab-stop" "When you press Shift-Tab on a data-entry screen, the form program sends one backward-tab command to jump the cursor to the previous field boundary."))

(uses "ecma-48/erase/"
  ("ed-zero-erases-to-end-of-screen" "Dismissing a multi-row completion list beneath a shell prompt erases from the cursor to the bottom of the screen to sweep every suggestion row away.")
  ("ed-one-erases-from-start-of-screen" "A chat window keeping its input line on row 24 can erase from row 23 up to the top of the screen to clear old messages while leaving the prompt untouched.")
  ("ed-two-erases-whole-screen" "A repeating status monitor wipes the whole screen every two seconds before drawing a fresh snapshot of system figures.")
  ("el-zero-erases-to-end-of-line" "Recalling a short command over a longer one in shell history prints the short command and erases to the end of the row so leftover letters vanish.")
  ("el-one-erases-from-start-of-line" "Deleting back to the start of a line in a custom prompt can blank everything from column 1 to the cursor in one erase command.")
  ("el-two-erases-whole-line" "An installer wipes an entire temporary spinner row clean and returns to column 1 before printing a permanent completion line.")
  ("ech-erases-characters-at-cursor" "A form screen blanks an eight-character postcode field in place while leaving the vertical box border in column 9 untouched."))

(uses "ecma-48/edit/"
  ("dch-deletes-characters" "When you delete a letter midway through a 70-character command, the shell sends one delete-character code so the terminal pulls the tail left without re-sending it.")
  ("il-inserts-blank-lines" "Opening a new line in the middle of an editor sends one insert-line command so the display pushes lower lines down and the editor transmits only the new row.")
  ("dl-deletes-lines" "Cutting a line in an editor sends one delete-line command to pull lower rows up, leaving only the single newly exposed bottom line to transmit.")
  ("irm-inserts-written-characters" "With insert mode switched on over a slow link, typing missing letters into the middle of a sentence shifts trailing text right at a cost of one byte per letter.")
  ("ich-inserts-blank-characters" "An editor opens a six-column blank gap at the cursor in one step before writing a six-letter word into the middle of an existing line."))

(uses "ecma-48/reports/"
  ("cpr-reply" "Before printing a fresh prompt, a shell asks where the cursor sits so a column past 1 reveals a previous command whose output lacked a final newline.")
  ("da-request-answered" "An editor starting up appends this standard device-identity question after optional feature probes so the guaranteed reply marks the end of unanswered questions without waiting for a timeout.")
  ("dsr-five-answered-with-status" "A serial line monitor asks the terminal whether it is ready and waits for the working-order reply before sending a login screen."))

(uses "ecma-48/scroll/"
  ("nel-moves-to-start-of-next-line" "A gateway translating mainframe records that end with a single next-line control sends one two-byte sequence to drop a row and return to column 1 together.")
  ("ri-moves-cursor-up-one-line" "When you scroll up one line at the top of a file viewer, the program sends reverse index to push visible lines down and writes the earlier line across row 1.")
  ("su-moves-content-up" "Paging forward twelve lines in an editor slides existing screen rows up twelve places in one command so only the bottom twelve rows need drawing.")
  ("sd-moves-content-down" "Rolling a scroll wheel upwards by three lines tells the editor to shift screen rows down three places in one command and fill in the top three lines.")
  ("su-sd-leave-cursor-in-place" "After scrolling screen text by five rows, an editor's tracked cursor row and column stay right where they were without needing an extra cursor jump."))

(uses "ecma-48/sgr/"
  ("sgr-one-selects-bold" "A manual page turns bold on for section headings and command flags so key terms stand out on monochrome and colour screens alike.")
  ("sgr-four-selects-underline" "A compiler diagnostic underlines the offending variable name directly inside the quoted line of source code.")
  ("sgr-five-selects-blink" "An operator alarm board turns blinking on sparingly for unacknowledged fault rows that demand immediate attention.")
  ("sgr-seven-selects-negative-image" "A file viewer highlights every search match in reverse video so hits stay readable under any user colour scheme.")
  ("sgr-zero-cancels-all-renditions" "A shell ends every coloured prompt with a full style reset so commands you type afterwards appear in plain default text.")
  ("sgr-cancel-codes-clear-one-rendition" "Inside a bold heading, a document viewer can underline one linked phrase and switch off the underline alone while keeping the rest of the heading bold."))

(uses "ecma-48/tabs/"
  ("hts-sets-tab-stop" "A tab-setup command steps across the row and plants a tab stop every four columns so tab-indented source files line up at four-space intervals.")
  ("tbc-zero-clears-stop-at-cursor" "A report viewer merging two adjacent columns moves to the dividing tab stop and clears that single stop while leaving every other column stop intact.")
  ("tbc-no-parameter-means-zero" "A screen library sending the shorter parameterless clear-tab code keeps the rest of the row's stops intact only when the missing number defaults to zero.")
  ("tbc-three-clears-all-stops" "Before setting custom column widths for a table, a formatter clears all existing eight-column stops in one command so old stops cannot snag tabs."))

(uses "ecma-35/designation/"
  ("scs-into-g0-takes-effect-at-once" "A simple box-drawing routine loads the line-drawing set straight into G0, sends lowercase letters to paint a top border, and loads ASCII back for the text inside.")
  ("scs-into-g1-waits-for-shift-out" "A full-screen program preloads line-drawing pieces into slot G1 during startup while plain startup text continues printing normally from G0.")
  ("locking-shifts-invoke-g0-and-g1" "Once slot G1 holds line-drawing pieces, a file manager flips between vertical frame bars and filenames using one shift-out byte and one shift-in byte per span.")
  ("designation-survives-locking-shifts" "A system monitor loads line-drawing characters into slot G1 once at startup and flips between G0 and G1 thousands of times without reloading the set."))

(uses "ecma-35/invocation/"
  ("ls2-invokes-g2-until-shift-in" "A multilingual form keeping plain ASCII in G0 and box pieces in G1 can load accented letters into G2 and switch to G2 across a whole paragraph.")
  ("ss2-invokes-g2-for-one-character" "To drop a single accented letter from G2 into an English word, a program uses a single shift that borrows one character and returns straight to G0.")
  ("ls3-invokes-g3-until-shift-in" "A technical display holding a custom symbol set in G3 can switch to G3 across a circuit diagram while keeping G0, G1, and G2 undisturbed.")
  ("ss3-invokes-g3-for-one-character" "Printing one special currency or maths symbol from G3 inside plain text takes a single shift before that byte and needs no restore sequence afterwards."))

(uses "dec-vt102/edit/"
  ("dch-clamps-at-line-end" "To delete from the cursor to the end of a line, an editor can ask to delete 99 characters and rely on the terminal stopping at the line end while leaving the row below intact.")
  ("dch-leaves-cursor-in-place" "When replacing a word in place, an editor deletes the old letters at the cursor and immediately sends the new letters at that same unmoved column.")
  ("dch-il-dl-zero-means-one" "A screen library skips sending an insert-line or delete-character command when its computed count is zero because sending zero still shifts one row or cell.")
  ("il-dl-move-cursor-to-column-one" "When an editor inserts a blank row while the cursor sits at column 24 and immediately sends the new line's text, that text lands cleanly starting in column 1.")
  ("il-stays-inside-scrolling-region" "Opening a blank line inside the upper pane of a horizontal split shifts only that pane's rows down while the lower pane stays still.")
  ("dl-stays-inside-scrolling-region" "Deleting an item in a mail reader's top message list pulls the remaining subject lines up inside that band while leaving the message preview below untouched.")
  ("il-dl-ignored-outside-scrolling-region" "If a stray insert-line or delete-line code arrives while a program is updating a fixed top title bar outside the scrolling region, nothing on screen shifts.")
  ("irm-drops-characters-past-right-edge" "Typing extra letters into a full 80-column table row with insert mode on drops any characters pushed past column 80 without spilling onto the row beneath.")
  ("irm-cursor-advances-as-in-replace" "A line editor can turn insert mode on, send a five-letter word into the middle of a line, and advance its own column count by five without asking where the cursor moved."))

(uses "dec-vt102/printer/"
  ("mc-zero-prints-screen" "Choosing a print-screen option on a warehouse form tells the terminal to send all 24 visible rows out to an attached desk printer.")
  ("mc-five-routes-to-printer" "A dispensary program turns printer-controller mode on to stream bottle-label text straight through the terminal to a local label printer without cluttering the screen.")
  ("mc-four-resumes-display" "Once the last label line finishes streaming, turning printer-controller mode off sends incoming host bytes back to the screen for the next prompt.")
  ("decpex-selects-print-extent" "Limiting print extent to the scrolling region lets a report viewer print only the table rows in the middle of the screen while leaving out the top menu and bottom key bar.")
  ("decpff-controls-form-feed" "Turning print form-feed mode on appends a page-eject byte after each screen print so continuous paper advances cleanly to the top of the next sheet."))

(uses "dec-vt102/reset/"
  ("ris-resets-insert-mode" "Sending a full reset after an editor crashes with insert mode switched on restores normal typing over old text so the next prompt stops pushing stale letters right."))

(uses "dec-vt100/reports/da1-vt100-parameters"
  ("" (:in "dec-vt102") "An editor starting up checks for the VT102 identity code before using character-delete and line-insert commands in place of full-screen redraws.")
  ("" (:in "dec-vt220") "Seeing code 62 in the device-identity reply tells a program that soft resets, 8-bit character sets, and programmable function keys are available.")
  ("" (:in "dec-vt320") "Seeing code 63 in the device-identity reply tells a program that it can ask the terminal which modes and margins are active before changing them.")
  ("" (:in "dec-vt420") "Seeing code 64 in the device-identity reply tells a split-screen program that left-and-right margins and rectangular block copies are available.")
  ("" (:in "dec-vt520") "Seeing code 65 in the device-identity reply confirms level-5 features such as selectable cursor shapes alongside the listed hardware options."))

(uses "dec-vt220/edit/"
  ("ich-leaves-cursor-in-place" "An editor opens a four-column blank gap at column 12 and writes a four-letter word straight into columns 12 through 15 without moving the cursor first.")
  ("ich-zero-parameter-inserts-one" "A screen updater suppresses the insert-blank-characters command whenever zero cells need inserting because sending a zero count still opens a one-cell gap."))

(uses "dec-vt220/erase/"
  ("decsed-skips-protected-cells" "Choosing Clear Form on an order screen runs a selective screen erase that wipes every typed customer entry in one step while protected field labels stay put.")
  ("decsel-skips-protected-cells" "Clearing a mistyped postcode row with a selective line erase blanks the entry cells while keeping the protected Postcode label on that same line.")
  ("ed-and-el-ignore-protection" "When a form program exits, an ordinary whole-screen erase wipes protected field labels and unprotected user entries alike to leave a blank page.")
  ("decsc-saves-protection-state" "If a form routine drawing protected labels saves the cursor to update an unprotected corner clock, restoring the cursor turns protection back on for the next label.")
  ("selective-erase-leaves-cursor-in-place" "Running a selective line erase from the first cell of a mistyped form field leaves the cursor waiting at the start of that field for fresh input.")
  ("ech-leaves-cursor-in-place" "A live dashboard blanks an eight-character time field in place and immediately writes the updated digits starting at that same column.")
  ("ech-zero-parameter-erases-one" "A screen updater skips sending the erase-characters command when zero cells need clearing because a count of zero still blanks the character under the cursor."))

(uses "dec-vt220/keyboard/"
  ("decudk-invokes-loaded-string" "An office menu loads a frequent status command into Shift-F6 so pressing Shift-F6 makes the terminal send the entire command line to the host at once."))

(uses "dec-vt220/level/"
  ("decscl-performs-soft-reset" "Choosing an operating level at the start of a login script sets the command level and clears leftover margins, text styles, and insert mode from the previous program together.")
  ("decscl-ignores-unsupported-level" "Sending a level-4 request across a room of mixed terminals upgrades newer units while leaving older level-2 terminals working calmly without an unwanted reset.")
  ("decstr-ignored-at-level-one" "Switching a terminal down to VT100 compatibility mode ensures that stray soft-reset sequences cannot unexpectedly reset active settings.")
  ("c1-csi-byte-starts-control-sequence" "An 8-bit full-screen program can start each command with a single control byte in place of the two-byte escape prefix, trimming hundreds of bytes off a busy redraw.")
  ("s7c1t-selects-seven-bit-replies" "Over a 7-bit serial link, a host tells the terminal to format all function-key and cursor replies with two-byte escape prefixes so parity stripping never mangles them.")
  ("s8c1t-selects-eight-bit-replies" "On an 8-bit clean connection, a host can ask for one-byte control prefixes on incoming replies so every key or status report begins with a dedicated control byte.")
  ("decscl-pc-selects-reply-form" "A session startup script can pick the operating level and choose 7-bit or 8-bit terminal replies together in a single setup command."))

(uses "dec-vt220/modes/"
  ("dectcem-is-a-mode" "A pop-up picker can check whether the cursor-visibility switch is currently on, hide the cursor while drawing, and put the caller's exact visibility back on exit.")
  ("decnrcm-is-a-mode" "A session wrapper flips the national-alphabet switch on for an older 7-bit local accounting tool and turns it off again for 8-bit international text."))

(uses "dec-vt220/rendering/"
  ("dectcem-hides-cursor" "A system monitor hides the cursor while repainting twenty bars across the screen so a blinking block never flickers over half-drawn rows.")
  ("decdld-loads-custom-glyph" "A circuit or maths viewer uploads custom small letter shapes into the terminal's soft font so diagrams display symbols absent from built-in character sets."))

(uses "dec-vt220/reports/"
  ("da2-reply-shape" "A full-screen editor asks for the model and version report at startup to pick cursor-shape or mouse commands suited to that terminal family.")
  ("dsr-printer-status-answered" "Before sending a fifty-page invoice run to the local printer port, a billing program asks the terminal whether a printer is connected and ready.")
  ("dsr-udk-status-answered" "Before loading shortcut strings into Shift-function keys, a menu asks the terminal whether the user locked programmable keys in setup.")
  ("dsr-keyboard-language-answered" "An on-screen help bar asks the terminal which national keyboard layout is attached so its key legend matches the physical legends under the user's fingers."))

(uses "dec-vt220/reset/"
  ("decstr-keeps-cursor-position" "Before printing a fresh prompt, a shell can send a soft reset to clear stray terminal modes while keeping the cursor on the current line.")
  ("decstr-resets-origin-mode-and-margins" "Sending a soft reset after an interrupted split-screen program removes its scrolling region and origin mode while leaving the error message visible on screen.")
  ("decstr-turns-autowrap-off" "Because a strict soft reset switches automatic line wrapping off, a shell startup hook explicitly turns wrapping back on afterwards so long commands wrap onto the next row.")
  ("decstr-resets-insert-mode" "Sending a soft reset clears any stranded insert mode so typing at the next command prompt overwrites characters normally.")
  ("decstr-resets-character-attributes" "If a build script stops midway through a bold highlighted error banner, a soft reset clears bold and protection settings for new text while keeping the banner readable.")
  ("decstr-resets-saved-cursor" "Wiping any saved cursor position during a soft reset ensures that a later program restoring the cursor too early lands safely at row 1, column 1.")
  ("decstr-resets-character-sets" "After dumping a binary file accidentally leaves box-drawing symbols active, a soft reset brings plain ASCII letters back without clearing the screen."))

(uses "dec-vt320/keyboard/"
  ("decnkm-selects-keypad-encoding" "Exposing application keypad mode as an ordinary numbered switch lets a pop-up tool ask whether keypad mode is on and restore the parent editor's setting on exit."))

(uses "dec-vt320/level/"
  ("da1-keeps-level-three-after-decscl" "Even after an older tool switches a VT320 down into VT100 mode, the next program asking what device is connected still sees level 3 and can turn full features back on.")
  ("da1-keeps-level-three-after-decscl" (:in "dec-vt420") "After a legacy script leaves a VT420 running in VT100 mode, the next split-screen program still sees code 64 in the identity reply and restores level-4 margins.")
  ("da1-keeps-level-three-after-decscl" (:in "dec-vt520") "A program starting after an older VT100-mode utility still reads code 65 in the identity reply and raises the VT520 back to level 5.")
  ("decscl-sixty-one-drops-vt300-reports" "Staying silent on newer mode and cursor queries while imitating a VT100 stops unexpected reply bytes from spilling into an older program's input field."))

(uses "dec-vt320/reports/"
  ("decrqm-ansi-mode-reports-set-or-reset" "An embedded input prompt asks whether insert mode is on so it can switch insert mode off while drawing and restore the caller's setting afterwards.")
  ("decrqm-dec-mode-reports-set-or-reset" "A wide-table viewer asks whether automatic line wrapping is on before turning wrapping off, letting it restore the user's original setting on exit.")
  ("decrqm-unknown-mode-answers-zero" "An editor probing newer optional switches at startup reads a reply code of 0 as an immediate not-supported answer without waiting for a timeout.")
  ("decrqm-hem-answers-permanently-reset" "A terminal capability checker tells a switch that is permanently absent (code 4) apart from one that is merely turned off right now (code 2).")
  ("decrqss-reports-top-and-bottom-margins" "A pop-up alert asks where the active scrolling region sits, borrows the whole screen briefly, and puts the editor's exact top and bottom margins back.")
  ("decrqss-reports-graphic-rendition" "A startup check sets a sample text colour and asks the terminal to report its active text style to see whether 24-bit colour attributes were understood.")
  ("decrqss-reports-conformance-level" "A diagnostic tool asks which compatibility level is currently active so it knows which commands work right now alongside the terminal's maximum hardware level.")
  ("decrqss-reports-character-protection" "A pop-up helper drawing over a data-entry form asks whether character protection is currently on so it leaves protection in the exact state the form expects.")
  ("decrqss-unknown-request-has-no-data" "Asking a terminal that lacks cursor-shape support for its current cursor shape returns an empty settings reply at once so startup never stalls.")
  ("decrpss-valid-flag-is-zero" "A settings parser checks whether a non-empty setting value follows the reply header so it works across terminals using either 0 or 1 as the valid-request digit.")
  ("deccir-reports-cursor-position" "A session switcher asks for the full cursor report to record the exact cursor row and column before swapping another program onto the screen.")
  ("deccir-reports-origin-and-wrap-flags" "Saving the waiting-wrap flag from the full cursor report when suspending a program in column 80 ensures the next character printed after resume wraps onto the right row.")
  ("deccir-reports-graphic-rendition" "Restoring text-style flags from a saved cursor report returns each switched session to its own bold, underline, or reverse-video state.")
  ("deccir-reports-character-sets" "Recording which character sets sit in G0 through G3 before switching sessions keeps a paused box-drawing screen from turning plain text into border pieces.")
  ("dectabsr-lists-tab-stops" "Before planting custom column stops for a table, a viewer asks the terminal for its current list of tab stops and tucks the string away.")
  ("decrsps-restores-tab-stops" "Sending the saved tab-stop list back to the terminal restores every previous stop in one message when the table viewer closes.")
  ("decrqupss-reports-supplemental-set" "A text display library asks which accented character set the user picked in setup so upper-half character bytes show the intended European letters.")
  ("deccir-reports-character-protection" "Keeping the protection flag from the full cursor report ensures a resumed form screen carries on marking newly drawn field labels as protected."))

(uses "dec-vt420/checksum/"
  ("decrqcra-echoes-request-id" "A test runner sends a batch of rectangle checksum questions at once and matches each arriving answer back to its screen box by the echoed request number.")
  ("decrqcra-same-text-same-sum" "An automated check draws a command under test on one row and plain reference text on another, confirming they match when both rectangles report the same checksum.")
  ("decrqcra-one-cell-changes-sum" "A screen test catches a single misplaced or wrong-case letter inside a panel because any one-cell difference changes the reported four-digit checksum."))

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
  ("declrmm-gates-left-right-margins" "Keeping side margins gated behind their own switch lets older programs use the shared save-cursor escape code without accidentally squeezing the left and right margins.")
  ("decslrm-sets-left-and-right-margins" "A split-screen manager fences off columns 1 to 40 as a left pane so build output scrolls quickly inside that half while an editor on the right stays untouched.")
  ("decslrm-homes-cursor" "A split-screen manager follows every side-margin change with a cursor jump because updating the left and right margins always sends the cursor home.")
  ("decslrm-ignores-invalid-margins" "If dragging a vertical divider too far asks for a left margin to the right of the right margin, ignoring the bad pair keeps the existing panes readable.")
  ("cup-honours-left-right-margins" "With origin mode and side margins both on, a pane drawing routine jumps to row 1, column 1 to land cleanly at the top-left cell of its own vertical column.")
  ("decawm-wraps-at-right-margin" "Long chat lines streaming into a 50-column left pane wrap at column 50 back to that pane's left edge without spilling over a member list in column 52.")
  ("cr-returns-to-left-margin" "A progress bar updating inside an indented right-hand pane sends an ordinary carriage return and snaps back to that pane's left margin.")
  ("ind-scrolls-only-margin-box" "Streaming log lines inside a right-hand margin box scrolls only columns 42 to 80 on each new line while source code in columns 1 to 40 stands still.")
  ("ich-dch-stay-inside-margins" "Inserting or deleting letters on a line in the left half of a side-by-side comparison never pushes or pulls text belonging to the right half.")
  ("il-dl-stay-inside-margins" "Opening a blank row inside a left-hand pane shifts down only the left half of the screen while lines in the right pane stay aligned."))

(uses "dec-vt420/pages/"
  ("np-moves-to-home-of-next-page" "An operator console pre-draws a help summary on page 2 of terminal memory and flips straight to its top-left corner in one next-page command.")
  ("pp-moves-to-home-of-preceding-page" "Closing the help screen on page 2 with one previous-page command flips straight back to the live order form waiting on page 1 without redrawing a single field."))

(uses "dec-vt420/rectangles/"
  ("deccra-copies-rectangle" "Nudging a floating panel four columns to the right copies its entire rectangle inside terminal memory in one short command.")
  ("decfra-fills-rectangle" "A dashboard shades a background panel or fills a solid bar-chart column by naming the rectangle and its fill character once.")
  ("decera-erases-rectangle" "Closing a pop-up menu in the middle of the screen blanks its exact 20-by-8 box in one step while text on either side stays untouched.")
  ("decsera-skips-protected-cells" "Running a selective rectangle erase over the left column of a two-column form clears its typed answers while sparing every protected field caption.")
  ("deccara-changes-attributes" "Moving a selection bar down a menu sends two short rectangle-style commands to un-highlight row 4 and highlight row 5 without re-sending the menu words.")
  ("decrara-reverses-attributes" "Flipping reverse video across a rectangular block selection in an editor highlights the block while keeping each letter's own bold or underline state intact.")
  ("decsace-selects-rectangle-or-stream" "Flipping this switch lets the same highlight command mark either a strict vertical table column or a sentence that wraps from one line to the next."))

(uses "dec-vt420/reports/"
  ("decrqde-reports-displayed-extent" "When a tall 36-row page scrolls inside a 24-row screen view, an editor asks which top row is currently showing so pop-up notices land in view.")
  ("decxcpr-reports-page" "A multi-page form program asks for the extended cursor report to check which memory page holds the cursor before clearing a field.")
  ("da3-reports-unit-id" "An administrator polling serial ports across a terminal server asks each terminal for its eight-digit factory unit number to catalogue connected hardware."))

(uses "dec-vt420/scroll/"
  ("decfi-scrolls-left-at-right-margin" "Stepping right at the right edge of an unwrapped 200-column table slides the visible columns one place left so the program draws only the newly revealed column.")
  ("decbi-scrolls-right-at-left-margin" "Stepping left at the left edge of a panned table slides the visible columns one place right so the program fills in only the column coming back into view."))

(uses "dec-vt520/colour/"
  ("decac-assigns-normal-text-colours" "A login script on a live production machine sets ordinary text onto a distinct background colour so an operator notices straight away which host owns a monochrome program.")
  ("decatc-assigns-attribute-colours" "Assigning cyan to bold text and yellow to underlined text gives an older monochrome data-entry screen clear colour cues without changing the program itself."))

(uses "dec-vt520/cursor/"
  ("decscusr-zero-selects-blinking-block" "Before exiting, an editor asks for cursor style 0 to hand the standard blinking block cursor back to the shell prompt.")
  ("decscusr-selects-block-styles" "A modal editor switches to a solid block cursor in command mode so you can see clearly which character cell a motion or delete will act upon.")
  ("decscusr-selects-underline-styles" "Switching to overwrite mode in an editor turns the cursor into a thin underline beneath the character that the next keystroke will replace."))

(uses "dec-vt520/"
  ("level/decscl-sixty-five-selects-level-five" "A startup routine selects level-5 operation and asks the terminal to confirm the level before sending cursor-shape or eight-column tab resets.")
  ("modes/decncsm-keeps-screen-on-column-change" "Turning on no-clear column switching before widening the screen to 132 columns lets you inspect a wide error line without wiping the output already on screen.")
  ("rendering/decscusr-selects-visible-shape" "A quick glance at whether the cursor is a solid block or an underline tells you straight away whether the next keypress will move around or overwrite text.")
  ("reports/dectid-selects-primary-da-answer" "Telling a newer terminal to answer basic identity queries as a VT102 lets an older program that rejects unknown model codes start up normally.")
  ("reports/da2-identifies-vt520" "Reading model number 64 in the detailed model report lets a terminal library tell a VT520 apart from an older VT420.")
  ("tabs/decst8c-sets-stops-every-eight-columns" "When a custom table viewer exits, one five-byte reset restores standard tab stops every eight columns across the whole width of the screen."))

(uses "xterm/"
  ("queries/da2-has-three-parameters" "Vim reads the patch number in the middle field of xterm's three-number DA2 reply to enable SGR mouse tracking and true-colour escapes automatically.")
  ("queries/da3-uses-zero-unit-id" "VMS inventory scripts polling DA3 across mixed serial and X11 sessions receive a well-formed 00000000 reply that marks an xterm window carrying no hardware serial number.")
  ("modes/xtsave-xtrestore-private-modes" "fzf saves the parent shell's mouse and autowrap modes via XTSAVE on startup, runs its fuzzy picker, and restores the saved modes cleanly via XTRESTORE.")
  ("queries/xtsmgraphics-answers-in-same-form" "chafa and libsixel query XTSMGRAPHICS for available sixel colour registers before quantising a photograph's palette.")
  ("queries/xtqallowed-lists-allowed-features" "An editor probing XTQALLOWED at startup skips OSC 52 clipboard readback immediately when the user's xterm resource policy forbids selection queries.")
  ("sgr/xtpushsgr-xtpopsgr-restore-attributes" "Pushing active SGR attributes via XTPUSHSGR lets a linter underline one misspelt word inside a syntax-highlighted line and pop back to the exact surrounding RGB colour.")
  ("wrap/xtrevwrap-backspace-returns-to-wrapped-line" "With XTREVWRAP (?45) active in cooked tty mode, pressing Backspace at column 1 of a wrapped 120-character command backs smoothly onto column 80 of the row above."))

(uses "xterm-mouse/events/"
  ("normal-reports-press-release" "Clicking a directory in Midnight Commander with mode 1000 active delivers a press packet on button-down and waits for the matching release packet before opening the folder.")
  ("highlight-handshake-completes" "Applications using cooperative mode 1001 bound X11 text-selection sweeps to a single buffer pane, though modern tools avoid it because a stalled reply freezes xterm's pointer.")
  ("button-motion-requires-button" "tmux enables mode 1002 so dragging a pane divider streams live column updates while idle pointer motion across the window generates zero PTY traffic.")
  ("any-motion-reports-movement" "btop and graphical TUI dashboards enable mode 1003 to light up buttons and display data-point tooltips as the pointer glides across cells with no button held.")
  ("utf8-encodes-coordinates" "Older wide-screen curses builds used UTF-8 mode 1005 to click past column 223 before decimal SGR mode 1006 superseded multi-byte coordinate packets.")
  ("sgr-encodes-press-release" "Vim, tmux, and htop pair mouse tracking with SGR mode 1006 so clicks past column 223 arrive as plain ASCII integers and button releases preserve the button number via final lowercase m.")
  ("urxvt-encodes-coordinates" "Legacy terminal tools compiled for rxvt-unicode enable mode 1015 to receive decimal mouse coordinates across ultra-wide X11 monitors.")
  ("sgr-pixel-uses-text-pixels" "Terminal canvas and diagram viewers enable SGR-pixel mode 1016 to track smooth sub-cell pen strokes and pan zoomed images pixel by pixel.")
  ("focus-reports-transitions" "Neovim and Vim enable mode 1004 so receiving ESC [ I on window focus-in triggers checktime to reload files edited in another window."))

(uses "xterm-mouse/modes/"
  ("mouse-tracking-modes-are-stored" "Disabling mode 1000 cleanly when htop exits stops subsequent mouse clicks from dumping raw escape garbage onto the Bash command line.")
  ("mouse-protocols-are-mutually-exclusive" "Opening a hover menu lets a TUI promote tracking from mode 1000 to mode 1003 and drop back to mode 1000 on close with only the latest mode active.")
  ("mouse-encodings-are-mutually-exclusive" "Libraries that request mode 1015 followed by mode 1006 rely on the last accepted encoding replacing earlier ones so coordinate formats never mix.")
  ("focus-event-mode-is-stored" "Resetting mode 1004 before returning to the shell prevents Alt+Tab window switches from typing stray ESC [ O and ESC [ I sequences into a prompt."))

(uses "xterm-modified-keys/"
  ("encoding/modify-other-keys-level-one" "Enabling modifyOtherKeys level 1 lets Emacs and tmux bind window switches to Ctrl+1 and Ctrl+9, which ordinary terminals collapse into plain digits 1 and 9.")
  ("encoding/modify-other-keys-level-two" "Raising modifyOtherKeys to level 2 lets Vim distinguish Ctrl+Space auto-completion from Ctrl+@ and tell Ctrl+Shift+A apart from Ctrl+A.")
  ("encoding/format-other-keys-selects-csi-u" "Setting formatOtherKeys to 1 makes xterm emit CSI u key reports so editors with a single CSI u parser handle xterm and kitty chords through one code path.")
  ("modes/xtmodkeys-sets-modify-other-keys" "Vim sends XTMODKEYS on entry to unlock modified key chords and resets level 0 on exit so standard Ctrl shortcuts resume in the shell.")
  ("modes/xtqmodkeys-answers-through-decrqss" "A nested TUI launched from inside another terminal tool queries XTQMODKEYS via DECRQSS so it restores the caller's exact modifyOtherKeys level on exit."))

(uses "bracketed-paste/"
  ("events/paste-wraps-when-enabled" "Pasting a three-line shell snippet from a browser into Bash with mode 2004 on stages all three lines unexecuted in the Readline buffer until you press Return.")
  ("events/paste-unwrapped-when-disabled" "When ssh or sudo prompts for a password with mode 2004 off, pasting a passphrase delivers the exact characters without surrounding ESC [ 200 ~ and ESC [ 201 ~ markers.")
  ("modes/bracketed-paste-mode-is-stored" "Readline turns mode 2004 off right before fork-execing a child command and re-enables it before printing the next prompt."))

(uses "osc-52-clipboard/clipboard/"
  ("osc-fifty-two-sets-and-reads-selection" "Yanking a log trace in Neovim inside an SSH session and tmux pane sends an OSC 52 base64 write that lands straight in your local laptop's clipboard for pasting into a browser."))

(uses "xterm-color-control/colour/"
  ("osc-four-reports-palette-colour" "Theme switchers query OSC 4 slots with a question mark to archive the user's 16 ANSI RGB shades before loading a temporary project palette.")
  ("osc-four-sets-palette-colour" "Running a sunset theme script broadcasts OSC 4 updates across open PTYs, shifting every running shell and status bar to warm palette shades instantaneously.")
  ("osc-ten-eleven-set-default-colours" "Neovim and delta query OSC 11 at startup to pick light or dark syntax highlighting from the window's true background luminance, while SSH wrappers tint OSC 11 red on production hosts."))

(uses "xterm-extended-sgr-color/colour/"
  ("sgr-38-5-selects-indexed-colour" "htop meters and 256-colour Vim colourschemes pick subtle greys and accent hues from slots 16 through 255 across legacy SSH environments.")
  ("sgr-38-2-semicolon-direct-colour" "Neovim true-colour themes and chafa terminal renders emit semicolon 24-bit RGB sequences to match GUI hex palettes and paint smooth colour gradients.")
  ("sgr-colon-forms-select-colours" "Emitting ITU-T T.416 colon sub-parameters keeps an entire 24-bit RGB triple inside one SGR token so older parsers skip unknown colours cleanly without misreading channel 4 or 5 as underline or blink."))

(uses "xterm-alt-screen/alt-screen/"
  ("1049-saves-and-restores-cursor" "Quitting man git returns your shell prompt to the exact row beneath the command you ran, because mode 1049 saved and restored the normal-screen cursor.")
  ("1049-clears-alternate-screen-on-entry" "Opening a five-line file in less on mode 1049 starts on a blank alternate buffer with zero leftover text from a prior Vim session.")
  ("1049-restores-normal-screen-on-exit" "Closing Vim after checking a config file restores the compiler error lines you were reading on the normal screen a moment earlier.")
  ("1047-clears-alternate-screen-on-exit" "Exiting a program that uses mode 1047 scrubs the alternate buffer on departure so confidential text cannot flash briefly when the next mode-47 tool opens.")
  ("1048-saves-and-restores-cursor" "Terminfo entries splitting smcup into mode 1048 paired with mode 47 rely on 1048 preserving the shell's cursor position independently.")
  ("ed-three-erases-saved-lines" "Running clear on modern Linux distributions emits CSI 3 J alongside CSI 2 J so credentials printed earlier are purged from terminal scrollback."))

(uses "xterm-title/title/"
  ("osc-two-sets-window-title" "Zsh's precmd hook emits OSC 2 with the current repo and directory so users spot the right build window at a glance in their desktop window switcher.")
  ("osc-zero-sets-title-and-icon-label" "Default Bash prompts send OSC 0 to update both the main window title bar and the dock or taskbar icon label in a single escape.")
  ("title-stack-push-and-pop" "Vim pushes the shell's current window title with CSI 22 t at startup, displays the edited filename while running, and pops the shell's title back with CSI 23 t on quit.")
  ("xtsmtitle-reports-title-in-hexadecimal" "Enabling hexadecimal XTSMTITLE queries lets a session script archive and restore a UTF-8 window title without raw punctuation or control bytes corrupting the parser."))

(uses "xterm-queries/"
  ("checksum/xtchecksum-bit-one-stops-negation" "Test harnesses send XTCHECKSUM to disable VT420 bitwise negation so xterm and modern cross-check emulators compute identical positive DECRQCRA rectangle totals.")
  ("queries/xtversion-reports-name-and-version" "tmux sends CSI > 0 q (XTVERSION) across SSH connections where TERM merely says xterm-256color, enabling exact feature sets from replies such as XTerm(412) or ghostty.")
  ("queries/xtgettcap-answers-known-capability" "Vim queries XTGETTCAP for hex-encoded capability names such as RGB and key strings to configure true colour and function keys without consulting a stale remote terminfo file.")
  ("queries/xtgettcap-rejects-unknown-capability" "Promptly answering unknown XTGETTCAP names with DCS 0 + r ST lets Neovim fire a batch of capability probes at startup without stalling on a read timeout.")
  ("queries/xtreportsgr-reports-common-attributes" "Automated TUI tests call XTREPORTSGR over a header row to verify that every cell rendered bold and underlined without capturing screenshots."))

(uses "xterm-winops/winops/"
  ("xtwinops-18-reports-text-area-in-characters" "Connecting over a three-wire UART where TIOCGWINSZ returns 0 by 0, a serial setup tool sends CSI 18 t to learn the terminal's true row and column count.")
  ("xtwinops-19-reports-screen-in-characters" "Before requesting a wider window, a dashboard sends CSI 19 t to check how many character columns fit across the user's physical monitor.")
  ("xtwinops-14-16-report-pixel-sizes" "yazi and chafa query CSI 14 t and CSI 16 t to divide viewport pixels by cell pixels and size inline previews to an exact integer grid of cells.")
  ("xtwinops-11-reports-window-state" "A heavy telemetry monitor polls CSI 11 t and throttles chart repaints while the terminal window reports iconified state 2."))

(uses "kitty/sgr/"
  ("sgr-221-resets-only-bold" "A log formatter printing a bold error code inside a faint timestamp line closes the bold span with SGR 221 while leaving faint intensity intact for the rest of the line.")
  ("sgr-222-resets-only-faint" "Inside a bold section banner, a TUI dims a parenthetical commit hash with SGR 2 and cancels only the dimness with SGR 222 so the closing words stay bold."))

(uses "kitty-keyboard-protocol/keyboard/"
  ("all-keys-as-escape" "Terminal roguelikes and arcade games enable flag 8 so pressing WASD delivers uniform CSI u keycode packets unaffected by input-method text composition.")
  ("alternate-key-identity" "With flag 4 enabled, Kakoune and Helix match user bindings written either against unshifted key i with Ctrl+Shift or against the shifted capital I glyph.")
  ("associated-text" "Enabling flag 16 lets a TUI text widget insert composed dead-key or IME UTF-8 text straight from the CSI u packet while simultaneously checking raw key chords.")
  ("base-layout-alternate-key" "A writer typing Russian prose in Neovim presses Ctrl+С at the physical QWERTY C position, and flag 4's base-layout codepoint 99 fires Ctrl+C as expected.")
  ("clear-selected-flags" "Leaving a canvas drag tool clears event-type bit 2 via mode 3 while keeping chord disambiguation active.")
  ("detect-before-da1" "Neovim pipelines CSI ? u immediately ahead of CSI c on startup so receiving a DA1 reply alone proves immediately that kitty keyboard support is absent.")
  ("disambiguated-ascii-chords" "Flag 1 gives Helix distinct CSI u packets for Ctrl+Space, Alt+letter, and Ctrl+Shift+letter while ordinary typing continues arriving as plain UTF-8.")
  ("disambiguated-control-i" "In Neovim with flag 1 active, pressing Ctrl+I jumps forward through the jumplist while Tab stays free to trigger snippet expansion or completion.")
  ("disambiguated-escape" "Pressing Escape to leave insert mode in Helix or Neovim arrives as CSI 27 u, ending insert mode instantaneously with zero ttimeoutlen delay.")
  ("editing-key-release-gated" "Gating Enter release packets behind flag 8 ensures that if a program crashes with flag 2 left on, typing reset and pressing Enter at the shell emits no stray release escape.")
  ("functional-key-codes" "Terminal media players such as termusic bind Play, Pause, and Volume keys alongside F1 through F35 using the protocol's dedicated functional key numbers.")
  ("functional-key-table" "Legacy Shift+F3 sends a final-R CSI report identical to a row 1, column 2 CPR reply, whereas kitty's CSI 13 ~ encoding for F3 keeps cursor reports unambiguous.")
  ("independent-screen-stacks" "If a full-screen game on the alternate screen crashes via SIGKILL after pushing all five flags, switching back to the normal screen restores the shell's clean keyboard stack automatically.")
  ("keypad-distinct-identity" "Blender-style terminal viewers and roguelikes bind numeric-keypad 1, 3, and 7 to diagonal movement or camera angles while top-row digits 1, 3, and 7 select tools.")
  ("legacy-c0-keys" "With enhancement flags set to zero, Bash and vintage curses tools still receive raw 0x09 for Tab, 0x0D for Enter, and ESC [ Z for Shift+Tab.")
  ("legacy-ctrl-ascii-map" "With disambiguation off, pressing Ctrl+C still delivers raw byte 0x03 so the kernel line discipline generates SIGINT.")
  ("legacy-cursor-key-mode" "Classic ncurses binaries enabling DECCKM (?1) at flag level 0 still receive ESC O A through ESC O D on unmodified arrow presses.")
  ("legacy-enter-exception" "Keeping plain Enter, Tab, and Backspace as 0x0D, 0x09, and 0x7F under flag 1 lets a user type reset and press Enter if an editor dies before popping the stack.")
  ("legacy-functional-cursor-keys" "At flag level 0 with DECCKM off, Readline still receives traditional modified CSI C sequences on Ctrl+Right to hop forward by one word.")
  ("legacy-functional-editing-keys" "less and Bash at flag level 0 still receive classic CSI 5 ~ for Page Up and CSI 2 ~ for Insert.")
  ("legacy-functional-f1-f12" "Midnight Commander running at flag level 0 receives traditional ESC O P through CSI 24 ~ sequences for its F1-to-F10 bottom action bar.")
  ("legacy-keypad-equivalence" "Accountants entering numbers into a plain CLI prompt with Num Lock on receive ordinary ASCII digits from the numeric keypad at flag level 0.")
  ("legacy-text-modifier-matrix" "Bash users pressing Alt+B and Alt+F at flag level 0 still receive ESC b and ESC f to step backwards and forwards by word.")
  ("lock-modifier-bits" "A terminal sudo or vault prompt inspects the Caps Lock bit on incoming CSI u packets to display an immediate Caps Lock warning beside the password field.")
  ("modifier-as-key" "With flags 2 and 8 active, a terminal push-to-talk client keys the microphone the instant Left Control goes down on its own and mutes on release.")
  ("modifier-mask" "Editors inspect the combined modifier mask to bind Ctrl+Shift+P to a command palette while keeping Ctrl+P bound to quick file open.")
  ("multi-pop" "Unwinding three nested modal overlays in a TUI framework sends one CSI < 3 u command to pop all three keyboard states in a single step.")
  ("nested-stack" "Launching lazygit inside a floating Neovim terminal pushes lazygit's own keyboard flags on top of Neovim's stack and pops back to Neovim's exact mask on exit.")
  ("or-flags" "An embedded key-chord recorder enables release events with bitwise-OR mode 2 without disturbing flags the host application already turned on.")
  ("pop-default-one" "Editors emit the compact four-byte CSI < u in their exit handler to pop the single stack entry they pushed at startup.")
  ("push-default-zero" "Before spawning an old curses subprogram on the same screen, an editor sends CSI > u (defaulting to mask 0) to hand it legacy key bytes and pops its own flags back afterwards.")
  ("query-current-flags" "Libraries send CSI ? u after requesting flags to confirm which enhancement bits the emulator actually accepted.")
  ("release-event" "Terminal games keep a spaceship thrusting smoothly from the initial key-press packet until the matching event-type-3 release packet arrives.")
  ("repeat-event" "Marking auto-repeat packets with event type 2 lets an editor repeat j navigation smoothly while ignoring held-key repeats on destructive undo or delete chords.")
  ("replace-flags" "An application switching between a typing buffer and a raw game canvas overwrites its active stack slot in one CSI = flags u assignment.")
  ("shifted-alternate-key" "Zooming a terminal pane with Ctrl++ works reliably on US keyboards once flag 4 reports the shifted + codepoint alongside unshifted = and Shift.")
  ("stack-full-evicts-oldest" "Bounding the keyboard stack by evicting the oldest entry when full prevents a buggy recursive script from exhausting emulator memory via repeated pushes.")
  ("stack-underflow" "Emergency cleanup scripts send CSI < 99 u to drain any stranded stack entries and guarantee a reset to legacy mode 0.")
  ("super-hyper-meta-mask" "Users mapping window splits in Ghostty or kitty to Super+Enter or Hyper+H pass dedicated modifier bits straight to Neovim or tmux."))

(uses "kitty-graphics-protocol/graphics/"
  ("opaque-rgb-placement" "yazi, viu, and matplotlib terminal backends stream raw 24-bit RGB pixels via APC G and rely on exact channel ordering and cell placement.")
  ("query-rgb-replies" "yazi sends a 1-by-1 query action (a=q) at startup to detect kitty graphics support before falling back to sixel or Unicode half-blocks.")
  ("conflicting-identifiers-error-prefix" "Returning a structured EINVAL prefix when a client passes both i= and I= lets protocol libraries surface an actionable bug report during development.")
  ("query-does-not-store" "Probing support with action a=q and image ID 1 leaves slot 1 unallocated so the application's first real upload can freely reuse ID 1.")
  ("transmission-acknowledged" "A terminal slide presenter pre-uploads the next high-resolution slide with a=t and waits for OK before flipping placements instantaneously.")
  ("placement-acknowledged" "Rendering a reusable status icon across four pane headers with distinct p= placement IDs confirms via OK which placements succeeded.")
  ("missing-image-enoent" "When a terminal evicts an older cached thumbnail under memory pressure, receiving ENOENT on a=p tells yazi to re-upload the image data.")
  ("delete-frees-image" "Scrolling past a folder full of 4K photographs in yazi sends an image-id delete command to free the pixel buffers from GPU and host RAM."))

(uses "wcwidth-spec/width/"
  ("exceptions" "Pasting documentation prose containing U+00AD SOFT HYPHEN into Vim keeps the cursor aligned because wcwidth assigns soft hyphen one visible cell.")
  ("hangul" "Listing macOS HFS+ or APFS filenames in decomposed NFD Hangul jamo with ls or tmux keeps table borders straight when conjoining V and T jamo add zero extra cells.")
  ("indic" "Rendering Devanagari conjuncts in a multi-column CLI table keeps right-hand borders aligned when terminal and application agree on conjunct cell advance.")
  ("marks" "Drawing a Unicode box around café stored as cafe plus U+0301 COMBINING ACUTE ACCENT keeps the right border vertical because the combining mark adds zero columns.")
  ("modifiers" "Chat clients displaying thumbs-up plus U+1F3FD skin-tone modifier align timestamps after the message by counting the modified pair as two cells.")
  ("narrow" "Every column layout in ls, top, and Vim rests on ASCII, Greek, and Cyrillic letters advancing the cursor by one cell apiece.")
  ("regional" "Country tables printing two-letter regional-indicator flag pairs keep columns straight when each flag pair advances two cells in total.")
  ("spacing-marks" "Stepping across Indic words in a wcwidth-based line editor relies on isolated Mc spacing vowel signs matching the pinned zero-advance table.")
  ("vs15" "Status bars appending U+FE0E (VS15) to U+231A WATCH or dingbats request a single-cell monochrome symbol that fits inside a narrow one-column icon slot.")
  ("vs16" "Prompt themes appending U+FE0F (VS16) to a heart or warning symbol keep the shell cursor in the right column only when both prompt and terminal widen the symbol to two cells.")
  ("wide" "Side-by-side tmux panes displaying Chinese, Japanese, or Korean logs keep their vertical divider intact because each CJK ideograph spans two cells.")
  ("zwj" "Team rosters containing scientist or family ZWJ emoji align following columns only when zero-width joiners fuse the sequence into a single two-cell glyph."))

(uses "terminal-unicode-core/width/"
  ("clusters" "With mode 2027 enabled, stepping across a letter stacked with three combining diacritics in Helix or Contour advances and positions the cursor as one cell.")
  ("disable" "Resetting CSI ? 2027 l before spawning an older ncurses child restores traditional codepoint widths and confirms the off state via DECRQM.")
  ("enable" "Cluster-aware TUI frameworks set CSI ? 2027 h and verify DECRQM reply 1 before switching their internal layout engine to UAX #29 grapheme widths.")
  ("overwrite" "Overwriting an accented á cell with plain B under mode 2027 replaces the entire grapheme cluster cleanly so no stray acute accent lingers above B.")
  ("vs15" "Applications running under mode 2027 follow Terminal Unicode Core's width-preserving VS15 rule, counting U+231A WATCH plus U+FE0E as two cells.")
  ("vs16" "Under mode 2027, prompt engines and chat clients count U+2764 plus U+FE0F as a two-cell emoji cluster so the cursor lands cleanly after the heart.")
  ("zwj" "Chat clients running with mode 2027 active measure multi-person ZWJ emoji as one two-cell cluster, preventing six-column gaps after every emoji."))

(uses "osc8-hyperlinks/"
  ("cells/close-already-closed" "Line-oriented formatters emit defensive empty OSC 8 closers at the end of every row without disturbing unlinked text that follows.")
  ("cells/direct-switch-changes-target" "ls --hyperlink prints adjacent filenames in a compact grid by opening each file's OSC 8 URI directly over the previous one with no intervening close sequence.")
  ("cells/linked-cell-and-unlinked-neighbor" "Closing OSC 8 right after a source path in a cargo or gcc diagnostic ensures clicking the colon or comma after the filename does nothing.")
  ("cells/overwrite-clears-link" "When an interactive TUI overwrites a linked URL row with plain status text, clicking the new status words no longer opens the old web address.")
  ("parser/st-keeps-control-text-invisible" "ripgrep and gcc can emit OSC 8 links unconditionally to terminals lacking hyperlink support because compliant VT parsers swallow the OSC payload invisibly."))

(uses "synchronized-output-2026/"
  ("modes/sync-mode-is-stored" "Neovim and tmux query mode 2026 via DECRQM at startup to confirm synchronised-frame support before wrapping redraws.")
  ("reports/sync-keeps-parser-running" "Bundling a CPR or DECRQM query inside a mode-2026 frame batch still returns an immediate answer so the application never deadlocks waiting to release the hold.")
  ("rendering/sync-holds-until-explicit-release" "Wrapping a full-window pane redraw between CSI ? 2026 h and CSI ? 2026 l eliminates blank flashes and torn borders at 120 Hz refresh rates."))

(uses "in-band-resize-2048/"
  ("modes/resize-mode-is-stored" "libvaxis queries mode 2048 via DECRQM, enables in-band resize packets for its event loop, and resets the mode cleanly on exit.")
  ("reports/resize-enable-notifies" "Receiving an immediate CSI 48 t size packet the moment CSI ? 2048 h turns on gives a remote SSH TUI its initial character and pixel geometry with zero extra round trips.")
  ("reports/resize-reenable-notifies" "Re-asserting CSI ? 2048 h when resuming from Ctrl+Z (SIGCONT) triggers a fresh geometry packet revealing any window resize that happened while suspended.")
  ("reports/resize-completion-notifies" "Dragging a window corner delivers each settled character and pixel size in causal stream order so an editor and inline image preview reflow together without SIGWINCH races.")
  ("reports/resize-reset-suppresses" "Turning CSI ? 2048 l off on exit stops subsequent window resizes from typing raw CSI 48 t size packets onto the user's shell prompt."))

(uses "telnet-nvt/"
  ("negotiation/refuses-unsupported-option" "When a modern Telnet daemon offers DO for Kerberos or New-Environ, a minimal client answering WONT drops both ends cleanly back to plain NVT login.")
  ("input/return-sends-nvt-newline" "Pressing Return at a remote router or TOPS-20 login prompt transmits 0x0D 0x0A (CR LF) so the remote line parser accepts the submitted command promptly.")
  ("input/doubles-iac-in-binary-data" "Transferring a binary file via Kermit or typing ISO Latin-1 ÿ (byte 255) over Telnet doubles 0xFF on the wire so the server never misreads data as an IAC command."))

(uses "dumb/output/"
  ("auto-margin-wraps" "CI build logs and Emacs M-x shell buffers running with TERM=dumb wrap 140-character compiler lines onto the next visible row automatically.")
  ("unknown-controls-have-no-effect" "CLI tools checking TERM=dumb expect raw unstyled output because a dumb display neither interprets VT cursor-left escapes nor repositions text."))
