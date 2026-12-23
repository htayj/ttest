;; Reader-facing introductions for the pages that compare terminals on one
;; standard. :lede says what the thing is, :history where it came from,
;; :problem what it set out to solve and :today why programs still depend
;; on it. :further lists the documents the history was checked against and
;; appears on the page.

(guide :id "dec-vt52"
  :lede "The VT52 was Digital Equipment Corporation's video terminal of the mid-1970s. Its short commands gave programs a simple way to move a cursor around a screen, and they were copied well beyond Digital."
  :history ("Digital introduced the VT52 in September 1975. It showed 24 lines of 80 upper- and lower-case characters, twice as many lines as the uppercase-only VT50 it replaced, and could be fitted with a built-in copier that printed the screen onto damp paper."
            "Its command set predates the ANSI standard. Each command is the Escape character followed by one letter. A, B, C and D move the cursor, H sends it home, J and K erase, and Y followed by two more characters jumps straight to a row and column. Z asks the terminal what it is."
            "When Digital moved to the ANSI command set with the VT100 in 1978, it kept the VT52 commands as a second mode so that existing software went on working. The Atari ST later used a VT52-based console as well.")
  :problem ("On a printing terminal, output scrolls past once and cannot be changed. A screen that a program can address makes it possible to redraw one line, keep a form in place or page through a file."
            "The VT52 gave programs a small, fixed set of commands to go to a position, erase from there or scroll back a line. Short commands mattered because lines were slow and every character sent cost time.")
  :today "Few programs send VT52 commands on purpose now, but the mode is part of emulating a VT100. A terminal that claims VT100 compatibility is expected to switch into it and back out cleanly."
  :further (("Digital’s Video Terminals (vt100.net)" "https://vt100.net/dec/vt_history")
            ("VT52 (Wikipedia)" "https://en.wikipedia.org/wiki/VT52")))

(guide :id "dec-vt100"
  :lede "The VT100 is the terminal that most of today's terminal emulators descend from. Many of the commands a full-screen program sends are ones it made common, and its handling of the details is still the reference."
  :history ("Digital introduced the VT100 in August 1978. It was Digital's first terminal built around an industry-standard microprocessor, the Intel 8080, and its first to follow the new ANSI standard for control sequences instead of a proprietary set."
            "Settings were chosen on an on-screen set-up page and kept in memory. The terminal offered 80 or 132 columns, smooth scrolling, a scrolling region covering only part of the screen, double-width and double-height lines, and line-drawing characters for boxes and forms. The Advanced Video Option added more text styles and enough memory for 24 lines at 132 columns."
            "Its success carried the VT line to millions of terminals, and VT100-compatible became the usual description of a terminal that understands ANSI escape sequences.")
  :problem ("In the 1970s terminal makers used their own commands, so software had to be written for particular terminals or carry tables describing each one. The ANSI standard, X3.64, defined a shared syntax, and the VT100 put it in front of a large number of users."
            "The standard left many details open, such as what happens at the right margin, whether a move may scroll the screen and how a scrolling region affects cursor addressing. The VT100's answers, including some that were never written into a standard, became the behaviour programs were written against.")
  :today "Editors, pagers and curses applications rely on the VT100's rules for margins, scrolling regions, saved cursors and character sets. A terminal that gets these subtly wrong shows misplaced or corrupted screens in programs that are otherwise correct."
  :further (("Digital’s Video Terminals (vt100.net)" "https://vt100.net/dec/vt_history")
            ("VT100 User Guide" "https://vt100.net/docs/vt100-ug/")
            ("VT100 (Wikipedia)" "https://en.wikipedia.org/wiki/VT100")))

(guide :id "dec-vt102"
  :lede "The VT102 is the VT100 with its usual options built in and a handful of editing commands added. It is often what software means when it says VT100."
  :history ("Digital followed the expandable VT100 with cheaper models that could not be expanded. The VT101 was the plain terminal. The VT102 included the Advanced Video Option and a printer port as standard."
            "The VT102 can also insert and delete lines and delete characters, which the VT100 could not, and has an insert mode in which new text pushes the rest of the line to the right. In Digital's later terminal architecture this set is Level 1, the base that higher levels build on."
            "Emulators took it as their target. xterm and rxvt both described themselves as VT102 emulators.")
  :problem ("On a VT100, a program that wanted to open a gap in the middle of the screen had to redraw the text below it. Insert and delete commands let the terminal move the text itself, so an editor can insert a line by sending a few bytes."
            "The printer commands let a host program print the screen, or send text straight through to a printer attached to the terminal, without a separate connection.")
  :today "Screen editors, terminal multiplexers and the curses library use line and character insertion and deletion to keep redraws small. The printer commands survive in some emulators as a way to save or print what is on screen."
  :further (("Digital’s Video Terminals (vt100.net)" "https://vt100.net/dec/vt_history")
            ("VT102 User Guide" "https://vt100.net/docs/vt102-ug/")
            ("VT100 (Wikipedia)" "https://en.wikipedia.org/wiki/VT100")))

