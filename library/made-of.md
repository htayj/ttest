# What each terminal is made of

Each whole terminal in the catalog is built from parts: the behaviours it defines itself, and what it takes in from older terminals and from written standards. This page counts behaviours in the catalogue, not tests passed. The overview shows which of them have results.

How to read a section: a part listed under another is taken in through it. *Adds* is how many behaviours reach the terminal through that line for the first time. A standard can be reached more than once, for example ECMA-48 through each DEC terminal in a chain, and each time it may take a different selection, so every path gets its own line and its own count. *Already admitted above* counts behaviours that a line would bring but that an earlier line brought in already. The adds of a section add up to its total.

The small print under a part shows which functions it includes, which behaviours it leaves out, or when it applies. For example, a VT100 uses its VT52 controls only in VT52 mode.

See also: [overview](../README.md) · [all standards](standards.md) · [behaviour library](README.md)

<a id="at-a-glance"></a>

## At a glance

One row per terminal, one column per part it is built from. A number is how many of the terminal's behaviours come from that part, over all its paths; a blank means none. Behaviours that apply only to some versions or settings are left out here. Open a terminal's name for the details, including the count for each configuration ttest runs.

| terminal | in all | ECMA-48 | ECMA-35 | VT52 | VT100 | VT102 | VT220 | VT320 | VT420 | VT520 | xterm own | xterm mouse | xterm keys | bracketed paste | OSC 52 clipboard | xterm colours | 256/true colour | alt screen | titles | xterm queries | window ops | kitty own | kitty keyboard | kitty graphics | Linux console | dumb terminal | Datamedia Elite 2500 | rio text window |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| [VT52](#dec-vt52) | 10 |  |  | 10 |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [VT100](#dec-vt100) | 111 | 32 | 8 | 10 | 61 |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [VT102](#dec-vt102) | 129 | 36 | 8 | 10 | 60 | 15 |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [VT220](#dec-vt220) | 164 | 39 | 8 | 10 | 60 | 15 | 32 |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [VT320](#dec-vt320) | 185 | 39 | 8 | 10 | 60 | 15 | 32 | 21 |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [VT420](#dec-vt420) | 222 | 42 | 8 | 10 | 60 | 15 | 32 | 21 | 34 |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [VT520](#dec-vt520) | 242 | 51 | 8 | 10 | 60 | 15 | 32 | 21 | 34 | 11 |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [xterm, the terminal](#xterm-terminal) | 274 | 42 | 8 | 10 | 60 | 15 | 31 | 21 | 33 |  | 7 | 13 | 5 | 3 | 1 | 3 | 3 | 6 | 4 | 5 | 4 |  |  |  |  |  |  |  |
| [urxvt](#rxvt-unicode) | 129 | 36 | 8 | 10 | 60 | 15 |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [st](#st) | 109 | 36 | 8 |  | 52 | 13 |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [kitty, the terminal](#kitty-terminal) | 49 |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | 2 | 39 | 8 |  |  |  |  |
| [Linux console](#linux-console) | 126 | 36 | 8 |  | 59 | 15 |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | 8 |  |  |  |
| [dumb terminal](#dumb) | 4 | 2 |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | 2 |  |  |
| [Datamedia Elite 2500](#dm2500) | 9 |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | 9 |  |
| [Medley CHAT DMCHAT (Datamedia 2500 emulator)](#medley-chat-dm2500) | 9 |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | 9 |  |
| [Medley CHAT VTCHAT (partial VT100)](#medley-chat-vt100) | 101 | 32 | 8 |  | 61 |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [rio text window](#plan9-rio-text) | 6 |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | 6 |
| [9term](#plan9port-rio-text) | 8 |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | 2 |  | 6 |
| [acme win](#plan9port-win-text) | 7 |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | 2 |  | 5 |

<a id="dec-vt52"></a>

## DEC VT52 DECscope

<sub>`dec-vt52` · hardware terminal · draft</sub>

The VT52 escape set, also reachable as the VT52 mode of later DEC terminals.

10 behaviours, all its own.

| part | adds | already admitted above |
|---|--:|--:|
| [its own behaviours](README.md#dec-vt52) | 10 |  |

The table leaves out behaviours that apply only to some versions or settings. Counting those, each configuration ttest runs has:

- mame-vt52: 12 behaviours

<a id="dec-vt100"></a>

## DEC VT100 (strict; AVO optional)

<sub>`dec-vt100` · hardware terminal · draft</sub>

The VT100 as documented, without the VT102 editing functions; the Advanced Video Option may be present.

111 behaviours in all: 61 of its own and 50 taken in through the 3 other standards below.

| part | adds | already admitted above |
|---|--:|--:|
| [its own behaviours](README.md#dec-vt100) | 61 |  |
| ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 33 functions: CUP, CUU, CUD, CUF, CUB, HVP, ED, EL, SGR, LNM, DSR, CPR, DA, HTS, TBC, RIS, IND, NEL, RI, NUL, ENQ, BEL, BS, HT, LF, VT, FF, CR, CAN, SUB, DEL, CSI, ESC; leaves out [Switching one text style off](ecma-48/sgr/sgr-cancel-codes-clear-one-rendition/README.md)</sub> | 32 |  |
| ↳ [ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)](README.md#ecma-35)<br><sub>takes only these 5 functions: SCS, LS0, LS1, SS2, SS3</sub> | 8 |  |
| ↳ [DEC VT52 DECscope](#dec-vt52)<br><sub>only while DECANM is reset, entered with CSI ?2 l and left with ESC &lt;</sub> | 10 |  |

<a id="dec-vt102"></a>

## DEC VT102 (DEC Level 1)

<sub>`dec-vt102` · hardware terminal · draft</sub>

The DEC Level 1 baseline: the VT100 with AVO plus DCH, IL, DL, IRM and the printer port, identifying as CSI ? 6 c.

129 behaviours in all: 15 of its own and 114 taken in through the 4 other standards below.

| part | adds | already admitted above |
|---|--:|--:|
| [its own behaviours](README.md#dec-vt102) | 15 |  |
| ↳ [DEC VT100 (strict; AVO optional)](#dec-vt100)<br><sub>leaves out [Asking the terminal for its line settings](dec-vt100/reports/decreqtparm-reply-shape/README.md)</sub> | 60 |  |
|  ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 33 functions: CUP, CUU, CUD, CUF, CUB, HVP, ED, EL, SGR, LNM, DSR, CPR, DA, HTS, TBC, RIS, IND, NEL, RI, NUL, ENQ, BEL, BS, HT, LF, VT, FF, CR, CAN, SUB, DEL, CSI, ESC; leaves out [Switching one text style off](ecma-48/sgr/sgr-cancel-codes-clear-one-rendition/README.md)</sub> | 32 |  |
|  ↳ [ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)](README.md#ecma-35)<br><sub>takes only these 5 functions: SCS, LS0, LS1, SS2, SS3</sub> | 8 |  |
|  ↳ [DEC VT52 DECscope](#dec-vt52)<br><sub>only while DECANM is reset, entered with CSI ?2 l and left with ESC &lt;</sub> | 10 |  |
| ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 7 functions: DCH, IL, DL, IRM, MC, KAM, SRM</sub> | 4 |  |

<a id="dec-vt220"></a>

## DEC VT220 (DEC Level 2)

<sub>`dec-vt220` · hardware terminal · draft</sub>

164 behaviours in all: 32 of its own and 132 taken in through the 5 other standards below.

| part | adds | already admitted above |
|---|--:|--:|
| [its own behaviours](README.md#dec-vt220) | 32 |  |
| ↳ [DEC VT102 (DEC Level 1)](#dec-vt102) | 15 |  |
|  ↳ [DEC VT100 (strict; AVO optional)](#dec-vt100)<br><sub>leaves out [Asking the terminal for its line settings](dec-vt100/reports/decreqtparm-reply-shape/README.md)</sub> | 60 |  |
|   ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 33 functions: CUP, CUU, CUD, CUF, CUB, HVP, ED, EL, SGR, LNM, DSR, CPR, DA, HTS, TBC, RIS, IND, NEL, RI, NUL, ENQ, BEL, BS, HT, LF, VT, FF, CR, CAN, SUB, DEL, CSI, ESC; leaves out [Switching one text style off](ecma-48/sgr/sgr-cancel-codes-clear-one-rendition/README.md)</sub> | 32 |  |
|   ↳ [ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)](README.md#ecma-35)<br><sub>takes only these 5 functions: SCS, LS0, LS1, SS2, SS3</sub> | 8 |  |
|   ↳ [DEC VT52 DECscope](#dec-vt52)<br><sub>only while DECANM is reset, entered with CSI ?2 l and left with ESC &lt;</sub> | 10 |  |
|  ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 7 functions: DCH, IL, DL, IRM, MC, KAM, SRM</sub> | 4 |  |
| ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 5 functions: ICH, ECH, DCS, ST, SGR</sub> | 3 | 5 |
| ↳ [ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)](README.md#ecma-35)<br><sub>takes only these 5 functions: LS2, LS3, LS1R, LS2R, LS3R</sub> | 0 | 2 |

<a id="dec-vt320"></a>

## DEC VT320 (DEC Level 3)

<sub>`dec-vt320` · hardware terminal · draft</sub>

185 behaviours in all: 21 of its own and 164 taken in through the 6 other standards below.

| part | adds | already admitted above |
|---|--:|--:|
| [its own behaviours](README.md#dec-vt320) | 21 |  |
| ↳ [DEC VT220 (DEC Level 2)](#dec-vt220) | 32 |  |
|  ↳ [DEC VT102 (DEC Level 1)](#dec-vt102) | 15 |  |
|   ↳ [DEC VT100 (strict; AVO optional)](#dec-vt100)<br><sub>leaves out [Asking the terminal for its line settings](dec-vt100/reports/decreqtparm-reply-shape/README.md)</sub> | 60 |  |
|    ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 33 functions: CUP, CUU, CUD, CUF, CUB, HVP, ED, EL, SGR, LNM, DSR, CPR, DA, HTS, TBC, RIS, IND, NEL, RI, NUL, ENQ, BEL, BS, HT, LF, VT, FF, CR, CAN, SUB, DEL, CSI, ESC; leaves out [Switching one text style off](ecma-48/sgr/sgr-cancel-codes-clear-one-rendition/README.md)</sub> | 32 |  |
|    ↳ [ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)](README.md#ecma-35)<br><sub>takes only these 5 functions: SCS, LS0, LS1, SS2, SS3</sub> | 8 |  |
|    ↳ [DEC VT52 DECscope](#dec-vt52)<br><sub>only while DECANM is reset, entered with CSI ?2 l and left with ESC &lt;</sub> | 10 |  |
|   ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 7 functions: DCH, IL, DL, IRM, MC, KAM, SRM</sub> | 4 |  |
|  ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 5 functions: ICH, ECH, DCS, ST, SGR</sub> | 3 | 5 |
|  ↳ [ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)](README.md#ecma-35)<br><sub>takes only these 5 functions: LS2, LS3, LS1R, LS2R, LS3R</sub> | 0 | 2 |
| ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only OSC, PM, APC</sub> | 0 |  |

<a id="dec-vt420"></a>

## DEC VT420 (DEC Level 4)

<sub>`dec-vt420` · hardware terminal · draft</sub>

222 behaviours in all: 34 of its own and 188 taken in through the 7 other standards below.

| part | adds | already admitted above |
|---|--:|--:|
| [its own behaviours](README.md#dec-vt420) | 34 |  |
| ↳ [DEC VT320 (DEC Level 3)](#dec-vt320) | 21 |  |
|  ↳ [DEC VT220 (DEC Level 2)](#dec-vt220) | 32 |  |
|   ↳ [DEC VT102 (DEC Level 1)](#dec-vt102) | 15 |  |
|    ↳ [DEC VT100 (strict; AVO optional)](#dec-vt100)<br><sub>leaves out [Asking the terminal for its line settings](dec-vt100/reports/decreqtparm-reply-shape/README.md)</sub> | 60 |  |
|     ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 33 functions: CUP, CUU, CUD, CUF, CUB, HVP, ED, EL, SGR, LNM, DSR, CPR, DA, HTS, TBC, RIS, IND, NEL, RI, NUL, ENQ, BEL, BS, HT, LF, VT, FF, CR, CAN, SUB, DEL, CSI, ESC; leaves out [Switching one text style off](ecma-48/sgr/sgr-cancel-codes-clear-one-rendition/README.md)</sub> | 32 |  |
|     ↳ [ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)](README.md#ecma-35)<br><sub>takes only these 5 functions: SCS, LS0, LS1, SS2, SS3</sub> | 8 |  |
|     ↳ [DEC VT52 DECscope](#dec-vt52)<br><sub>only while DECANM is reset, entered with CSI ?2 l and left with ESC &lt;</sub> | 10 |  |
|    ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 7 functions: DCH, IL, DL, IRM, MC, KAM, SRM</sub> | 4 |  |
|   ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 5 functions: ICH, ECH, DCS, ST, SGR</sub> | 3 | 5 |
|   ↳ [ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)](README.md#ecma-35)<br><sub>takes only these 5 functions: LS2, LS3, LS1R, LS2R, LS3R</sub> | 0 | 2 |
|  ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only OSC, PM, APC</sub> | 0 |  |
| ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 7 functions: SU, SD, NP, PP, PPA, PPB, PPR</sub> | 3 |  |

<a id="dec-vt520"></a>

## DEC VT520 / VT525 (DEC Level 5)

<sub>`dec-vt520` · hardware terminal · draft</sub>

242 behaviours in all: 11 of its own and 231 taken in through the 9 other standards below.

| part | adds | already admitted above |
|---|--:|--:|
| [its own behaviours](README.md#dec-vt520) | 11 |  |
| ↳ [DEC VT510 (Level 4 text terminal with PC/ANSI emulations)](standards.md#standard-dec-vt510) | 0 |  |
|  ↳ [DEC VT420 (DEC Level 4)](#dec-vt420) | 34 |  |
|   ↳ [DEC VT320 (DEC Level 3)](#dec-vt320) | 21 |  |
|    ↳ [DEC VT220 (DEC Level 2)](#dec-vt220) | 32 |  |
|     ↳ [DEC VT102 (DEC Level 1)](#dec-vt102) | 15 |  |
|      ↳ [DEC VT100 (strict; AVO optional)](#dec-vt100)<br><sub>leaves out [Asking the terminal for its line settings](dec-vt100/reports/decreqtparm-reply-shape/README.md)</sub> | 60 |  |
|       ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 33 functions: CUP, CUU, CUD, CUF, CUB, HVP, ED, EL, SGR, LNM, DSR, CPR, DA, HTS, TBC, RIS, IND, NEL, RI, NUL, ENQ, BEL, BS, HT, LF, VT, FF, CR, CAN, SUB, DEL, CSI, ESC; leaves out [Switching one text style off](ecma-48/sgr/sgr-cancel-codes-clear-one-rendition/README.md)</sub> | 32 |  |
|       ↳ [ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)](README.md#ecma-35)<br><sub>takes only these 5 functions: SCS, LS0, LS1, SS2, SS3</sub> | 8 |  |
|       ↳ [DEC VT52 DECscope](#dec-vt52)<br><sub>only while DECANM is reset, entered with CSI ?2 l and left with ESC &lt;</sub> | 10 |  |
|      ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 7 functions: DCH, IL, DL, IRM, MC, KAM, SRM</sub> | 4 |  |
|     ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 5 functions: ICH, ECH, DCS, ST, SGR</sub> | 3 | 5 |
|     ↳ [ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)](README.md#ecma-35)<br><sub>takes only these 5 functions: LS2, LS3, LS1R, LS2R, LS3R</sub> | 0 | 2 |
|    ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only OSC, PM, APC</sub> | 0 |  |
|   ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 7 functions: SU, SD, NP, PP, PPA, PPB, PPR</sub> | 3 |  |
|  ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 10 functions: CBT, CHA, CHT, CNL, CPL, HPA, HPR, VPA, VPR, CRM</sub> | 9 |  |

<a id="xterm-terminal"></a>

## xterm, the terminal (default VT420 personality plus its own extensions)

<sub>`xterm-terminal` · software terminal · draft</sub>

What a program written for xterm relies on: the VT420 it acts as by default, and xterm's own control functions, modes and protocols.

274 behaviours in all, none of its own: all are taken in through the 20 standards below.

ttest runs it as: Native xterm in an isolated X11 window; xterm acting as a VT420. This profile includes VT420 and xterm own.

Can also be set to act as other terminals. ttest runs these settings: [VT102](#dec-vt102) (xterm VT102); [VT220](#dec-vt220) (xterm VT220, xterm VT220 (8-bit), xterm VT220 (German), xterm VT220 (UDK)); [VT320](#dec-vt320) (xterm VT320); [VT520](#dec-vt520) (xterm VT520, xterm VT525).

| part | adds | already admitted above |
|---|--:|--:|
| [its own behaviours](standards.md#standard-xterm-terminal) | 0 |  |
| ↳ [DEC VT420 (DEC Level 4)](#dec-vt420)<br><sub>leaves out [Asking the terminal for its model number and version](dec-vt220/reports/da2-reply-shape/README.md), replaced by [Three numbers in xterm's model and version answer](xterm/queries/da2-has-three-parameters/README.md) from xterm own; [Asking for the terminal's unit number](dec-vt420/reports/da3-reports-unit-id/README.md), replaced by [xterm's unit number is eight zeros](xterm/queries/da3-uses-zero-unit-id/README.md) from xterm own</sub> | 33 |  |
|  ↳ [DEC VT320 (DEC Level 3)](#dec-vt320) | 21 |  |
|   ↳ [DEC VT220 (DEC Level 2)](#dec-vt220) | 31 |  |
|    ↳ [DEC VT102 (DEC Level 1)](#dec-vt102) | 15 |  |
|     ↳ [DEC VT100 (strict; AVO optional)](#dec-vt100)<br><sub>leaves out [Asking the terminal for its line settings](dec-vt100/reports/decreqtparm-reply-shape/README.md)</sub> | 60 |  |
|      ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 33 functions: CUP, CUU, CUD, CUF, CUB, HVP, ED, EL, SGR, LNM, DSR, CPR, DA, HTS, TBC, RIS, IND, NEL, RI, NUL, ENQ, BEL, BS, HT, LF, VT, FF, CR, CAN, SUB, DEL, CSI, ESC; leaves out [Switching one text style off](ecma-48/sgr/sgr-cancel-codes-clear-one-rendition/README.md)</sub> | 32 |  |
|      ↳ [ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)](README.md#ecma-35)<br><sub>takes only these 5 functions: SCS, LS0, LS1, SS2, SS3</sub> | 8 |  |
|      ↳ [DEC VT52 DECscope](#dec-vt52)<br><sub>only while DECANM is reset, entered with CSI ?2 l and left with ESC &lt;</sub> | 10 |  |
|     ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 7 functions: DCH, IL, DL, IRM, MC, KAM, SRM</sub> | 4 |  |
|    ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 5 functions: ICH, ECH, DCS, ST, SGR</sub> | 3 | 5 |
|    ↳ [ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)](README.md#ecma-35)<br><sub>takes only these 5 functions: LS2, LS3, LS1R, LS2R, LS3R</sub> | 0 | 2 |
|   ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only OSC, PM, APC</sub> | 0 |  |
|  ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 7 functions: SU, SD, NP, PP, PPA, PPB, PPR</sub> | 3 |  |
| ↳ [XTerm extensions (xterm-originated control functions, modes and protocols)](README.md#xterm) | 7 |  |
|  ↳ [XTerm mouse tracking (9, 1000-1007, 1015, 1016, alternate scroll)](README.md#xterm-mouse) | 13 |  |
|  ↳ [XTerm keyboard encoding extensions (modifyOtherKeys, formatOtherKeys, PC-style keys)](README.md#xterm-modified-keys) | 5 |  |
|  ↳ [Bracketed paste (DECSET 2004) and xterm readline paste modes](README.md#bracketed-paste) | 3 |  |
|  ↳ [OSC 52 Manipulate Selection Data](README.md#osc-52-clipboard) | 1 |  |
|  ↳ [XTerm palette and dynamic colour control (OSC 4/5/6, 10-19, 104-119, XTPUSHCOLORS)](README.md#xterm-color-control) | 3 |  |
|  ↳ [Indexed (88/256) and direct-colour SGR 38/48](README.md#xterm-extended-sgr-color) | 3 |  |
|  ↳ [XTerm alternate screen buffer (47, 1046-1049, ED 3)](README.md#xterm-alt-screen) | 6 |  |
|  ↳ [XTerm window and icon titles (OSC 0/1/2, title stack, title modes)](README.md#xterm-title) | 4 |  |
|  ↳ [XTerm identification and state queries (XTGETTCAP, XTVERSION, XTREPORTSGR, XTCHECKSUM)](README.md#xterm-queries) | 5 |  |
|  ↳ [XTWINOPS window manipulation (CSI Ps;Ps;Ps t)](README.md#xterm-winops) | 4 |  |
|  ↳ [ITU-T T.416 / ISO/IEC 8613-6 SGR 38/48 colour sub-parameters](standards.md#standard-itu-t416-sgr-color)<br><sub>takes only SGR</sub> | 0 |  |
|   ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only SGR</sub> | 0 | 6 |
|  ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only CUP, CPR</sub> | 0 | 3 |
|  ↳ [ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)](README.md#ecma-35)<br><sub>takes only these 10 functions: SCS, LS0, LS1, LS2, LS3, LS1R, LS2R, LS3R, SS2, SS3</sub> | 0 | 8 |

Related, not counted above: its documents say it can emulate VT52, VT100, VT102, DEC VT125 (VT102 + first-generation ReGIS), DEC VT131 / VT132 (VT102 with block mode), VT220, DEC VT240 / VT241 (VT220 + ReGIS + sixel + Tektronix), VT320, DEC VT330 / VT340 / VT340+ (Level 3 graphics terminals), DEC VT382 (Kanji / Hangul / Thai Level 3 terminals), VT420, DEC VT510 (Level 4 text terminal with PC/ANSI emulations), VT520 and Tektronix 4014 / 4015 (with Enhanced Graphics Module).

<a id="rxvt-unicode"></a>

## rxvt-unicode (urxvt) own extensions

<sub>`rxvt-unicode` · a terminal described as a whole · stub</sub>

129 behaviours in all, none of its own: all are taken in through the 6 standards below.

| part | adds | already admitted above |
|---|--:|--:|
| [its own behaviours](standards.md#standard-rxvt-unicode) | 0 |  |
| ↳ [rxvt (classic, 2.x) own extensions](standards.md#standard-rxvt) | 0 |  |
|  ↳ [DEC VT102 (DEC Level 1)](#dec-vt102) | 15 |  |
|   ↳ [DEC VT100 (strict; AVO optional)](#dec-vt100)<br><sub>leaves out [Asking the terminal for its line settings](dec-vt100/reports/decreqtparm-reply-shape/README.md)</sub> | 60 |  |
|    ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 33 functions: CUP, CUU, CUD, CUF, CUB, HVP, ED, EL, SGR, LNM, DSR, CPR, DA, HTS, TBC, RIS, IND, NEL, RI, NUL, ENQ, BEL, BS, HT, LF, VT, FF, CR, CAN, SUB, DEL, CSI, ESC; leaves out [Switching one text style off](ecma-48/sgr/sgr-cancel-codes-clear-one-rendition/README.md)</sub> | 32 |  |
|    ↳ [ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)](README.md#ecma-35)<br><sub>takes only these 5 functions: SCS, LS0, LS1, SS2, SS3</sub> | 8 |  |
|    ↳ [DEC VT52 DECscope](#dec-vt52)<br><sub>only while DECANM is reset, entered with CSI ?2 l and left with ESC &lt;</sub> | 10 |  |
|   ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 7 functions: DCH, IL, DL, IRM, MC, KAM, SRM</sub> | 4 |  |

Related, not counted above: it adopts xterm mouse, bracketed paste, alt screen, 256/true colour and aixterm 16-colour SGR (90-97 / 100-107); it deliberately differs from xterm own and ECMA-48.

<a id="st"></a>

## st (suckless simple terminal)

<sub>`st` · software terminal · stub</sub>

109 behaviours in all, none of its own: all are taken in through the 5 standards below.

| part | adds | already admitted above |
|---|--:|--:|
| [its own behaviours](standards.md#standard-st) | 0 |  |
| ↳ [DEC VT102 (DEC Level 1)](#dec-vt102)<br><sub>leaves out [Switching between 80 and 132 columns](dec-vt100/modes/deccolm-selects-column-count/README.md); [Switching the line width clears the screen](dec-vt100/modes/deccolm-clears-screen-and-homes/README.md); [Switching to the older VT52 command set](dec-vt100/modes/decanm-reset-enters-vt52-mode/README.md); [Double-width lines hold half as many characters](dec-vt100/lines/decdwl-halves-line-width/README.md); [Double-height lines hold half as many characters](dec-vt100/lines/decdhl-halves-line-width/README.md); [Clearing the screen makes wide lines normal again](dec-vt100/lines/erase-restores-single-width/README.md); [Printing the margin region or the whole page](dec-vt102/printer/decpex-selects-print-extent/README.md); [Ending a printed page with form feed](dec-vt102/printer/decpff-controls-form-feed/README.md); [A line of wider letters](dec-vt100/rendering/decdwl-doubles-glyph-width/README.md); [Two rows make one tall line](dec-vt100/rendering/decdhl-draws-two-halves/README.md); leaves out whatever comes through VT52</sub> | 13 |  |
|  ↳ [DEC VT100 (strict; AVO optional)](#dec-vt100)<br><sub>leaves out [Asking the terminal for its line settings](dec-vt100/reports/decreqtparm-reply-shape/README.md)</sub> | 52 |  |
|   ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 33 functions: CUP, CUU, CUD, CUF, CUB, HVP, ED, EL, SGR, LNM, DSR, CPR, DA, HTS, TBC, RIS, IND, NEL, RI, NUL, ENQ, BEL, BS, HT, LF, VT, FF, CR, CAN, SUB, DEL, CSI, ESC; leaves out [Switching one text style off](ecma-48/sgr/sgr-cancel-codes-clear-one-rendition/README.md)</sub> | 32 |  |
|   ↳ [ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)](README.md#ecma-35)<br><sub>takes only these 5 functions: SCS, LS0, LS1, SS2, SS3</sub> | 8 |  |
|   ↳ [DEC VT52 DECscope](#dec-vt52)<br><sub>only while DECANM is reset, entered with CSI ?2 l and left with ESC &lt;</sub> | 0 |  |
|  ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 7 functions: DCH, IL, DL, IRM, MC, KAM, SRM</sub> | 4 |  |

Related, not counted above: it adopts xterm mouse, bracketed paste, OSC 52 clipboard, alt screen and 256/true colour.

<a id="kitty-terminal"></a>

## kitty, the terminal

<sub>`kitty-terminal` · software terminal · stub</sub>

What a program written for kitty relies on. Only kitty's own protocols are listed so far; its VT base is not yet audited.

49 behaviours in all, none of its own: all are taken in through the 11 standards below.

ttest runs it as: kitty in an isolated X11 window. This profile includes kitty own.

Only kitty's own protocols are described so far. What kitty does as an ordinary VT-style terminal, its VT base, is not yet audited, so it is missing from this description, not known to be absent from kitty.

| part | adds | already admitted above |
|---|--:|--:|
| [its own behaviours](standards.md#standard-kitty-terminal) | 0 |  |
| ↳ [kitty terminal protocol extensions](README.md#kitty) | 2 |  |
|  ↳ [kitty comprehensive keyboard protocol (CSI u progressive enhancement)](README.md#kitty-keyboard-protocol) | 39 |  |
|  ↳ [kitty terminal graphics protocol (APC G)](README.md#kitty-graphics-protocol) | 8 |  |
|  ↳ [kitty text sizing protocol (OSC 66)](standards.md#standard-kitty-text-sizing-osc66) | 0 |  |
|  ↳ [kitty desktop notifications (OSC 99)](standards.md#standard-kitty-desktop-notifications-osc99) | 0 |  |
|  ↳ [Mouse pointer shapes (OSC 22, kitty-specified)](standards.md#standard-kitty-pointer-shapes-osc22) | 0 |  |
|  ↳ [kitty colour control (OSC 21) and colour stack (OSC 30001/30101)](standards.md#standard-kitty-color-protocol-osc21) | 0 |  |
|  ↳ [kitty clipboard protocol (OSC 5522)](standards.md#standard-kitty-clipboard-osc5522) | 0 |  |
|  ↳ [kitty drag and drop protocol (OSC 72)](standards.md#standard-kitty-dnd-osc72) | 0 |  |
|  ↳ [kitty remote control (DCS @kitty-cmd / kitten @)](standards.md#standard-kitty-remote-control) | 0 |  |
|  ↳ [Styled and coloured underlines (SGR 4:n, 58, 59)](standards.md#standard-styled-underlines) | 0 |  |

<a id="linux-console"></a>

## Linux virtual console (VT / fbcon / vgacon, TERM=linux)

<sub>`linux-console` · a terminal described as a whole · draft</sub>

126 behaviours in all: 8 of its own and 118 taken in through the 5 other standards below.

| part | adds | already admitted above |
|---|--:|--:|
| [its own behaviours](README.md#linux-console) | 8 |  |
| ↳ [DEC VT102 (DEC Level 1)](#dec-vt102)<br><sub>leaves out [Switching between 80 and 132 columns](dec-vt100/modes/deccolm-selects-column-count/README.md); leaves out whatever comes through VT52</sub> | 15 |  |
|  ↳ [DEC VT100 (strict; AVO optional)](#dec-vt100)<br><sub>leaves out [Asking the terminal for its line settings](dec-vt100/reports/decreqtparm-reply-shape/README.md)</sub> | 59 |  |
|   ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 33 functions: CUP, CUU, CUD, CUF, CUB, HVP, ED, EL, SGR, LNM, DSR, CPR, DA, HTS, TBC, RIS, IND, NEL, RI, NUL, ENQ, BEL, BS, HT, LF, VT, FF, CR, CAN, SUB, DEL, CSI, ESC; leaves out [Switching one text style off](ecma-48/sgr/sgr-cancel-codes-clear-one-rendition/README.md)</sub> | 32 |  |
|   ↳ [ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)](README.md#ecma-35)<br><sub>takes only these 5 functions: SCS, LS0, LS1, SS2, SS3</sub> | 8 |  |
|   ↳ [DEC VT52 DECscope](#dec-vt52)<br><sub>only while DECANM is reset, entered with CSI ?2 l and left with ESC &lt;</sub> | 0 |  |
|  ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 7 functions: DCH, IL, DL, IRM, MC, KAM, SRM</sub> | 4 |  |

The table leaves out behaviours that apply only to some versions or settings. Counting those, each configuration ttest runs has:

- linux-console-5.15: 126 behaviours
- linux-console-6.16: 129 behaviours
- linux-console-6.18: 132 behaviours
- linux-console-7.1: 134 behaviours

Related, not counted above: it adopts xterm mouse, alt screen (with kernel 6.18 or later) and bracketed paste (with kernel 6.16 or later); it deliberately differs from xterm own, VT102, alt screen, bracketed paste and ECMA-48.

<a id="dumb"></a>

## Dumb terminal (terminfo dumb: am, cr, cud1, bel, ind)

<sub>`dumb` · software terminal · draft</sub>

4 behaviours in all: 2 of its own and 2 taken in through the 1 other standard below.

| part | adds | already admitted above |
|---|--:|--:|
| [its own behaviours](README.md#dumb) | 2 |  |
| ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only BEL, CR, LF</sub> | 2 |  |

<a id="dm2500"></a>

## Datamedia Elite 2500

<sub>`dm2500` · hardware terminal · draft</sub>

9 behaviours, all its own.

| part | adds | already admitted above |
|---|--:|--:|
| [its own behaviours](README.md#dm2500) | 9 |  |

<a id="medley-chat-dm2500"></a>

## Medley CHAT DMCHAT (Datamedia 2500 emulator)

<sub>`medley-chat-dm2500` · software terminal · draft</sub>

9 behaviours in all, none of its own: all are taken in through the 1 standard below.

| part | adds | already admitted above |
|---|--:|--:|
| [its own behaviours](standards.md#standard-medley-chat-dm2500) | 0 |  |
| ↳ [Datamedia Elite 2500](#dm2500) | 9 |  |

<a id="medley-chat-vt100"></a>

## Medley CHAT VTCHAT (partial VT100)

<sub>`medley-chat-vt100` · software terminal · draft</sub>

101 behaviours in all, none of its own: all are taken in through the 4 standards below.

| part | adds | already admitted above |
|---|--:|--:|
| [its own behaviours](README.md#medley-chat-vt100) | 0 |  |
| ↳ [DEC VT100 (strict; AVO optional)](#dec-vt100)<br><sub>leaves out whatever comes through VT52</sub> | 61 |  |
|  ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only these 33 functions: CUP, CUU, CUD, CUF, CUB, HVP, ED, EL, SGR, LNM, DSR, CPR, DA, HTS, TBC, RIS, IND, NEL, RI, NUL, ENQ, BEL, BS, HT, LF, VT, FF, CR, CAN, SUB, DEL, CSI, ESC; leaves out [Switching one text style off](ecma-48/sgr/sgr-cancel-codes-clear-one-rendition/README.md)</sub> | 32 |  |
|  ↳ [ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)](README.md#ecma-35)<br><sub>takes only these 5 functions: SCS, LS0, LS1, SS2, SS3</sub> | 8 |  |
|  ↳ [DEC VT52 DECscope](#dec-vt52)<br><sub>only while DECANM is reset, entered with CSI ?2 l and left with ESC &lt;</sub> | 0 |  |

<a id="plan9-rio-text"></a>

## 8½/rio text-window semantics

<sub>`plan9-rio-text` · a terminal described as a whole · draft</sub>

6 behaviours, all its own; the 3 standards below add nothing.

| part | adds | already admitted above |
|---|--:|--:|
| [its own behaviours](README.md#plan9-rio-text) | 6 |  |
| ↳ [Plan 9 /dev/cons + /dev/consctl line discipline](standards.md#standard-plan9-cons) | 0 |  |
|  ↳ [Plan 9 special keys as private-use runes](standards.md#standard-plan9-keyboard-runes) | 0 |  |
|   ↳ [Plan 9 UTF (Thompson/Pike UTF-8 as in Plan 9 libc), by era](README.md#plan9-utf) | 0 |  |
|  ↳ [Plan 9 UTF (Thompson/Pike UTF-8 as in Plan 9 libc), by era](README.md#plan9-utf) | 0 |  |

Related, not counted above: it deliberately differs from Research mux default layer terminal (muxterm, the 'Unix point').

<a id="plan9port-rio-text"></a>

## Plan 9 from User Space: 9term text window

<sub>`plan9port-rio-text` · software terminal · draft</sub>

8 behaviours in all, none of its own: all are taken in through the 6 standards below.

| part | adds | already admitted above |
|---|--:|--:|
| [its own behaviours](standards.md#standard-plan9port-rio-text) | 0 |  |
| ↳ [Dumb terminal (terminfo dumb: am, cr, cud1, bel, ind)](#dumb)<br><sub>leaves out [Returning to the start of a line](ecma-48/controls/cr-moves-to-line-home/README.md); [Moving down without returning left](ecma-48/controls/lf-moves-to-following-line/README.md)</sub> | 2 |  |
|  ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only BEL, CR, LF</sub> | 0 |  |
| ↳ [8½/rio text-window semantics](#plan9-rio-text)<br><sub>leaves out whatever comes through Plan 9 /dev/cons + /dev/consctl line discipline</sub> | 6 |  |
|  ↳ [Plan 9 /dev/cons + /dev/consctl line discipline](standards.md#standard-plan9-cons) | 0 |  |
|   ↳ [Plan 9 special keys as private-use runes](standards.md#standard-plan9-keyboard-runes) | 0 |  |
|    ↳ [Plan 9 UTF (Thompson/Pike UTF-8 as in Plan 9 libc), by era](README.md#plan9-utf) | 0 |  |
|   ↳ [Plan 9 UTF (Thompson/Pike UTF-8 as in Plan 9 libc), by era](README.md#plan9-utf) | 0 |  |
| ↳ [Plan 9 UTF (Thompson/Pike UTF-8 as in Plan 9 libc), by era](README.md#plan9-utf) | 0 |  |

The table leaves out behaviours that apply only to some versions or settings. Counting those, each configuration ttest runs has:

- plan9port-9term: 15 behaviours

<a id="plan9port-win-text"></a>

## Plan 9 from User Space: acme win text-window subset

<sub>`plan9port-win-text` · software terminal · draft</sub>

7 behaviours in all, none of its own: all are taken in through the 7 standards below.

| part | adds | already admitted above |
|---|--:|--:|
| [its own behaviours](README.md#plan9port-win-text) | 0 |  |
| ↳ [Plan 9 from User Space: 9term text window](#plan9port-rio-text)<br><sub>leaves out [Holding a completed line before the program receives it](plan9-rio-text/input/hold-defers-delivery/README.md)</sub> | 0 |  |
|  ↳ [Dumb terminal (terminfo dumb: am, cr, cud1, bel, ind)](#dumb)<br><sub>leaves out [Returning to the start of a line](ecma-48/controls/cr-moves-to-line-home/README.md); [Moving down without returning left](ecma-48/controls/lf-moves-to-following-line/README.md)</sub> | 2 |  |
|   ↳ [ECMA-48 Control Functions for Coded Character Sets (5th edition)](README.md#ecma-48)<br><sub>takes only BEL, CR, LF</sub> | 0 |  |
|  ↳ [8½/rio text-window semantics](#plan9-rio-text)<br><sub>leaves out whatever comes through Plan 9 /dev/cons + /dev/consctl line discipline</sub> | 5 |  |
|   ↳ [Plan 9 /dev/cons + /dev/consctl line discipline](standards.md#standard-plan9-cons) | 0 |  |
|    ↳ [Plan 9 special keys as private-use runes](standards.md#standard-plan9-keyboard-runes) | 0 |  |
|     ↳ [Plan 9 UTF (Thompson/Pike UTF-8 as in Plan 9 libc), by era](README.md#plan9-utf) | 0 |  |
|    ↳ [Plan 9 UTF (Thompson/Pike UTF-8 as in Plan 9 libc), by era](README.md#plan9-utf) | 0 |  |
|  ↳ [Plan 9 UTF (Thompson/Pike UTF-8 as in Plan 9 libc), by era](README.md#plan9-utf) | 0 |  |

The table leaves out behaviours that apply only to some versions or settings. Counting those, each configuration ttest runs has:

- acme-win: 14 behaviours
