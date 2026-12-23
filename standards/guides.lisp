;; Reader-facing introductions for each standard comparison page.
;; :lede states what the target is, :history traces its origin,
;; :problem explains the practical difficulty it resolved, and :today notes
;; where current software still relies on it. :further lists verified sources.

(guide :id "dec-vt52"
  :lede "A VT52 program could change a price in the middle of an order form with a four-byte jump and a handful of digits. The rest of the form stayed on the screen."
  :history ("Digital Equipment Corporation (DEC) introduced the VT52 in September 1975. Its 24 rows of 80 characters held twice as many lines as the VT50 and could display lower-case letters as well as capitals."
            "The VT52 predates the ANSI X3.64 terminal standard. When DEC switched to ANSI commands on the VT100 in 1978, it kept a VT52 mode for programs that already spoke the older language.")
  :problem ("Sending a whole screen down a slow serial line could take several seconds. A program could send ESC H to return to the top left, or ESC Y followed by two bytes to pick a row and column. Two more bytes could erase the old value to the end of the line.")
  :today "These commands still matter when running older software on a terminal emulator. The tests include the switch back to ANSI mode, so the next program can use its usual commands."
  :further (("Digital’s Video Terminals (vt100.net)" "https://vt100.net/dec/vt_history")
            ("VT52 (Wikipedia)" "https://en.wikipedia.org/wiki/VT52")))

(guide :id "dec-vt100"
  :lede "The VT100 gave programs a way to divide a screen into fixed and scrolling areas. An editor could keep a file name at the top, scroll the file in the middle and leave a command prompt at the bottom."
  :history ("Digital introduced the VT100 in August 1978. Its first ANSI terminal used an Intel 8080 processor. Users could change the line speed and other settings on screen and save them when they switched off."
            "The screen could display 80 or 132 columns. The Advanced Video Option (AVO) board provided enough memory for 24 rows at 132 columns and let programs combine attributes such as bold and underline.")
  :problem ("Earlier terminals often used different commands for the same movement. The VT100 adopted the common control syntax of ANSI X3.64 and kept a compatibility mode for the VT52. DEC also defined controls for features such as scrolling regions and double-height letters.")
  :today "Modern emulators still have to decide what happens after a program fills the last column. The VT100 waits until the next printable character before wrapping. An immediate line break can shift a whole screen by one row."
  :further (("Digital’s Video Terminals (vt100.net)" "https://vt100.net/dec/vt_history")
            ("VT100 User Guide" "https://vt100.net/docs/vt100-ug/")
            ("VT100 (Wikipedia)" "https://en.wikipedia.org/wiki/VT100")))

(guide :id "dec-vt102"
  :lede "The VT102 could make room for a new line or close a gap in a word by moving text already on the screen."
  :history ("Digital sold the VT101 and VT102 as lower-cost members of the VT100 family. The VT102 included the video features that required an extra board on the VT100, plus a serial printer port. It became the basis of DEC conformance level 1.")
  :problem ("Inserting a line near the top of a file could force an editor to redraw most of the screen. With the VT102, the editor could ask the terminal to shift the lines down and send just the new text."
            "The printer port also gave the host a way to print a copy of the screen or route a stream of text to a printer beside the user.")
  :today "A terminal description can tell a screen editor which insert and delete operations are available. This comparison separates those editing controls from the earlier VT100 commands that many terminals share."
  :further (("Digital’s Video Terminals (vt100.net)" "https://vt100.net/dec/vt_history")
            ("VT102 User Guide" "https://vt100.net/docs/vt102-ug/")
            ("VT100 (Wikipedia)" "https://en.wikipedia.org/wiki/VT100")))

