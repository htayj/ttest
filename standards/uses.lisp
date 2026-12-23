;; Concrete software uses for each tested behaviour, displayed beside the
;; rule explanation on standard comparison pages. Each form names a shared ID
;; prefix followed by behaviour suffixes and their prose. (:in STANDARD) marks
;; an overridden version specific to that target.

(uses "dec-vt52/cursor/"
  ("cursor-moves-stop-at-edges" "Pressing Up repeatedly at row 1 in a PDP-11 RT-11 menu sends ESC A on each keystroke while the highlight stays pinned to the top choice.")
  ("esc-h-homes-cursor" "Before repainting a full directory screen, RT-11's KED editor sends ESC H so its top line lands cleanly at row 1, column 1.")
  ("esc-y-addresses-line-and-column" "Over a 1200-baud serial line, an Atari TOS or PDP-11 order form jumps straight to row 12, column 30 with four bytes and overwrites a single price field.")
  ("esc-y-ignores-out-of-range-values" "Atari ST TOS console routines pass an out-of-range row byte inside ESC Y to shift the cursor column alone, so an emulator that clamps the row drags text to row 24.")
  ("esc-i-moves-cursor-up" "Stepping upwards through a buffer in KED emits two-byte ESC I moves that climb row by row and automatically open space when the cursor reaches row 1."))

(uses "dec-vt52/erase/"
  ("esc-j-erases-to-end-of-screen" "When a PDP-11 help screen replaces a twenty-line page with an eight-line summary, ESC J wipes the twelve stale lines below the cursor in two bytes.")
  ("esc-k-erases-to-end-of-line" "Updating a bottom status message from Compiling main.mac to Ready sends ESC K to trim the leftover tail letters without padding spaces to column 80."))

(uses "dec-vt52/"
  ("modes/esc-less-than-returns-to-ansi-mode" "After a VMS login session finishes running a legacy VT52 utility, sending ESC < restores ANSI parsing before EDT or DCL draws its next prompt.")
  ("reports/esc-z-identifies-as-vt52" "VMS SET TERMINAL/INQUIRE probes unknown serial ports with ESC Z when ANSI queries go unanswered, selecting VT52 escape tables from the ESC / Z reply.")
  ("scroll/esc-i-at-top-scrolls-down" "Scrolling backwards one line at row 1 in a VT52 file viewer pushes all 23 lower lines down in hardware so the host transmits only the newly exposed top line."))

(uses "dec-vt100/charset/"
  ("special-graphics-draws-lines" "ncurses tools such as alsamixer, tmux, and Debian's whiptail installer map lowercase q and x to DEC Special Graphics to draw crisp borders over 7-bit locales.")
  ("scs-uk-set-shows-pound" "British accounting software on 7-bit VAX serial lines selected ESC ( A so byte 0x23 printed £ totals on invoices."))

(uses "dec-vt100/cursor/"
  ("cup-clamps-to-screen" "xterm's resize tool jumps to row 999, column 999 and queries CPR over a serial console so the clamped coordinates reveal the window's true dimensions.")
  ("cup-zero-parameter-means-one" "Early C programs indexing screen coordinates from zero occasionally emit ESC [ 0 H and still land on row 1, column 1 thanks to the VT100's 0-as-1 rule.")
  ("cup-honours-origin-mode" "VMS utilities that lock a two-row header above a scrolling work area turn on DECOM so their drawing routines can still address the work area starting at row 1.")
  ("cuu-stops-at-top-margin" "Sending ESC [ 99 A inside a split pane parks the cursor reliably on the pane's top margin without invading a pinned title bar above it.")
  ("cud-stops-at-bottom-margin" "An IRC client keeping messages in a scrolling region above its input prompt can step down freely without ever overwriting the prompt row below.")
  ("cuf-stops-at-right-margin" "Zsh's RPROMPT routine can step right to the screen edge and back up by the clock's width, confident that CUF stops at the last column.")
  ("cub-stops-at-left-margin" "Command-line progress bars issue a large CUB count such as ESC [ 200 D to snap back to column 1 regardless of how many characters printed so far.")
  ("cursor-moves-treat-zero-as-one" "ncurses skips emitting CUU or CUF whenever a computed cursor delta equals zero because ESC [ 0 C on any DEC-compatible terminal still advances one cell.")
  ("cursor-moves-never-scroll" "Stepping down with CUD on row 24 in vi leaves line 1 of the buffer anchored on screen because only line feed and IND trigger scrolling.")
  ("bs-stops-at-left-margin" "Simple line-input routines erasing a prompt emit extra 0x08 backspace bytes and stay safely in column 1 without wrapping onto the row above.")
  ("vt-and-ff-act-as-line-feed" "Viewing RFC text files or C source containing Ctrl+L page breaks with cat advances cleanly to the next row on screen.")
  ("decsc-saves-cursor-position" "tmux and Zsh status hooks save the typing cursor with ESC 7, jump to a corner to refresh a clock, and snap back with ESC 8.")
  ("decsc-saves-graphic-rendition" "When an editor interrupts bold body output with ESC 7 to paint a reverse-video ruler, ESC 8 restores bold mode automatically for the next typed letter.")
  ("decsc-saves-character-set" "Midway through drawing a Special Graphics frame, an ncurses widget saves state with ESC 7, switches to ASCII for the window caption, and resumes box pieces after ESC 8.")
  ("decsc-saves-origin-mode" "A background status routine can save DECOM state with ESC 7, switch to absolute screen coordinates to update row 24, and return the caller to region-relative rows with ESC 8."))

(uses "dec-vt100/erase/"
  ("ed-leaves-cursor-in-place" "less clears trailing lines beneath a short file with ESC [ J and prints its (END) prompt right where the cursor already sits.")
  ("ed-two-leaves-cursor-in-place" "POSIX clear pairs ESC [ 2 J with an explicit ESC [ H home sequence because DEC's whole-screen erase leaves the cursor wherever the previous prompt ended.")
  ("el-leaves-cursor-in-place" "curl's live transfer meter wipes stale digits to the right with ESC [ K and immediately writes the updated throughput at that column."))

