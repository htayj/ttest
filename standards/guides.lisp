;; Reader-facing introductions for each standard comparison page.
;; :lede states what the target is, :history traces its origin,
;; :problem explains the practical difficulty it resolved, and :today notes
;; where current software still relies on it. :further lists verified sources.

(guide :id "dec-vt52"
  :lede "Digital Equipment Corporation's VT52 gave mid-1970s hosts a compact two-byte command set for positioning a cursor on a glass screen. Its escapes survived inside the VT100 and later appeared in personal-computer consoles."
  :history ("Digital launched the VT52 in September 1975 as a 24-row, 80-column CRT terminal displaying both upper- and lower-case ASCII, doubling the 12 uppercase rows of the VT50. An optional electrolytic copier inside the deep cabinet could print the live screen onto wet paper rolls."
            "Because it shipped before ANSI X3.64 existed, every command begins with ESC and a single letter. ESC A through ESC D step the cursor one cell, ESC H jumps to the top-left corner, ESC I moves up or scrolls down at row 1, ESC J and ESC K clear to the end of the screen or row, ESC Z requests an identity reply, and ESC Y followed by two offset bytes addresses any row and column directly."
            "When Digital moved to ANSI control sequences on the VT100 in 1978, it retained a VT52 compatibility mode so PDP-11 applications ran unchanged. Atari later adopted a VT52-derived command set for the Atari ST TOS console.")
  :problem ("On a teletypewriter, every character strikes paper once and scrolls out of reach. An addressable CRT lets an editor rewrite a single word in place, hold a data-entry mask steady, or step backwards through a file."
            "Serial links commonly ran at 300 or 1200 baud, where every extra byte added visible lag. Two-byte cursor moves and four-byte direct jumps kept screen updates brisk over narrow lines.")
  :today "Modern Unix software rarely targets native VT52 escapes, yet switching cleanly into VT52 mode via CSI ? 2 l and returning via ESC < remains a required part of strict VT100 emulation."
  :further (("Digital’s Video Terminals (vt100.net)" "https://vt100.net/dec/vt_history")
            ("VT52 (Wikipedia)" "https://en.wikipedia.org/wiki/VT52")))

(guide :id "dec-vt100"
  :lede "Introduced in 1978, Digital's VT100 established the de facto grammar of modern terminal emulators. Full-screen Unix programs still depend on the exact margin, wrapping, and scrolling rules its firmware chose."
  :history ("Digital released the VT100 in August 1978, building its first microprocessor-driven terminal around an Intel 8080 and adopting the newly drafted ECMA-48 and ANSI X3.64 control syntax. Operators configured baud rates and modes through an interactive on-screen Set-Up table stored in non-volatile RAM, retiring banks of physical DIP switches."
            "Out of the box it offered 80- or 132-column lines, smooth pixel scrolling, top-and-bottom scrolling regions, double-width and double-height headings, and a line-drawing character set for forms. Fitting the Advanced Video Option board unlocked full 24-row memory at 132 columns alongside combinable bold, underline, blink, and reverse-video attributes."
            "Millions of VT100-family units shipped, turning VT100 compatibility into the baseline expectation for dial-up software, minicomputers, and desktop terminal emulators.")
  :problem ("Throughout the early 1970s every terminal manufacturer invented proprietary cursor escapes, forcing host programs either to hard-code one model or to consult growing capability tables such as termcap. ANSI X3.64 defined a common parameterised escape grammar, and the VT100 put that grammar onto desks worldwide."
            "Formal standards still left boundary behaviour unspecified, including what happens when text fills column 80, whether cursor-motion escapes ever scroll the page, and how cursor jumps interact with partial scrolling regions. Programmers coded directly to the VT100's firmware answers, making those unwritten details permanent rules.")
  :today "vi, Emacs, less, tmux, and ncurses all rely on the VT100's delayed right-margin wrap, origin-relative addressing, DECSTBM scrolling regions, and DECSC cursor saves. Emulators that miss any of those edge cases leave stray blank lines, displaced status bars, or corrupted box borders."
  :further (("Digital’s Video Terminals (vt100.net)" "https://vt100.net/dec/vt_history")
            ("VT100 User Guide" "https://vt100.net/docs/vt100-ug/")
            ("VT100 (Wikipedia)" "https://en.wikipedia.org/wiki/VT100")))

(guide :id "dec-vt102"
  :lede "Digital's VT102 bundled the VT100's popular expansion boards onto one circuit board and added local line and character editing. Most software that asks for a VT100 actually expects a VT102."
  :history ("To cut manufacturing cost on the modular VT100, Digital produced fixed-configuration siblings. While the entry-level VT101 omitted expansion slots, the VT102 built the Advanced Video Option and serial printer port straight in."
            "Crucially, the VT102 added ECMA-48 editing controls absent from the original VT100, specifically insert mode (IRM), delete character (DCH), insert line (IL), and delete line (DL). Digital later codified this exact repertoire as Conformance Level 1 in DEC STD 070."
            "Unix terminal emulators treated Level 1 as the practical floor, with early xterm, rxvt, and the Linux virtual console all modelling themselves on the VT102.")
  :problem ("Opening a blank line near the top of a file on a strict VT100 forced a text editor to retransmit every line below it unless it altered the scrolling margins first. With IL, DL, DCH, and IRM, the terminal shifts its own screen memory in response to a three- or four-byte sequence."
            "Its media-copy controls also let a host route an order receipt or screen dump straight out of the terminal's local printer socket over a single serial cable.")
  :today "ncurses, Vim, mutt, and tmux emit IL, DL, and DCH whenever a single pane or buffer shifts by a few lines or characters, keeping SSH traffic compact."
  :further (("Digital’s Video Terminals (vt100.net)" "https://vt100.net/dec/vt_history")
            ("VT102 User Guide" "https://vt100.net/docs/vt102-ug/")
            ("VT100 (Wikipedia)" "https://en.wikipedia.org/wiki/VT100")))