(guide :id "dec-vt220"
  :lede "The VT220 made room for accented letters alongside ASCII punctuation. It also let a program protect parts of a form when clearing the screen."
  :history ("In 1983 Digital introduced the VT220 as the text model in its VT200 family. It came with an LK201 keyboard, with a separate editing keypad and arrow keys in an inverted T."
            "The VT220 supported eight-bit communication and the DEC Multinational Character Set. A host could also define new letter shapes and assign strings of bytes to shifted function keys.")
  :problem ("Several seven-bit national character sets used the positions of brackets and other punctuation for local letters. A document could look right in one country and turn into nonsense elsewhere. The extra bit let the VT220 keep ASCII and add characters such as é."
            "On a data-entry screen, a program could protect the field labels and erase just the answers. The labels stayed in place for the next customer.")
  :today "Many keyboards still send VT220-style sequences for keys such as Insert and Page Up. The tests also cover a familiar part of a full-screen redraw, hiding the cursor while the program changes the display."
  :further (("Digital’s Video Terminals (vt100.net)" "https://vt100.net/dec/vt_history")
            ("VT220 Programmer Reference Manual" "https://vt100.net/docs/vt220-rm/")))

(guide :id "dec-vt320"
  :lede "The VT320 could tell a program how the screen was set up. A utility could inspect the tab stops, change them for a report and put them back afterwards."
  :history ("Digital introduced the VT320 in 1987. It added ISO Latin-1 to the character sets available on the VT220 and provided a 25th line for status information. Its level 3 controls could report modes, margins, text attributes and cursor state.")
  :problem ("A utility launched inside another application might inherit an unfamiliar scrolling region or a hidden cursor. Restoring factory defaults on exit could spoil the parent application's layout. Reports let the utility save the actual settings before changing them.")
  :today "Newer protocols reuse the VT320 mode query. For example, a program can ask whether a terminal recognises synchronised output and whether the mode is already on. Those answers call for different actions."
  :further (("Digital’s Video Terminals (vt100.net)" "https://vt100.net/dec/vt_history")))

(guide :id "dec-vt420"
  :lede "The VT420 could scroll one column of text while the column beside it stayed still. Programs could also copy, fill or erase a rectangle of cells in one operation."
  :history ("Digital introduced the VT420 in 1990. It could show up to 50 rows and run two sessions over separate ports or a single multiplexed connection. Its level 4 controls added left and right margins to the top and bottom margins of the VT100.")
  :problem ("On earlier terminals a scrolling region occupied the full width of the screen. A file viewer risked scrolling the directory list beside it. Setting all four margins confined the movement to the file pane."
            "A program could also ask for a checksum of a rectangle. That gave it a way to compare two areas of screen memory over the same serial link.")
  :today "xterm uses the VT420 as its default model. The margin tests matter for split windows, where an error of one column can erase the divider between panes."
  :further (("Digital’s Video Terminals (vt100.net)" "https://vt100.net/dec/vt_history")
            ("xterm FAQ" "https://invisible-island.net/xterm/xterm.faq.html")))

(guide :id "dec-vt520"
  :lede "The VT520 and VT525 could keep several host sessions on one screen. The VT525 added colour, including a way to choose the colours used for ordinary and emphasised text."
  :history ("Digital launched the VT500 series in September 1993 with the single-session VT510. That level 4 model already let a program select the shape of the cursor. The monochrome VT520 and colour VT525 followed in August 1994 and identified themselves as level 5 terminals.")
  :problem ("One desk might need access to programs written for several makes of terminal. The VT500 series could emulate earlier DEC terminals and models from Wyse and TeleVideo. A host could also choose which DEC features to use.")
  :today "An editor can still use the cursor-shape command to switch between a block and an underline when you change editing modes. This comparison includes the controls inherited from the VT510."
  :further (("Digital’s Video Terminals (vt100.net)" "https://vt100.net/dec/vt_history")
            ("VT510 Programmer Information" "https://vt100.net/docs/vt510-rm/")))

(guide :id "xterm-terminal"
  :lede "A program written for xterm can use both DEC terminal commands and xterm extensions. This comparison puts them together, from moving the cursor to reporting a mouse click."
  :history ("Mark Vandevoorde began the work that became xterm at MIT in 1984, when the X Window System was also taking shape. The original project was a terminal emulator for the VAXstation 100."
            "Thomas Dickey has maintained xterm since 1996. Its emulation grew from a VT102 base to include later generations of DEC terminals. The default model today is the VT420.")
  :problem ("Many terminal emulators set TERM to xterm or xterm-256color. That tells a remote program which terminal description to use, but the name alone cannot tell it how the emulator responds to a particular query.")
  :today "If a full-screen application works locally and loses a shortcut over SSH, compare the keyboard results here. The individual tests show exactly which bytes the program expected."
  :further (("xterm FAQ" "https://invisible-island.net/xterm/xterm.faq.html")
            ("xterm change log" "https://invisible-island.net/xterm/xterm.log.html")
            ("XTerm Control Sequences" "https://invisible-island.net/xterm/ctlseqs/ctlseqs.html")))