(uses "dec-vt100/keyboard/"
  ("decckm-selects-cursor-encoding" "vi and less enable DECCKM (?1) on startup and match ESC O A through ESC O D in their key tables, so arrow keys go dead if an emulator keeps sending ESC [ A.")
  ("deckpam-selects-application-keypad" "VMS EDT and Emacs EDT-emulation switch the numeric keypad into DECKPAM with ESC = so keypad digits trigger word, line, and page motions while top-row digits still insert numbers.")
  ("deckpnm-restores-numeric-keypad" "On exit, ncurses sends ESC > (DECKPNM) so typing an IP address or port on the numeric keypad at the shell inserts plain ASCII digits again."))

(uses "dec-vt100/lines/"
  ("decdwl-halves-line-width" "VMS login banners centring a title on a DECDWL row format it across 40 columns because an 80-column CRT fits half as many double-width glyphs.")
  ("decdhl-halves-line-width" "Factory floor dashboards printing two-row DECDHL part numbers wrap after column 40 so characters past the midpoint are never clipped.")
  ("erase-restores-single-width" "After a VMS menu clears a double-height welcome banner with ESC [ 2 J, every row reverts to 80 single-width columns without per-row ESC # 5 resets."))

(uses "dec-vt100/modes/"
  ("deccolm-selects-column-count" "Line-printer accounting sheets formatted to 132 columns fit across a single VT100 row once a viewer enables DECCOLM (?3) with ESC [ ? 3 h.")
  ("deccolm-clears-screen-and-homes" "Applications toggling DECCOLM begin painting their first wide header immediately because the width switch already wiped the page and homed the cursor.")
  ("lnm-applies-to-vt-and-ff" "Devices streaming bare LF and FF bytes with LNM (mode 20) enabled return to column 1 on every page break as well as every newline.")
  ("decscnm-is-a-mode" "Vim and Emacs implement a silent visual bell by toggling DECSCNM (?5) on briefly and back off, sparing quiet rooms an audible beep.")
  ("decanm-reset-enters-vt52-mode" "Minicomputer sites upgrading from VT52 hardware to VT100s ran old binaries inside a wrapper that dropped DECANM (?2) before launch."))

(uses "dec-vt100/rendering/"
  ("decscnm-reverses-screen" "Operators reading under bright office lighting enable DECSCNM for dark-on-light text across the whole screen, and flash the same toggle for visual alerts.")
  ("decdwl-doubles-glyph-width" "VMS operator broadcasts mark urgent notices with ESC # 6 so double-width lettering stands apart on a single-font monochrome CRT.")
  ("decdhl-draws-two-halves" "Paired ESC # 3 and ESC # 4 rows render wall-readable clock numerals and build-queue banners at twice the normal cell height and width.")
  ("decswl-draws-single-width-again" "Scrolling a plain paragraph onto row 5 after a double-width heading requires ESC # 5 to shrink that row's glyphs back to standard width.")
  ("erase-draws-single-width-again" "Running clear after viewing a double-height banner returns every cleared row to normal glyph proportions so the next shell prompt renders unstretched."))

(uses "dec-vt100/reports/"
  ("cpr-honours-origin-mode" "A form package working inside an origin-mode region reads its relative row via ESC [ 6 n and feeds that exact row number back into CUP later.")
  ("da1-vt100-parameters" "VMS TPU inspects the DA1 parameter after ?1 to verify that the Advanced Video Option (parameter 2) is fitted before combining bold and underline.")
  ("decreqtparm-reply-shape" "Early Kermit and host port-setup utilities sent DECREQTPARM to verify parity and baud settings against the remote serial card."))

(uses "dec-vt100/reset/"
  ("ris-reply-timing" "ncurses reset pauses one second after emitting ESC c so a hardware VT100 completes its power-on self-test without dropping subsequent mode commands.")
  ("ris-resets-margins-and-origin-mode" "Running reset after a killed ncurses process sends ESC c to clear any stranded three-row scrolling region and restore full-height shell output.")
  ("decaln-fills-screen-with-e" "CRT technicians adjusted yoke geometry against a full grid of capital E glyphs from ESC # 8, and vttest uses the same fill to reveal exact erase boundaries.")
  ("decaln-resets-margins-and-origin-mode" "vttest stamps an ESC # 8 grid of E characters and immediately addresses absolute rows 1 through 24 because DECALN clears DECOM and custom margins."))

(uses "dec-vt100/scroll/"
  ("decstbm-homes-cursor" "ncurses issues an explicit CUP jump immediately after every DECSTBM margin change because setting a scrolling region always homes the cursor.")
  ("decstbm-homes-cursor-in-origin-mode" "With DECOM active, setting DECSTBM parks the cursor directly on row 1, column 1 of the new region, ready to write its top line.")
  ("decstbm-rejects-single-line-region" "Shrinking a split terminal window until a pane calculates equal top and bottom margins leaves the existing display intact when DECSTBM ignores the degenerate 1-row region.")
  ("decstbm-defaults-to-full-screen" "On exit, Vim and less send bare ESC [ r with omitted parameters to restore full-screen scrolling regardless of window height.")
  ("ind-moves-down-one-line" "ncurses draws vertical box edges by printing a bar glyph, backing up one cell with BS, and stepping straight down the same column with ESC D (IND).")
  ("ind-stays-on-bottom-margin" "Appending lines to a live tail pane at its bottom margin uses IND to scroll older rows up while keeping the cursor perched on that bottom row.")
  ("ind-scrolls-only-the-region" "apt pins its yellow progress bar to the bottom row and sets DECSTBM above it so scrolling dpkg output leaves the bar motionless.")
  ("ri-stays-on-top-margin" "Pressing k at the top of a file in vi sends ESC M (RI) at the top margin, sliding visible lines down one row and leaving the cursor ready to print the newly revealed line.")
  ("ri-scrolls-only-the-region" "Scrolling backwards in mutt's message pane with RI shifts only the middle region, holding both the top folder bar and bottom help bar steady.")
  ("index-outside-region-never-scrolls" "Writing a diagnostic on a status row below DECSTBM's bottom margin never nudges the document buffer above it even if a stray line feed arrives."))