(guide :id "dec-vt220"
  :lede "The VT220 brought the VT line 8-bit characters, programmable function keys and commands for protecting parts of the screen from erasure."
  :history ("Digital introduced the VT200 series in 1983. The VT220 was its text terminal, and the VT240 added graphics. They came with the LK201 keyboard, with a separate group of editing keys and a row of function keys along the top."
            "The series introduced 8-bit characters with the DEC Multinational set, function keys whose contents a host program could define, and character shapes that could be downloaded into the terminal."
            "A program can ask the VT220 to behave as a VT100 (Level 1) or as itself (Level 2), and can choose whether its replies use the 7-bit or the 8-bit form of the control prefixes.")
  :problem ("Seven-bit ASCII has no room for the accented letters most European languages need. National variants swapped punctuation for letters, so the same byte meant different things in different countries. Eight-bit characters let one set carry both."
            "Forms and data-entry screens need fields that can be cleared without wiping the labels around them. Selective erase, with a protected attribute on individual characters, provides that. Hiding the cursor and erasing a run of characters in place help with the same kind of screen.")
  :today "Hiding and showing the cursor, erasing characters in place, inserting blank characters and the soft reset are everyday tools for full-screen programs. Many terminals still send VT220-style codes for the editing keys and higher function keys."
  :further (("Digital’s Video Terminals (vt100.net)" "https://vt100.net/dec/vt_history")
            ("VT220 Programmer Reference Manual" "https://vt100.net/docs/vt220-rm/")))

(guide :id "dec-vt320"
  :lede "The VT320 added ways for a program to ask the terminal which modes are on, where the margins are and what text style is in use."
  :history ("Digital introduced the VT300 series in 1987. The VT320 was the text terminal, with the VT330 and VT340 as monochrome and colour graphics models."
            "The series added the ISO Latin-1 character set alongside Digital's own Multinational set, a 25th line for status, and full reports of the terminal's state. A program could ask for the setting of a mode, the value of a control function or the saved-cursor state, and send some of that state back later to restore it."
            "In Digital's architecture this generation is Level 3.")
  :problem ("Without reports, a program has to assume what state the terminal is in, or force every setting to a known value and leave it that way on exit. It cannot put margins, modes or character sets back as the user had them."
            "State reports let a program read a setting, change it and restore the original afterwards. They also let it find out whether the terminal has a mode at all before using it, instead of guessing from a terminal name.")
  :today "Mode queries are how many modern programs detect features. An application can ask whether a mode is recognised before relying on synchronized output or grapheme clustering, using the kind of request tested here."
  :further (("Digital’s Video Terminals (vt100.net)" "https://vt100.net/dec/vt_history")))

(guide :id "dec-vt420"
  :lede "The VT420 added operations on rectangles of the screen and margins at the left and right, so a program can treat part of the screen as a window of its own."
  :history ("Digital introduced the VT420 in 1990. It could show up to 50 lines, kept several pages of text in memory, and ran two sessions at once, one through each port or both sharing a line."
            "It was the first VT terminal that could copy, fill or erase a rectangular block, change the style of the text inside one, or report a checksum of one. It was also the first with left and right margins to go with the top and bottom margins of the VT100."
            "In Digital's architecture this generation is Level 4.")
  :problem ("A program showing two things side by side, such as two files, has to redraw text whenever one side scrolls if the terminal can only scroll full-width bands. With left and right margins the terminal scrolls just the box between them."
            "Rectangle operations cut down what has to be sent to move, clear or highlight a region. The checksum request lets a program confirm what is on the screen without a person looking at it. Several of the tests on this site use it.")
  :today "Terminal multiplexers and editors with vertical splits can use left and right margins to scroll one pane without repainting its neighbour. xterm has identified itself as a VT420 by default since 2012."
  :further (("Digital’s Video Terminals (vt100.net)" "https://vt100.net/dec/vt_history")
            ("xterm FAQ" "https://invisible-island.net/xterm/xterm.faq.html")))

(guide :id "dec-vt520"
  :lede "The VT520 and its colour sibling, the VT525, were among the last of Digital's VT terminals. They added a choice of cursor shapes, colour, and the ability to stand in for other makers' terminals."
  :history ("Digital introduced the VT510 in September 1993 and the multi-session VT520 and colour VT525 in August 1994. They could emulate terminals from makers such as Wyse and TeleVideo, accepted PC-style keyboards, and the VT520 ran up to four sessions."
            "New commands let a program choose a block or underline cursor, blinking or steady. On the VT525 a program can assign colours to ordinary, bold, underlined and reversed text. In Digital's architecture this generation is Level 5."
            "In August 1995 Digital announced the sale of its text terminal business to SunRiver Data Systems, later renamed Boundless Technologies. Production of the series continued until about 2016.")
  :problem ("Many sites ran software written for terminals from several makers. One terminal that could switch between personalities could replace several."
            "The cursor commands let a program show its state through the cursor itself, for example a block while giving commands and an underline while typing, without the user setting up the terminal by hand.")
  :today "Setting the cursor shape is the VT520 feature in everyday use. Editors with insert and command modes send it when the mode changes. xterm and many other terminals accept it, together with a vertical bar shape that is not part of the VT520."
  :further (("Digital’s Video Terminals (vt100.net)" "https://vt100.net/dec/vt_history")
            ("VT510 Programmer Information" "https://vt100.net/docs/vt510-rm/")))