(guide :id "dec-vt220"
  :lede "Released in 1983, the VT220 introduced 8-bit multinational text, the LK201 function-key layout, soft resets, cursor hiding, and selective erasure of unprotected form fields."
  :history ("Digital unveiled the VT200 family in 1983 with the monochrome VT220 for text and the VT240 and VT241 for ReGIS and sixel graphics. Every model shipped with the LK201 keyboard, establishing the inverted-T arrow cluster, the six-key editing block, and a top row of twenty function keys."
            "At DEC Conformance Level 2, the VT220 added the 8-bit DEC Multinational Character Set, single-byte C1 control codes, host-loadable shifted function keys (DECUDK), and downloadable 7-by-10 soft fonts (DECDLD)."
            "Through DECSCL, a host can drop a VT220 back into Level 1 VT100 behaviour or run at Level 2 with either 7-bit two-byte or 8-bit single-byte reply prefixes.")
  :problem ("Seven-bit national character sets gained accented European letters by sacrificing ASCII punctuation such as brackets and hashes, scrambling C source code and currency symbols across borders. Moving to an 8-bit character set kept ASCII intact in positions 32 to 126 while placing accented letters in the upper half."
            "Commercial data-entry packages such as VMS FMS also needed a fast way to blank user input fields while leaving field captions untouched, solved by pairing character protection (DECSCA) with selective erase (DECSED and DECSEL) and erase character (ECH).")
  :today "Nearly every full-screen TUI toggles DECTCEM (mode 25) to hide the cursor during redraws, uses ECH and ICH to edit lines in place, issues DECSTR for non-destructive cleanup, and decodes VT220 tilde sequences from Insert, Delete, Page Up, Page Down, and F6 through F20."
  :further (("Digital’s Video Terminals (vt100.net)" "https://vt100.net/dec/vt_history")
            ("VT220 Programmer Reference Manual" "https://vt100.net/docs/vt220-rm/")))

(guide :id "dec-vt320"
  :lede "The 1987 VT320 gave host programs bidirectional state queries, letting an application inspect active modes, margins, text attributes, and tab stops before altering them."
  :history ("Digital introduced the VT300 family in 1987, pairing the text-only VT320 with the monochrome VT330 and colour VT340 graphics terminals."
            "Representing DEC Conformance Level 3, the VT320 added ISO 8859-1 Latin-1 alongside DEC Multinational, a host-addressable 25th status line, and a family of state-reporting requests (DECRQM, DECRQSS, and DECRQPSR) paired with presentation-state restore strings (DECRSPS).")
  :problem ("On earlier terminals, communication ran almost entirely one way on configuration state. A utility invoked inside another session had to overwrite modes and tab stops blindly, leaving the parent application's layout broken when it exited."
            "With Level 3 reports, a program can read a mode or margin setting, switch it temporarily, and restore the user's prior state on exit, while also distinguishing unrecognised modes from modes that are merely turned off.")
  :today "DECRQM has become the standard feature-discovery probe across modern emulators. Editors and TUI frameworks query modes 2026, 2027, and 2048 at start-up to detect synchronised output, grapheme clustering, and in-band resize support."
  :further (("Digital’s Video Terminals (vt100.net)" "https://vt100.net/dec/vt_history")))

(guide :id "dec-vt420"
  :lede "The 1990 VT420 added left and right margins, multi-page display memory, block operations on screen rectangles, and rectangular memory checksums."
  :history ("Digital shipped the VT420 in 1990 with dense fonts supporting up to 50 visible rows, multiple pages of display RAM, and dual-session support across two serial ports or a single multiplexed line."
            "Defining DEC Conformance Level 4, it introduced left and right margins (DECLRMM and DECSLRM) to complement the VT100's top and bottom margins, six rectangular copy, fill, erase, and attribute-change commands, and DECRQCRA rectangular checksums.")
  :problem ("With top and bottom margins alone, scrolling one half of a side-by-side split screen shifts the opposite half along with it unless the application repaints every row manually. Four-sided margin boxes let the terminal confine wrapping, line feeds, and insertions to a single vertical pane."
            "Rectangular block commands likewise move, blank, or highlight pop-up menus inside terminal memory, while DECRQCRA lets automated test suites verify cell contents over a serial wire.")
  :today "tmux uses DECLRMM and DECSLRM whenever a terminal advertises them so vertical splits scroll independently, and xterm has defaulted to Level 4 VT420 emulation since Patch #280 in June 2012."
  :further (("Digital’s Video Terminals (vt100.net)" "https://vt100.net/dec/vt_history")
            ("xterm FAQ" "https://invisible-island.net/xterm/xterm.faq.html")))

(guide :id "dec-vt520"
  :lede "The VT520 and colour VT525 marked the final Level 5 generation of Digital's text terminals, adding programmable cursor shapes, attribute colour maps, and multi-vendor emulations."
  :history ("Digital opened the VT500 line in September 1993 with the single-session Level 4 VT510, which introduced DECSCUSR cursor-shape selection, non-clearing column changes (DECNCSM), eight-column tab resets (DECST8C), PC scancode keyboard support, and Wyse and TeleVideo personalities. In August 1994 the four-session monochrome VT520 and 16-colour VT525 raised the architecture to DEC Conformance Level 5, adding DECAC and DECATC colour assignment on the VT525."
            "Digital announced the sale of its text-terminal division in August 1995 to SunRiver Data Systems, renamed Boundless Technologies in August 1996, which continued building the series until around 2016.")
  :problem ("Offices running a mix of VMS, Unix, and PC hosts often kept separate DEC, Wyse, and TeleVideo terminals on adjacent desks. A single terminal with switchable personalities and primary-DA spoofing (DECTID) consolidated those connections onto one screen and keyboard."
            "Software also lacked a portable escape sequence to change the hardware cursor between a block and an underline as editing states changed.")
  :today "DECSCUSR (CSI Ps SP q) is used daily by Vim, Neovim, Helix, and Kakoune to switch between block, underline, and xterm's added bar cursors when entering or leaving insert mode."
  :further (("Digital’s Video Terminals (vt100.net)" "https://vt100.net/dec/vt_history")
            ("VT510 Programmer Information" "https://vt100.net/docs/vt510-rm/")))