(uses "dec-vt100/sgr/"
  ("sgr-attributes-combine" "groff and man combine bold and underline or reverse video on section headings and selected search hits inside a single span.")
  ("sgr-persists-across-cursor-moves" "whiptail enables reverse video once and steps across multiple CUP rows to paint a solid shaded menu panel.")
  ("erase-leaves-cells-unattributed" "On a strict VT100 without ANSI background-colour erase, clearing to end of line with reverse video active leaves plain unreversed cells behind a highlighted word."))

(uses "dec-vt100/tabs/"
  ("ht-stops-at-last-column" "Printing a nine-column TSV file with cat clamps trailing tabs at column 80, keeping each record on its own row."))

(uses "dec-vt100/wrap/"
  ("decawm-pending-wrap" "tmux and Midnight Commander can paint a box corner in row 24, column 80 without scrolling row 1 off the top because the VT100 holds a pending wrap on column 80 until a further printable character arrives.")
  ("pending-wrap-cleared-by-cursor-motion" "After writing an 80-character status bar into column 80, sending CR cancels the pending wrap so the next refresh overwrites the same row.")
  ("pending-wrap-survives-sgr" "When ripgrep colours a match ending precisely in column 80 and emits ESC [ 0 m before the next character, column 81 still wraps cleanly onto the next row.")
  ("decawm-reset-overwrites-last-column" "top and ps viewers disable DECAWM (?7) with ESC [ ? 7 l so 200-character command arguments clip cleanly at the right edge while preserving one process per row."))

(uses "ecma-48/controls/"
  ("bs-moves-back-one-position" "Readline rubs out a mistyped character with BS, Space, BS, and CLI spinners animate a rotating bar in one column using single-byte backspaces.")
  ("cr-moves-to-line-home" "wget and cargo overwrite a single status line from 42% to 43% by sending CR (0x0D) to jump back to column 1 without advancing a row.")
  ("lf-moves-to-following-line" "In raw termios mode, ssh and vi must emit CR alongside LF because bare LF drops straight down the current column, staggering lines across the screen.")
  ("vt-preserves-character-position" "Pre-formatted line-printer reports containing 0x0B vertical tabs keep their horizontal column offset across vertical skips.")
  ("ff-preserves-character-position" "Paginated reports embedding 0x0C form feeds retain their current horizontal column on glass terminals that lack paper sheets."))

(uses "ecma-48/cursor/"
  ("cup" "Editing a single character at row 14, column 28 in Vim transmits one CUP jump and the new byte while leaving the other 1,919 cells untouched.")
  ("cup-default-parameters" "htop begins full-screen repaints with three-byte ESC [ H, omitting both coordinates to land at row 1, column 1.")
  ("cuu-moves-cursor-up" "Docker Compose and ninja multi-line build displays climb back up five status rows with ESC [ 5 A to rewrite progress bars in place.")
  ("cud-moves-cursor-down" "ncurses cursor-optimisation emits ESC [ 3 B when stepping straight down three rows in column 40 costs fewer bytes than a full CUP address.")
  ("cuf-moves-cursor-right" "When two words on a line change around an unchanged 12-character middle word, ncurses skips across the middle word with ESC [ 12 C.")
  ("cub-moves-cursor-left" "Pressing Left Arrow four times in Bash emits ESC [ 4 D so the cursor backs up over the existing command without reprinting it.")
  ("hvp-moves-cursor-to-line-and-column" "Classic ANSI BBS art packs and older PC curses ports address every cell via HVP (final byte f), scrambling layouts if an emulator implements CUP alone.")
  ("cha-moves-cursor-to-column" "Formatted ls and build logs jump straight to column 48 on the current row with ESC [ 48 G to align right-hand timestamps regardless of filename length.")
  ("hpa-moves-cursor-to-column" "ncurses emits HPA (final byte 0x60) whenever the active terminfo entry defines hpa in that ECMA-48 form to jump horizontally.")
  ("vpa-moves-cursor-to-line" "ncurses vertical cursor motion uses ESC [ row d (VPA) to jump directly to row 18 while keeping the active column unchanged.")
  ("cnl-moves-to-start-of-later-line" "CLI table renderers skip two blank separator rows and land at column 1 in a single ESC [ 3 E sequence.")
  ("cpl-moves-to-start-of-earlier-line" "Multi-line test runners rewind four rows and snap to column 1 with one ESC [ 4 F command before repainting worker statuses.")
  ("hpr-moves-cursor-right" "Applications targeting VT520 or strict ISO/IEC 6429 conformance use ESC [ n a (HPR) to advance n columns to the right on the current row.")
  ("vpr-moves-cursor-down" "Forms engines targeting VT520 or strict ISO/IEC 6429 conformance use ESC [ n e (VPR) to step n rows down inside the current column.")
  ("cht-moves-to-later-tab-stop" "ncurses horizontal motion emits ESC [ 3 I (CHT) when hopping forward across three eight-column tab stops beats sending a multi-digit CUF.")
  ("cbt-moves-to-earlier-tab-stop" "ncurses uses ESC [ Z (CBT) to step backwards to the prior eight-column tab boundary in three bytes during leftward cursor movement."))