(guide :id "xterm-terminal"
  :lede "This target describes xterm as it ships. By default it behaves as a VT420 and adds the extensions xterm defined itself. It is what a program can rely on when it is told the terminal is xterm."
  :history ("xterm was first written by Mark Vandevoorde, a student working with Jim Gettys, as a stand-alone terminal emulator for the VS100 display. It was moved to the X Window System in the summer that X began. Files in early versions carry copyright dates from 1984."
            "Thomas Dickey has worked on it since 1996. In that time it has grown from a VT102 emulator into one that follows the VT220 and much of the VT320, VT420 and VT520. Since 2012 it has identified itself as a VT420 by default."
            "Many extensions now found in other terminals were first defined or written down by xterm, including its mouse reporting, alternate screen, 256-colour palette and bracketed paste.")
  :problem ("Software needs a name to describe a terminal's abilities. Many programs treat xterm as that name, and other emulators claim it in the hope of being handled the same way."
            "This target states what the claim implies. It combines the inherited DEC behaviour with xterm's own additions, so a terminal that says it is xterm can be measured against both.")
  :today "Many terminal emulators set the terminal type to xterm-256color. Programs then send what xterm would understand, so differences from xterm show up as misdrawn screens or keys that do nothing."
  :further (("xterm FAQ" "https://invisible-island.net/xterm/xterm.faq.html")
            ("xterm change log" "https://invisible-island.net/xterm/xterm.log.html")
            ("XTerm Control Sequences" "https://invisible-island.net/xterm/ctlseqs/ctlseqs.html")))

(guide :id "rxvt-unicode"
  :lede "rxvt-unicode, usually called urxvt, is a terminal emulator for X descended from rxvt. This target measures the VT102 base it emulates."
  :history ("rxvt grew out of xvt, a small terminal emulator by John Bovey whose copyright dates from 1992. Rob Nation's version followed, and the r originally stood for Rob's."
            "rxvt-unicode began from the rxvt source in November 2003, a few months after the last rxvt release. Marc Lehmann added Unicode text and the ability to combine several fonts, so that one window can show scripts no single font covers. It also has a daemon mode, in which one process serves many windows, and an extension interface in Perl.")
  :problem ("rxvt aimed to provide the VT102 behaviour programs need with less memory than xterm, leaving out features such as Tektronix graphics emulation."
            "rxvt-unicode set out to keep that approach while handling text in many scripts and choosing a suitable font for each.")
  :today "urxvt has its own terminal description and its own codes for some keys. Programs that assume every terminal is xterm can misread those keys, while the VT102 commands tested here are common ground."
  :further (("rxvt-unicode in ncurses" "https://invisible-island.net/ncurses/ncurses-urxvt.html")
            ("Rxvt (Wikipedia)" "https://en.wikipedia.org/wiki/Rxvt")))

(guide :id "st"
  :lede "st, the simple terminal, is the terminal emulator of the suckless project. This target measures the VT100 and VT102 behaviour its source code sets out to implement."
  :history ("st is based on bt, an earlier program by Aurélien Aptel, and was under development by 2009. It belongs to suckless.org, a community that favours small, readable programs."
            "It is configured by editing a header file and compiling again. Extra features are distributed as patches instead of options. It ships its own terminal description instead of claiming to be xterm.")
  :problem ("The project's home page contrasts st with the size of xterm's and rxvt's source code. Its aim is a terminal that implements what programs commonly use and leaves the rest out."
            "Measuring it against the terminals it follows separates commands it does not have from commands it handles differently.")
  :today "Users often build customised terminals from st. Programs meet it under its own name, st-256color, and rely on the subset of VT behaviour measured here."
  :further (("st home page" "https://st.suckless.org/")
            ("st README" "https://git.suckless.org/st/file/README.html")))

(guide :id "kitty-terminal"
  :lede "This target covers the protocols kitty defined for keyboards, graphics and text styling. It does not yet cover kitty's behaviour as an ordinary VT-style terminal."
  :history ("kitty is a terminal emulator by Kovid Goyal that draws with the graphics processor. Its first release was in February 2017."
            "Its author has published a series of protocol specifications alongside the program, written so that other terminals can adopt them. The graphics protocol appeared in 2017 and the keyboard protocol in 2021.")
  :problem ("kitty's protocols address limits inherited from older terminals. Some key presses could not be told apart, there was no common way to place full-colour images among text, and some text styles could not be switched off separately."
            "The keyboard and graphics protocols let a program ask whether the terminal supports them, so it can fall back when it does not.")
  :today "Editors, file managers and image viewers use these protocols when they find them, and several other terminal emulators implement some of them."
  :further (("kitty protocol extensions" "https://sw.kovidgoyal.net/kitty/protocol-extensions/")
            ("kitty change log" "https://sw.kovidgoyal.net/kitty/changelog/")))