(guide :id "xterm-terminal"
  :lede "This profile scores xterm as shipped in its default configuration, combining its VT420 baseline with xterm's own mouse, colour, keyboard, clipboard, window, and query protocols."
  :history ("Mark Vandevoorde began xterm in the summer of 1984 as a standalone VS100 terminal emulator for Jim Gettys at MIT, retargeting it to the fledgling X Window System midway through that summer."
            "Thomas Dickey has maintained xterm since 1996, expanding it from a VT102-class emulator through VT220, VT320, VT420, and selected VT520 controls and switching its compiled default to VT420 in June 2012."
            "Along the way xterm originated or codified mouse tracking, the alternate screen buffer, 256-colour and dynamic palette escapes, bracketed paste, OSC 52 selection access, and capability queries.")
  :problem ("Unix applications consult TERM to decide what bytes a terminal understands, and scores of independent emulators set TERM to xterm or xterm-256color to win immediate support from curses and shell tools."
            "Scoring the complete xterm profile makes that compatibility claim concrete by testing inherited DEC Level 4 rules alongside xterm's own extensions and xterm-specific DA2 and DA3 identification replies.")
  :today "Because ssh sessions and container images routinely assume xterm-256color, any gap between an emulator and this profile surfaces as garbled redraws, dead key chords, or unanswered queries in everyday CLI tools."
  :further (("xterm FAQ" "https://invisible-island.net/xterm/xterm.faq.html")
            ("xterm change log" "https://invisible-island.net/xterm/xterm.log.html")
            ("XTerm Control Sequences" "https://invisible-island.net/xterm/ctlseqs/ctlseqs.html")))

(guide :id "rxvt-unicode"
  :lede "rxvt-unicode (urxvt) is Marc Lehmann's Unicode-capable X11 successor to rxvt. While urxvt's own extensions remain stubbed in the catalogue, this target scores the VT102 baseline it inherits from rxvt."
  :history ("Rob Nation created rxvt from John Bovey's earlier xvt at the University of Kent, stripping out xterm's Tektronix 4014 graphics mode and Xt toolkit configurability to run quickly on low-memory workstations. Mark Olesen and contributors maintained rxvt up to its final 2.7.10 release in March 2003."
            "Marc Lehmann started rxvt-unicode from that codebase in November 2003, converting the source to C++, storing characters as Unicode with per-script multi-font fallback, and adding the urxvtd single-process daemon and a Perl extension API.")
  :problem ("Workstation users in the 1990s wanted dependable VT102 screen editing without xterm's memory footprint, and multilingual Unix desktops in the 2000s needed one terminal window to mix Latin, CJK, and mathematical glyphs pulled from separate fonts.")
  :today "urxvt ships its own rxvt-unicode terminfo entry with distinct function-key escapes, while the VT102 cursor, scroll-region, and editing commands scored here form the shared core that curses programs rely on across both urxvt and xterm."
  :further (("rxvt-unicode in ncurses" "https://invisible-island.net/ncurses/ncurses-urxvt.html")
            ("Rxvt (Wikipedia)" "https://en.wikipedia.org/wiki/Rxvt")))

(guide :id "st"
  :lede "st is the suckless project's minimalist X11 terminal emulator. This profile measures the deliberate subset of VT100 and VT102 behaviours implemented in st's source tree."
  :history ("Seeded from Aurélien Aptel's earlier bt terminal, st is developed at suckless.org as a compact C implementation for X."
            "Users configure bindings, colours, and fonts by editing config.h and recompiling, layer optional features through community patches, and run with st's dedicated terminfo entry.")
  :problem ("suckless.org contrasts st's few thousand lines of C against rxvt's 32,000 lines and xterm's far larger codebase, dropping legacy hardware modes such as VT52 emulation, 80/132-column switching, and double-size rows while keeping the escapes modern TUI software actually emits."
            "Testing against st's declared subset distinguishes intentional omissions in st.c from regressions in the VT102 controls it sets out to support.")
  :today "Tiling-window-manager users frequently run custom builds of st, where editors, shells, and multiplexers depend on the core cursor, wrap, scroll-region, and SGR behaviours scored on this page."
  :further (("st home page" "https://st.suckless.org/")
            ("st README" "https://git.suckless.org/st/file/README.html")))

(guide :id "kitty-terminal"
  :lede "This profile aggregates the protocol extensions designed by kitty for keyboard input, inline raster graphics, and independent intensity resets. kitty's underlying VT emulation is not yet included in this profile."
  :history ("Kovid Goyal created kitty as an OpenGL-accelerated terminal emulator and paired its releases with standalone protocol specifications aimed at cross-terminal adoption, introducing the APC G graphics protocol in kitty 0.4.0 (October 2017) and the progressive-enhancement keyboard protocol in kitty 0.20.0 (April 2021).")
  :problem ("Traditional VT byte streams collapse distinct key chords into identical C0 control bytes, provide no standard pixel-accurate image layer that composes cleanly with text cells, and couple bold and faint resets under a single ECMA-48 parameter."
            "Each kitty protocol includes explicit query or acknowledgement replies so applications can detect support in-band and degrade cleanly on older terminals.")
  :today "Neovim, Helix, Kakoune, yazi, chafa, and mpv use kitty's protocols directly when detected, and Ghostty, WezTerm, foot, Contour, Alacritty, and rio implement substantial subsets of them."
  :further (("kitty protocol extensions" "https://sw.kovidgoyal.net/kitty/protocol-extensions/")
            ("kitty change log" "https://sw.kovidgoyal.net/kitty/changelog/")))

(guide :id "ecma-48"
  :lede "ECMA-48 is the international standard defining CSI escape syntax and the core control repertoire for moving the cursor, clearing lines, styling glyphs, scrolling text, and managing tab stops."
  :history ("Ecma published the first edition of ECMA-48 in March 1976, followed by the American adoption ANSI X3.64 in 1979 (giving rise to the everyday label ANSI escape codes) and the international alignment ISO/IEC 6429."
            "Its fifth and final edition, adopted in June 1991, specifies roughly 160 control functions, adding bidirectional presentation controls far beyond what most video terminals implement.")
  :problem ("Proprietary terminal escapes tied early interactive programs to single hardware vendors. ECMA-48 replaced them with a self-delimiting grammar of an introducer (ESC [), numeric parameters, optional intermediate bytes, and a final dispatch byte."
            "Because the standard frames itself as an open menu of functions and leaves screen-edge clamping and wrap rules to device designers, real terminal compatibility rests on ECMA-48 paired with VT100 boundary conventions.")
  :today "Every CLI tool that colours compiler diagnostics, rewrites a single-line progress bar, or paints a full-screen curses interface speaks ECMA-48, while its strict final-byte framing lets terminals discard unknown future sequences safely."
  :further (("ECMA-48, 5th edition" "https://ecma-international.org/publications-and-standards/standards/ecma-48/")))