(uses "ecma-48/erase/"
  ("ed-zero-erases-to-end-of-screen" "Dismissing Zsh's multi-row tab-completion grid beneath the prompt sends ESC [ J to sweep away every completion row below the command line.")
  ("ed-one-erases-from-start-of-screen" "Split chat interfaces anchoring the prompt on row 24 send ESC [ 1 J from row 23 to wipe old transcript lines above while keeping the prompt untouched.")
  ("ed-two-erases-whole-screen" "watch wipes the viewport clean between two-second command runs with ESC [ 2 J before printing fresh output.")
  ("el-zero-erases-to-end-of-line" "Recalling a short pwd command over a long git log line in Bash history prints pwd and sends ESC [ K to lop off the trailing characters.")
  ("el-one-erases-from-start-of-line" "Pressing Ctrl+U in a custom terminal line editor can blank everything from column 1 up to the cursor in one ESC [ 1 K sequence.")
  ("el-two-erases-whole-line" "npm and pip wipe an entire transient spinner row with ESC [ 2 K and CR before printing a permanent package-installed line.")
  ("ech-erases-characters-at-cursor" "ncurses blanks an eight-cell form field in place with ESC [ 8 X while leaving the vertical box border in column 9 undisturbed."))

(uses "ecma-48/edit/"
  ("dch-deletes-characters" "Pressing Delete midway through a 70-character Readline command sends ESC [ P so the terminal pulls the tail left by one cell without retransmitting it.")
  ("il-inserts-blank-lines" "Pressing o in vi opens a fresh line with ESC [ L, letting the terminal push lower file lines down in video RAM while vi sends only the new line.")
  ("dl-deletes-lines" "Pressing dd in vi sends ESC [ M to drop the deleted row and pull lower rows up, requiring vi to transmit only the single newly exposed bottom line.")
  ("irm-inserts-written-characters" "With IRM (ESC [ 4 h) active over a slow dial-up link, typing missing letters inside an Emacs or Readline line shifts trailing text right at one byte per letter.")
  ("ich-inserts-blank-characters" "Vim and ncurses open a six-cell gap at the cursor with ESC [ 6 @ before writing a six-letter word into the middle of an existing line."))

(uses "ecma-48/reports/"
  ("cpr-reply" "fish and Zsh send ESC [ 6 n before drawing a fresh prompt so a cursor sitting past column 1 reveals a command whose output lacked a trailing newline.")
  ("da-request-answered" "Neovim and libvaxis append a universal ESC [ c (DA1) query to optional startup probes so the guaranteed DA1 reply marks the end of unsupported queries without a timeout.")
  ("dsr-five-answered-with-status" "Serial console supervisors poll ESC [ 5 n and wait for ESC [ 0 n to confirm a terminal is powered on and online before painting a login banner."))

(uses "ecma-48/scroll/"
  ("nel-moves-to-start-of-next-line" "Mainframe and VMS gateways translating EBCDIC Next Line (NEL) emit ESC E so the cursor drops one row and returns to column 1 in a single control.")
  ("ri-moves-cursor-up-one-line" "Pressing Up Arrow at row 1 in less sends ESC M (RI) to scroll the page down and draw the preceding file line across the top row.")
  ("su-moves-content-up" "Jumping forward half a page in a modern TUI editor emits ESC [ 12 S (SU) to slide existing rows up twelve lines at once and paint only the bottom twelve rows.")
  ("sd-moves-content-down" "Flicking a mouse scroll wheel upwards in Neovim or tmux emits ESC [ 3 T (SD) to shift screen content down three rows in one command.")
  ("su-sd-leave-cursor-in-place" "After scrolling a viewport by five rows with SU or SD, an editor's tracked cursor row and column remain valid without an extra CUP jump."))

(uses "ecma-48/sgr/"
  ("sgr-one-selects-bold" "man and groff highlight flag names and SYNOPSIS headers with ESC [ 1 m so options stand out on monochrome and colour terminals alike.")
  ("sgr-four-selects-underline" "man pages wrap placeholder arguments such as FILE in ESC [ 4 m, and compilers underline offending tokens directly in diagnostic snippets.")
  ("sgr-five-selects-blink" "GNU ls (LS_COLORS) and NOC alarm boards use ESC [ 5 m sparingly to flag broken symlinks or unacknowledged critical faults.")
  ("sgr-seven-selects-negative-image" "less highlights every search hit with ESC [ 7 m so matches remain legible under any user foreground and background palette.")
  ("sgr-zero-cancels-all-renditions" "Bash ends every coloured PS1 prompt segment with ESC [ 0 m so subsequent commands typed by the user appear in plain default text.")
  ("sgr-cancel-codes-clear-one-rendition" "Inside a bold Markdown heading, glow underlines one linked phrase with SGR 4 and clears only the underline via SGR 24 while keeping bold active."))

(uses "ecma-48/tabs/"
  ("hts-sets-tab-stop" "Running tabs -4 steps across the row and emits ESC H (HTS) every four columns so cat displays four-space tab-indented source cleanly.")
  ("tbc-zero-clears-stop-at-cursor" "A tabular report viewer merges two adjacent columns by moving to the dividing tab stop and clearing that single stop with ESC [ 0 g.")
  ("tbc-no-parameter-means-zero" "Libraries emitting the shorter ESC [ g to clear one tab stop keep the rest of the row's stops intact only when an omitted parameter defaults to zero.")
  ("tbc-three-clears-all-stops" "tabs -4 begins with ESC [ 3 g to wipe every existing eight-column stop before planting fresh stops every four columns."))

(uses "ecma-35/designation/"
  ("scs-into-g0-takes-effect-at-once" "Simple curses programs designate DEC Special Graphics straight into G0 with ESC ( 0, print lqqqk for a top border, and restore ASCII with ESC ( B.")
  ("scs-into-g1-waits-for-shift-out" "ncurses preloads DEC Special Graphics into G1 with ESC ) 0 during terminal initialisation while normal ASCII startup messages continue printing unaffected from G0.")
  ("locking-shifts-invoke-g0-and-g1" "Once G1 holds line-drawing glyphs, Midnight Commander toggles between vertical frame bars and ASCII filenames at a cost of one SO (0x0E) and one SI (0x0F) byte per cell run.")
  ("designation-survives-locking-shifts" "htop and alsamixer designate G1 once at startup and flip SO and SI thousands of times across hours of refreshes without reloading the character set."))