(guide :id "ecma-48"
  :lede "ECMA-48 defines the control codes and escape sequences used by terminals. It is the formal source of their syntax and of everyday commands for moving the cursor, erasing, styling text and setting tab stops."
  :history ("The first edition was published in 1976. The American standard ANSI X3.64 followed in 1979, which is why these commands are still called ANSI escape codes. The international form is ISO/IEC 6429."
            "The fifth and current edition was adopted in June 1991. It defines about 160 control functions, far more than terminals generally implement, and added controls for text that mixes left-to-right and right-to-left scripts.")
  :problem ("When each maker defines its own control codes, a program has to know which terminal it is talking to. ECMA-48 gives them one extensible syntax. A sequence has an introducer, then numeric parameters separated by semicolons, then a final character that names the function."
            "The standard calls itself a repertoire from which each application selects what it needs. It does not describe one device and leaves room in the details. That is why the terminals that implemented it, above all the VT100, matter as much as the text.")
  :today "Programs that colour their output, draw a progress bar or redraw a screen use ECMA-48 functions. Its syntax also lets a terminal recognise and skip a sequence it does not know, so new ones can be added."
  :further (("ECMA-48, 5th edition" "https://ecma-international.org/publications-and-standards/standards/ecma-48/")))

(guide :id "ecma-35"
  :lede "ECMA-35 defines how a 7-bit or 8-bit code can switch between several character sets. In a terminal it is the mechanism behind line-drawing characters and national alphabets."
  :history ("ECMA-35 was first published in 1971. Its sixth and current edition, from December 1994, is identical to ISO/IEC 2022 of the same year."
            "It defines four slots, G0 to G3, into which character sets are loaded with escape sequences. Shift functions choose which slot incoming bytes are drawn from, either until further notice or for a single character."
            "Digital's terminals used this scheme for line-drawing and British characters on the VT100, and for multinational and downloaded sets on the VT220.")
  :problem ("A 7-bit code has 94 positions for printable characters besides the space. ASCII fills them all, which leaves no room for accented letters or box-drawing symbols. Code extension lets a device hold several sets and switch between them without making each character larger."
            "The announcing and switching sequences follow one published structure, so equipment from different makers can exchange such text.")
  :today "Unicode has largely replaced code switching for text, but programs still switch to the line-drawing set for borders. A stray shift character is a classic cause of a terminal that suddenly shows symbols instead of letters."
  :further (("ECMA-35, 6th edition" "https://ecma-international.org/publications-and-standards/standards/ecma-35/")))

(guide :id "wcwidth-spec"
  :lede "This specification says how many screen cells a Unicode character or sequence occupies. It is published by the python-wcwidth project."
  :history ("The C function wcwidth, part of the POSIX standard, tells a program how many columns a character takes. Markus Kuhn wrote a widely copied implementation based on Unicode data, noting that no formal standard said how many cells each character should occupy on a terminal."
            "The python-wcwidth project maintains tables for successive versions of Unicode. Its written specification also covers cases that cannot be answered one character at a time, such as emoji sequences and combining marks."
            "Its companion tool, ucs-detect, measures a terminal directly by printing samples and asking where the cursor ended up. The tests here use the same approach.")
  :problem ("A terminal is a grid, and a program laying out text has to know how many cells the text will take. If the program and the terminal disagree by even one cell, everything after that point on the line is misplaced."
            "Unicode classifies characters as wide or narrow for East Asian typography but does not define terminal behaviour, and it keeps adding characters. A shared, versioned specification gives both sides an answer to agree on.")
  :today "Width disagreements are a common reason that prompts, tables and editors go out of alignment around emoji or Chinese, Japanese and Korean text."
  :further (("wcwidth specification" "https://wcwidth.readthedocs.io/en/latest/specs.html")
            ("Markus Kuhn’s wcwidth" "https://www.cl.cam.ac.uk/~mgk25/ucs/wcwidth.c")))

(guide :id "terminal-unicode-core"
  :lede "Terminal Unicode Core is a proposal for terminals to treat a whole visible character, called a grapheme cluster, as one unit. A program switches it on with mode 2027."
  :history ("The specification was written by Christian Parpart, author of the Contour terminal, and is published by the Contour project. The first draft is dated September 2021. Other terminals, including Ghostty and foot, have since implemented the mode."
            "It builds on Unicode's own rules for which code points belong together as one character on screen.")
  :problem ("A letter with a combining accent, a flag, or a family emoji held together by invisible joiners looks like one character but is stored as several code points. Software that measures one code point at a time counts too many cells for them."
            "Existing programs may expect the old way of counting, so changing it silently would break them. A mode that can be switched on and queried lets a program and a terminal agree on the rule in use.")
  :today "Programs that show emoji or complex scripts, such as chat clients and editors, can check this mode to decide how to measure text."
  :further (("Terminal Unicode Core" "https://github.com/contour-terminal/terminal-unicode-core")
            ("Grapheme clusters in terminals" "https://mitchellh.com/writing/grapheme-clusters-in-terminals")))