(guide :id "ecma-35"
  :lede "ECMA-35 (ISO/IEC 2022) defines how 7-bit and 8-bit character streams load multiple graphic character sets into numbered slots and shift between them on the fly."
  :history ("First published in December 1971, ECMA-35 reached its sixth edition in December 1994 as a text identical to the 1994 edition of ISO/IEC 2022."
            "It provides four graphic registers, G0 through G3, populated via ESC designation sequences, together with locking shifts (SI, SO, LS2, LS3) that remap subsequent bytes and single shifts (SS2, SS3) that borrow one character from G2 or G3."
            "Digital built VT100 box drawing and UK pound-sign substitution on G0 and G1, then used G2 and G3 on the VT220 for multinational and soft fonts.")
  :problem ("Seven-bit ASCII assigns all 94 printable positions from 0x21 to 0x7E, leaving zero spare codes for box corners, accented letters, or technical symbols. Code-extension shifts let a 7-bit link multiplex several 94-character repertories through one byte stream.")
  :today "UTF-8 has displaced ISO 2022 for human-language text, yet ncurses, whiptail, and system installers still designate DEC Special Graphics into G0 or G1 to draw borders, and dumping a binary file to a terminal still scrambles prompts whenever a stray 0x0E Shift-Out byte invokes G1."
  :further (("ECMA-35, 6th edition" "https://ecma-international.org/publications-and-standards/standards/ecma-35/")))

(guide :id "wcwidth-spec"
  :lede "Published by the python-wcwidth project, this specification pins down how many terminal columns each Unicode code point and multi-codepoint sequence occupies when grapheme-clustering mode 2027 is off."
  :history ("POSIX standardised the C function wcwidth to return a single character's column span, and Markus Kuhn circulated a widely copied Unicode lookup table after noting that Unicode itself left terminal cell counts undefined."
            "python-wcwidth updates those tables across new Unicode releases and documents multi-character rules covering combining marks, variation selectors, Hangul jamo, Indic conjuncts, regional-indicator flags, and zero-width-joiner emoji. Its companion probe ucs-detect measures live terminals by printing samples and reading back cursor advance via CPR.")
  :problem ("Every full-screen terminal program tracks its own cursor column in software to align vertical borders, wrap lines, and place prompts. Whenever an application counts two cells for an emoji or conjunct and the emulator advances by one or four, every subsequent character on that row shifts out of place."
            "Because Unicode's East Asian Width property targets print typesetting and adds thousands of characters over time, terminals and TUI libraries need an explicit, versioned cell-width contract.")
  :today "Mismatched wcwidth tables remain the everyday cause of broken box borders in tmux and Neovim and cursor drift during readline editing whenever prompts or filenames include CJK text, flags, or joined emoji."
  :further (("wcwidth specification" "https://wcwidth.readthedocs.io/en/latest/specs.html")
            ("Markus Kuhn’s wcwidth" "https://www.cl.cam.ac.uk/~mgk25/ucs/wcwidth.c")))

(guide :id "terminal-unicode-core"
  :lede "Terminal Unicode Core specifies DEC private mode 2027, instructing a terminal to store, measure, and overwrite Unicode extended grapheme clusters as indivisible screen units."
  :history ("Christian Parpart, author of the Contour terminal, opened the Terminal Unicode Core specification repository in June 2021 to standardise UAX #29 grapheme-cluster segmentation across terminal emulators. Contour, foot, Ghostty, and rio have since implemented mode 2027.")
  :problem ("A Latin letter stacked with combining accents, a skin-toned hand gesture, or a family emoji linked by U+200D zero-width joiners renders as one visual glyph while spanning two to seven Unicode code points. Codepoint-by-codepoint wcwidth loops overcount its width and split the glyph apart on backspace or cell overwrite."
            "Switching grapheme segmentation silently would break older ncurses and readline builds that still sum per-codepoint wcwidth, so mode 2027 lets cluster-aware applications negotiate the new rule explicitly via DECRQM.")
  :today "Modern TUI libraries, editors, and chat clients probe mode 2027 with DECRQM at start-up, switching to UAX #29 cluster widths when supported and falling back to wcwidth tables otherwise."
  :further (("Terminal Unicode Core" "https://github.com/contour-terminal/terminal-unicode-core")
            ("Grapheme clusters in terminals" "https://mitchellh.com/writing/grapheme-clusters-in-terminals")))

(guide :id "kitty-keyboard-protocol"
  :lede "The kitty keyboard protocol replaces ambiguous legacy control bytes with structured CSI u key events, configurable in five opt-in tiers and isolated on per-screen setting stacks."
  :history ("Kovid Goyal shipped the protocol in kitty 0.20.0 in April 2021, extending the CSI u key-and-modifier grammar proposed in fixterms while resolving fixterms edge cases around keyboard layouts, lock keys, Enter handling, and legacy F-key collisions."
            "Applications push a bitmask of five progressive-enhancement flags onto the active screen's stack with CSI > flags u and pop their entry on exit with CSI < u, requesting anything from chord disambiguation alone up to key-release events, base-layout keys, and associated UTF-8 text.")
  :problem ("Seven-bit ASCII collapses Ctrl+I onto Tab (0x09), Ctrl+M onto Return (0x0D), and Ctrl+[ onto Escape (0x1B). Because Escape also introduces arrow-key sequences such as ESC [ A, modal editors had to pause on a timer after every bare 0x1B byte to see whether more bytes followed."
            "Legacy terminal input also drops key-release transitions, standalone modifier presses, Super and Hyper modifiers, and Ctrl+Shift letter chords, while breaking shortcuts whenever a user switches to a non-Latin layout.")
  :today "Neovim, Helix, Kakoune, fish, and terminal games push kitty keyboard flags to react to Escape instantaneously, bind Ctrl+I separately from Tab, keep Ctrl+C working on Russian or German layouts, and track held keys via press and release events."
  :further (("Comprehensive keyboard handling in terminals" "https://sw.kovidgoyal.net/kitty/keyboard-protocol/")
            ("kitty change log" "https://sw.kovidgoyal.net/kitty/changelog/")))