(uses "ecma-35/invocation/"
  ("ls2-invokes-g2-until-shift-in" "Multilingual VT220 applications keep ASCII in G0, Special Graphics in G1, and accented European glyphs in G2, invoking G2 across whole paragraphs with ESC n (LS2).")
  ("ss2-invokes-g2-for-one-character" "Printing a single accented letter or EUC-JP half-width katakana byte via ESC N (SS2) borrows one glyph from G2 and snaps straight back to G0 ASCII.")
  ("ls3-invokes-g3-until-shift-in" "A technical VMS application holding a DECDLD custom symbol font in G3 switches into it across a schematic diagram with ESC o (LS3) while leaving G0 through G2 intact.")
  ("ss3-invokes-g3-for-one-character" "Dropping one custom maths or currency symbol from G3 into an English sentence via ESC O (SS3) avoids emitting any trailing restore sequence."))

(uses "dec-vt102/edit/"
  ("dch-clamps-at-line-end" "Pressing D in vi can emit a generous delete count such as ESC [ 99 P to clear the rest of the current row while leaving row+1 untouched.")
  ("dch-leaves-cursor-in-place" "Running cw in vi deletes the old word with DCH and immediately types the replacement characters at that unmoved cursor cell.")
  ("dch-il-dl-zero-means-one" "ncurses guards its IL, DL, and DCH emitters against zero counts because ESC [ 0 M on any VT102 deletes one line.")
  ("il-dl-move-cursor-to-column-one" "When nvi inserts a blank row from column 24 with ESC [ L and immediately streams the new line's text, that text starts cleanly in column 1.")
  ("il-stays-inside-scrolling-region" "Opening a line inside Vim's upper horizontal split shifts only that split's DECSTBM rows, keeping the lower split stationary.")
  ("dl-stays-inside-scrolling-region" "Deleting a message in mutt's top index pane pulls remaining headers up inside the region while leaving the message body pane below undisturbed.")
  ("il-dl-ignored-outside-scrolling-region" "Accidental IL or DL escapes sent while updating a pinned top title row above DECSTBM leave the title and document rows unmoved.")
  ("irm-drops-characters-past-right-edge" "Typing characters into a full 80-column spreadsheet row with IRM enabled clips any overflow at column 80 without spilling onto the row beneath.")
  ("irm-cursor-advances-as-in-replace" "Readline can flip IRM on, stream a five-letter insertion, and update its internal column counter by five without querying CPR."))

(uses "dec-vt102/printer/"
  ("mc-zero-prints-screen" "Pressing a Print Screen hotkey inside a VMS hospital or warehouse form sends ESC [ 0 i to dump the visible 24 rows onto a desk printer.")
  ("mc-five-routes-to-printer" "Hospital pharmacy software enables printer-controller mode with ESC [ 5 i to stream ZPL or ASCII bottle labels straight through the terminal's auxiliary serial port.")
  ("mc-four-resumes-display" "Once the last label line flushes, sending ESC [ 4 i redirects incoming host bytes back onto the CRT so the operator sees the next prompt.")
  ("decpex-selects-print-extent" "Resetting DECPEX (?19) lets a VMS report tool print only the active DECSTBM data rows while omitting the top menu bar and bottom function-key legend.")
  ("decpff-controls-form-feed" "Enabling DECPFF (?18) appends a 0x0C page eject after each ESC [ 0 i screen dump so continuous fan-fold paper advances cleanly to the next sheet."))

(uses "dec-vt102/reset/"
  ("ris-resets-insert-mode" "Running reset after an editor crashes with IRM enabled restores normal overwrite mode so shell prompts stop shoving stale text across the row."))

(uses "dec-vt100/reports/da1-vt100-parameters"
  ("" (:in "dec-vt102") "VMS EDT and early curses drivers read ?6c from DA1 to enable hardware IL, DL, and DCH editing in place of full-screen repaints.")
  ("" (:in "dec-vt220") "Seeing primary code 62 in DA1 tells VMS TPU that Level 2 DECSTR soft resets, 8-bit character sets, and DECUDK keys are available.")
  ("" (:in "dec-vt320") "Seeing primary code 63 in DA1 lets an application query active modes and margins with DECRQM and DECRQSS before changing them.")
  ("" (:in "dec-vt420") "Seeing primary code 64 in DA1 tells a multiplexer or forms engine that DECLRMM side margins and rectangular block copies are supported.")
  ("" (:in "dec-vt520") "Seeing primary code 65 in DA1 confirms Level 5 support for DECSCUSR cursor styles and advertises optional capabilities such as ANSI colour."))

(uses "dec-vt220/edit/"
  ("ich-leaves-cursor-in-place" "ncurses opens a four-column blank gap at column 12 with ESC [ 4 @ and writes four inserted characters straight into columns 12 through 15.")
  ("ich-zero-parameter-inserts-one" "Screen libraries suppress ESC [ 0 @ whenever a computed insertion length reaches zero so an unintended blank cell never opens under the cursor."))

(uses "dec-vt220/erase/"
  ("decsed-skips-protected-cells" "Pressing Clear Form in VMS FMS sends ESC [ ? 2 J (DECSED) to wipe every typed customer entry in one command while protected field captions stay on screen.")
  ("decsel-skips-protected-cells" "Pressing Clear Field on a mistyped postcode row sends ESC [ ? 2 K (DECSEL), blanking the input cells while keeping the Postcode label on the same row.")
  ("ed-and-el-ignore-protection" "Exiting FMS back to DCL runs a normal ESC [ 2 J clear that wipes protected captions and unprotected entries alike.")
  ("decsc-saves-protection-state" "Interrupting protected caption drawing with ESC 7 to paint an unprotected corner clock restores DECSCA protection automatically on ESC 8.")
  ("selective-erase-leaves-cursor-in-place" "Clearing a mistyped form entry from its first cell with DECSEL leaves the cursor perched at the start of the field for immediate retyping.")
  ("ech-leaves-cursor-in-place" "A live dashboard blanks an eight-character clock field with ESC [ 8 X and writes the new timestamp directly at that column.")
  ("ech-zero-parameter-erases-one" "Diff-driven TUI renderers omit ECH when zero cells need clearing because ESC [ 0 X still blanks the cell under the cursor."))