(guide :id "kitty-keyboard-protocol"
  :lede "The kitty keyboard protocol is a way for a terminal to report key presses completely and without ambiguity, switched on by the program that wants it."
  :history ("Kovid Goyal introduced the protocol in kitty 0.20, released in April 2021. It builds on fixterms, an earlier proposal by Paul Evans that reports a key as a number plus its modifiers, and lists the problems in that proposal it corrects."
            "Its central idea is progressive enhancement. A program chooses how much detail it wants, from telling ambiguous keys apart up to reporting every key press, repeat and release as an escape code. The terminal keeps a stack of these settings, so nested programs can each restore what they found.")
  :problem ("In the traditional encoding, Control with a letter sends a control character. Control-I is the same byte as Tab, Control-M the same as Enter and Control-[ the same as Escape. Escape is also the first byte of arrow and function keys, so programs often wait briefly after it to find out which was meant."
            "The old encoding also cannot report a key being released, or modifiers such as Super.")
  :today "Editors use the protocol to offer shortcuts that could not be told apart before and to react to Escape at once. Games and other interactive programs can use key releases."
  :further (("Comprehensive keyboard handling in terminals" "https://sw.kovidgoyal.net/kitty/keyboard-protocol/")
            ("kitty change log" "https://sw.kovidgoyal.net/kitty/changelog/")))

(guide :id "xterm-modified-keys"
  :lede "These are xterm's extensions for reporting ordinary keys pressed together with Control, Alt or Shift when the traditional encoding cannot express them."
  :history ("In 2002 xterm made it configurable how modifiers are added to the codes for cursor keys. In 2006 it added modifyOtherKeys, which does something similar for ordinary keys. A combination such as Control-1 is then sent as an escape sequence naming the key and its modifiers."
            "A second setting, formatOtherKeys, was added in 2008 at the request of Paul Evans. It selects between two spellings of the same report. A program can change the settings and ask for their current values.")
  :problem ("In the traditional encoding many modified keys are lost or collide with another key. Control-1 usually sends a plain 1, and Control-Space sends the same zero byte as Control-@."
            "Editors with many shortcuts need those combinations, while a shell may expect the old bytes. The setting lets a program ask for full reports only while it is running.")
  :today "Editors such as Vim and Emacs can use modifyOtherKeys where it is available. It is one of two extended keyboard encodings in common use, alongside the kitty protocol."
  :further (("xterm change log" "https://invisible-island.net/xterm/xterm.log.html")
            ("XTerm Control Sequences" "https://invisible-island.net/xterm/ctlseqs/ctlseqs.html")))

(guide :id "xterm-mouse"
  :lede "xterm's mouse tracking lets a program running in a terminal receive clicks, movement and wheel events as input."
  :history ("xterm's simplest mode reports only button presses. Others add releases and modifier keys, movement while a button is held, or all movement."
            "The original report puts each coordinate in a single byte, which cannot express a column beyond 223. Later spellings write larger numbers as UTF-8 characters, in a form from rxvt-unicode, or as decimal numbers in the SGR form that xterm added in January 2012. The SGR form also says which button was released. A variant from 2020 reports positions in pixels."
            "A related mode tells the program when the terminal window gains or loses keyboard focus.")
  :problem ("A terminal emulator runs in a window system with a pointer, but its programs only see a stream of characters. Mouse tracking puts pointer events into that stream, so full-screen programs can offer clickable menus, scrolling and their own text selection."
            "The later spellings exist because windows grew wider than the first one could describe and because its bytes could be mistaken for other text.")
  :today "Editors, file managers, terminal multiplexers and pagers use it. The modes take clicks away from the terminal's own text selection, so programs are expected to turn them off on exit."
  :further (("xterm change log" "https://invisible-island.net/xterm/xterm.log.html")
            ("XTerm Control Sequences" "https://invisible-island.net/xterm/ctlseqs/ctlseqs.html")))

(guide :id "bracketed-paste"
  :lede "Bracketed paste is a mode in which the terminal marks pasted text with a start and an end code, so a program can tell it from typing."
  :history ("The mode was introduced in xterm in 2002 as private mode 2004. When it is on, the terminal sends one escape sequence before the pasted text and another after it."
            "It was meant to help text editors that indent automatically. The readline library, used by Bash and many other interactive programs, now enables it by default on most terminals.")
  :problem ("To a program, pasted text looks the same as typing. An editor that indents each new line adds its own indentation to text that already has some, producing a staircase. A shell runs each pasted line as soon as it reaches a line break, before the user can look at it."
            "The second case is also a security problem, since text copied from a web page can contain hidden commands. With the paste marked, a shell can insert it as one block and wait for Enter.")
  :today "Shells, editors and interactive interpreters use it. The marks only say where a paste begins and ends, so programs still need to treat the text itself with care."
  :further (("Bracketed-paste (Wikipedia)" "https://en.wikipedia.org/wiki/Bracketed-paste")
            ("xterm FAQ" "https://invisible-island.net/xterm/xterm.faq.html")
            ("readline change log" "https://tiswww.case.edu/php/chet/readline/CHANGES")))

