# Standards

Every standard in the catalog: written specifications, hardware terminals, emulators and protocols, sorted by tier. *Kind* says which of those it is; *tier* groups standards by family, from the formal standards and the DEC terminals built on them through to emulator families and protocols; *status* is how far its description has got (a stub is named but has no behaviours of its own yet). *Own* counts the behaviours that live in the standard plus those it changes for itself (overrides), as the scorecards' *(own)* rows do; *effective* counts every behaviour it ends up with, including those it takes from the standards it includes.

See also: [behaviour library](README.md) · [overview](../README.md)

| standard | id | kind | tier | status | own | effective | own behaviours by verification status (excluding overrides) | summary |
|---|---|---|--:|---|--:|--:|---|---|
| ECMA-48 Control Functions for Coded Character Sets (5th edition) | `ecma-48` | spec | 0 | draft | [51](README.md#ecma-48) | 51 | verified-provisional: 1; Awaiting re-verification: 50 | The control-function library every ANSI-style terminal selects from; equivalent to ISO/IEC 6429. |
| ANSI X3.64-1979 Additional Controls for Use with ASCII (FIPS PUB 86) | `ansi-x3-64` | spec | 0 | stub | 0 | 46 |  | A 1979 time-slice of ECMA-48 (SGR without colour); no behaviours of its own until OCR shows a difference. |
| ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition) | `ecma-35` | spec | 0 | draft | [8](README.md#ecma-35) | 8 | Awaiting re-verification: 4; draft: 4 |  |
| ECMA-6 / ISO/IEC 646 7-bit Coded Character Set (IRV and national variants) | `ecma-6-iso-646` | spec | 0 | stub | 0 | 0 |  |  |
| ECMA-43 / ISO/IEC 4873 8-bit Coded Character Set Structure and Rules (3rd edition) | `ecma-43` | spec | 0 | stub | 0 | 8 |  |  |
| ITU-T T.416 / ISO/IEC 8613-6 SGR 38/48 colour sub-parameters | `itu-t416-sgr-color` | spec | 0 | stub | 0 | 6 |  |  |
| DEC STD 070 Video Systems Reference Manual | `dec-std-070` | spec | 1 | stub | 0 | 0 |  | DEC's architecture for its video terminals and the source of conformance levels; cited for level metadata, never an includes target. |
| DEC STD 138 Registry of Control Functions for Character-Imaging Devices | `dec-std-138` | spec | 1 | stub | 0 | 0 |  | Provenance stub: no public copy; cited by DEC STD 070. |
| DEC STD 169 DEC Standard Coded Graphic Character Sets | `dec-std-169` | spec | 1 | stub | 0 | 0 |  | Provenance stub: no public copy; cited by DEC STD 070. |
| DEC VT05 Alphanumeric Display Terminal | `dec-vt05` | hardware | 1 | stub | 0 | 0 |  |  |
| DEC VT52 DECscope | `dec-vt52` | hardware | 1 | draft | [10](README.md#dec-vt52) | 10 | Awaiting re-verification: 8; draft: 2 | The VT52 escape set, also reachable as the VT52 mode of later DEC terminals. |
| DEC VT55 DECgraphic Scope | `dec-vt55` | hardware | 1 | stub | 0 | 10 |  |  |
| DEC VT61/VT62 DECscope (block-mode VT52 derivative) | `dec-vt61` | hardware | 1 | stub | 0 | 10 |  |  |
| DEC VT100 (strict; AVO optional) | `dec-vt100` | hardware | 1 | draft | [57](README.md#dec-vt100) | 107 | Awaiting re-verification: 51; draft: 6 | The VT100 as documented, without the VT102 editing functions; the Advanced Video Option may be present. |
| DEC VT102 (DEC Level 1) | `dec-vt102` | hardware | 1 | draft | [16](README.md#dec-vt102) | 125 | Awaiting re-verification: 8; draft: 7 | The DEC Level 1 baseline: the VT100 with AVO plus DCH, IL, DL, IRM and the printer port, identifying as CSI ? 6 c. |
| DEC VT125 (VT102 + first-generation ReGIS) | `dec-vt125` | hardware | 1 | stub | 0 | 125 |  |  |
| DEC VT131 / VT132 (VT102 with block mode) | `dec-vt131` | hardware | 1 | stub | 0 | 125 |  |  |
| DEC VT220 (DEC Level 2) | `dec-vt220` | hardware | 1 | draft | [33](README.md#dec-vt220) | 160 | Awaiting re-verification: 24; draft: 8 |  |
| DEC VT240 / VT241 (VT220 + ReGIS + sixel + Tektronix) | `dec-vt240` | hardware | 1 | stub | 0 | 160 |  |  |
| DEC VT320 (DEC Level 3) | `dec-vt320` | hardware | 1 | draft | [22](README.md#dec-vt320) | 181 | Awaiting re-verification: 16; draft: 4; disputed: 1 |  |
| DEC VT330 / VT340 / VT340+ (Level 3 graphics terminals) | `dec-vt330-vt340` | hardware | 1 | stub | 0 | 181 |  |  |
| DEC VT382 (Kanji / Hangul / Thai Level 3 terminals) | `dec-vt382` | hardware | 1 | stub | 0 | 181 |  |  |
| DEC VT420 (DEC Level 4) | `dec-vt420` | hardware | 1 | draft | [36](README.md#dec-vt420) | 218 | Awaiting re-verification: 31; draft: 3 |  |
| DEC VT510 (Level 4 text terminal with PC/ANSI emulations) | `dec-vt510` | hardware | 1 | stub | 0 | 227 |  |  |
| DEC VT520 / VT525 (DEC Level 5) | `dec-vt520` | hardware | 1 | draft | [13](README.md#dec-vt520) | 238 | Awaiting re-verification: 9; draft: 2 |  |
| DEC Sixel Graphics | `dec-sixel` | protocol | 2 | stub | 0 | 0 |  |  |
| DEC ReGIS (Remote Graphic Instruction Set) | `dec-regis` | protocol | 2 | stub | 0 | 0 |  |  |
| Sixel as implemented by modern emulators (DEC sixel plus the xterm deltas) | `sixel-modern` | protocol | 2 | stub | 0 | 1 |  |  |
| Tektronix 4010 / 4012 / 4013 storage-tube graphics terminal | `tek-4010` | hardware | 2 | stub | 0 | 0 |  |  |
| Tektronix 4014 / 4015 (with Enhanced Graphics Module) | `tek-4014` | hardware | 2 | stub | 0 | 0 |  |  |
| Tektronix 4105 colour raster terminal (4100-series command language) | `tek-4105` | hardware | 2 | stub | 0 | 0 |  |  |
| Tektronix 4107 / 4109 (segments, views, pixel operations) | `tek-4107` | hardware | 2 | stub | 0 | 0 |  |  |
| XTerm extensions (xterm-originated control functions, modes and protocols) | `xterm` | emulator | 3 | draft | [7](README.md#xterm) | 70 | Awaiting re-verification: 7 |  |
| Sun SunView shelltool / cmdtool (1986) | `sunview-shelltool` | emulator | 3 | stub | 0 | 0 |  | Origin node for XTWINOPS 1-8, 11, 13, 14, 18 and OSC I/l/L; holds no behaviours. |
| CDE dtterm | `dtterm` | emulator | 3 | stub | 0 | 0 |  | Origin node for CSI 20/21 t and OSC 0/1/2 per the ctlseqs history; holds no behaviours. |
| IBM AIX aixterm (and the HFT console) | `aixterm` | emulator | 3 | stub | 0 | 0 |  | Origin node for SGR 90-97 / 100-107; holds no behaviours. |
| rxvt (classic, 2.x) own extensions | `rxvt` | emulator | 3 | stub | 0 | 125 |  |  |
| rxvt-unicode (urxvt) own extensions | `rxvt-unicode` | emulator | 3 | stub | 0 | 125 |  |  |
| Eterm (Enlightenment terminal) own extensions | `eterm` | emulator | 3 | stub | 0 | 125 |  |  |
| aterm (AfterStep terminal) | `aterm` | profile | 3 | stub | 0 | 125 |  |  |
| mrxvt (multi-tabbed rxvt) | `mrxvt` | emulator | 3 | stub | 0 | 125 |  |  |
| st (suckless simple terminal) | `st` | profile | 3 | stub | 0 | 105 |  |  |
| PuTTY / pterm terminal emulation | `putty` | emulator | 3 | stub | 0 | 0 |  |  |
| Tera Term control function set | `tera-term` | emulator | 3 | stub | 0 | 0 |  |  |
| SecureCRT (VanDyke) emulations | `securecrt` | profile | 3 | stub | 0 | 0 |  |  |
| kitty terminal protocol extensions | `kitty` | emulator | 3 | draft | [2](README.md#kitty) | 30 | Awaiting re-verification: 2 |  |
| Ghostty VT behaviour and own clarifications | `ghostty` | emulator | 3 | stub | 0 | 0 |  |  |
| WezTerm own escape-sequence extensions | `wezterm` | emulator | 3 | stub | 0 | 0 |  |  |
| iTerm2 proprietary escape codes | `iterm2` | emulator | 3 | stub | 0 | 0 |  |  |
| Contour VT extensions | `contour` | emulator | 3 | stub | 0 | 10 |  |  |
| foot own extensions | `foot` | emulator | 3 | stub | 0 | 0 |  |  |
| VTE (GNOME Terminal, Console, Ptyxis, ...) own extensions | `vte` | emulator | 3 | stub | 0 | 5 |  |  |
| mintty control sequences | `mintty` | emulator | 3 | stub | 0 | 0 |  |  |
| Windows Terminal extensions | `windows-terminal` | emulator | 3 | stub | 0 | 0 |  |  |
| Alacritty (no own extensions) | `alacritty` | emulator | 3 | stub | 0 | 0 |  |  |
| Rio terminal own extensions | `rio` | emulator | 3 | stub | 0 | 0 |  |  |
| Konsole own extensions | `konsole` | emulator | 3 | stub | 0 | 0 |  |  |
| Terminology (Enlightenment) extended escapes | `terminology` | emulator | 3 | stub | 0 | 0 |  |  |
| xterm.js | `xtermjs` | emulator | 3 | stub | 0 | 0 |  |  |
| mlterm configuration protocol | `mlterm` | emulator | 3 | stub | 0 | 0 |  |  |
| Tabby (xterm.js-based terminal; not nixpkgs#tabby) | `tabby` | emulator | 3 | stub | 0 | 0 |  |  |
| Warp shell-integration DCS hooks | `warp` | emulator | 3 | stub | 0 | 0 |  |  |
| Ratty (orhun/ratty) and the Ratty Graphics Protocol | `ratty` | emulator | 3 | stub | 0 | 0 |  |  |
| macOS Terminal.app | `apple-terminal` | emulator | 3 | stub | 0 | 0 |  |  |
| libvterm (Neovim / Vim :terminal / emacs-libvterm) | `libvterm` | emulator | 3 | stub | 0 | 0 |  |  |
| hterm (ChromeOS Terminal / Secure Shell) | `hterm` | emulator | 3 | stub | 0 | 0 |  |  |
| DomTerm | `domterm` | emulator | 3 | stub | 0 | 0 |  |  |
| Zutty | `zutty` | emulator | 3 | stub | 0 | 0 |  |  |
| Kermit 95 (ckwin) terminal emulations | `kermit-95` | emulator | 3 | stub | 0 | 0 |  |  |
| HP-UX hpterm | `hpterm` | emulator | 3 | stub | 0 | 0 |  |  |
| XTerm mouse tracking (9, 1000-1007, 1015, 1016, alternate scroll) | `xterm-mouse` | protocol | 4 | draft | [13](README.md#xterm-mouse) | 13 | Awaiting re-verification: 13 |  |
| XTerm keyboard encoding extensions (modifyOtherKeys, formatOtherKeys, PC-style keys) | `xterm-modified-keys` | protocol | 4 | draft | [5](README.md#xterm-modified-keys) | 5 | Awaiting re-verification: 5 |  |
| Bracketed paste (DECSET 2004) and xterm readline paste modes | `bracketed-paste` | protocol | 4 | draft | [3](README.md#bracketed-paste) | 3 | Awaiting re-verification: 3 |  |
| OSC 52 Manipulate Selection Data | `osc-52-clipboard` | protocol | 4 | draft | [1](README.md#osc-52-clipboard) | 1 | Awaiting re-verification: 1 |  |
| XTerm palette and dynamic colour control (OSC 4/5/6, 10-19, 104-119, XTPUSHCOLORS) | `xterm-color-control` | protocol | 4 | draft | [3](README.md#xterm-color-control) | 3 | Awaiting re-verification: 3 |  |
| Indexed (88/256) and direct-colour SGR 38/48 | `xterm-extended-sgr-color` | protocol | 4 | draft | [3](README.md#xterm-extended-sgr-color) | 3 | Awaiting re-verification: 3 |  |
| XTerm alternate screen buffer (47, 1046-1049, ED 3) | `xterm-alt-screen` | protocol | 4 | draft | [5](README.md#xterm-alt-screen) | 5 | Awaiting re-verification: 5 |  |
| XTerm window and icon titles (OSC 0/1/2, title stack, title modes) | `xterm-title` | protocol | 4 | draft | [4](README.md#xterm-title) | 4 | Awaiting re-verification: 4 |  |
| XTerm identification and state queries (XTGETTCAP, XTVERSION, XTREPORTSGR, XTCHECKSUM) | `xterm-queries` | protocol | 4 | draft | [5](README.md#xterm-queries) | 5 | Awaiting re-verification: 5 |  |
| XTWINOPS window manipulation (CSI Ps;Ps;Ps t) | `xterm-winops` | protocol | 4 | draft | [4](README.md#xterm-winops) | 4 | Awaiting re-verification: 4 |  |
| aixterm 16-colour SGR (90-97 / 100-107) | `aixterm-bright-colors` | protocol | 4 | stub | 0 | 0 |  |  |
| kitty comprehensive keyboard protocol (CSI u progressive enhancement) | `kitty-keyboard-protocol` | protocol | 4 | draft | [20](README.md#kitty-keyboard-protocol) | 20 | Awaiting re-verification: 19; draft: 1 |  |
| kitty terminal graphics protocol (APC G) | `kitty-graphics-protocol` | protocol | 4 | draft | [8](README.md#kitty-graphics-protocol) | 8 | verified: 7; draft: 1 |  |
| kitty text sizing protocol (OSC 66) | `kitty-text-sizing-osc66` | protocol | 4 | stub | 0 | 0 |  |  |
| kitty desktop notifications (OSC 99) | `kitty-desktop-notifications-osc99` | protocol | 4 | stub | 0 | 0 |  |  |
| Mouse pointer shapes (OSC 22, kitty-specified) | `kitty-pointer-shapes-osc22` | protocol | 4 | stub | 0 | 0 |  |  |
| kitty colour control (OSC 21) and colour stack (OSC 30001/30101) | `kitty-color-protocol-osc21` | protocol | 4 | stub | 0 | 0 |  |  |
| kitty clipboard protocol (OSC 5522) | `kitty-clipboard-osc5522` | protocol | 4 | stub | 0 | 0 |  |  |
| kitty drag and drop protocol (OSC 72) | `kitty-dnd-osc72` | protocol | 4 | stub | 0 | 0 |  |  |
| kitty remote control (DCS @kitty-cmd / kitten @) | `kitty-remote-control` | protocol | 4 | stub | 0 | 0 |  |  |
| Styled and coloured underlines (SGR 4:n, 58, 59) | `styled-underlines` | protocol | 4 | stub | 0 | 0 |  |  |
| iTerm2 Inline Images Protocol (OSC 1337 File= / MultipartFile) | `iterm2-inline-images` | protocol | 4 | stub | 0 | 0 |  |  |
| iTerm2 session status (OSC 21337) | `iterm2-session-status-osc21337` | protocol | 4 | stub | 0 | 0 |  |  |
| Synchronized output (DEC private mode 2026) | `synchronized-output-2026` | protocol | 4 | draft | [3](README.md#synchronized-output-2026) | 3 | draft: 3 |  |
| Dark/light colour-scheme reports (DEC 2031, DSR ?996 / CSI ? 997 n) | `color-scheme-updates-2031` | protocol | 4 | stub | 0 | 0 |  |  |
| Terminal visibility reports (DEC 2033) | `visibility-reports-2033` | protocol | 4 | stub | 0 | 0 |  |  |
| In-band window resize notifications (DEC 2048) | `in-band-resize-2048` | protocol | 4 | draft | [5](README.md#in-band-resize-2048) | 5 | draft: 5 |  |
| OSC 8 hyperlinks | `osc8-hyperlinks` | protocol | 4 | draft | [5](README.md#osc8-hyperlinks) | 5 | draft: 5 |  |
| Semantic prompts / shell integration (OSC 133, FinalTerm lineage) | `osc133-semantic-prompts` | protocol | 4 | stub | 0 | 0 |  |  |
| VS Code terminal shell integration (OSC 633) | `vscode-shell-integration-osc633` | protocol | 4 | stub | 0 | 0 |  |  |
| ConEmu OSC 9 subcommands (9;1 .. 9;12) | `conemu-osc9` | protocol | 4 | stub | 0 | 0 |  |  |
| OSC 9;4 progress reports | `osc9-4-progress` | protocol | 4 | stub | 0 | 0 |  |  |
| iTerm2 OSC 9 desktop notification | `osc9-notification` | protocol | 4 | stub | 0 | 0 |  |  |
| OSC 777 notify convention | `osc777-notify` | protocol | 4 | stub | 0 | 0 |  |  |
| UAPI.15 hierarchical context signalling (OSC 3008) | `osc3008-context` | protocol | 4 | stub | 0 | 0 |  |  |
| Program Status Protocol (OSC 7501, rev 0.4) | `osc7501-program-status` | protocol | 4 | stub | 0 | 0 |  |  |
| OSC 7 working directory (file:// URL) | `osc7-cwd` | protocol | 4 | stub | 0 | 0 |  |  |
| Glyph Protocol (APC 25a1; runtime PUA glyph registration) | `glyph-protocol` | protocol | 4 | stub | 0 | 0 |  |  |
| win32-input-mode (DECSET 9001 key-event encoding) | `win32-input-mode` | protocol | 4 | stub | 0 | 0 |  |  |
| fixterms (LeoNerd: CSI codepoint;modifier u) | `fixterms` | protocol | 4 | stub | 0 | 0 |  |  |
| tmux/screen user-defined terminfo capabilities (Tc, RGB, Smulx, Setulc, Ss/Se, Ms, Sync) | `tmux-terminfo-extensions` | protocol | 4 | stub | 0 | 0 |  |  |
| ncurses user\_caps(5) extended terminfo capabilities | `ncurses-user-caps` | protocol | 4 | stub | 0 | 0 |  |  |
| tmux control mode (tmux -C / -CC) | `tmux-control-mode` | protocol | 4 | stub | 0 | 0 |  |  |
| Unicode UAX #11 East Asian Width (as applied to cell width) | `unicode-uax11-east-asian-width` | spec | 5 | stub | 0 | 0 |  |  |
| Unicode UAX #29 extended grapheme clusters (as applied to terminals) | `unicode-uax29-grapheme-clusters` | spec | 5 | stub | 0 | 0 |  |  |
| Unicode UTS #51 emoji presentation, VS15/VS16 and ZWJ as they bear on width | `unicode-uts51-emoji-presentation` | spec | 5 | stub | 0 | 0 |  |  |
| Unicode UAX #9 bidirectional algorithm | `unicode-uax9-bidi` | spec | 5 | stub | 0 | 0 |  |  |
| ECMA TR/53 Handling of bidirectional text in ECMA-48 | `ecma-tr-53` | spec | 5 | stub | 0 | 0 |  |  |
| wcwidth specification (python-wcwidth, measured by ucs-detect) | `wcwidth-spec` | protocol | 5 | draft | [12](README.md#wcwidth-spec) | 12 | draft: 12 |  |
| Terminal Unicode Core (DEC mode 2027 grapheme clustering) | `terminal-unicode-core` | protocol | 5 | draft | [7](README.md#terminal-unicode-core) | 7 | draft: 7 |  |
| Terminal-WG BiDi in Terminal Emulators (ECMA-48 BDSM/SCP profile) | `terminal-wg-bidi` | protocol | 5 | stub | 0 | 0 |  |  |
| Linux virtual console (VT / fbcon / vgacon, TERM=linux) | `linux-console` | emulator | 6 | stub | 0 | 114 |  |  |
| kmscon / libtsm (TERM=kmscon) | `kmscon` | emulator | 6 | stub | 0 | 160 |  |  |
| FreeBSD vt(4) console with teken (TERM=xterm) | `freebsd-teken` | emulator | 6 | stub | 0 | 97 |  |  |
| FreeBSD syscons cons25 emulation | `freebsd-cons25` | emulator | 6 | stub | 0 | 0 |  |  |
| NetBSD/OpenBSD wscons wsemul\_vt100 | `bsd-wscons-vt100` | emulator | 6 | stub | 0 | 150 |  |  |
| Sun workstation console (TERM=sun) | `sun-console` | emulator | 6 | stub | 0 | 0 |  |  |
| illumos/Solaris x86 tem (TERM=sun-color) | `illumos-tem` | emulator | 6 | stub | 0 | 0 |  |  |
| GNU Hurd console server (TERM=hurd) | `gnu-hurd-console` | emulator | 6 | stub | 0 | 0 |  |  |
| AT386 console (SVR4/UnixWare display(7), GNU Mach kd.c) | `at386-console` | emulator | 6 | stub | 0 | 46 |  |  |
| SCO OpenServer / XENIX console (SCO ANSI) | `sco-ansi-console` | emulator | 6 | stub | 0 | 46 |  |  |
| QNX console (QNX ANSI, qansi) | `qnx-console` | emulator | 6 | stub | 0 | 0 |  |  |
| Windows Console Host (conhost/OpenConsole) VT processing | `windows-conhost-vt` | emulator | 6 | stub | 0 | 238 |  |  |
| Windows Pseudoconsole (ConPTY) host-terminal protocol | `windows-conpty` | protocol | 6 | stub | 0 | 0 |  |  |
| MS-DOS / PC-DOS ANSI.SYS console driver | `ansi-sys` | emulator | 6 | stub | 0 | 0 |  |  |
| ANSI-BBS dialect (BANSI, CTerm/SyncTERM, ANSI music, DoorWay) | `ansi-bbs` | emulator | 6 | stub | 0 | 0 |  |  |
| ANSI art rendering (CP437, iCE colours, SAUCE, 80-column immediate wrap) | `ansi-art` | protocol | 6 | stub | 0 | 0 |  |  |
| AVATAR / AVT/0+ BBS terminal protocol (FSC-0025, FSC-0037) | `avatar` | protocol | 6 | stub | 0 | 0 |  |  |
| RIPscrip 1.54 BBS vector graphics | `ripscrip` | protocol | 6 | stub | 0 | 0 |  |  |
| GNU screen virtual terminal (TERM=screen) | `gnu-screen` | emulator | 7 | stub | 0 | 92 |  |  |
| tmux virtual terminal and outer-terminal feature model | `tmux` | emulator | 7 | stub | 0 | 0 |  |  |
| dvtm virtual terminal | `dvtm` | profile | 7 | stub | 0 | 116 |  |  |
| mosh terminal emulator subset | `mosh` | profile | 7 | stub | 0 | 0 |  |  |
| Emacs term.el / ansi-term (TERM=eterm-color) | `emacs-term` | emulator | 7 | stub | 0 | 97 |  |  |
| Zellij terminal multiplexer | `zellij` | emulator | 7 | stub | 0 | 0 |  |  |
| Lear Siegler ADM-3A | `lsi-adm3a` | hardware | 8 | stub | 0 | 0 |  |  |
| Lear Siegler ADM-5 | `lsi-adm5` | hardware | 8 | stub | 0 | 0 |  |  |
| Lear Siegler ADM-31 (protected fields) | `lsi-adm31` | hardware | 8 | stub | 0 | 0 |  |  |
| TeleVideo TVI-912 / TVI-920 | `tvi-912-920` | hardware | 8 | stub | 0 | 0 |  |  |
| TeleVideo Model 910 / 910 Plus | `tvi-910` | hardware | 8 | stub | 0 | 0 |  |  |
| TeleVideo 925 | `tvi-925` | hardware | 8 | stub | 0 | 0 |  |  |
| TeleVideo 950 (incl. 955 variant) | `tvi-950` | hardware | 8 | stub | 0 | 0 |  |  |
| Qume QVT-101/102/108 | `qume-qvt102` | hardware | 8 | stub | 0 | 0 |  |  |
| Wyse WY-30 / 30+ / 35 native mode | `wyse-30` | hardware | 8 | stub | 0 | 0 |  |  |
| Wyse WY-50 / WY-50+ native mode | `wyse-50` | hardware | 8 | stub | 0 | 0 |  |  |
| Wyse WY-60 native mode | `wyse-60` | hardware | 8 | stub | 0 | 0 |  |  |
| Wyse WY-120 / WY-150 / WY-160 native mode | `wyse-120-150` | hardware | 8 | stub | 0 | 0 |  |  |
| Wyse WY-325 native (WY-60 native + colour) | `wyse-325` | hardware | 8 | stub | 0 | 0 |  |  |
| Wyse WY-370 (VT320-like with colour) | `wyse-370` | hardware | 8 | stub | 0 | 0 |  |  |
| Hazeltine 1500 (tilde lead-in) | `hazeltine-1500` | hardware | 8 | stub | 0 | 0 |  |  |
| Heathkit H19 / Zenith Z19 (Heath mode; Z29 variant) | `heath-h19` | hardware | 8 | stub | 0 | 10 |  |  |
| HP 2640-series terminal language (2640/2641/2644/2645) | `hp-264x` | hardware | 8 | stub | 0 | 0 |  |  |
| HP 2392A / 2394A / 700/92 HP terminal mode | `hp-2392a` | hardware | 8 | stub | 0 | 0 |  |  |
| IBM 3101 ASCII Display Terminal | `ibm-3101` | hardware | 8 | stub | 0 | 0 |  |  |
| IBM 3151 ASCII Display Station native mode | `ibm-3151` | hardware | 8 | stub | 0 | 0 |  |  |
| Data General DASHER D100/D200/D210/D211 native mode | `dg-dasher-d200` | hardware | 8 | stub | 0 | 0 |  |  |
| Data General D217/D413/D463 native and Unix modes | `dg-dasher-d4xx` | hardware | 8 | stub | 0 | 0 |  |  |
| ADDS Viewpoint (A2 mode) / Viewpoint 60 | `adds-viewpoint-a2` | hardware | 8 | stub | 0 | 0 |  |  |
| Ann Arbor Ambassador (early ANSI X3.64, up to 60 lines) | `annarbor-ambassador` | hardware | 8 | stub | 0 | 46 |  |  |
| Beehive Super Bee / B100 / B150 | `beehive-superbee` | hardware | 8 | stub | 0 | 0 |  |  |
| Datapoint 3300 / 3360 | `datapoint-3300` | hardware | 8 | stub | 0 | 0 |  |  |
| Soroc IQ 120 / IQ 140 | `soroc-iq120` | hardware | 8 | stub | 0 | 0 |  |  |
| Siemens Nixdorf 97801-5xx and BA80 | `sni-97801-ba80` | hardware | 8 | stub | 0 | 0 |  |  |
| AT&amp;T 610 / 4410 / 4425 / 5420 / 605 terminals | `att-610-family` | hardware | 8 | stub | 0 | 0 |  | Origin node for DECSET 12 (blinking cursor); included by att-730-wproc-plus. |
| PCTerm scan-code keyboard personality (DEC and Wyse) | `pcterm` | spec | 8 | stub | 0 | 0 |  |  |
| Commodore 64 screen editor / PETSCII control codes | `petscii-c64` | hardware | 8 | stub | 0 | 0 |  |  |
| Atari 8-bit ATASCII control codes | `atascii` | hardware | 8 | stub | 0 | 0 |  |  |
| Atari ST TOS console (VT52 plus colour and cursor extensions) | `atari-st-vt52` | emulator | 8 | stub | 0 | 10 |  |  |
| CEPT T/TE 06-01 videotex (ETS 300 072, ITU-T T.101 Data Syntax II) | `videotex-cept` | spec | 8 | stub | 0 | 0 |  |  |
| ITS terminal output buffer codes (%TD display codes 0200-0233) | `its-td-codes` | protocol | 9 | stub | 0 | 0 |  |  |
| ITS Intelligent Terminal Protocol (034 escapes) | `its-itp` | protocol | 9 | stub | 0 | 0 |  |  |
| Stanford/ITS extended ASCII (SAIL graphics) and the 12-bit TV input set | `sail-charset` | spec | 9 | stub | 0 | 0 |  |  |
| SUPDUP display protocol (RFC 734 / 747, AIM-644) | `supdup` | protocol | 9 | stub | 0 | 0 |  |  |
| SUPDUP Graphics Extension (RFC 746) | `supdup-graphics` | protocol | 9 | stub | 0 | 0 |  |  |
| SUPDUP local editing and line saving (AIM-643/644) | `supdup-local-editing` | protocol | 9 | stub | 0 | 0 |  |  |
| TELNET Network Virtual Terminal (RFC 854) | `telnet-nvt` | protocol | 9 | stub | 0 | 2 |  |  |
| TELNET SUPDUP option (RFC 736) and SUPDUP-OUTPUT option (RFC 749) | `telnet-supdup-options` | protocol | 9 | stub | 0 | 2 |  |  |
| ITS Imlac (PDS-1) display convention over TELNET (0177 escapes) | `its-imlac-escape` | protocol | 9 | stub | 0 | 2 |  |  |
| MIT AI Lab Knight TV (TV-11) | `its-tv` | hardware | 9 | stub | 0 | 0 |  |  |
| Datamedia Elite 2500 | `dm2500` | hardware | 9 | stub | 0 | 0 |  |  |
| Symbolics 3600-LOGIN remote login protocol | `symbolics-3600-login` | protocol | 9 | stub | 0 | 0 |  |  |
| What Genera's remote-login server emits to an x3.64 terminal | `genera-x364-profile` | profile | 9 | stub | 0 | 23 |  |  |
| MIT CADR Supdup window (BASIC-SUPDUP flavor) | `cadr-supdup` | profile | 9 | stub | 0 | 0 |  |  |
| MIT CADR TELNET window (BASIC-TELNET, Imlac simulation, SUPDUP-OUTPUT) | `cadr-telnet` | profile | 9 | stub | 0 | 2 |  |  |
| Genera Terminal program simulators (VT100 subset, Ambassador, Imlac, SUPDUP) | `genera-terminal` | profile | 9 | stub | 0 | 60 |  |  |
| Medley CHAT DMCHAT (Datamedia 2500 emulator) | `medley-chat-dm2500` | profile | 9 | stub | 0 | 0 |  |  |
| Medley CHAT VTCHAT (partial VT100) | `medley-chat-vt100` | profile | 9 | stub | 0 | 97 |  |  |
| Medley Lispusers TEK4010CHAT | `medley-chat-tek4010` | profile | 9 | stub | 0 | 0 |  |  |
| TI Explorer VT100 emulator (Telnet-based VT100 frame) | `ti-explorer-vt100` | profile | 9 | stub | 0 | 69 |  |  |
| LMI Lambda+ Unix-processor console window (H19-style escapes) | `lmi-lambda-unix-console` | profile | 9 | stub | 0 | 10 |  |  |
| Lisp Machine window (TV:SHEET) text-output semantics | `lispm-window-output-semantics` | reference | 9 | stub | 0 | 0 |  | Lineage and oracle notes for the SUPDUP goldens; never scored, never an origin. |
| Dumb terminal (terminfo dumb: am, cr, cud1, bel, ind) | `dumb` | profile | 10 | stub | 0 | 2 |  |  |
| Plan 9 UTF (Thompson/Pike UTF-8 as in Plan 9 libc), by era | `plan9-utf` | spec | 10 | stub | 0 | 0 |  |  |
| Plan 9 special keys as private-use runes | `plan9-keyboard-runes` | spec | 10 | stub | 0 | 0 |  |  |
| Plan 9 /dev/cons + /dev/consctl line discipline | `plan9-cons` | protocol | 10 | stub | 0 | 0 |  |  |
| 9front kbdfs console and keyboard-event files | `9front-kbdfs` | emulator | 10 | stub | 0 | 0 |  |  |
| 8½/rio text-window semantics | `plan9-rio-text` | emulator | 10 | stub | 0 | 0 |  |  |
| Inferno special-key runes and compose | `inferno-keyboard` | spec | 10 | stub | 0 | 0 |  |  |
| Inferno /dev/cons + /dev/consctl | `inferno-cons` | protocol | 10 | stub | 0 | 0 |  |  |
| Bell Labs Blit stand-alone ROM terminal ('rob Sep 82') | `blit-rom-term` | hardware | 10 | stub | 0 | 0 |  |  |
| Blit mpx/mpxterm multiplexed packet protocol (1982) | `blit-mpx-protocol` | protocol | 10 | stub | 0 | 0 |  |  |
| Blit mpxterm default layer terminal process | `blit-mpxterm-window` | emulator | 10 | stub | 0 | 0 |  |  |
| Research Unix V8-V10 tty\_ld stream line discipline | `research-ttyld` | spec | 10 | stub | 0 | 0 |  |  |
| Research Unix V8-V10 mux host-jerq protocol | `research-mux-protocol` | protocol | 10 | stub | 0 | 0 |  |  |
| Research mux default layer terminal (muxterm, the 'Unix point') | `research-muxterm` | emulator | 10 | stub | 0 | 0 |  |  |
| Teletype/AT&amp;T DMD 5620 resident terminal (vitty) | `dmd-5620-native` | hardware | 10 | stub | 0 | 30 |  |  |
| DMD 5620 layersys windowproc under AT&amp;T layers | `dmd-5620-layer-window` | profile | 10 | stub | 0 | 30 |  |  |
| AT&amp;T xt / layers protocol (regular and network xt, agent calls) | `att-xt-protocol` | protocol | 10 | stub | 0 | 0 |  |  |
| AT&amp;T 630 MTG Windowproc (ANSI X3.64 subset) | `att-630-windowproc` | hardware | 10 | stub | 0 | 34 |  |  |
| AT&amp;T 730/730X MTG Wproc+ (600-family compatible, 4014 emulator) | `att-730-wproc-plus` | hardware | 10 | stub | 0 | 34 |  |  |
| Teletype 4410/5410, 4418/5418, 4424, 4425/5425 display terminals | `teletype-4400-5400-ansi` | hardware | 10 | stub | 0 | 0 |  |  |
| HP 2621 (needed by the V8 in-layer hp emulator) | `hp-2621` | hardware | 10 | stub | 0 | 0 |  |  |