(uses "dec-vt220/keyboard/"
  ("decudk-invokes-loaded-string" "VMS ALL-IN-1 downloads common commands such as SHOW QUEUE followed by CR into Shift+F6 via DECUDK so clerks trigger them with a single chord."))

(uses "dec-vt220/level/"
  ("decscl-performs-soft-reset" "Issuing DECSCL at the top of a VMS login script sets the operating level and simultaneously scrubs leftover margins, attributes, and insert mode from the prior user.")
  ("decscl-ignores-unsupported-level" "Broadcasting a Level 4 DECSCL request across a mixed terminal room upgrades VT420s while leaving connected VT220s undisturbed in their current state.")
  ("decstr-ignored-at-level-one" "Dropping a VT220 to Level 1 with DECSCL 61 guarantees that stray ESC [ ! p bytes from older software cannot trigger an unexpected soft reset.")
  ("c1-csi-byte-starts-control-sequence" "Eight-bit VMS applications replace two-byte ESC [ prefixes with single 0x9B CSI bytes, shaving hundreds of bytes off dense full-screen redraws.")
  ("s7c1t-selects-seven-bit-replies" "Serial links configured for 7-bit even parity send ESC SP F (S7C1T) so function keys and CPR replies travel cleanly as two-byte ESC [ sequences.")
  ("s8c1t-selects-eight-bit-replies" "Eight-bit VMS drivers send ESC SP G (S8C1T) so every incoming function-key or status packet starts unambiguously with a single C1 control byte.")
  ("decscl-pc-selects-reply-form" "A single DECSCL sequence during session startup selects Level 2 operation and 7-bit or 8-bit C1 reply encoding together."))

(uses "dec-vt220/modes/"
  ("dectcem-is-a-mode" "Querying DECTCEM (?25) before a redraw lets an embedded TUI widget restore the caller's exact cursor visibility when it finishes.")
  ("decnrcm-is-a-mode" "European VMS sites toggled DECNRCM (?42) on for older 7-bit national-alphabet binaries and off again for 8-bit Multinational sessions."))

(uses "dec-vt220/rendering/"
  ("dectcem-hides-cursor" "htop, btop, and terminal progress bars send ESC [ ? 25 l during updates so a blinking block never flickers across half-drawn meters.")
  ("decdld-loads-custom-glyph" "Scientific and videotex programs on VT220s uploaded custom 7-by-10 mathematical operators, circuit icons, or Greek letters via DECDLD."))

(uses "dec-vt220/reports/"
  ("da2-reply-shape" "Vim parses the model code and firmware revision in ESC [ > c (DA2) to enable model-specific mouse encodings and cursor-shape sequences.")
  ("dsr-printer-status-answered" "Before streaming a 50-page invoice batch through media copy, an order system queries ESC [ ? 15 n so it can warn the clerk if no printer is ready.")
  ("dsr-udk-status-answered" "Before downloading Shift-function shortcuts, a VMS menu checks ESC [ ? 25 n and alerts the user if User-Defined Keys were locked in Set-Up.")
  ("dsr-keyboard-language-answered" "Querying ESC [ ? 26 n tells an on-screen key-legend helper whether the attached LK201 carries a North American, British, French, or German layout."))

(uses "dec-vt220/reset/"
  ("decstr-keeps-cursor-position" "A shell pre-prompt cleanup hook can emit ESC [ ! p (DECSTR) to scrub stray modes while keeping its prompt anchored on the current row.")
  ("decstr-resets-origin-mode-and-margins" "Sending ESC [ ! p after an interrupted split-screen tool clears DECSTBM and DECOM without wiping the error traceback still visible on screen.")
  ("decstr-turns-autowrap-off" "Because strict DECSTR resets DECAWM (?7) to off per the VT220 manual, portable terminal initialisers explicitly send ESC [ ? 7 h after a soft reset when shell lines should wrap.")
  ("decstr-resets-insert-mode" "Soft-resetting with ESC [ ! p drops stranded IRM state so typing at the next command prompt overwrites cells normally.")
  ("decstr-resets-character-attributes" "If a build tool dies midway through printing a bold red error banner, ESC [ ! p clears active SGR and DECSCA flags while preserving the printed error text.")
  ("decstr-resets-saved-cursor" "Clearing the saved DECSC slot on ESC [ ! p ensures a subsequent program calling ESC 8 prematurely lands safely at row 1, column 1.")
  ("decstr-resets-character-sets" "After cat on a binary file leaves G1 line-drawing glyphs active, sending ESC [ ! p restores ASCII letters immediately without blanking the screen."))

(uses "dec-vt320/keyboard/"
  ("decnkm-selects-keypad-encoding" "Exposing application keypad state as DECNKM (?66) lets a subshell or pop-up picker query mode 66 via DECRQM and restore the parent editor's keypad mode on exit."))

(uses "dec-vt320/level/"
  ("da1-keeps-level-three-after-decscl" "Even after an older utility drops a VT320 into Level 1 VT100 mode, the next program reading DA1 still sees code 63 and knows it can raise DECSCL back to Level 3.")
  ("da1-keeps-level-three-after-decscl" (:in "dec-vt420") "When a legacy script leaves a VT420 running at Level 1, tmux or Vim still reads code 64 in DA1 and re-enables Level 4 margins and rectangles.")
  ("da1-keeps-level-three-after-decscl" (:in "dec-vt520") "A session wrapper starting after a Level 1 utility still sees code 65 in DA1 and promotes the VT520 back to Level 5.")
  ("decscl-sixty-one-drops-vt300-reports" "Suppressing Level 3 DECRQM and DECCIR replies while in Level 1 VT100 mode prevents unexpected report bytes from echoing onto an older program's input field."))