(guide :id "osc-52-clipboard"
  :lede "OSC 52 lets a program running in the terminal set the system clipboard and, where the user allows it, read it."
  :history ("xterm added it in 2005 as an experimental option, adapted from a patch by Joe Allen. xterm's documentation calls it Manipulate Selection Data."
            "The program names a selection and sends the text encoded in base64. A question mark in place of the text asks the terminal to send the current contents back.")
  :problem ("A program on a remote machine has no connection to the clipboard of the computer the user is sitting at. The one channel between them is the terminal's stream of characters."
            "OSC 52 uses that channel, so copying in a remote editor can fill the local clipboard. Reading is more sensitive, because the clipboard may hold a password or other private text. Many terminals refuse it or ask first.")
  :today "Editors and terminal multiplexers can use it to copy text over SSH and from inside containers."
  :further (("xterm change log" "https://invisible-island.net/xterm/xterm.log.html")
            ("XTerm Control Sequences" "https://invisible-island.net/xterm/ctlseqs/ctlseqs.html")))

(guide :id "xterm-color-control"
  :lede "These xterm sequences let a program read and change the terminal's numbered palette and its default text and background colours."
  :history ("ECMA-48 names eight colours but does not give a program any way to say what shade each should be, or to ask. xterm added operating system commands for both, beginning with the numbered colours in 1999."
            "Each command has a query form that reports the current value and a matching command to reset it. Colours are written in the notation used by the X Window System.")
  :problem ("A program that draws in colour needs to know what it is drawing on. Text chosen for a dark background can be unreadable on a light one, and only the terminal knows which the user has."
            "Changing the palette lets a program apply a colour scheme without the user editing the terminal's configuration.")
  :today "Editors and command-line tools can ask for the background colour when they start and choose a light or dark theme. Theme switchers use the set commands to recolour a running terminal."
  :further (("XTerm Control Sequences" "https://invisible-island.net/xterm/ctlseqs/ctlseqs.html")
            ("xterm change log" "https://invisible-island.net/xterm/xterm.log.html")))

(guide :id "xterm-extended-sgr-color"
  :lede "These extensions to the text-style command select from a palette of 256 colours or give a colour directly as amounts of red, green and blue."
  :history ("ECMA-48 defines eight colours and reserves codes 38 and 48 for more, leaving the details to another standard, ITU-T T.416. That standard separates the parts of a colour with colons."
            "xterm gained 256 colours in July 1999 through a patch by Todd Larason, which separated the parts with semicolons. Other terminals and programs copied that spelling. xterm accepts both and describes the semicolon form as a legacy feature.")
  :problem ("Eight colours, or sixteen with bright variants, are too few for detailed syntax highlighting, pictures approximated in text or smooth gradients."
            "The semicolon spelling has a flaw. A terminal that does not understand it can read each part of the colour as a separate style. Colons keep the parts together, which is why that spelling is tested separately.")
  :today "Editor themes and shell prompts commonly use 256-colour or direct-colour codes."
  :further (("xterm FAQ""https://invisible-island.net/xterm/xterm.faq.html")
            ("xterm change log" "https://invisible-island.net/xterm/xterm.log.html")))

(guide :id "kitty-graphics-protocol"
  :lede "The kitty graphics protocol lets a program display images in the terminal, placed and layered among the text."
  :history ("Kovid Goyal designed the protocol for kitty in 2017. A program sends pixel data in the character stream, or names a file or shared memory when both run on the same computer, and then places the image on the screen."
            "The terminal can keep an image under an identifier, so a program can show it again or delete it without sending it twice. The terminal answers with an acknowledgement or an error."
            "Several other terminals implement all or part of it.")
  :problem ("The protocol's stated goals are to draw at individual pixel positions, to combine images with text above or below them using transparency, and to do so without requiring the terminal to understand many image formats."
            "Replies matter as much as drawing. A program needs to know whether the terminal accepted a picture before it leaves space for one.")
  :today "File managers use it for previews, and image and document viewers use it to show pages and pictures without opening another window."
  :further (("Terminal graphics protocol" "https://sw.kovidgoyal.net/kitty/graphics-protocol/")))

(guide :id "osc8-hyperlinks"
  :lede "OSC 8 lets a program attach a link to a piece of text, so the text can be opened without its address being printed."
  :history ("GNOME Terminal, through its VTE library, and iTerm2 introduced the sequence in spring 2017. Egmont Koblinger wrote the description other terminals followed."
            "The program sends an opening sequence with the address, then the visible text, then a closing sequence with an empty address. An optional identifier marks separate pieces, such as the two halves of a wrapped line, as one link.")
  :problem ("Terminals had long guessed at links by looking for text that resembles a web address. That can fail when an address wraps, and it cannot help when a program would like to show a short label instead."
            "With an explicit link, as on a web page, the program says which cells belong to the link and where it goes.")
  :today "Compilers, file listing tools and Git front ends can link names to files, documentation and issue trackers."
  :further (("Hyperlinks in terminal emulators" "https://gist.github.com/egmontkob/eb114294efbcd5adb1944c9f3cb5feda")))