(guide :id "xterm-modified-keys"
  :lede "xterm's modifyOtherKeys and formatOtherKeys controls encode Ctrl-, Alt-, and Shift-modified printable keys as explicit escape sequences whenever legacy ASCII loses the modifier."
  :history ("After adding configurable modifier parameters for cursor keys in August 2002 (Patch #167), Thomas Dickey introduced modifyOtherKeys in June 2006 (Patches #214 and #215) so ordinary keys such as Ctrl+1 emit a CSI 27 tilde report naming the modifier mask and character code."
            "In April 2008 (Patch #235), at the request of Paul Evans, xterm added formatOtherKeys to switch those reports to the shorter CSI u spelling, alongside DECRQSS queries to inspect active keyboard resource levels.")
  :problem ("Without an extended encoding, pressing Ctrl+1 or Ctrl+Shift+A transmits the same byte as unmodified 1 or Ctrl+A, and Ctrl+Space collides with Ctrl+@ on byte 0x00."
            "Because shells and classic utilities still expect raw C0 bytes, xterm exposes opt-in keyboard levels through XTMODKEYS so an editor can enable rich chord reports at start-up and reset them before returning to the prompt.")
  :today "Vim, Neovim, Emacs, and tmux enable modifyOtherKeys on xterm, foot, WezTerm, and Ghostty to bind chords on digits, punctuation, and Shift-modified Ctrl keys."
  :further (("xterm change log" "https://invisible-island.net/xterm/xterm.log.html")
            ("XTerm Control Sequences" "https://invisible-island.net/xterm/ctlseqs/ctlseqs.html")))

(guide :id "xterm-mouse"
  :lede "xterm's mouse-tracking modes encode button clicks, drags, wheel ticks, pointer motion, and window focus transitions directly into the terminal input stream."
  :history ("xterm began with press-only X10 reporting (mode 9) and X11 press, release, and modifier tracking (mode 1000), then added cooperative highlight tracking (1001), button-drag motion (1002), any-motion tracking (1003), and window focus-in/focus-out notifications (1004)."
            "Because the original wire format adds 32 to each coordinate and packs it into one byte, columns past 223 overflow. Later encodings lifted that ceiling via UTF-8 multi-byte coordinates (1005), urxvt decimal numbers (1015), xterm's January 2012 SGR decimal mode (1006, Patch #277), and August 2020 SGR pixel mode (1016, Patch #359).")
  :problem ("Graphical desktops deliver pointer coordinates and focus changes through window-system events invisible to programs running across a PTY or SSH socket. Encoding pointer events as CSI sequences lets terminal applications support pane dragging, scroll wheels, hover menus, and focus-triggered file reloads."
            "SGR mode 1006 also solved two defects of the legacy byte packet by handling arbitrarily wide monitors in plain ASCII digits and marking button release with final lowercase m while preserving which button was let go.")
  :today "tmux, Vim, htop, Midnight Commander, and lazygit enable mode 1000 or 1002 paired with SGR encoding 1006, resetting both modes on exit so normal desktop mouse selection resumes at the shell."
  :further (("xterm change log" "https://invisible-island.net/xterm/xterm.log.html")
            ("XTerm Control Sequences" "https://invisible-island.net/xterm/ctlseqs/ctlseqs.html")))

(guide :id "bracketed-paste"
  :lede "Bracketed paste (DEC private mode 2004) wraps clipboard pastes between ESC [ 200 ~ and ESC [ 201 ~ so applications can distinguish pasted blocks from live keystrokes."
  :history ("Introduced in xterm in 2002 as private mode 2004, bracketed paste bookends every clipboard insertion with dedicated start and end sequences whenever the active program requests the mode."
            "Originally motivated by editor auto-indentation, the mode gained universal reach once GNU Readline enabled it by default, bringing paste protection to Bash, Python, gdb, and dozens of interactive REPLs.")
  :problem ("Over a raw PTY, a clipboard paste arrives as a burst of characters indistinguishable from rapid typing. In Vim with autoindent active, each pasted line triggers fresh leading whitespace on top of its own spaces, staggering code across the screen."
            "At a shell prompt, embedded newlines are far more dangerous because each line executes immediately before the user can inspect it, turning a hidden newline copied from a web page into instant command execution.")
  :today "Bash, Zsh, fish, Readline, Vim, and Emacs keep mode 2004 active while awaiting input, inserting multi-line pastes verbatim into the edit buffer and toggling the mode off before launching child commands."
  :further (("Bracketed-paste (Wikipedia)" "https://en.wikipedia.org/wiki/Bracketed-paste")
            ("xterm FAQ" "https://invisible-island.net/xterm/xterm.faq.html")
            ("readline change log" "https://tiswww.case.edu/php/chet/readline/CHANGES")))

(guide :id "osc-52-clipboard"
  :lede "OSC 52 lets a terminal application write base64-encoded text into the local desktop clipboard or primary selection and, where user policy permits, query its contents."
  :history ("Thomas Dickey added OSC 52, titled Manipulate Selection Data, to xterm in July 2005 (Patch #203) as an opt-in feature adapted from a patch contributed by Joe Allen."
            "The command names one or more X11 selection targets such as c for clipboard and supplies base64 payload bytes, while sending a question mark in place of the payload requests the current selection back in the same format.")
  :problem ("When an engineer edits files inside an SSH session, a tmux pane, or an isolated container, the remote process has no X11 or Wayland socket back to the local laptop's clipboard. Only the terminal's stdout and stdin cross that boundary."
            "Tunnelling base64 selection writes over OSC 52 lets a yank in remote Neovim populate the local system clipboard immediately, while most emulators gate or disable selection readback by default so untrusted output cannot silently exfiltrate copied passwords.")
  :today "tmux, Neovim, Helix, and mosh-connected shells use OSC 52 write sequences daily to copy remote logs and code snippets onto local desktops."
  :further (("xterm change log" "https://invisible-island.net/xterm/xterm.log.html")
            ("XTerm Control Sequences" "https://invisible-island.net/xterm/ctlseqs/ctlseqs.html")))