(uses "dec-vt320/reports/"
  ("decrqm-ansi-mode-reports-set-or-reset" "An embedded line-input widget queries IRM (mode 4) with ESC [ 4 $ p so it can disable insert mode while drawing and restore the caller's setting afterwards.")
  ("decrqm-dec-mode-reports-set-or-reset" "A table pager queries DECAWM (?7) with ESC [ ? 7 $ p before clipping wide rows so it restores the user's original wrap preference on exit.")
  ("decrqm-unknown-mode-answers-zero" "Neovim, Helix, and tmux probe modes 2026, 2027, and 2048 via DECRQM at startup, reading reply value 0 as an immediate unsupported verdict without waiting for a timeout.")
  ("decrqm-hem-answers-permanently-reset" "Capability inspectors such as vttest distinguish permanently unimplemented ECMA-48 modes (reply 4, such as HEM mode 10) from modes that are merely switched off (reply 2).")
  ("decrqss-reports-top-and-bottom-margins" "A transient notification overlay reads active DECSTBM bounds via DECRQSS r, borrows the full screen briefly, and puts the editor's exact scrolling region back.")
  ("decrqss-reports-graphic-rendition" "Feature-detection routines set a test RGB colour and query DECRQSS m to verify whether the terminal parsed and stored 24-bit SGR attributes.")
  ("decrqss-reports-conformance-level" "Querying DECRQSS for DECSCL tells a diagnostic tool which operating level is currently active, complementing DA1's report of maximum hardware capability.")
  ("decrqss-reports-character-protection" "An overlay helper writing onto a VMS FMS screen queries DECRQSS for DECSCA first so it leaves character protection exactly as the form left it.")
  ("decrqss-unknown-request-has-no-data" "Probing cursor style via DECRQSS SP q returns an empty DECRPSS body immediately on terminals that lack DECSCUSR, avoiding any read stall.")
  ("decrpss-valid-flag-is-zero" "Portable DECRPSS parsers accept either 0 or 1 as the status digit and inspect the payload after $ r, bridging strict VT320 manuals and xterm.")
  ("deccir-reports-cursor-position" "VMS session switchers request DECCIR (ESC [ 1 $ w) to archive the exact cursor row and column before swapping another session onto the display.")
  ("deccir-reports-origin-and-wrap-flags" "Capturing DECCIR's pending-wrap bit when suspending a session in column 80 ensures the next character printed after resume wraps onto the right row.")
  ("deccir-reports-graphic-rendition" "Restoring SGR flags from a saved DECCIR packet returns each multiplexed session to its own bold, underline, or reverse-video state.")
  ("deccir-reports-character-sets" "Archiving G0 through G3 designations via DECCIR prevents a suspended box-drawing program from corrupting ASCII text in the session swapped in next.")
  ("dectabsr-lists-tab-stops" "Before planting custom column stops for a CSV viewer, a tool requests DECTABSR (ESC [ 2 $ w) to record the user's current tab stops.")
  ("decrsps-restores-tab-stops" "Feeding the recorded tab-stop string back through DECRSPS (DCS 2 $ u) restores every prior stop in a single packet when the CSV viewer closes.")
  ("decrqupss-reports-supplemental-set" "VMS internationalisation libraries send DECRQUPSS (ESC [ & u) to learn whether upper-half bytes map to ISO Latin-1 or DEC Supplemental before encoding accented letters.")
  ("deccir-reports-character-protection" "Preserving the DECSCA bit inside DECCIR ensures a resumed form painter keeps marking newly drawn labels as protected against selective erase."))

(uses "dec-vt420/checksum/"
  ("decrqcra-echoes-request-id" "vttest and ttest pipeline a batch of DECRQCRA rectangle queries at once and match each asynchronous DECCKSR answer back to its region by the echoed request ID.")
  ("decrqcra-same-text-same-sum" "Automated terminal tests draw a target escape sequence on one row and plain reference text on another, confirming equal DECRQCRA sums without pixel screenshots.")
  ("decrqcra-one-cell-changes-sum" "Conformance checks catch a single misplaced or mis-cased glyph inside a rectangle because any one-cell difference alters the four-digit hex checksum."))

(uses "dec-vt420/edit/"
  ("decic-inserts-columns" "Inserting a narrow column into a visible spreadsheet grid sends one DECIC sequence to shift existing columns right across every row in the margin box.")
  ("decdc-deletes-columns" "Panning right across unwrapped log lines in a VT420 viewer deletes the leftmost column with DECDC and draws only the newly exposed right-hand column."))

(uses "dec-vt420/geometry/"
  ("decscpp-selects-132-columns" "Switching to 132 columns via DECSCPP (CSI 132 $ |) widens the display to inspect a long trace line while keeping the lines already on screen intact.")
  ("decslpp-sets-lines-per-page" "Requesting a 72-row page with DECSLPP (CSI 72 t) lets an application hold a tall document page in terminal RAM or resize a desktop window accordingly.")
  ("decsnls-sets-lines-per-screen" "Selecting 48 visible rows via DECSNLS doubles vertical context for code review by engaging the terminal's compact font."))

(uses "dec-vt420/keyboard/"
  ("decbkm-selects-backarrow-byte" "SSH login profiles toggle DECBKM (?67) so pressing the Backarrow key emits 0x08 (^H) or 0x7F (DEL) to match the remote host's stty erase setting."))

(uses "dec-vt420/level/"
  ("decscl-sixty-four-selects-level-four" "Sending DECSCL 64 promotes a VT420 or default xterm into Level 4 operation so DECLRMM vertical splits and rectangle fills become active."))