(guide :id "xterm-alt-screen"
  :lede "The alternate screen is a second screen that a full-screen program can switch to, leaving the user's command line untouched underneath."
  :history ("xterm has two screen buffers. The normal one keeps lines that scroll off the top, and the alternate one does not. The oldest switch, mode 47, only changes between them."
            "Mode 1049, added in December 1998, combines the switch with clearing the alternate screen and with saving and restoring the cursor. It is the one full-screen programs commonly use.")
  :problem ("Without a second screen, leaving an editor or pager leaves its last screenful behind, and the commands and output that were there before are gone."
            "With one, the program draws on a blank screen of its own. When it exits, the terminal brings back what was there before, with the cursor in its old place.")
  :today "Editors, pagers, system monitors and terminal multiplexers use the alternate screen. Clearing the saved lines, also tested here, is what lets a clear command remove earlier output from the scrollback."
  :further (("xterm change log" "https://invisible-island.net/xterm/xterm.log.html")
            ("XTerm Control Sequences" "https://invisible-island.net/xterm/ctlseqs/ctlseqs.html")))

(guide :id "xterm-title"
  :lede "These xterm sequences let a program set the title of the terminal's window, save it and put it back."
  :history ("ECMA-48 provides an operating system command but does not say what goes in it. xterm uses it for the window title and the icon name. Number 0 sets both, 1 the icon name and 2 the title."
            "In 2009 xterm added a stack on which a program can save the current title and restore it later. Other settings choose how titles are encoded, including as hexadecimal digits.")
  :problem ("With many terminal windows open, the title is how a user tells them apart. A shell can show the current directory there, and a remote session can show the host name."
            "A program that changes the title should put the old one back. The stack makes that possible without reading the title. Reading is often disabled, because a title set by hostile text would come back as if the user had typed it.")
  :today "Many shells set the title on every prompt, and editors and SSH sessions set it while they run."
  :further (("xterm change log" "https://invisible-island.net/xterm/xterm.log.html")
            ("XTerm Control Sequences" "https://invisible-island.net/xterm/ctlseqs/ctlseqs.html")))

(guide :id "xterm-winops"
  :lede "The window operations are a family of xterm sequences for querying and controlling the terminal window. The tests here ask for its size in characters and pixels and whether it is minimised."
  :history ("The sequences come from dtterm, the terminal of the Common Desktop Environment. xterm adopted them in July 1996 and has added more since."
            "They share one control function, and its first number says which operation is meant. Because some of them move or resize the window or reveal its title, xterm lets the user decide which are allowed.")
  :problem ("The operating system normally tells a program how many rows and columns it has, but may not know how large a character is in pixels. A program that draws an image needs both to work out how many cells the image will cover."
            "The replies travel in the same stream as the text, so they also work over a remote connection.")
  :today "Image viewers and terminal graphics libraries can ask for the pixel size of the text area or of one cell before drawing."
  :further (("xterm change log" "https://invisible-island.net/xterm/xterm.log.html")
            ("XTerm Control Sequences" "https://invisible-island.net/xterm/ctlseqs/ctlseqs.html")))

(guide :id "synchronized-output-2026"
  :lede "Synchronized output lets a program tell the terminal to hold the picture still while an update is in progress and then show the result all at once."
  :history ("The idea comes from iTerm2, which first marked updates with a pair of device control strings. Christian Parpart, author of the Contour terminal, specified the form in use today, private mode 2026, which can be set, reset and queried like other modes. iTerm2 has since adopted it."
            "While the mode is set, the terminal goes on processing what it receives but keeps showing the last picture. When the mode is reset, it shows the finished state.")
  :problem ("A terminal does not know where one update ends and the next begins. If it paints in the middle of a redraw, the user sees a half-drawn frame, such as a cleared area that has not been filled again."
            "This tearing is most visible in programs that redraw large areas quickly. Marking the start and end of each frame avoids it.")
  :today "Terminal multiplexers, editors and interface libraries can wrap each frame in this mode when the terminal reports that it supports it."
  :further (("Synchronized output" "https://github.com/contour-terminal/vt-extensions/blob/master/synchronized-output.md")))

