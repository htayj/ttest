;; Reader-facing introductions for each standard comparison page.
;; :lede states what the target is, :history traces its origin,
;; :problem explains the practical difficulty it resolved, and :today notes
;; where current software still relies on it. :further lists verified sources.

(guide :id "dec-vt52"
  :lede "A VT52 program could change a price in the middle of an order form with a four-byte jump and a handful of digits. The rest of the form stayed on the screen."
  :history ("Digital Equipment Corporation (DEC) introduced the VT52 in September 1975. Its 24 rows of 80 characters held twice as many lines as the VT50 and could display lower-case letters as well as capitals."
            "The VT52 predates the ANSI X3.64 terminal standard. When DEC switched to ANSI commands on the VT100 in 1978, it kept a VT52 mode for programs that already spoke the older language.")
  :problem ("On a serial line carrying 30 characters a second, sending all 1,920 characters on the screen takes 64 seconds. To replace 12.50 with 13.75, a program can send ESC Y, two bytes for the row and column, then the five characters of the new price. Those nine bytes take three tenths of a second.")
  :today "When an older program sends ESC Z to identify the terminal, a VT100 in VT52 mode answers ESC / Z. The tests check that today’s emulators give that reply and can switch back to ANSI commands."
  :further (("Digital’s Video Terminals (vt100.net)" "https://vt100.net/dec/vt_history")
            ("VT52 mode commands in the VT100 User Guide" "https://vt100.net/docs/vt100-ug/chapter3.html#S3.3.5")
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
  :today "The tests measure cursor movement. A font can show a box for a missing character and still give the right reading. Compare the watch symbol with a text presentation selector here and in Terminal Unicode Core. The two specifications assign it different widths."
  :further (("wcwidth specification" "https://wcwidth.readthedocs.io/en/latest/specs.html")
            ("Markus Kuhn’s wcwidth" "https://www.cl.cam.ac.uk/~mgk25/ucs/wcwidth.c")))

(guide :id "terminal-unicode-core"
  :lede "Terminal Unicode Core proposes a way for programs and terminals to agree on the width of a group of characters. A program can ask for this behaviour by enabling mode 2027."
  :history ("The proposal grew out of work on the Contour terminal. It applies Unicode’s rules for extended grapheme clusters to a screen made of cells. A cluster can be as simple as a letter followed by a combining accent.")
  :problem ("Counting the parts of a joined emoji separately can make a program and a terminal disagree about the next cursor position. Replacing a letter can also leave its old accent behind. The tests check both movement and what remains on screen.")
  :today "A program can query mode 2027 before relying on cluster widths. The opt-in setting lets older applications keep their existing width calculations. For the width tests, look at the cursor readings. A missing character may appear as a box."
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
  :lede "A terminal application can ask to receive mouse clicks, drags and wheel movements through the same connection that carries keystrokes."
  :history ("The original X10 mode reported a button press. X11 tracking added releases and modifiers. Later modes let a program request motion reports during a drag or whenever the pointer moves."
            "The early format used one byte for each coordinate. Adding 32 to the position left room for just 223 columns. Newer formats include decimal coordinates and even positions measured in pixels.")
  :problem ("A program running on a remote computer cannot see the local window system’s mouse events. The terminal can translate a click into a message giving the button and position. The program can then work out which link, menu item or pane the user clicked.")
  :today "Dragging a divider requires a press, a series of movements and a release. The tests check which events reach the program, how the terminal encodes them and what changes when tracking stops."
  :further (("xterm change log" "https://invisible-island.net/xterm/xterm.log.html")
            ("XTerm Control Sequences" "https://invisible-island.net/xterm/ctlseqs/ctlseqs.html")))

(guide :id "bracketed-paste"
  :lede "Bracketed paste lets a program distinguish pasted text from keystrokes. The terminal puts a marker before the text and another after it."
  :history ("The feature appeared in xterm in 2002 to help editors handle pasted text. It uses private mode 2004. GNU Readline later made bracketed paste the default for supported terminals, bringing it to many command prompts.")
  :problem ("An editor that automatically indents new lines can double the indentation of pasted code. A shell may interpret a pasted newline as a request to run the command. With the markers in place, each program can handle the whole block as one edit.")
  :today "A shell can leave several pasted lines at the prompt for review. The tests check that the terminal sends both markers when asked and goes back to plain paste when the program switches the mode off."
  :further (("Bracketed-paste (Wikipedia)" "https://en.wikipedia.org/wiki/Bracketed-paste")
            ("xterm FAQ" "https://invisible-island.net/xterm/xterm.faq.html")
            ("readline change log" "https://tiswww.case.edu/php/chet/readline/CHANGES")))

(guide :id "osc-52-clipboard"
  :lede "OSC 52 lets a program copy text to the clipboard of the machine displaying the terminal, even when the program runs at the far end of an SSH connection."
  :history ("In July 2005 xterm added an experimental way to read and write X selections, adapted from a contribution by Joe Allen. The command names a selection and carries the text encoded in Base64. A question mark in place of the text requests a read.")
  :problem ("A remote editor can print text on your screen but usually has no direct connection to your desktop clipboard. OSC 52 gives it a way to send a selection over the terminal connection it already has.")
  :today "A terminal may allow copying and refuse requests to read the clipboard. The tests use known text in an isolated session and check the clipboard and primary selection separately."
  :further (("xterm change log" "https://invisible-island.net/xterm/xterm.log.html")
            ("XTerm Control Sequences" "https://invisible-island.net/xterm/ctlseqs/ctlseqs.html")))

(guide :id "xterm-color-control"
  :lede "A program can ask xterm which colours a palette entry, the default text or the background actually use. It can also change them while the window stays open."
  :history ("Early colour controls let a program request a named colour such as blue. The terminal chose the shade. xterm’s dynamic colour controls added a way to set and inspect those choices. OSC 4 addresses palette entries, while OSC 10 and OSC 11 address the default foreground and background.")
  :problem ("The same blue text can stand out on a pale background and almost disappear on a dark one. A program can request the background colour, read the red, green and blue values and choose a more legible highlight.")
  :today "A theme switcher can recolour an existing terminal session. The tests query the colours after a change so the comparison can show which settings the terminal remembered."
  :further (("XTerm Control Sequences" "https://invisible-island.net/xterm/ctlseqs/ctlseqs.html")
            ("xterm change log" "https://invisible-island.net/xterm/xterm.log.html")))

(guide :id "xterm-extended-sgr-color"
  :lede "An application can choose a colour by its position in a palette or specify the red, green and blue components directly. The controls apply separately to text and background."
  :history ("Todd Larason contributed 256-colour support to xterm in July 1999. The new sequences used semicolons between parameters. Konsole helped spread a similar spelling for direct RGB colour. The formal syntax in ECMA-48 and ITU-T T.416 uses colons within a colour specification."
            "xterm added direct rendering of RGB colours in December 2017. Earlier versions could approximate them with colours in the palette.")
  :problem ("A graph may need several shades of the same colour to show a trend. With an indexed colour the result depends on the palette. Direct colour lets a plotting program specify the shade it wants.")
  :today "Applications in circulation use both spellings. The tests check whether the terminal reads each colour as a unit, since interpreting a component as a separate styling command can turn on an unrelated effect such as underline."
  :further (("xterm FAQ" "https://invisible-island.net/xterm/xterm.faq.html")
            ("xterm change log" "https://invisible-island.net/xterm/xterm.log.html")))

(guide :id "kitty-graphics-protocol"
  :lede "The kitty graphics protocol lets a program send an image to a terminal and place it at a text cell. The program can keep the image in the terminal and show it again elsewhere."
  :history ("Kovid Goyal introduced the protocol in kitty 0.4.0 in October 2017. It supports raw pixel data and PNG images. A program can transmit and display a picture in one step or upload it under a number and refer to it later.")
  :problem ("Consider a file browser that displays thumbnails beside file names. When a row moves, the browser can ask the terminal to place the same image at a new position. Sending the pixels once saves traffic over a remote connection.")
  :today "The tests separate acceptance from drawing. One asks whether the terminal understands a tiny image. Another checks the positions and colours of three squares on the screen."
  :further (("Terminal graphics protocol" "https://sw.kovidgoyal.net/kitty/graphics-protocol/")))

(guide :id "osc8-hyperlinks"
  :lede "OSC 8 gives a word or a line of text a link destination. The words on the screen can be as short as “build log” even when the address is several lines long."
  :history ("GNOME Terminal and iTerm2 introduced explicit hyperlinks in the spring of 2017. In GNOME Terminal the work went into VTE, the component that handles terminal emulation. The opening command supplies the destination. A second command with an empty destination ends the link.")
  :problem ("A terminal that looks for addresses in visible text may lose part of a link at a line break. It also has no way to guess that a short issue number refers to a particular project. With OSC 8 the application supplies the full address.")
  :today "A compiler can link a file name to a source location. The tests check the destination stored on individual cells, including what happens when ordinary text replaces a linked character."
  :further (("Hyperlinks in terminal emulators" "https://gist.github.com/egmontkob/eb114294efbcd5adb1944c9f3cb5feda")))

(guide :id "xterm-alt-screen"
  :lede "The alternate screen gives an editor or pager a place to draw without covering the shell transcript you want back when you quit."
  :history ("xterm’s early mode 47 switched between two screen buffers. In December 1998 xterm added mode 1049, which saves the cursor position, switches to a cleared alternate screen and restores the cursor when the program returns. Other modes let programs control those steps separately.")
  :problem ("Imagine opening a log file to look up one error. On return you want to see the command you ran and the output above it. Keeping a separate screen for the file means the editor can clear and redraw it freely.")
  :today "Modern full-screen programs still switch buffers on entry and exit. The tests distinguish clearing the alternate screen, restoring the cursor and erasing saved lines from scrollback."
  :further (("xterm change log" "https://invisible-island.net/xterm/xterm.log.html")
            ("XTerm Control Sequences" "https://invisible-island.net/xterm/ctlseqs/ctlseqs.html")))

(guide :id "xterm-title"
  :lede "A shell can put the current directory in the window title. A program it starts can replace that title for a while, then restore it when it exits."
  :history ("Window and icon labels were already part of the controls used by graphical terminals such as dtterm. In xterm, OSC 2 changes the window title and OSC 0 changes both labels. In November 2009 xterm added a stack for saving and restoring titles.")
  :problem ("A remote login might change a carefully chosen title to the name of the remote host. Saving the old title inside the terminal means the login program can restore it without reading its contents back over the connection.")
  :today "A title can help distinguish several otherwise identical terminal tabs. The tests cover both labels, saving and restoring a title, and returning title text in hexadecimal."
  :further (("xterm change log" "https://invisible-island.net/xterm/xterm.log.html")
            ("XTerm Control Sequences" "https://invisible-island.net/xterm/ctlseqs/ctlseqs.html")))

(guide :id "xterm-winops"
  :lede "A program can ask for a terminal window’s size in rows and columns or in pixels. It can also ask how much space one character cell occupies."
  :history ("The window controls trace back to SunView’s shelltool in 1986. An early version of xterm understood some of the same commands. After a gap, xterm reintroduced them in July 1996 using the Common Desktop Environment’s dtterm manuals and later added more queries.")
  :problem ("A program on the local computer can usually ask the operating system how many characters fit in the window. It may get no useful pixel dimensions. A program on a serial line may have no such connection to the local operating system at all.")
  :today "An image viewer can use the size of a cell to reserve enough rows for a picture. The tests distinguish the text area, the whole screen and the individual cell."
  :further (("xterm change log" "https://invisible-island.net/xterm/xterm.log.html")
            ("XTerm Control Sequences" "https://invisible-island.net/xterm/ctlseqs/ctlseqs.html")))

(guide :id "synchronized-output-2026"
  :lede "Synchronised output lets a program make several changes to the screen and show the finished result in one update. The number 2026 is the terminal mode that controls it."
  :history ("iTerm2 introduced commands to mark the beginning and end of a screen update. The Contour project documented a form that uses a private terminal mode, so applications can query support with an existing DEC command. iTerm2 also adopted this form.")
  :problem ("An editor may clear a pane, draw its border and then write the text. A display refresh between those steps can show a blank pane or a half-drawn frame. During a synchronised update, the terminal keeps processing commands while the previous picture stays visible.")
  :today "The tests check what the user sees during the hold and after release. A separate test asks for a reply during the hold to check that the terminal is still reading commands."
  :further (("Synchronized output" "https://github.com/contour-terminal/vt-extensions/blob/master/synchronized-output.md")))

(guide :id "in-band-resize-2048"
  :lede "Mode 2048 lets an application receive the size of the terminal as a message alongside keystrokes and mouse events. The terminal sends the report when the new size is ready to use."
  :history ("Unix programs traditionally handle a window change signal, SIGWINCH, and then ask the operating system for the size. The in-band resize proposal, published in 2024, brings that information into the terminal’s input stream.")
  :problem ("A signal can interrupt a program while it is still processing input for the old window. A size report in the input stream gives it a point at which to update its layout before handling the next event.")
  :today "A full-screen application can request the current size when it starts and receive later changes automatically. The reports give the height and width in cells and, when available, in pixels."
  :further (("In-band window resize notifications" "https://gist.github.com/rockorager/e695fb2924d36b2bcf1fff4a3704bd83")))

(guide :id "xterm"
  :lede "This comparison covers extensions that xterm added to the DEC command set. It includes identification replies, saved settings, text attributes and the way backspace works across a wrapped line."
  :history ("xterm began as a terminal emulator for the X Window System in the 1980s. As it gained features, its maintainers documented additional commands alongside the older DEC sequences. Many of their names start with XT.")
  :problem ("A short-lived helper might turn on mouse tracking or colour part of a prompt. Resetting everything on exit would lose the settings of the program that called it. xterm offers commands to save selected modes and text attributes for later restoration.")
  :today "Use this comparison to look at the extensions on their own. The xterm terminal profile also includes the underlying VT420 behaviour."
  :further (("XTerm Control Sequences" "https://invisible-island.net/xterm/ctlseqs/ctlseqs.html")
            ("xterm FAQ" "https://invisible-island.net/xterm/xterm.faq.html")))

(guide :id "xterm-queries"
  :lede "These queries let a program ask a running terminal for its name, version, capabilities or current screen attributes."
  :history ("In 2000 xterm added a command called XTGETTCAP so an application could ask the terminal for information such as the number of colours it supports. Later additions included reports on the text attributes shared by a rectangle of cells and a version query, XTVERSION, in April 2020.")
  :problem ("A remote computer may have an old terminal description or none at all. Asking for the byte sequence assigned to a particular key can give an application a more useful answer than a name such as xterm-256color.")
  :today "The tests include an unknown capability as well as a known one. A negative reply tells the caller that the terminal understood the question and had no value to give."
  :further (("xterm change log" "https://invisible-island.net/xterm/xterm.log.html")
            ("XTerm Control Sequences" "https://invisible-island.net/xterm/ctlseqs/ctlseqs.html")))

(guide :id "kitty"
  :lede "kitty adds two text controls for switching off bold and faint independently. This comparison also includes its keyboard and graphics protocols."
  :history ("The older ECMA-48 text controls give bold and faint separate numbers for turning them on, but one number, 22, for clearing both. kitty extended the same family of commands with 221 to cancel bold and 222 to cancel faint.")
  :problem ("An editor might mark a word in bold inside a faint comment. At the end of the word it needs to turn off bold while the rest of the comment stays faint.")
  :today "The tests ask the terminal which attributes remain after each cancellation. That makes the result independent of how a particular font draws bold or faint text."
  :further (("kitty’s miscellaneous protocol extensions" "https://sw.kovidgoyal.net/kitty/misc-protocol/")))

(guide :id "telnet-nvt"
  :lede "Telnet defines a common language for a client and a remote host. Each end translates its own conventions into those of an imaginary device called the Network Virtual Terminal (NVT)."
  :history ("In September 1969, RFC 15 proposed a way to use a time-sharing host across the ARPANET. Jon Postel and Joyce Reynolds published the Telnet specification in RFC 854 in May 1983.")
  :problem ("Different computers used different conventions for ending a line and interpreting control characters. With the NVT, each system needed one translation to a common format. The two ends could then negotiate extra features such as binary transmission.")
  :today "The tests follow the bytes across the connection. They cover a newline, a data byte that also introduces Telnet commands, and the reply to an option the client does not support."
  :excluded "These clients carry the connection and leave the display to the terminal they run inside. The four inherited display behaviours therefore stay outside the totals."
  :further (("RFC 854 Telnet Protocol Specification" "https://www.rfc-editor.org/rfc/rfc854")
            ("RFC 15 Network Subsystem for Time Sharing Hosts" "https://www.rfc-editor.org/rfc/rfc15")
            ("Telnet (Wikipedia)" "https://en.wikipedia.org/wiki/Telnet")))