(uses "dec-vt420/margins/"
  ("declrmm-gates-left-right-margins" "Keeping CSI s bound to cursor-save until DECLRMM (?69) is enabled stops DOS and SCO programs from collapsing left and right margins when saving the cursor.")
  ("decslrm-sets-left-and-right-margins" "tmux enables mode 69 and sets DECSLRM around a 40-column left pane so compiler output scrolls rapidly in that pane while a right-hand editor pane stays untouched.")
  ("decslrm-homes-cursor" "Pane managers follow every DECSLRM margin update with an explicit CUP jump because changing side margins always homes the cursor.")
  ("decslrm-ignores-invalid-margins" "Dragging a vertical split divider past its neighbour produces an inverted column pair, and ignoring the invalid DECSLRM keeps the existing pane layout readable.")
  ("cup-honours-left-right-margins" "With DECOM and DECLRMM both active, a widget routine addresses row 1, column 1 to draw at the top-left corner of whichever vertical pane owns the margin box.")
  ("decawm-wraps-at-right-margin" "Streaming long chat sentences inside a 50-column left pane wraps cleanly at column 50 back to the pane's left margin without overwriting the user roster in column 52.")
  ("cr-returns-to-left-margin" "Progress bars running inside an indented right-hand margin box emit plain CR (0x0D) and snap straight back to the box's left border.")
  ("ind-scrolls-only-margin-box" "Tailing a build log inside a right-hand margin box scrolls only columns 42 through 80 on each line feed while code in columns 1 through 40 stands still.")
  ("ich-dch-stay-inside-margins" "Deleting or inserting characters on a line in the left pane of a side-by-side diff never pulls or pushes characters belonging to the right pane.")
  ("il-dl-stay-inside-margins" "Opening a blank line in Vim inside a left-hand margin box shifts down only the left half of the screen while the right split remains aligned."))

(uses "dec-vt420/pages/"
  ("np-moves-to-home-of-next-page" "A multi-page VMS operator console pre-renders a help screen on page 2 and flips to its top-left corner instantaneously with CSI U (NP).")
  ("pp-moves-to-home-of-preceding-page" "Dismissing page 2 with CSI V (PP) flips straight back to the live data form waiting in page 1 memory without retransmitting a single field."))

(uses "dec-vt420/rectangles/"
  ("deccra-copies-rectangle" "Sliding a floating TUI window four cells right uses a single DECCRA block copy inside terminal RAM.")
  ("decfra-fills-rectangle" "A desktop-style TUI shades its backdrop or paints a solid histogram bar in one DECFRA fill packet.")
  ("decera-erases-rectangle" "Closing a central pop-up menu blanks its exact 20-by-8 box via DECERA while text flanking both sides of the menu stays undisturbed.")
  ("decsera-skips-protected-cells" "Clearing only the left-hand customer column of a two-column VMS form with DECSERA wipes its entries while sparing every protected caption.")
  ("deccara-changes-attributes" "Moving a highlight bar down a vertical menu sends two short DECCARA sequences to un-reverse row 4 and reverse row 5 without resending the menu labels.")
  ("decrara-reverses-attributes" "Toggling reverse video over a rectangular block selection in an editor via DECRARA preserves each underlying character's individual bold or underline bit.")
  ("decsace-selects-rectangle-or-stream" "Switching DECSACE lets the same attribute command highlight either a vertical spreadsheet column or a prose sentence wrapping across three lines."))

(uses "dec-vt420/reports/"
  ("decrqde-reports-displayed-extent" "When a 72-row page scrolls inside a 24-row viewport, DECRQDE tells the editor which top row is currently visible so alerts land on screen.")
  ("decxcpr-reports-page" "Multi-page applications query DECXCPR (CSI ? 6 n) to verify which memory page owns the cursor before issuing an erase.")
  ("da3-reports-unit-id" "VAX cluster administrators queried DA3 (CSI = c) across terminal servers to inventory hardware unit IDs attached to each serial port."))

(uses "dec-vt420/scroll/"
  ("decfi-scrolls-left-at-right-margin" "Stepping right past the right margin on an unwrapped 200-column CSV row with ESC 9 (DECFI) pans the margin box one column left so the host draws just the new rightmost column.")
  ("decbi-scrolls-right-at-left-margin" "Stepping left at column 1 of a panned line with ESC 6 (DECBI) slides the margin box one column right to reveal the preceding character column."))

(uses "dec-vt520/colour/"
  ("decac-assigns-normal-text-colours" "VMS system managers send DECAC from a production server's login script to tint default text onto a warning background across legacy monochrome applications.")
  ("decatc-assigns-attribute-colours" "Configuring DECATC maps bold to cyan and underline to yellow on a VT525, giving unpatched monochrome VMS forms colour hierarchy automatically."))

(uses "dec-vt520/cursor/"
  ("decscusr-zero-selects-blinking-block" "Neovim and Helix emit CSI 0 SP q on exit to hand the default blinking block cursor back to the user's shell.")
  ("decscusr-selects-block-styles" "Modal editors emit CSI 1 SP q or CSI 2 SP q when entering normal mode so a full block marks the character cell targeted by motion commands.")
  ("decscusr-selects-underline-styles" "Entering replace mode in Vim or Helix emits CSI 3 SP q or CSI 4 SP q, turning the cursor into an underline beneath the character about to be overwritten."))

(uses "dec-vt520/"
  ("level/decscl-sixty-five-selects-level-five" "Sending DECSCL 65 activates Level 5 operation on a VT520 or xterm -ti vt520 session and confirms the level via DECRQSS.")
  ("modes/decncsm-keeps-screen-on-column-change" "Setting DECNCSM (?95) before toggling DECCOLM to 132 columns lets an operator widen the terminal for a wide stack trace without wiping lines already on screen.")
  ("rendering/decscusr-selects-visible-shape" "Glancing at the cursor cell tells a Vim or Kakoune user immediately whether the next keypress will run a normal-mode command or overwrite text.")
  ("reports/dectid-selects-primary-da-answer" "Running an ageing VMS binary that aborts on any DA1 reply newer than a VT102 succeeds once DECTID spoofs a VT102 primary identity.")
  ("reports/da2-identifies-vt520" "Reading model number 64 in DA2 lets terminal libraries distinguish a physical or emulated VT520 from a VT510 or VT420.")
  ("tabs/decst8c-sets-stops-every-eight-columns" "Sending CSI ? 5 W (DECST8C) on exit resets tab stops to every eighth column in one five-byte sequence after a custom table viewer altered them."))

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