(guide :id "in-band-resize-2048"
  :lede "In-band resize notification makes the terminal report a change of window size in the same stream as everything else. A program switches it on with mode 2048."
  :history ("The specification was published in June 2024 by the developer rockorager."
            "When a program sets the mode, the terminal immediately reports its size in rows, columns and pixels. It sends another report each time the size changes.")
  :problem ("On Unix a program normally learns of a resize from a signal and then asks the operating system for the new size. The signal can arrive at any moment, and the specification describes signals as inherently racy. The program has to fit the change in safely with whatever else it is doing."
            "Asking the terminal for its size works in order with other input, but the program would have to keep asking. With this mode the reports arrive by themselves and in order, as key presses do.")
  :today "Terminal interface libraries can enable the mode where it is available and fall back to the signal elsewhere."
  :further (("In-band window resize notifications" "https://gist.github.com/rockorager/e695fb2924d36b2bcf1fff4a3704bd83")))

(guide :id "xterm"
  :lede "This target covers control functions and behaviours that xterm introduced itself. The comparison counts the ones that do not belong to one of its separately listed protocols."
  :history ("xterm goes beyond the DEC terminals it emulates, and its additions are documented in one reference, XTerm Control Sequences. Several have names beginning with XT, in the style of Digital's names beginning with DEC."
            "The ones collected here include xterm's own answers to identification requests, commands that save and restore modes and text styles, and moving back from the start of a line to the end of the line above.")
  :problem ("Digital's last terminals date from the mid-1990s, but programs went on needing new things from the terminal. Written documentation let other emulators implement xterm's additions compatibly."
            "Saving and restoring addresses a recurring need. A program that changes a mode or style for a while should be able to put it back without knowing what it was.")
  :today "Programs use the identification replies to recognise xterm and its version, and the save and restore commands to leave the terminal as they found it."
  :further (("XTerm Control Sequences" "https://invisible-island.net/xterm/ctlseqs/ctlseqs.html")
            ("xterm FAQ" "https://invisible-island.net/xterm/xterm.faq.html")))

(guide :id "xterm-queries"
  :lede "These xterm requests let a program ask the terminal for its name and version, for entries from its terminal description and for details of what is on the screen."
  :history ("The request for terminal capabilities dates from 2000. Bram Moolenaar, the author of Vim, asked for it so that an editor could learn which codes the function keys send."
            "Controls that report the text styles in part of the screen, and that change how the screen checksum is worked out, followed in 2018. The request for the terminal's name and version was added in 2020.")
  :problem ("Programs traditionally learn what a terminal can do from an environment variable that names an entry in a local database. Over a remote connection the database may not know the terminal, and many terminals simply claim to be xterm."
            "Asking the terminal directly gets the answer from the program that will interpret the output.")
  :today "Editors and libraries can ask for the name and version to enable features or work around known bugs, and ask for single capabilities such as the number of colours."
  :further (("xterm change log" "https://invisible-island.net/xterm/xterm.log.html")
            ("XTerm Control Sequences" "https://invisible-island.net/xterm/ctlseqs/ctlseqs.html")))

(guide :id "kitty"
  :lede "This target covers small extensions defined by kitty that are not part of its keyboard or graphics protocols."
  :history ("Besides its larger protocols, kitty documents a number of small additions to existing commands on one page of miscellaneous extensions."
            "Those tested here belong to the text-style command. Code 221 switches off bold and code 222 switches off faint.")
  :problem ("In ECMA-48 one code, 22, switches off both bold and faint. A program that ends bold text inside a faint passage has to switch both off and then switch faint on again."
            "Separate codes let a program undo exactly the style it set.")
  :today "They are useful to libraries that nest one styled piece of text inside another."
  :further (("kitty’s miscellaneous protocol extensions" "https://sw.kovidgoyal.net/kitty/misc-protocol/")))

(guide :id "telnet-nvt"
  :lede "Telnet is an early Internet protocol for using a remote computer from a terminal. Its Network Virtual Terminal is a minimal, imaginary terminal that both ends agree to act as."
  :history ("RFC 15 proposed a program called Telnet for the ARPANET in September 1969. The protocol reached its lasting form in RFC 854, by Jon Postel and Joyce Reynolds, in May 1983."
            "The Network Virtual Terminal is a common baseline of 7-bit ASCII, lines ended by a carriage return and a line feed, and a few control functions. Option negotiation lets the two ends agree to do more, with either side free to refuse."
            "One byte value, 255, introduces commands. When that value occurs as data it is sent twice.")
  :problem ("The early network joined computers from many makers, each with its own kind of terminal, line endings and control codes. Without a common form, every system would have had to know about every other's terminals."
            "With the virtual terminal, each system translates only between its own conventions and the shared one. Because an unknown option can always be refused, two programs with different abilities still settle on something both support.")
  :today "SSH has largely replaced Telnet for remote login. Telnet clients are still used to reach older equipment, bulletin boards and emulated historical systems, where mistakes in negotiation or line endings corrupt the session."
  :excluded "They describe what a display does with text. The clients compared here carry the connection and leave drawing to the terminal they run in."
  :further (("RFC 854: Telnet Protocol Specification" "https://www.rfc-editor.org/rfc/rfc854")
            ("RFC 15: Network Subsystem for Time Sharing Hosts" "https://www.rfc-editor.org/rfc/rfc15")
            ("Telnet (Wikipedia)" "https://en.wikipedia.org/wiki/Telnet")))
