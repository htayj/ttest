# Standards

Every standard in the catalog: written specifications, hardware terminals, emulators and protocols, sorted by tier and split by the table they appear in on the overview. *Kind* says in plain words what each one is; *tier* groups standards by family, from the formal standards and the DEC terminals built on them through to emulator families and protocols; *status* is how far its description has got (a stub is named but has no behaviours of its own yet). *Own* counts the behaviours that live in the standard plus those it changes for itself (overrides), as the scorecards' *(own)* rows do; *effective* counts every behaviour it ends up with, including those it takes from the standards it includes. *How we know* says whether anyone has checked that a manual or standard, the original terminal or a long-standing test suite supports each behaviour. It counts a standard's own behaviours, and for a whole terminal everything it includes; a behaviour a standard changes for itself is counted as its own rule. “Not yet audited” means nobody has checked yet, not that the behaviour lacks support.

See also: [behaviour library](README.md) · [what each terminal is made of](made-of.md) · [overview](../README.md)

## Whole terminals

Hardware terminals and software terminals described as a whole. On the overview each one with results is a column of “Can it stand in for these terminals?”, scored on everything it includes.

| standard | id | kind | tier | status | own | effective | own behaviours by verification status (excluding overrides) | how we know | summary |
|---|---|---|--:|---|--:|--:|---|---|---|
| <a id="standard-dec-vt05"></a>DEC VT05 Alphanumeric Display Terminal | `dec-vt05` | hardware terminal | 1 | stub | 0 | 0 |  | — |  |
| DEC VT52 DECscope | `dec-vt52` | hardware terminal | 1 | draft | [10](README.md#dec-vt52) | 10 | Awaiting re-verification: 8; draft: 2 | [10 documented](README.md#dec-vt52) | The VT52 escape set, also reachable as the VT52 mode of later DEC terminals. |
| <a id="standard-dec-vt55"></a>DEC VT55 DECgraphic Scope | `dec-vt55` | hardware terminal | 1 | stub | 0 | 10 |  | 10 documented |  |
| <a id="standard-dec-vt61"></a>DEC VT61/VT62 DECscope (block-mode VT52 derivative) | `dec-vt61` | hardware terminal | 1 | stub | 0 | 10 |  | 10 documented |  |
| DEC VT100 (strict; AVO optional) | `dec-vt100` | hardware terminal | 1 | draft | [59](README.md#dec-vt100) | 109 | Awaiting re-verification: 51; draft: 8 | [72 documented · 1 sources disagree · 36 not yet audited](README.md#dec-vt100) | The VT100 as documented, without the VT102 editing functions; the Advanced Video Option may be present. |
| DEC VT102 (DEC Level 1) | `dec-vt102` | hardware terminal | 1 | draft | [16](README.md#dec-vt102) | 127 | Awaiting re-verification: 8; draft: 7 | [75 documented · 5 sources disagree · 47 not yet audited](README.md#dec-vt102) | The DEC Level 1 baseline: the VT100 with AVO plus DCH, IL, DL, IRM and the printer port, identifying as CSI ? 6 c. |
| <a id="standard-dec-vt125"></a>DEC VT125 (VT102 + first-generation ReGIS) | `dec-vt125` | hardware terminal | 1 | stub | 0 | 127 |  | 75 documented · 5 sources disagree · 47 not yet audited |  |
| <a id="standard-dec-vt131"></a>DEC VT131 / VT132 (VT102 with block mode) | `dec-vt131` | hardware terminal | 1 | stub | 0 | 127 |  | 75 documented · 5 sources disagree · 47 not yet audited |  |
| DEC VT220 (DEC Level 2) | `dec-vt220` | hardware terminal | 1 | draft | [33](README.md#dec-vt220) | 162 | verified-provisional: 1; Awaiting re-verification: 23; draft: 8 | [87 documented · 6 sources disagree · 69 not yet audited](README.md#dec-vt220) |  |
| <a id="standard-dec-vt240"></a>DEC VT240 / VT241 (VT220 + ReGIS + sixel + Tektronix) | `dec-vt240` | hardware terminal | 1 | stub | 0 | 162 |  | 87 documented · 6 sources disagree · 69 not yet audited |  |
| DEC VT320 (DEC Level 3) | `dec-vt320` | hardware terminal | 1 | draft | [22](README.md#dec-vt320) | 183 | Awaiting re-verification: 16; draft: 4; disputed: 1 | [104 documented · 9 sources disagree · 70 not yet audited](README.md#dec-vt320) |  |
| <a id="standard-dec-vt330-vt340"></a>DEC VT330 / VT340 / VT340+ (Level 3 graphics terminals) | `dec-vt330-vt340` | hardware terminal | 1 | stub | 0 | 183 |  | 104 documented · 9 sources disagree · 70 not yet audited |  |
| <a id="standard-dec-vt382"></a>DEC VT382 (Kanji / Hangul / Thai Level 3 terminals) | `dec-vt382` | hardware terminal | 1 | stub | 0 | 183 |  | 104 documented · 9 sources disagree · 70 not yet audited |  |
| DEC VT420 (DEC Level 4) | `dec-vt420` | hardware terminal | 1 | draft | [36](README.md#dec-vt420) | 220 | Awaiting re-verification: 31; draft: 3 | [112 documented · 1 test-suite convention · 9 sources disagree · 98 not yet audited](README.md#dec-vt420) |  |
| <a id="standard-dec-vt510"></a>DEC VT510 (Level 4 text terminal with PC/ANSI emulations) | `dec-vt510` | hardware terminal | 1 | stub | 0 | 229 |  | 113 documented · 1 test-suite convention · 9 sources disagree · 106 not yet audited |  |
| DEC VT520 / VT525 (DEC Level 5) | `dec-vt520` | hardware terminal | 1 | draft | [13](README.md#dec-vt520) | 240 | Awaiting re-verification: 9; draft: 2 | [123 documented · 1 test-suite convention · 1 no support found · 8 sources disagree · 107 not yet audited](README.md#dec-vt520) |  |
| <a id="standard-tek-4010"></a>Tektronix 4010 / 4012 / 4013 storage-tube graphics terminal | `tek-4010` | hardware terminal | 2 | stub | 0 | 0 |  | — |  |
| <a id="standard-tek-4014"></a>Tektronix 4014 / 4015 (with Enhanced Graphics Module) | `tek-4014` | hardware terminal | 2 | stub | 0 | 0 |  | — |  |
| <a id="standard-tek-4105"></a>Tektronix 4105 colour raster terminal (4100-series command language) | `tek-4105` | hardware terminal | 2 | stub | 0 | 0 |  | — |  |
| <a id="standard-tek-4107"></a>Tektronix 4107 / 4109 (segments, views, pixel operations) | `tek-4107` | hardware terminal | 2 | stub | 0 | 0 |  | — |  |
| <a id="standard-xterm-terminal"></a>xterm, the terminal (default VT420 personality plus its own extensions) | `xterm-terminal` | software terminal | 3 | draft | 0 | 272 |  | 112 documented · 1 test-suite convention · 10 sources disagree · 149 not yet audited | What a program written for xterm relies on: the VT420 it acts as by default, and xterm's own control functions, modes and protocols. |
| <a id="standard-rxvt-unicode"></a>rxvt-unicode (urxvt) own extensions | `rxvt-unicode` | a terminal described as a whole | 3 | stub | 0 | 127 |  | 75 documented · 5 sources disagree · 47 not yet audited |  |
| <a id="standard-aterm"></a>aterm (AfterStep terminal) | `aterm` | software terminal | 3 | stub | 0 | 127 |  | 75 documented · 5 sources disagree · 47 not yet audited |  |
| <a id="standard-st"></a>st (suckless simple terminal) | `st` | software terminal | 3 | stub | 0 | 107 |  | 59 documented · 3 sources disagree · 45 not yet audited |  |
| <a id="standard-securecrt"></a>SecureCRT (VanDyke) emulations | `securecrt` | software terminal | 3 | stub | 0 | 0 |  | — |  |
| <a id="standard-kitty-terminal"></a>kitty, the terminal | `kitty-terminal` | software terminal | 3 | stub | 0 | 49 |  | 20 documented · 2 sources disagree · 27 not yet audited | What a program written for kitty relies on. Only kitty's own protocols are listed so far; its VT base is not yet audited. |
| Linux virtual console (VT / fbcon / vgacon, TERM=linux) | `linux-console` | a terminal described as a whole | 6 | draft | [16](README.md#linux-console) | 124 | draft: 16 | [70 documented · 1 no support found · 5 sources disagree · 48 not yet audited](README.md#linux-console) |  |
| <a id="standard-dvtm"></a>dvtm virtual terminal | `dvtm` | software terminal | 7 | stub | 0 | 118 |  | 66 documented · 5 sources disagree · 47 not yet audited |  |
| <a id="standard-mosh"></a>mosh terminal emulator subset | `mosh` | software terminal | 7 | stub | 0 | 0 |  | — |  |
| <a id="standard-lsi-adm3a"></a>Lear Siegler ADM-3A | `lsi-adm3a` | hardware terminal | 8 | stub | 0 | 0 |  | — |  |
| <a id="standard-lsi-adm5"></a>Lear Siegler ADM-5 | `lsi-adm5` | hardware terminal | 8 | stub | 0 | 0 |  | — |  |
| <a id="standard-lsi-adm31"></a>Lear Siegler ADM-31 (protected fields) | `lsi-adm31` | hardware terminal | 8 | stub | 0 | 0 |  | — |  |
| <a id="standard-tvi-912-920"></a>TeleVideo TVI-912 / TVI-920 | `tvi-912-920` | hardware terminal | 8 | stub | 0 | 0 |  | — |  |
| <a id="standard-tvi-910"></a>TeleVideo Model 910 / 910 Plus | `tvi-910` | hardware terminal | 8 | stub | 0 | 0 |  | — |  |
| <a id="standard-tvi-925"></a>TeleVideo 925 | `tvi-925` | hardware terminal | 8 | stub | 0 | 0 |  | — |  |
| <a id="standard-tvi-950"></a>TeleVideo 950 (incl. 955 variant) | `tvi-950` | hardware terminal | 8 | stub | 0 | 0 |  | — |  |
| <a id="standard-qume-qvt102"></a>Qume QVT-101/102/108 | `qume-qvt102` | hardware terminal | 8 | stub | 0 | 0 |  | — |  |
| <a id="standard-wyse-30"></a>Wyse WY-30 / 30+ / 35 native mode | `wyse-30` | hardware terminal | 8 | stub | 0 | 0 |  | — |  |
| <a id="standard-wyse-50"></a>Wyse WY-50 / WY-50+ native mode | `wyse-50` | hardware terminal | 8 | stub | 0 | 0 |  | — |  |
| <a id="standard-wyse-60"></a>Wyse WY-60 native mode | `wyse-60` | hardware terminal | 8 | stub | 0 | 0 |  | — |  |
| <a id="standard-wyse-120-150"></a>Wyse WY-120 / WY-150 / WY-160 native mode | `wyse-120-150` | hardware terminal | 8 | stub | 0 | 0 |  | — |  |
| <a id="standard-wyse-325"></a>Wyse WY-325 native (WY-60 native + colour) | `wyse-325` | hardware terminal | 8 | stub | 0 | 0 |  | — |  |
| <a id="standard-wyse-370"></a>Wyse WY-370 (VT320-like with colour) | `wyse-370` | hardware terminal | 8 | stub | 0 | 0 |  | — |  |
| <a id="standard-hazeltine-1500"></a>Hazeltine 1500 (tilde lead-in) | `hazeltine-1500` | hardware terminal | 8 | stub | 0 | 0 |  | — |  |
| <a id="standard-heath-h19"></a>Heathkit H19 / Zenith Z19 (Heath mode; Z29 variant) | `heath-h19` | hardware terminal | 8 | stub | 0 | 10 |  | 10 documented |  |
| <a id="standard-hp-264x"></a>HP 2640-series terminal language (2640/2641/2644/2645) | `hp-264x` | hardware terminal | 8 | stub | 0 | 0 |  | — |  |
| <a id="standard-hp-2392a"></a>HP 2392A / 2394A / 700/92 HP terminal mode | `hp-2392a` | hardware terminal | 8 | stub | 0 | 0 |  | — |  |
| <a id="standard-ibm-3101"></a>IBM 3101 ASCII Display Terminal | `ibm-3101` | hardware terminal | 8 | stub | 0 | 0 |  | — |  |
| <a id="standard-ibm-3151"></a>IBM 3151 ASCII Display Station native mode | `ibm-3151` | hardware terminal | 8 | stub | 0 | 0 |  | — |  |
| <a id="standard-dg-dasher-d200"></a>Data General DASHER D100/D200/D210/D211 native mode | `dg-dasher-d200` | hardware terminal | 8 | stub | 0 | 0 |  | — |  |
| <a id="standard-dg-dasher-d4xx"></a>Data General D217/D413/D463 native and Unix modes | `dg-dasher-d4xx` | hardware terminal | 8 | stub | 0 | 0 |  | — |  |
| <a id="standard-adds-viewpoint-a2"></a>ADDS Viewpoint (A2 mode) / Viewpoint 60 | `adds-viewpoint-a2` | hardware terminal | 8 | stub | 0 | 0 |  | — |  |
| <a id="standard-annarbor-ambassador"></a>Ann Arbor Ambassador (early ANSI X3.64, up to 60 lines) | `annarbor-ambassador` | hardware terminal | 8 | stub | 0 | 46 |  | 16 documented · 1 test-suite convention · 1 sources disagree · 28 not yet audited |  |
| <a id="standard-beehive-superbee"></a>Beehive Super Bee / B100 / B150 | `beehive-superbee` | hardware terminal | 8 | stub | 0 | 0 |  | — |  |
| <a id="standard-datapoint-3300"></a>Datapoint 3300 / 3360 | `datapoint-3300` | hardware terminal | 8 | stub | 0 | 0 |  | — |  |
| <a id="standard-soroc-iq120"></a>Soroc IQ 120 / IQ 140 | `soroc-iq120` | hardware terminal | 8 | stub | 0 | 0 |  | — |  |
| <a id="standard-sni-97801-ba80"></a>Siemens Nixdorf 97801-5xx and BA80 | `sni-97801-ba80` | hardware terminal | 8 | stub | 0 | 0 |  | — |  |
| <a id="standard-att-610-family"></a>AT&amp;T 610 / 4410 / 4425 / 5420 / 605 terminals | `att-610-family` | hardware terminal | 8 | stub | 0 | 0 |  | — | Origin node for DECSET 12 (blinking cursor); included by att-730-wproc-plus. |
| <a id="standard-petscii-c64"></a>Commodore 64 screen editor / PETSCII control codes | `petscii-c64` | hardware terminal | 8 | stub | 0 | 0 |  | — |  |
| <a id="standard-atascii"></a>Atari 8-bit ATASCII control codes | `atascii` | hardware terminal | 8 | stub | 0 | 0 |  | — |  |
| <a id="standard-its-tv"></a>MIT AI Lab Knight TV (TV-11) | `its-tv` | hardware terminal | 9 | stub | 0 | 0 |  | — |  |
| <a id="standard-dm2500"></a>Datamedia Elite 2500 | `dm2500` | hardware terminal | 9 | stub | 0 | 0 |  | — |  |
| <a id="standard-genera-x364-profile"></a>What Genera's remote-login server emits to an x3.64 terminal | `genera-x364-profile` | software terminal | 9 | stub | 0 | 23 |  | 4 documented · 19 not yet audited |  |
| <a id="standard-cadr-supdup"></a>MIT CADR Supdup window (BASIC-SUPDUP flavor) | `cadr-supdup` | software terminal | 9 | stub | 0 | 0 |  | — |  |
| <a id="standard-cadr-telnet"></a>MIT CADR TELNET window (BASIC-TELNET, Imlac simulation, SUPDUP-OUTPUT) | `cadr-telnet` | software terminal | 9 | stub | 0 | 4 |  | 2 documented · 2 not yet audited |  |
| <a id="standard-genera-terminal"></a>Genera Terminal program simulators (VT100 subset, Ambassador, Imlac, SUPDUP) | `genera-terminal` | software terminal | 9 | stub | 0 | 61 |  | 30 documented · 31 not yet audited |  |
| <a id="standard-medley-chat-dm2500"></a>Medley CHAT DMCHAT (Datamedia 2500 emulator) | `medley-chat-dm2500` | software terminal | 9 | stub | 0 | 0 |  | — |  |
| <a id="standard-medley-chat-vt100"></a>Medley CHAT VTCHAT (partial VT100) | `medley-chat-vt100` | software terminal | 9 | stub | 0 | 99 |  | 62 documented · 1 sources disagree · 36 not yet audited |  |
| <a id="standard-medley-chat-tek4010"></a>Medley Lispusers TEK4010CHAT | `medley-chat-tek4010` | software terminal | 9 | stub | 0 | 0 |  | — |  |
| <a id="standard-ti-explorer-vt100"></a>TI Explorer VT100 emulator (Telnet-based VT100 frame) | `ti-explorer-vt100` | software terminal | 9 | stub | 0 | 73 |  | 39 documented · 1 sources disagree · 33 not yet audited |  |
| <a id="standard-lmi-lambda-unix-console"></a>LMI Lambda+ Unix-processor console window (H19-style escapes) | `lmi-lambda-unix-console` | software terminal | 9 | stub | 0 | 10 |  | 10 documented |  |
| Dumb terminal (terminfo dumb: am, cr, cud1, bel, ind) | `dumb` | software terminal | 10 | draft | [2](README.md#dumb) | 4 | draft: 2 | [2 documented · 2 not yet audited](README.md#dumb) |  |
| 8½/rio text-window semantics | `plan9-rio-text` | a terminal described as a whole | 10 | draft | [6](README.md#plan9-rio-text) | 6 | draft: 6 | [3 no support found · 3 not yet audited](README.md#plan9-rio-text) |  |
| <a id="standard-plan9port-rio-text"></a>Plan 9 from User Space: 9term text window | `plan9port-rio-text` | software terminal | 10 | draft | 0 | 8 |  | 3 no support found · 5 not yet audited |  |
| Plan 9 from User Space: acme win text-window subset | `plan9port-win-text` | software terminal | 10 | draft | [1](README.md#plan9port-win-text) | 7 |  | [3 no support found · 4 not yet audited](README.md#plan9port-win-text) |  |
| <a id="standard-blit-rom-term"></a>Bell Labs Blit stand-alone ROM terminal ('rob Sep 82') | `blit-rom-term` | hardware terminal | 10 | stub | 0 | 0 |  | — |  |
| <a id="standard-dmd-5620-native"></a>Teletype/AT&amp;T DMD 5620 resident terminal (vitty) | `dmd-5620-native` | hardware terminal | 10 | stub | 0 | 30 |  | 10 documented · 1 test-suite convention · 1 sources disagree · 18 not yet audited |  |
| <a id="standard-dmd-5620-layer-window"></a>DMD 5620 layersys windowproc under AT&amp;T layers | `dmd-5620-layer-window` | software terminal | 10 | stub | 0 | 30 |  | 10 documented · 1 test-suite convention · 1 sources disagree · 18 not yet audited |  |
| <a id="standard-att-630-windowproc"></a>AT&amp;T 630 MTG Windowproc (ANSI X3.64 subset) | `att-630-windowproc` | hardware terminal | 10 | stub | 0 | 34 |  | 13 documented · 1 test-suite convention · 1 sources disagree · 19 not yet audited |  |
| <a id="standard-att-730-wproc-plus"></a>AT&amp;T 730/730X MTG Wproc+ (600-family compatible, 4014 emulator) | `att-730-wproc-plus` | hardware terminal | 10 | stub | 0 | 34 |  | 13 documented · 1 test-suite convention · 1 sources disagree · 19 not yet audited |  |
| <a id="standard-teletype-4400-5400-ansi"></a>Teletype 4410/5410, 4418/5418, 4424, 4425/5425 display terminals | `teletype-4400-5400-ansi` | hardware terminal; origin disputed: `att-610-family` | 10 | stub | 0 | 0 |  | — |  |
| <a id="standard-hp-2621"></a>HP 2621 (needed by the V8 in-layer hp emulator) | `hp-2621` | hardware terminal | 10 | stub | 0 | 0 |  | — |  |

## Standards, protocols and extension sets

Written standards, published protocols and a terminal's own extension set. On the overview each one with results is a column of “Which standards does it follow?”, scored only on what it defines itself. “First defined by” names the terminal whose own documents define a protocol, not a separate standards body.

| standard | id | kind | tier | status | own | effective | own behaviours by verification status (excluding overrides) | how we know | summary |
|---|---|---|--:|---|--:|--:|---|---|---|
| ECMA-48 Control Functions for Coded Character Sets (5th edition) | `ecma-48` | written standard | 0 | draft | [54](README.md#ecma-48) | 51 | Awaiting re-verification: 51; draft: 3 | [21 documented · 1 test-suite convention · 1 no support found · 1 sources disagree · 30 not yet audited](README.md#ecma-48) | The control-function library every ANSI-style terminal selects from; equivalent to ISO/IEC 6429. |
| <a id="standard-ansi-x3-64"></a>ANSI X3.64-1979 Additional Controls for Use with ASCII (FIPS PUB 86) | `ansi-x3-64` | written standard | 0 | stub | 0 | 46 |  | — | A 1979 time-slice of ECMA-48 (SGR without colour); no behaviours of its own until OCR shows a difference. |
| ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition) | `ecma-35` | written standard | 0 | draft | [8](README.md#ecma-35) | 8 | Awaiting re-verification: 4; draft: 4 | [8 not yet audited](README.md#ecma-35) |  |
| <a id="standard-ecma-6-iso-646"></a>ECMA-6 / ISO/IEC 646 7-bit Coded Character Set (IRV and national variants) | `ecma-6-iso-646` | written standard | 0 | stub | 0 | 0 |  | — |  |
| <a id="standard-ecma-43"></a>ECMA-43 / ISO/IEC 4873 8-bit Coded Character Set Structure and Rules (3rd edition) | `ecma-43` | written standard | 0 | stub | 0 | 8 |  | — |  |
| <a id="standard-itu-t416-sgr-color"></a>ITU-T T.416 / ISO/IEC 8613-6 SGR 38/48 colour sub-parameters | `itu-t416-sgr-color` | written standard | 0 | stub | 0 | 6 |  | — |  |
| <a id="standard-dec-std-070"></a>DEC STD 070 Video Systems Reference Manual | `dec-std-070` | written standard | 1 | stub | 0 | 0 |  | — | DEC's architecture for its video terminals and the source of conformance levels; cited for level metadata, never an includes target. |
| <a id="standard-dec-std-138"></a>DEC STD 138 Registry of Control Functions for Character-Imaging Devices | `dec-std-138` | written standard | 1 | stub | 0 | 0 |  | — | Provenance stub: no public copy; cited by DEC STD 070. |
| <a id="standard-dec-std-169"></a>DEC STD 169 DEC Standard Coded Graphic Character Sets | `dec-std-169` | written standard | 1 | stub | 0 | 0 |  | — | Provenance stub: no public copy; cited by DEC STD 070. |
| <a id="standard-dec-sixel"></a>DEC Sixel Graphics | `dec-sixel` | published protocol or extension | 2 | stub | 0 | 0 |  | — |  |
| <a id="standard-dec-regis"></a>DEC ReGIS (Remote Graphic Instruction Set) | `dec-regis` | published protocol or extension | 2 | stub | 0 | 0 |  | — |  |
| <a id="standard-sixel-modern"></a>Sixel as implemented by modern emulators (DEC sixel plus the xterm deltas) | `sixel-modern` | published protocol or extension | 2 | stub | 0 | 1 |  | — |  |
| XTerm extensions (xterm-originated control functions, modes and protocols) | `xterm` | a terminal's own extension set | 3 | draft | [7](README.md#xterm) | 71 | verified: 2; Awaiting re-verification: 5 | [7 not yet audited](README.md#xterm) |  |
| kitty terminal protocol extensions | `kitty` | a terminal's own extension set | 3 | draft | [2](README.md#kitty) | 49 | verified: 2 | [2 documented](README.md#kitty) |  |
| XTerm mouse tracking (9, 1000-1007, 1015, 1016, alternate scroll) | `xterm-mouse` | published protocol or extension; first defined by `xterm` | 4 | draft | [13](README.md#xterm-mouse) | 13 | verified: 9; Awaiting re-verification: 4 | [1 documented · 1 sources disagree · 11 not yet audited](README.md#xterm-mouse) |  |
| XTerm keyboard encoding extensions (modifyOtherKeys, formatOtherKeys, PC-style keys) | `xterm-modified-keys` | published protocol or extension; first defined by `xterm` | 4 | draft | [5](README.md#xterm-modified-keys) | 5 | verified: 3; Awaiting re-verification: 2 | [5 not yet audited](README.md#xterm-modified-keys) |  |
| Bracketed paste (DECSET 2004) and xterm readline paste modes | `bracketed-paste` | published protocol or extension; first defined by `xterm` | 4 | draft | [3](README.md#bracketed-paste) | 3 | verified: 2; Awaiting re-verification: 1 | [3 not yet audited](README.md#bracketed-paste) |  |
| OSC 52 Manipulate Selection Data | `osc-52-clipboard` | published protocol or extension; first defined by `xterm` | 4 | draft | [1](README.md#osc-52-clipboard) | 1 | Awaiting re-verification: 1 | [1 not yet audited](README.md#osc-52-clipboard) |  |
| XTerm palette and dynamic colour control (OSC 4/5/6, 10-19, 104-119, XTPUSHCOLORS) | `xterm-color-control` | published protocol or extension; first defined by `xterm` | 4 | draft | [3](README.md#xterm-color-control) | 3 | Awaiting re-verification: 3 | [3 not yet audited](README.md#xterm-color-control) |  |
| Indexed (88/256) and direct-colour SGR 38/48 | `xterm-extended-sgr-color` | published protocol or extension; first defined by `xterm` | 4 | draft | [3](README.md#xterm-extended-sgr-color) | 3 | Awaiting re-verification: 3 | [3 not yet audited](README.md#xterm-extended-sgr-color) |  |
| XTerm alternate screen buffer (47, 1046-1049, ED 3) | `xterm-alt-screen` | published protocol or extension; first defined by `xterm` | 4 | draft | [6](README.md#xterm-alt-screen) | 6 | Awaiting re-verification: 5; draft: 1 | [6 not yet audited](README.md#xterm-alt-screen) |  |
| XTerm window and icon titles (OSC 0/1/2, title stack, title modes) | `xterm-title` | published protocol or extension; first defined by `xterm` | 4 | draft | [4](README.md#xterm-title) | 4 | Awaiting re-verification: 4 | [4 not yet audited](README.md#xterm-title) |  |
| XTerm identification and state queries (XTGETTCAP, XTVERSION, XTREPORTSGR, XTCHECKSUM) | `xterm-queries` | published protocol or extension; first defined by `xterm` | 4 | draft | [5](README.md#xterm-queries) | 5 | Awaiting re-verification: 5 | [1 documented · 4 not yet audited](README.md#xterm-queries) |  |
| XTWINOPS window manipulation (CSI Ps;Ps;Ps t) | `xterm-winops` | published protocol or extension; first defined by `sunview-shelltool` | 4 | draft | [4](README.md#xterm-winops) | 4 | Awaiting re-verification: 4 | [4 not yet audited](README.md#xterm-winops) |  |
| <a id="standard-aixterm-bright-colors"></a>aixterm 16-colour SGR (90-97 / 100-107) | `aixterm-bright-colors` | published protocol or extension; first defined by `aixterm` | 4 | stub | 0 | 0 |  | — |  |
| kitty comprehensive keyboard protocol (CSI u progressive enhancement) | `kitty-keyboard-protocol` | published protocol or extension; first defined by `kitty` | 4 | draft | [39](README.md#kitty-keyboard-protocol) | 39 | verified: 24; draft: 15 | [18 documented · 2 sources disagree · 19 not yet audited](README.md#kitty-keyboard-protocol) |  |
| kitty terminal graphics protocol (APC G) | `kitty-graphics-protocol` | published protocol or extension; first defined by `kitty` | 4 | draft | [8](README.md#kitty-graphics-protocol) | 8 | verified: 7; draft: 1 | [8 not yet audited](README.md#kitty-graphics-protocol) |  |
| <a id="standard-kitty-text-sizing-osc66"></a>kitty text sizing protocol (OSC 66) | `kitty-text-sizing-osc66` | published protocol or extension; first defined by `kitty` | 4 | stub | 0 | 0 |  | — |  |
| <a id="standard-kitty-desktop-notifications-osc99"></a>kitty desktop notifications (OSC 99) | `kitty-desktop-notifications-osc99` | published protocol or extension; first defined by `kitty` | 4 | stub | 0 | 0 |  | — |  |
| <a id="standard-kitty-pointer-shapes-osc22"></a>Mouse pointer shapes (OSC 22, kitty-specified) | `kitty-pointer-shapes-osc22` | published protocol or extension; first defined by `kitty` | 4 | stub | 0 | 0 |  | — |  |
| <a id="standard-kitty-color-protocol-osc21"></a>kitty colour control (OSC 21) and colour stack (OSC 30001/30101) | `kitty-color-protocol-osc21` | published protocol or extension; first defined by `kitty` | 4 | stub | 0 | 0 |  | — |  |
| <a id="standard-kitty-clipboard-osc5522"></a>kitty clipboard protocol (OSC 5522) | `kitty-clipboard-osc5522` | published protocol or extension; first defined by `kitty` | 4 | stub | 0 | 0 |  | — |  |
| <a id="standard-kitty-dnd-osc72"></a>kitty drag and drop protocol (OSC 72) | `kitty-dnd-osc72` | published protocol or extension; first defined by `kitty` | 4 | stub | 0 | 0 |  | — |  |
| <a id="standard-kitty-remote-control"></a>kitty remote control (DCS @kitty-cmd / kitten @) | `kitty-remote-control` | published protocol or extension; first defined by `kitty` | 4 | stub | 0 | 0 |  | — |  |
| <a id="standard-styled-underlines"></a>Styled and coloured underlines (SGR 4:n, 58, 59) | `styled-underlines` | published protocol or extension | 4 | stub | 0 | 0 |  | — |  |
| <a id="standard-iterm2-inline-images"></a>iTerm2 Inline Images Protocol (OSC 1337 File= / MultipartFile) | `iterm2-inline-images` | published protocol or extension; first defined by `iterm2` | 4 | stub | 0 | 0 |  | — |  |
| <a id="standard-iterm2-session-status-osc21337"></a>iTerm2 session status (OSC 21337) | `iterm2-session-status-osc21337` | published protocol or extension; first defined by `iterm2` | 4 | stub | 0 | 0 |  | — |  |
| Synchronized output (DEC private mode 2026) | `synchronized-output-2026` | published protocol or extension; origin disputed: `iterm2` or `contour` | 4 | draft | [3](README.md#synchronized-output-2026) | 3 | draft: 3 | [3 not yet audited](README.md#synchronized-output-2026) |  |
| <a id="standard-color-scheme-updates-2031"></a>Dark/light colour-scheme reports (DEC 2031, DSR ?996 / CSI ? 997 n) | `color-scheme-updates-2031` | published protocol or extension; first defined by `contour` | 4 | stub | 0 | 0 |  | — |  |
| <a id="standard-visibility-reports-2033"></a>Terminal visibility reports (DEC 2033) | `visibility-reports-2033` | published protocol or extension | 4 | stub | 0 | 0 |  | — |  |
| In-band window resize notifications (DEC 2048) | `in-band-resize-2048` | published protocol or extension | 4 | draft | [5](README.md#in-band-resize-2048) | 5 | draft: 5 | [5 not yet audited](README.md#in-band-resize-2048) |  |
| OSC 8 hyperlinks | `osc8-hyperlinks` | published protocol or extension; origin disputed: `vte` or `iterm2` | 4 | draft | [5](README.md#osc8-hyperlinks) | 5 | draft: 5 | [5 not yet audited](README.md#osc8-hyperlinks) |  |
| <a id="standard-osc133-semantic-prompts"></a>Semantic prompts / shell integration (OSC 133, FinalTerm lineage) | `osc133-semantic-prompts` | published protocol or extension | 4 | stub | 0 | 0 |  | — |  |
| <a id="standard-vscode-shell-integration-osc633"></a>VS Code terminal shell integration (OSC 633) | `vscode-shell-integration-osc633` | published protocol or extension | 4 | stub | 0 | 0 |  | — |  |
| <a id="standard-conemu-osc9"></a>ConEmu OSC 9 subcommands (9;1 .. 9;12) | `conemu-osc9` | published protocol or extension | 4 | stub | 0 | 0 |  | — |  |
| <a id="standard-osc9-4-progress"></a>OSC 9;4 progress reports | `osc9-4-progress` | published protocol or extension | 4 | stub | 0 | 0 |  | — |  |
| <a id="standard-osc9-notification"></a>iTerm2 OSC 9 desktop notification | `osc9-notification` | published protocol or extension; first defined by `iterm2` | 4 | stub | 0 | 0 |  | — |  |
| <a id="standard-osc777-notify"></a>OSC 777 notify convention | `osc777-notify` | published protocol or extension; origin disputed: `rxvt-unicode` or `terminology` or `vte` | 4 | stub | 0 | 0 |  | — |  |
| <a id="standard-osc3008-context"></a>UAPI.15 hierarchical context signalling (OSC 3008) | `osc3008-context` | published protocol or extension | 4 | stub | 0 | 0 |  | — |  |
| <a id="standard-osc7501-program-status"></a>Program Status Protocol (OSC 7501, rev 0.4) | `osc7501-program-status` | published protocol or extension | 4 | stub | 0 | 0 |  | — |  |
| <a id="standard-osc7-cwd"></a>OSC 7 working directory (file:// URL) | `osc7-cwd` | published protocol or extension; first defined by `apple-terminal` | 4 | stub | 0 | 0 |  | — |  |
| <a id="standard-glyph-protocol"></a>Glyph Protocol (APC 25a1; runtime PUA glyph registration) | `glyph-protocol` | published protocol or extension; first defined by `rio` | 4 | stub | 0 | 0 |  | — |  |
| <a id="standard-win32-input-mode"></a>win32-input-mode (DECSET 9001 key-event encoding) | `win32-input-mode` | published protocol or extension; first defined by `windows-terminal` | 4 | stub | 0 | 0 |  | — |  |
| <a id="standard-fixterms"></a>fixterms (LeoNerd: CSI codepoint;modifier u) | `fixterms` | published protocol or extension | 4 | stub | 0 | 0 |  | — |  |
| <a id="standard-tmux-terminfo-extensions"></a>tmux/screen user-defined terminfo capabilities (Tc, RGB, Smulx, Setulc, Ss/Se, Ms, Sync) | `tmux-terminfo-extensions` | published protocol or extension; first defined by `tmux` | 4 | stub | 0 | 0 |  | — |  |
| <a id="standard-ncurses-user-caps"></a>ncurses user\_caps(5) extended terminfo capabilities | `ncurses-user-caps` | published protocol or extension | 4 | stub | 0 | 0 |  | — |  |
| <a id="standard-tmux-control-mode"></a>tmux control mode (tmux -C / -CC) | `tmux-control-mode` | published protocol or extension; first defined by `tmux` | 4 | stub | 0 | 0 |  | — |  |
| <a id="standard-unicode-uax11-east-asian-width"></a>Unicode UAX #11 East Asian Width (as applied to cell width) | `unicode-uax11-east-asian-width` | written standard | 5 | stub | 0 | 0 |  | — |  |
| <a id="standard-unicode-uax29-grapheme-clusters"></a>Unicode UAX #29 extended grapheme clusters (as applied to terminals) | `unicode-uax29-grapheme-clusters` | written standard | 5 | stub | 0 | 0 |  | — |  |
| <a id="standard-unicode-uts51-emoji-presentation"></a>Unicode UTS #51 emoji presentation, VS15/VS16 and ZWJ as they bear on width | `unicode-uts51-emoji-presentation` | written standard | 5 | stub | 0 | 0 |  | — |  |
| <a id="standard-unicode-uax9-bidi"></a>Unicode UAX #9 bidirectional algorithm | `unicode-uax9-bidi` | written standard | 5 | stub | 0 | 0 |  | — |  |
| <a id="standard-ecma-tr-53"></a>ECMA TR/53 Handling of bidirectional text in ECMA-48 | `ecma-tr-53` | written standard | 5 | stub | 0 | 0 |  | — |  |
| wcwidth specification (python-wcwidth, measured by ucs-detect) | `wcwidth-spec` | published protocol or extension | 5 | draft | [12](README.md#wcwidth-spec) | 12 | draft: 12 | [12 not yet audited](README.md#wcwidth-spec) |  |
| Terminal Unicode Core (DEC mode 2027 grapheme clustering) | `terminal-unicode-core` | published protocol or extension; first defined by `contour` | 5 | draft | [7](README.md#terminal-unicode-core) | 7 | draft: 7 | [7 not yet audited](README.md#terminal-unicode-core) |  |
| <a id="standard-terminal-wg-bidi"></a>Terminal-WG BiDi in Terminal Emulators (ECMA-48 BDSM/SCP profile) | `terminal-wg-bidi` | published protocol or extension | 5 | stub | 0 | 0 |  | — |  |
| <a id="standard-terminal-conventions"></a>Unwritten conventions shared by terminals | `terminal-conventions` | unwritten convention shared by terminals | 5 | stub | 0 | 0 |  | — | Behaviour no standard states but the major terminals agree on. Each rule names the terminals observed agreeing. |
| <a id="standard-windows-conpty"></a>Windows Pseudoconsole (ConPTY) host-terminal protocol | `windows-conpty` | published protocol or extension | 6 | stub | 0 | 0 |  | — |  |
| <a id="standard-ansi-art"></a>ANSI art rendering (CP437, iCE colours, SAUCE, 80-column immediate wrap) | `ansi-art` | published protocol or extension | 6 | stub | 0 | 0 |  | — |  |
| <a id="standard-avatar"></a>AVATAR / AVT/0+ BBS terminal protocol (FSC-0025, FSC-0037) | `avatar` | published protocol or extension | 6 | stub | 0 | 0 |  | — |  |
| <a id="standard-ripscrip"></a>RIPscrip 1.54 BBS vector graphics | `ripscrip` | published protocol or extension | 6 | stub | 0 | 0 |  | — |  |
| <a id="standard-pcterm"></a>PCTerm scan-code keyboard personality (DEC and Wyse) | `pcterm` | written standard | 8 | stub | 0 | 0 |  | — |  |
| <a id="standard-videotex-cept"></a>CEPT T/TE 06-01 videotex (ETS 300 072, ITU-T T.101 Data Syntax II) | `videotex-cept` | written standard | 8 | stub | 0 | 0 |  | — |  |
| <a id="standard-its-td-codes"></a>ITS terminal output buffer codes (%TD display codes 0200-0233) | `its-td-codes` | published protocol or extension | 9 | stub | 0 | 0 |  | — |  |
| <a id="standard-its-itp"></a>ITS Intelligent Terminal Protocol (034 escapes) | `its-itp` | published protocol or extension | 9 | stub | 0 | 0 |  | — |  |
| <a id="standard-sail-charset"></a>Stanford/ITS extended ASCII (SAIL graphics) and the 12-bit TV input set | `sail-charset` | written standard | 9 | stub | 0 | 0 |  | — |  |
| <a id="standard-supdup"></a>SUPDUP display protocol (RFC 734 / 747, AIM-644) | `supdup` | published protocol or extension | 9 | stub | 0 | 0 |  | — |  |
| <a id="standard-supdup-graphics"></a>SUPDUP Graphics Extension (RFC 746) | `supdup-graphics` | published protocol or extension | 9 | stub | 0 | 0 |  | — |  |
| <a id="standard-supdup-local-editing"></a>SUPDUP local editing and line saving (AIM-643/644) | `supdup-local-editing` | published protocol or extension | 9 | stub | 0 | 0 |  | — |  |
| <a id="standard-telnet-nvt"></a>TELNET Network Virtual Terminal (RFC 854) | `telnet-nvt` | published protocol or extension | 9 | stub | 0 | 4 |  | — |  |
| <a id="standard-telnet-supdup-options"></a>TELNET SUPDUP option (RFC 736) and SUPDUP-OUTPUT option (RFC 749) | `telnet-supdup-options` | published protocol or extension | 9 | stub | 0 | 4 |  | — |  |
| <a id="standard-its-imlac-escape"></a>ITS Imlac (PDS-1) display convention over TELNET (0177 escapes) | `its-imlac-escape` | published protocol or extension | 9 | stub | 0 | 4 |  | — |  |
| <a id="standard-symbolics-3600-login"></a>Symbolics 3600-LOGIN remote login protocol | `symbolics-3600-login` | published protocol or extension | 9 | stub | 0 | 0 |  | — |  |
| Plan 9 UTF (Thompson/Pike UTF-8 as in Plan 9 libc), by era | `plan9-utf` | written standard | 10 | draft | [4](README.md#plan9-utf) | 0 | draft: 4 | [2 documented · 2 no support found](README.md#plan9-utf) |  |
| <a id="standard-plan9-keyboard-runes"></a>Plan 9 special keys as private-use runes | `plan9-keyboard-runes` | written standard | 10 | stub | 0 | 0 |  | — |  |
| <a id="standard-plan9-cons"></a>Plan 9 /dev/cons + /dev/consctl line discipline | `plan9-cons` | published protocol or extension | 10 | stub | 0 | 0 |  | — |  |
| <a id="standard-inferno-keyboard"></a>Inferno special-key runes and compose | `inferno-keyboard` | written standard | 10 | stub | 0 | 0 |  | — |  |
| <a id="standard-inferno-cons"></a>Inferno /dev/cons + /dev/consctl | `inferno-cons` | published protocol or extension | 10 | stub | 0 | 0 |  | — |  |
| <a id="standard-blit-mpx-protocol"></a>Blit mpx/mpxterm multiplexed packet protocol (1982) | `blit-mpx-protocol` | published protocol or extension | 10 | stub | 0 | 0 |  | — |  |
| <a id="standard-research-ttyld"></a>Research Unix V8-V10 tty\_ld stream line discipline | `research-ttyld` | written standard | 10 | stub | 0 | 0 |  | — |  |
| <a id="standard-research-mux-protocol"></a>Research Unix V8-V10 mux host-jerq protocol | `research-mux-protocol` | published protocol or extension | 10 | stub | 0 | 0 |  | — |  |
| <a id="standard-att-xt-protocol"></a>AT&amp;T xt / layers protocol (regular and network xt, agent calls) | `att-xt-protocol` | published protocol or extension | 10 | stub | 0 | 0 |  | — |  |

## Lineage and not yet classified

Entries kept to record where things came from, and emulators whose sources have not been read yet. They appear in neither table on the overview.

| standard | id | kind | tier | status | own | effective | own behaviours by verification status (excluding overrides) | how we know | summary |
|---|---|---|--:|---|--:|--:|---|---|---|
| <a id="standard-sunview-shelltool"></a>Sun SunView shelltool / cmdtool (1986) | `sunview-shelltool` | emulator lineage, not yet classified | 3 | stub | 0 | 0 |  | — | Origin node for XTWINOPS 1-8, 11, 13, 14, 18 and OSC I/l/L; holds no behaviours. |
| <a id="standard-dtterm"></a>CDE dtterm | `dtterm` | emulator lineage, not yet classified | 3 | stub | 0 | 0 |  | — | Origin node for CSI 20/21 t and OSC 0/1/2 per the ctlseqs history; holds no behaviours. |
| <a id="standard-aixterm"></a>IBM AIX aixterm (and the HFT console) | `aixterm` | emulator lineage, not yet classified | 3 | stub | 0 | 0 |  | — | Origin node for SGR 90-97 / 100-107; holds no behaviours. |
| <a id="standard-rxvt"></a>rxvt (classic, 2.x) own extensions | `rxvt` | emulator lineage, not yet classified | 3 | stub | 0 | 127 |  | — |  |
| <a id="standard-eterm"></a>Eterm (Enlightenment terminal) own extensions | `eterm` | emulator lineage, not yet classified | 3 | stub | 0 | 127 |  | — |  |
| <a id="standard-mrxvt"></a>mrxvt (multi-tabbed rxvt) | `mrxvt` | emulator lineage, not yet classified | 3 | stub | 0 | 127 |  | — |  |
| <a id="standard-putty"></a>PuTTY / pterm terminal emulation | `putty` | emulator lineage, not yet classified | 3 | stub | 0 | 0 |  | — |  |
| <a id="standard-tera-term"></a>Tera Term control function set | `tera-term` | emulator lineage, not yet classified | 3 | stub | 0 | 0 |  | — |  |
| <a id="standard-ghostty"></a>Ghostty VT behaviour and own clarifications | `ghostty` | emulator lineage, not yet classified | 3 | stub | 0 | 0 |  | — |  |
| <a id="standard-wezterm"></a>WezTerm own escape-sequence extensions | `wezterm` | emulator lineage, not yet classified | 3 | stub | 0 | 0 |  | — |  |
| <a id="standard-iterm2"></a>iTerm2 proprietary escape codes | `iterm2` | emulator lineage, not yet classified | 3 | stub | 0 | 0 |  | — |  |
| <a id="standard-contour"></a>Contour VT extensions | `contour` | emulator lineage, not yet classified | 3 | stub | 0 | 10 |  | — |  |
| <a id="standard-foot"></a>foot own extensions | `foot` | emulator lineage, not yet classified | 3 | stub | 0 | 0 |  | — |  |
| <a id="standard-vte"></a>VTE (GNOME Terminal, Console, Ptyxis, ...) own extensions | `vte` | emulator lineage, not yet classified | 3 | stub | 0 | 5 |  | — |  |
| <a id="standard-mintty"></a>mintty control sequences | `mintty` | emulator lineage, not yet classified | 3 | stub | 0 | 0 |  | — |  |
| <a id="standard-windows-terminal"></a>Windows Terminal extensions | `windows-terminal` | emulator lineage, not yet classified | 3 | stub | 0 | 0 |  | — |  |
| <a id="standard-alacritty"></a>Alacritty (no own extensions) | `alacritty` | emulator lineage, not yet classified | 3 | stub | 0 | 0 |  | — |  |
| <a id="standard-rio"></a>Rio terminal own extensions | `rio` | emulator lineage, not yet classified | 3 | stub | 0 | 0 |  | — |  |
| <a id="standard-konsole"></a>Konsole own extensions | `konsole` | emulator lineage, not yet classified | 3 | stub | 0 | 0 |  | — |  |
| <a id="standard-terminology"></a>Terminology (Enlightenment) extended escapes | `terminology` | emulator lineage, not yet classified | 3 | stub | 0 | 0 |  | — |  |
| <a id="standard-xtermjs"></a>xterm.js | `xtermjs` | emulator lineage, not yet classified | 3 | stub | 0 | 0 |  | — |  |
| <a id="standard-mlterm"></a>mlterm configuration protocol | `mlterm` | emulator lineage, not yet classified | 3 | stub | 0 | 0 |  | — |  |
| <a id="standard-tabby"></a>Tabby (xterm.js-based terminal; not nixpkgs#tabby) | `tabby` | emulator lineage, not yet classified | 3 | stub | 0 | 0 |  | — |  |
| <a id="standard-warp"></a>Warp shell-integration DCS hooks | `warp` | emulator lineage, not yet classified | 3 | stub | 0 | 0 |  | — |  |
| <a id="standard-ratty"></a>Ratty (orhun/ratty) and the Ratty Graphics Protocol | `ratty` | emulator lineage, not yet classified | 3 | stub | 0 | 0 |  | — |  |
| <a id="standard-apple-terminal"></a>macOS Terminal.app | `apple-terminal` | emulator lineage, not yet classified | 3 | stub | 0 | 0 |  | — |  |
| <a id="standard-libvterm"></a>libvterm (Neovim / Vim :terminal / emacs-libvterm) | `libvterm` | emulator lineage, not yet classified | 3 | stub | 0 | 0 |  | — |  |
| <a id="standard-hterm"></a>hterm (ChromeOS Terminal / Secure Shell) | `hterm` | emulator lineage, not yet classified | 3 | stub | 0 | 0 |  | — |  |
| <a id="standard-domterm"></a>DomTerm | `domterm` | emulator lineage, not yet classified | 3 | stub | 0 | 0 |  | — |  |
| <a id="standard-zutty"></a>Zutty | `zutty` | emulator lineage, not yet classified | 3 | stub | 0 | 0 |  | — |  |
| <a id="standard-kermit-95"></a>Kermit 95 (ckwin) terminal emulations | `kermit-95` | emulator lineage, not yet classified | 3 | stub | 0 | 0 |  | — |  |
| <a id="standard-hpterm"></a>HP-UX hpterm | `hpterm` | emulator lineage, not yet classified | 3 | stub | 0 | 0 |  | — |  |
| <a id="standard-kmscon"></a>kmscon / libtsm (TERM=kmscon) | `kmscon` | emulator lineage, not yet classified | 6 | stub | 0 | 162 |  | — |  |
| <a id="standard-freebsd-teken"></a>FreeBSD vt(4) console with teken (TERM=xterm) | `freebsd-teken` | emulator lineage, not yet classified | 6 | stub | 0 | 99 |  | — |  |
| <a id="standard-freebsd-cons25"></a>FreeBSD syscons cons25 emulation | `freebsd-cons25` | emulator lineage, not yet classified | 6 | stub | 0 | 0 |  | — |  |
| <a id="standard-bsd-wscons-vt100"></a>NetBSD/OpenBSD wscons wsemul\_vt100 | `bsd-wscons-vt100` | emulator lineage, not yet classified | 6 | stub | 0 | 152 |  | — |  |
| <a id="standard-sun-console"></a>Sun workstation console (TERM=sun) | `sun-console` | emulator lineage, not yet classified | 6 | stub | 0 | 0 |  | — |  |
| <a id="standard-illumos-tem"></a>illumos/Solaris x86 tem (TERM=sun-color) | `illumos-tem` | emulator lineage, not yet classified | 6 | stub | 0 | 0 |  | — |  |
| <a id="standard-gnu-hurd-console"></a>GNU Hurd console server (TERM=hurd) | `gnu-hurd-console` | emulator lineage, not yet classified | 6 | stub | 0 | 0 |  | — |  |
| <a id="standard-at386-console"></a>AT386 console (SVR4/UnixWare display(7), GNU Mach kd.c) | `at386-console` | emulator lineage, not yet classified | 6 | stub | 0 | 46 |  | — |  |
| <a id="standard-sco-ansi-console"></a>SCO OpenServer / XENIX console (SCO ANSI) | `sco-ansi-console` | emulator lineage, not yet classified | 6 | stub | 0 | 46 |  | — |  |
| <a id="standard-qnx-console"></a>QNX console (QNX ANSI, qansi) | `qnx-console` | emulator lineage, not yet classified | 6 | stub | 0 | 0 |  | — |  |
| <a id="standard-windows-conhost-vt"></a>Windows Console Host (conhost/OpenConsole) VT processing | `windows-conhost-vt` | emulator lineage, not yet classified | 6 | stub | 0 | 240 |  | — |  |
| <a id="standard-ansi-sys"></a>MS-DOS / PC-DOS ANSI.SYS console driver | `ansi-sys` | emulator lineage, not yet classified | 6 | stub | 0 | 0 |  | — |  |
| <a id="standard-ansi-bbs"></a>ANSI-BBS dialect (BANSI, CTerm/SyncTERM, ANSI music, DoorWay) | `ansi-bbs` | emulator lineage, not yet classified | 6 | stub | 0 | 0 |  | — |  |
| <a id="standard-gnu-screen"></a>GNU screen virtual terminal (TERM=screen) | `gnu-screen` | emulator lineage, not yet classified | 7 | stub | 0 | 94 |  | — |  |
| <a id="standard-tmux"></a>tmux virtual terminal and outer-terminal feature model | `tmux` | emulator lineage, not yet classified | 7 | stub | 0 | 0 |  | — |  |
| <a id="standard-emacs-term"></a>Emacs term.el / ansi-term (TERM=eterm-color) | `emacs-term` | emulator lineage, not yet classified | 7 | stub | 0 | 99 |  | — |  |
| <a id="standard-zellij"></a>Zellij terminal multiplexer | `zellij` | emulator lineage, not yet classified | 7 | stub | 0 | 0 |  | — |  |
| <a id="standard-atari-st-vt52"></a>Atari ST TOS console (VT52 plus colour and cursor extensions) | `atari-st-vt52` | emulator lineage, not yet classified | 8 | stub | 0 | 10 |  | — |  |
| <a id="standard-lispm-window-output-semantics"></a>Lisp Machine window (TV:SHEET) text-output semantics | `lispm-window-output-semantics` | lineage note | 9 | stub | 0 | 0 |  | — | Lineage and oracle notes for the SUPDUP goldens; never scored, never an origin. |
| <a id="standard-9front-kbdfs"></a>9front kbdfs console and keyboard-event files | `9front-kbdfs` | emulator lineage, not yet classified | 10 | stub | 0 | 0 |  | — |  |
| <a id="standard-blit-mpxterm-window"></a>Blit mpxterm default layer terminal process | `blit-mpxterm-window` | emulator lineage, not yet classified | 10 | stub | 0 | 0 |  | — |  |
| <a id="standard-research-muxterm"></a>Research mux default layer terminal (muxterm, the 'Unix point') | `research-muxterm` | emulator lineage, not yet classified | 10 | stub | 0 | 0 |  | — |  |