(guide :id "xterm-color-control"
  :lede "xterm's dynamic colour operating system commands (OSC 4, 10, and 11) query and redefine indexed palette slots as well as the window's default foreground and background colours."
  :history ("ECMA-48 assigns numbers 0 through 7 to named ANSI colours while giving applications no mechanism to inspect or alter the RGB shade rendered for any slot. xterm added dynamic colour OSC sequences, expanding OSC 4 in July 1999 (Patch #111) to set and query arbitrary indexed palette entries alongside OSC 10 and OSC 11 for default text and background colours."
            "Passing a question mark as the colour specification returns an X11 hexadecimal red, green, and blue report, and companion codes 104, 110, and 111 restore configured defaults.")
  :problem ("Syntax highlighters and diff pagers choosing foreground shades blindly frequently print dark blue text onto a black background or pale yellow onto a white one because the host environment carries no record of the user's terminal theme."
            "Querying OSC 11 tells an application the actual background luminance before it draws a single word, while setting OSC 4, 10, and 11 lets a theme script recolour live sessions on the spot.")
  :today "Vim, Neovim, Emacs, lipgloss, and delta query OSC 11 at start-up to pick dark or light palettes automatically, and theme managers broadcast OSC 4 and OSC 11 sequences to switch open shells between day and night schemes."
  :further (("XTerm Control Sequences" "https://invisible-island.net/xterm/ctlseqs/ctlseqs.html")
            ("xterm change log" "https://invisible-island.net/xterm/xterm.log.html")))

(guide :id "xterm-extended-sgr-color"
  :lede "Extended SGR 38 and 48 parameters select foreground and background colours either from a 256-entry indexed palette or directly via 24-bit red, green, and blue components."
  :history ("ECMA-48 reserves SGR 38 and 48 for extended foreground and background colour and specifies in section 5.4.2 that sub-parameters within a single SGR attribute be joined by colons, with ITU-T T.416 (ISO/IEC 8613-6) defining the indexed and direct-colour fields."
            "When Todd Larason contributed 256-colour support to xterm in July 1999 (Patch #111), ITU-T T.416 was behind a paywall, so his patch separated SGR 38 and 5 palette arguments with semicolons. Konsole later popularised 24-bit direct colour using the analogous semicolon form, and xterm now supports both the standard colon forms and the legacy semicolon spellings, adding true direct-colour rendering in December 2017 (Patch #331).")
  :problem ("Sixteen ANSI colours starve code editors, terminal image renderers, and data plots of subtle shading and accurate brand or syntax palettes."
            "Joining RGB components with semicolons, however, exposes a parser hazard on older terminals that split every semicolon into an independent SGR command and accidentally enable underline (4), blink (5), or reverse video (7) when those small integers appear as colour channels. Colon sub-parameters keep the entire colour specification inside one atomic SGR token.")
  :today "Nearly every modern editor theme, prompt engine, and terminal graphics fallback emits 256-colour or 24-bit SGR sequences, making support for both semicolon and colon forms essential."
  :further (("xterm FAQ" "https://invisible-island.net/xterm/xterm.faq.html")
            ("xterm change log" "https://invisible-island.net/xterm/xterm.log.html")))

(guide :id "kitty-graphics-protocol"
  :lede "The kitty graphics protocol transmits, caches, places, and layers full-colour raster images inside the terminal grid using Application Program Command (APC G) packets."
  :history ("Kovid Goyal introduced the protocol in kitty 0.4.0 in October 2017. Applications stream chunked base64 RGB, RGBA, or PNG pixel data inline, or point the terminal at a local file or shared-memory object when running on the same host."
            "Uploaded images can be retained under numeric identifiers, placed at multiple cell and sub-cell pixel offsets across z-layers behind or above text, and freed explicitly, with structured OK or error replies confirming every requested operation.")
  :problem ("Older terminal graphics schemes such as DEC sixel require re-encoding every frame into six-pixel strips, lack alpha blending and text-under-image layering, and give the application no acknowledgement when an image fails to load or gets evicted from cache.")
  :today "yazi, ranger, chafa, viu, mpv, and terminal Markdown and PDF viewers render crisp thumbnails and diagrams through APC G on kitty, Ghostty, WezTerm, Contour, and rio."
  :further (("Terminal graphics protocol" "https://sw.kovidgoyal.net/kitty/graphics-protocol/")))

(guide :id "osc8-hyperlinks"
  :lede "OSC 8 attaches an explicit target URI to a span of terminal character cells, turning plain labels such as filenames or issue numbers into clickable links."
  :history ("Egmont Koblinger (working in GNOME Terminal's VTE library) and George Nachman (in iTerm2) co-designed OSC 8 in spring 2017 and published the reference specification adopted across other emulators."
            "An opening OSC 8 sequence carrying a URI marks subsequent printed cells with that destination until an empty OSC 8 sequence closes the span, while an optional id parameter groups cells split across wrapped rows or panes into one logical highlight.")
  :problem ("Before OSC 8, terminals could only guess at links by running regular expressions over visible screen text. Regex scraping breaks whenever a long URL wraps across a pane border, misses line-number anchors, and forces tools to clutter narrow tables with raw 90-character URLs.")
  :today "GCC, Clang, Rust's cargo, ripgrep, GNU ls (--hyperlink), systemd, and git pagers wrap diagnostics and filenames in OSC 8 links so clicking an error opens the exact file or manual page."
  :further (("Hyperlinks in terminal emulators" "https://gist.github.com/egmontkob/eb114294efbcd5adb1944c9f3cb5feda")))