(guide :id "rxvt-unicode"
  :lede "The rxvt-unicode terminal, often called urxvt, combines a VT102-style screen with Unicode text. This page covers the controls it inherits from rxvt. The scorecard has no separate tests for its own extensions yet."
  :history ("Rob Nation wrote rxvt as a small terminal emulator for X. Development of rxvt-unicode began from that code in November 2003. Marc Lehmann's version stored Unicode characters in screen cells and added support for input methods and Perl extensions.")
  :problem ("A single eight-bit character set restricted the languages a terminal could display together. A Unicode screen lets a file listing mix names written in several scripts while retaining familiar cursor and editing commands.")
  :today "Unix programs can look up the rxvt-unicode terminal description to find its key sequences. The tests below cover the shared screen controls that position and edit the text."
  :further (("rxvt-unicode in ncurses" "https://invisible-island.net/ncurses/ncurses-urxvt.html")
            ("Rxvt (Wikipedia)" "https://en.wikipedia.org/wiki/Rxvt")))

(guide :id "st"
  :lede "The suckless project’s st is a small terminal emulator for the X Window System. These tests cover the subset of VT100 and VT102 behaviour that the scorecard uses for st."
  :history ("The st source grew out of Aurélien Aptel’s bt terminal. Its authors wanted a small C program that was easy to read and change. Users can edit the configuration header and recompile to change fonts, colours and shortcuts.")
  :problem ("A terminal emulator can support a full-screen editor without reproducing every feature of the hardware it descends from. The st profile leaves out VT52 mode, switching between 80 and 132 columns, and double-size lettering.")
  :today "An editor still needs to know whether moving the cursor can scroll the page and what happens after the last column fills. Those are among the behaviours compared here."
  :further (("st home page" "https://st.suckless.org/")
            ("st README" "https://git.suckless.org/st/file/README.html")))

(guide :id "kitty-terminal"
  :lede "This page brings together three parts of kitty’s protocol family. It tests key events, pictures drawn alongside text and separate controls for bold and faint text."
  :history ("Kovid Goyal developed kitty as a terminal emulator that uses the graphics processor to draw its screen. Version 0.4.0 introduced its graphics protocol in October 2017. The keyboard protocol followed in version 0.20.0 in April 2021.")
  :problem ("A file browser may want to show a thumbnail beside a name. An editor may want to bind Tab and Ctrl+I to different actions. Each needs a way to ask for information or display features beyond the original VT commands.")
  :today "Other emulators implement parts of these protocols independently. The separate results show which features work together. The tests here cover the extensions and leave general VT emulation to the DEC comparisons."
  :further (("kitty protocol extensions" "https://sw.kovidgoyal.net/kitty/protocol-extensions/")
            ("kitty change log" "https://sw.kovidgoyal.net/kitty/changelog/")))

(guide :id "ecma-48"
  :lede "ECMA-48 defines commands that travel in the same stream as the text they control. They can move the cursor, clear part of a line or change how the following characters look."
  :history ("Ecma published the first edition in March 1976. Related work produced ANSI X3.64 in the United States and ISO 6429 internationally. This comparison uses the fifth edition of ECMA-48, published in June 1991.")
  :problem ("A program needed a common way to distinguish an instruction from printable text. For example, ESC [ introduces a control sequence in a seven-bit stream. In ESC [ 3 A the number gives a distance and the final A means move up."
            "The standard defines many operations a device can choose to support. Individual terminals also have their own rules for what happens at a screen edge. The DEC comparisons test those details.")
  :today "The colour change that marks an error in a compiler’s output and the erase command that clears a progress indicator both use this syntax. You may know these commands as ANSI escape sequences."
  :further (("ECMA-48, 5th edition" "https://ecma-international.org/publications-and-standards/standards/ecma-48/")))