(guide :id "xterm-alt-screen"
  :lede "xterm's alternate screen buffer gives full-screen applications a scratch display without scrollback, preserving the user's shell session and cursor position underneath."
  :history ("xterm maintains two independent screen buffers, keeping scrolled-off history on the normal buffer while restricting the alternate buffer to the visible viewport. Its earliest toggle, mode 47, merely flipped buffers, and mode 1047 clears the alternate buffer on exit."
            "In December 1998 (Patch #90), xterm added private mode 1049, combining DECSC cursor save on entry, a clean alternate screen, and cursor restore onto the intact normal buffer on exit. Patch #107 (June 1999) added CSI 3 J (ED 3) to purge saved scrollback lines.")
  :problem ("On a single-buffer terminal, quitting vi or less leaves the bottom 24 lines of the file painted over the command history that was visible a moment earlier, forcing the user to scroll back or re-run ls to recover context.")
  :today "Vim, less, man, htop, and tmux enter mode 1049 via terminfo's smcup and exit via rmcup, while clear emits CSI 3 J when asked to wipe sensitive output from scrollback."
  :further (("xterm change log" "https://invisible-island.net/xterm/xterm.log.html")
            ("XTerm Control Sequences" "https://invisible-island.net/xterm/ctlseqs/ctlseqs.html")))

(guide :id "xterm-title"
  :lede "These operating system commands and window-operation codes set, push, pop, and hexadecimal-query the terminal window's title bar and icon label."
  :history ("X11 terminals including early xterm and CDE's dtterm adopted ECMA-48's Operating System Command for window manager metadata, assigning OSC 0 to set both icon label and window title, OSC 1 to set the icon label, and OSC 2 to set the window title."
            "Because reading a live title back as raw text creates an injection hazard, xterm Patch #251 (November 2009) introduced an internal title stack (CSI 22 t to push and CSI 23 t to pop) alongside titleModes flags for UTF-8 and hexadecimal-encoded title queries.")
  :problem ("Users juggling a dozen open shells rely on window titles and tab bars to show which host, working directory, or running build lives in each terminal."
            "When Vim or ssh overwrites that title, restoring the previous label on exit used to require reading the old string back over stdin, an operation most terminals disable because malicious log output could plant shell commands inside the title and trigger a report. Pushing and popping on the terminal's own stack restores the prior title safely.")
  :today "Bash, Zsh, and fish emit OSC 0 or OSC 2 before every prompt, while Vim, Neovim, and tmux push the existing title onto the stack at start-up and pop it cleanly on exit."
  :further (("xterm change log" "https://invisible-island.net/xterm/xterm.log.html")
            ("XTerm Control Sequences" "https://invisible-island.net/xterm/ctlseqs/ctlseqs.html")))

(guide :id "xterm-winops"
  :lede "XTWINOPS (CSI Ps t) is a multiplexed family of window-management requests, and the subset tested here reports character dimensions, pixel geometry, and iconified state."
  :history ("The CSI Ps t window-manipulation grammar originated in Sun Microsystems' SunView shelltool (including window-state and size reports 11, 14, and 18), passed into the Common Desktop Environment's dtterm (which added title reports 20 and 21), and was adopted by xterm in July 1996 (Patches #18 and #19), where xterm later added cell pixel dimensions (16) and full-screen character capacity (19)."
            "Because other CSI Ps t numbers move, resize, or raise desktop windows, xterm lets users restrict hazardous operations while leaving read-only size queries enabled.")
  :problem ("A POSIX TIOCGWINSZ ioctl gives local processes row and column counts, yet fails across raw serial links and often leaves pixel fields set to zero. Without cell and viewport pixel dimensions, a terminal image viewer cannot compute aspect ratios or tile sixel and kitty graphics seamlessly against surrounding text.")
  :today "chafa, viu, yazi, and sixel plotters send CSI 14 t, CSI 16 t, and CSI 18 t over SSH and serial consoles to measure exact cell pixel sizes before rendering images."
  :further (("xterm change log" "https://invisible-island.net/xterm/xterm.log.html")
            ("XTerm Control Sequences" "https://invisible-island.net/xterm/ctlseqs/ctlseqs.html")))

(guide :id "synchronized-output-2026"
  :lede "Synchronised output (DEC private mode 2026) tells the terminal to buffer visual changes off-screen during a multi-step redraw and present the completed frame atomically."
  :history ("iTerm2 first introduced atomic frame batching using DCS = 1 s and DCS = 2 s markers. Christian Parpart later recast the mechanism as DEC private mode 2026 in Contour's vt-extensions specification so applications can toggle and query it with standard CSI ? 2026 h, CSI ? 2026 l, and DECRQM sequences. iTerm2, kitty, foot, Ghostty, WezTerm, and tmux subsequently adopted mode 2026."
            "While mode 2026 is set, the VT parser keeps executing every incoming escape sequence and answering queries immediately, holding back only screen presentation until CSI ? 2026 l arrives or a safety timeout expires.")
  :problem ("A terminal emulator refreshes at the monitor's frame clock with no inherent knowledge of when an application has finished painting. When a 60 Hz or 120 Hz repaint fires halfway through an editor clearing panes and rewriting status bars, the user sees visible flicker, split-pane tearing, or a jumping cursor.")
  :today "tmux, Neovim, Helix, and modern terminal UI toolkits probe mode 2026 via DECRQM and bracket every screen refresh in CSI ? 2026 h and CSI ? 2026 l."
  :further (("Synchronized output" "https://github.com/contour-terminal/vt-extensions/blob/master/synchronized-output.md")))

(guide :id "in-band-resize-2048"
  :lede "In-band resize notification (DEC private mode 2048) delivers window row, column, and pixel geometry updates directly inside the terminal's input byte stream."
  :history ("Tim Culverhouse (rockorager) published the mode 2048 specification in 2024 as a portable DEC private mode discoverable via DECRQM."
            "Enabling CSI ? 2048 h immediately emits an initial CSI 48 t report carrying rows, columns, height in pixels, and width in pixels, and sends a fresh report each time the terminal finishes resizing its text grid.")
  :problem ("Unix programs traditionally learn about window resizes from an asynchronous SIGWINCH signal followed by a TIOCGWINSZ ioctl. Because SIGWINCH interrupts execution out of band relative to bytes already queued in the PTY buffer, applications face race conditions between mouse clicks, redraws, and stale coordinates, while remote transports often drop pixel sizes altogether."
            "Delivering resize packets in-band serialises every geometry change in exact causal order with keystrokes and mouse events, and hands remote SSH programs character and pixel dimensions in a single message.")
  :today "Event-loop libraries such as libvaxis probe mode 2048 with DECRQM, reading ordered resize packets directly from stdin where supported and falling back to SIGWINCH on older terminals."
  :further (("In-band window resize notifications" "https://gist.github.com/rockorager/e695fb2924d36b2bcf1fff4a3704bd83")))