(guide :id "ecma-35"
  :lede "ECMA-35 lets the same character code draw a letter in one part of a screen and a piece of a border in another. The sender tells the terminal which character set to use."
  :history ("Ecma first published the standard in December 1971. The sixth edition, published in December 1994, matches ISO/IEC 2022:1994. DEC used the scheme on the VT100 for national characters and line drawing.")
  :problem ("A seven-bit connection has little room for extra symbols. A program can assign character sets to slots called G0 to G3. It can then select a set for a run of text or borrow one character from another set.")
  :today "Terminal menus still use DEC Special Graphics. In that set the letter q draws a horizontal line. If an application exits without switching back, the next shell prompt may contain pieces of a box."
  :further (("ECMA-35, 6th edition" "https://ecma-international.org/publications-and-standards/standards/ecma-35/")))

(guide :id "wcwidth-spec"
  :lede "A program drawing a table needs to know how many columns each string will occupy. These tests use the width rules published by the Python wcwidth project."
  :history ("POSIX defines wcwidth for a single wide character. Markus Kuhn’s Unicode implementation helped spread the use of lookup tables for terminal widths. The Python project also documents rules for strings, including combining marks, variation selectors and emoji sequences.")
  :problem ("One character can span two columns, and adding a combining mark may use no extra columns at all. An application that counts the letters in a file name can easily put the next column of the listing in the wrong place.")
  :today "The tests write a sample and check how far the cursor moves. Compare the watch symbol with a text presentation selector here and in Terminal Unicode Core. The two specifications assign it different widths."
  :further (("wcwidth specification" "https://wcwidth.readthedocs.io/en/latest/specs.html")
            ("Markus Kuhn’s wcwidth" "https://www.cl.cam.ac.uk/~mgk25/ucs/wcwidth.c")))

(guide :id "terminal-unicode-core"
  :lede "Terminal Unicode Core proposes a way for programs and terminals to agree on the width of a group of characters. A program can ask for this behaviour by enabling mode 2027."
  :history ("The proposal grew out of work on the Contour terminal. It applies Unicode’s rules for extended grapheme clusters to a screen made of cells. A cluster can be as simple as a letter followed by a combining accent.")
  :problem ("Counting the parts of a joined emoji separately can make a program and a terminal disagree about the next cursor position. Replacing a letter can also leave its old accent behind. The tests check both movement and what remains on screen.")
  :today "A program can query mode 2027 before relying on cluster widths. The opt-in setting lets older applications continue using their existing width calculations."
  :further (("Terminal Unicode Core" "https://github.com/contour-terminal/terminal-unicode-core")
            ("Grapheme clusters in terminals" "https://mitchellh.com/writing/grapheme-clusters-in-terminals")))

(guide :id "kitty-keyboard-protocol"
  :lede "A program using the kitty keyboard protocol can tell Tab from Ctrl+I, detect a key release and distinguish a held key from a second press."
  :history ("The protocol builds on the CSI u encoding proposed in fixterms. Kovid Goyal introduced it in kitty 0.20.0 in April 2021. Five independent flags let an application choose how much information it wants about each key event.")
  :problem ("Older terminals encode both Tab and Ctrl+I as byte 9. They also use Escape on its own and at the start of many longer sequences. An editor that receives Escape may have to wait to find out whether another byte is coming.")
  :today "An editor can save the current keyboard settings, ask for unambiguous reports and restore the settings when it returns control to the shell. The tests include nested changes and separate settings on the main and alternate screens."
  :further (("Comprehensive keyboard handling in terminals" "https://sw.kovidgoyal.net/kitty/keyboard-protocol/")
            ("kitty change log" "https://sw.kovidgoyal.net/kitty/changelog/")))

(guide :id "xterm-modified-keys"
  :lede "xterm can report the modifiers held down with a printable key. That lets a program give Ctrl+Shift+A a different meaning from Ctrl+A."
  :history ("xterm first added configurable modifier reporting for cursor keys. In June 2006 it extended the idea to ordinary keys with modifyOtherKeys. In April 2008 it added formatOtherKeys, which offers a shorter spelling ending in the letter u.")
  :problem ("If two shortcuts produce the same control byte, the application has no way to recover which one the user pressed. A modified-key report can carry both a character code and a number indicating which modifiers were down.")
  :today "An editor can request extended key reports while it is running and turn them off again before the shell takes over. The tests check the settings and the bytes the application receives."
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