(guide :id "xterm"
  :lede "This target scores xterm's own control functions and behavioural extensions outside the ten larger xterm sub-protocols given dedicated comparison pages."
  :history ("Alongside emulating Digital's VT100 through VT420 hardware, xterm defined a family of private sequences documented in XTerm Control Sequences, naming many of them with an XT prefix mirroring Digital's DEC mnemonics."
            "The core behaviours scored directly here cover xterm's three-parameter DA2 version reply, its zeroed DA3 unit ID, private-mode save and restore (XTSAVE and XTRESTORE), SGR attribute push and pop (XTPUSHSGR and XTPOPSGR), graphics colour-register queries (XTSMGRAPHICS), allowed-feature inspection (XTQALLOWED), and reverse-wrap backspace (XTREVWRAP).")
  :problem ("Hardware VT development froze in the mid-1990s while Unix applications still needed composable state stacks so an embedded helper or prompt widget could toggle mouse tracking or text colours temporarily and restore the caller's exact settings afterwards, as well as backspace smoothly across wrapped command lines.")
  :today "Vim, tmux, sixel tools, and shell wrappers use xterm's DA2 reply to gate version-specific capabilities, XTPUSHSGR, XTPOPSGR, XTSAVE, and XTRESTORE to nest modes cleanly, and XTREVWRAP for line editing."
  :further (("XTerm Control Sequences" "https://invisible-island.net/xterm/ctlseqs/ctlseqs.html")
            ("xterm FAQ" "https://invisible-island.net/xterm/xterm.faq.html")))

(guide :id "xterm-queries"
  :lede "These xterm device-control and CSI queries report the emulator's exact name and build version, live terminfo capabilities, rectangular SGR styles, and checksum rules."
  :history ("Thomas Dickey added XTGETTCAP (DCS + q) in October 2000 (Patch #148) at the request of Vim author Bram Moolenaar so Vim could ask a running terminal directly for its colour count and function-key strings."
            "Patches #334 and #336 in August and September 2018 added XTREPORTSGR for inspecting common text attributes across a screen rectangle and XTCHECKSUM for controlling how DECRQCRA sums cells. In April 2020 (Patch #354), a patch from tmux author Nicholas Marriott added XTVERSION (CSI > 0 q), returning a human-readable string such as XTerm(412).")
  :problem ("Relying on the TERM environment variable breaks over SSH whenever a remote server lacks the local emulator's terminfo file or when an emulator masks itself as xterm-256color. Querying XTVERSION and XTGETTCAP asks the actual program drawing the window what it is and what key codes it sends.")
  :today "tmux, Vim, Neovim, and terminal test harnesses send XTVERSION and XTGETTCAP during handshake to enable RGB colour, cursor-shape escapes, and emulator-specific workarounds without manual user configuration."
  :further (("xterm change log" "https://invisible-island.net/xterm/xterm.log.html")
            ("XTerm Control Sequences" "https://invisible-island.net/xterm/ctlseqs/ctlseqs.html")))

(guide :id "kitty"
  :lede "This target covers kitty's smaller standalone protocol extensions outside its dedicated keyboard and graphics specifications, currently scoring independent bold and faint SGR resets."
  :history ("Alongside its large graphics and keyboard specs, kitty maintains a specification of focused additions to existing ECMA-48 and xterm sequences, including SGR 221 to clear bold intensity alone and SGR 222 to clear faint intensity alone.")
  :problem ("ECMA-48 assigns SGR 1 to bold and SGR 2 to faint, yet provides only a single combined reset code, SGR 22, that clears both at once. Whenever a UI toolkit prints one bold keyword inside a dimmed comment line, emitting SGR 22 inadvertently cancels the surrounding dimness unless the toolkit tracks and re-emits the outer style.")
  :today "Composable terminal styling libraries and rich text renderers use SGR 221 and SGR 222 where supported so nested spans can close their own weight cleanly."
  :further (("kitty’s miscellaneous protocol extensions" "https://sw.kovidgoyal.net/kitty/misc-protocol/")))

(guide :id "telnet-nvt"
  :lede "Telnet (RFC 854) is the classic Internet remote-terminal protocol, built around a symmetric 7-bit Network Virtual Terminal and explicit option negotiation."
  :history ("C. Stephen Carr's RFC 15 proposed an ARPANET TELNET subsystem in September 1969, and Jon Postel and Joyce Reynolds published its enduring Internet Standard specification, RFC 854, in May 1983."
            "RFC 854 defines the Network Virtual Terminal (NVT) as a lowest-common-denominator ASCII device using two-byte CR LF (0x0D 0x0A) newlines and reserving byte 255 (IAC, Interpret as Command) to introduce WILL, WONT, DO, and DONT option negotiations, while doubling any literal 255 data byte on the wire.")
  :problem ("Early ARPANET hosts coupled incompatible character sets, half- and full-duplex terminals, and conflicting single-byte newline conventions (CR, LF, or NL). Requiring every host to map only between its native terminal rules and the shared NVT eliminated an N-by-N matrix of custom drivers, while mandatory refusal of unknown DO requests guaranteed clean fallback to plain text.")
  :today "Although SSH replaced Telnet for encrypted administration, network engineers and historians still run telnet and PuTTY's plink -telnet to manage vintage routers, BBS nodes, and emulated PDP-10, Lisp Machine, and mainframe hosts where broken IAC escaping or lone-byte newlines wedge logins."
  :excluded "Those inherited dumb-terminal behaviours judge how a display renders output text, whereas the Telnet clients compared here carry the connection and leave screen drawing to the host terminal they run inside."
  :further (("RFC 854 Telnet Protocol Specification" "https://www.rfc-editor.org/rfc/rfc854")
            ("RFC 15 Network Subsystem for Time Sharing Hosts" "https://www.rfc-editor.org/rfc/rfc15")
            ("Telnet (Wikipedia)" "https://en.wikipedia.org/wiki/Telnet")))
