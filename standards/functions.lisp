(function :name "BEL" :origin :ecma-48 :sequence (:c0 :bel) :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.3 BEL - BELL")
            (:doc :dec-std-070 :where "Chapter 5, BEL, Levels 1-4, p. 5-114")
            (:doc :vt100-ug :where "Chapter 3, Control Characters")))

(function :name "BS" :origin :ecma-48 :sequence (:c0 :bs) :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.5 BS - BACKSPACE")
            (:doc :dec-std-070 :where "Chapter 5, BS, Levels 1-4, p. 5-63")
            (:doc :vt100-ug :where "Chapter 3, Control Characters")))

(function :name "HT" :origin :ecma-48 :sequence (:c0 :ht) :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.60 HT - CHARACTER TABULATION")
            (:doc :dec-std-070 :where "Chapter 5, HT, Levels 1-4, p. 5-67")
            (:doc :vt100-ug :where "Chapter 3, Control Characters")))

(function :name "LF" :origin :ecma-48 :sequence (:c0 :lf) :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.74 LF - LINE FEED")
            (:doc :dec-std-070 :where "Chapter 5, LF, Levels 1-4, p. 5-59")
            (:doc :vt100-ug :where "Chapter 3, Control Characters")))

(function :name "VT" :origin :ecma-48 :sequence (:c0 :vt) :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.161 VT - LINE TABULATION")
            (:doc :dec-std-070 :where "Chapter 5, VT, Levels 1-4, p. 5-61")
            (:doc :vt100-ug :where "Chapter 3, Control Characters")))

(function :name "FF" :origin :ecma-48 :sequence (:c0 :ff) :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.51 FF - FORM FEED")
            (:doc :dec-std-070 :where "Chapter 5, FF, Levels 1-4, p. 5-62")
            (:doc :vt100-ug :where "Chapter 3, Control Characters")))

(function :name "CR" :origin :ecma-48 :sequence (:c0 :cr) :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.15 CR - CARRIAGE RETURN")
            (:doc :dec-std-070 :where "Chapter 5, CR, Levels 1-4, p. 5-58")
            (:doc :vt100-ug :where "Chapter 3, Control Characters")))

(function :name "SUB" :origin :ecma-48 :sequence (:c0 :sub) :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.148 SUB - SUBSTITUTE")
            (:doc :dec-std-070 :where "Chapter 5, SUB, Levels 1-4, p. 5-132")
            (:doc :vt100-ug :where "Chapter 3, Control Characters")))

(function :name "NUL" :origin :ecma-48 :sequence (:c0 :nul) :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.88 NUL - NULL")
            (:doc :dec-host-interface-checklist :where "NUL, 1st Used VT100")
            (:doc :vt100-ug :where "Chapter 3, Control Characters")))

(function :name "CAN" :origin :ecma-48 :sequence (:c0 :can) :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.6 CAN - CANCEL")
            (:doc :dec-host-interface-checklist :where "CAN, 1st Used VT100")
            (:doc :vt100-ug :where "Chapter 3, Control Characters")))

(function :name "ENQ" :origin :ecma-48 :sequence (:bytes 5) :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.44 ENQ - ENQUIRY")
            (:doc :dec-host-interface-checklist :where "ENQ, 1st Used VT100")
            (:doc :vt100-ug :where "Chapter 3, Control Characters")))

(function :name "ESC" :origin :ecma-48 :sequence (:c0 :esc) :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.48 ESC - ESCAPE")
            (:doc :dec-host-interface-checklist :where "ESC, 1st Used VT100")
            (:doc :vt100-ug :where "Chapter 3, Control Characters")))

(function :name "DEL" :origin :ecma-48 :sequence (:c0 :del) :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "Annex F, F.8.1 DELETE (DEL)")
            (:doc :vt100-ug :where "Chapter 3, Control Characters"))
  :notes "ECMA-48 up to the 4th edition listed DEL as a control function; the 5th edition eliminated it (Annex F, F.8.1), which leaves it the ECMA-6 character 07/15. The VT100 ignores it.")

(function :name "CSI" :origin :ecma-48 :sequence (:bytes 155) :level 1 :x3-64 t
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.16 CSI - CONTROL SEQUENCE INTRODUCER")
            (:doc :fips-86 :where "Section 5, 5.11 CSI")
            (:doc :dec-host-interface-checklist :where "CSI, 1st Used VT100")
            (:doc :vt100-tm :where "Appendix D, Escape Sequences, ESC [ is CSI, p. D-3"))
  :notes "The documentation form is the 8-bit byte 9/11, but a Level 1 terminal (VT100, VT102) knows only the 7-bit ESC [; the single byte arrives at Level 2 with 8-bit controls (S8C1T, DECSCL 6x;0).")

(function :name "DCS" :origin :ecma-48 :sequence (:dcs "Pt") :level 2 :x3-64 t
  :present-on (:dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.27 DCS - DEVICE CONTROL STRING")
            (:doc :fips-86 :where "Section 5, 5.22 DCS")
            (:doc :dec-host-interface-checklist :where "DCS, 1st Used VT220"))
  :notes "The VT100 has no device control strings; DECUDK and DECDLD bring them at Level 2.")

(function :name "ST" :origin :ecma-48 :sequence (:esc "\\") :level 2 :x3-64 t
  :present-on (:dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.143 ST - STRING TERMINATOR")
            (:doc :fips-86 :where "Section 5, 5.88 ST")
            (:doc :dec-host-interface-checklist :where "ST, 1st Used VT220")))

(function :name "OSC" :origin :ecma-48 :sequence (:osc "Pt") :level 3 :x3-64 t
  :present-on (:dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.89 OSC - OPERATING SYSTEM COMMAND")
            (:doc :fips-86 :where "Section 5, 5.61 OSC")
            (:doc :dec-vt320-doc :where "Appendix E, VT320 Programming Summary, 2 Character Encoding, C1 (8-Bit) Control Characters Recognized")
            (:doc :dec-vt330-vt340-doc :where "Chapter 2, Table 2-3 C1 (8-Bit) Control Characters Recognized")
            (:doc :dec-vt420-doc :where "Chapter 2, Table 2-3 C1 (8-Bit) Control Characters Recognized")
            (:doc :dec-host-interface-checklist :where "OSC, 1st Used DECterm"))
  :notes "The VT300 and VT420 tables of recognised C1 controls list it and say the terminal ignores the string up to ST, SUB or another C1 control; the VT320 manual's own C1 table (Appendix E) lists it too. The checklist names DECterm as first user, which is outside the spine.")

(function :name "PM" :origin :ecma-48 :sequence (:esc "^") :level 3 :x3-64 t
  :present-on (:dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.94 PM - PRIVACY MESSAGE")
            (:doc :fips-86 :where "Section 5, 5.64 PM")
            (:doc :dec-vt320-doc :where "Appendix E, VT320 Programming Summary, 2 Character Encoding, C1 (8-Bit) Control Characters Recognized")
            (:doc :dec-vt330-vt340-doc :where "Chapter 2, Table 2-3 C1 (8-Bit) Control Characters Recognized")
            (:doc :dec-vt420-doc :where "Chapter 2, Table 2-3 C1 (8-Bit) Control Characters Recognized"))
  :notes "The VT300 and VT420 tables of recognised C1 controls list it and say the terminal ignores the string up to ST, SUB or another C1 control; the VT320 manual's own C1 table (Appendix E) lists it too.")

(function :name "APC" :origin :ecma-48 :sequence (:apc "Pt") :level 3 :x3-64 t
  :present-on (:dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.2 APC - APPLICATION PROGRAM COMMAND")
            (:doc :fips-86 :where "Section 5, 5.2 APC")
            (:doc :dec-vt320-doc :where "Appendix E, VT320 Programming Summary, 2 Character Encoding, C1 (8-Bit) Control Characters Recognized")
            (:doc :dec-vt330-vt340-doc :where "Chapter 2, Table 2-3 C1 (8-Bit) Control Characters Recognized")
            (:doc :dec-vt420-doc :where "Chapter 2, Table 2-3 C1 (8-Bit) Control Characters Recognized")
            (:doc :dec-host-interface-checklist :where "APC, 1st Used VT420"))
  :notes "The VT300 and VT420 tables of recognised C1 controls list it and say the terminal ignores the string up to ST, SUB or another C1 control; the VT320 manual's own C1 table (Appendix E) lists it too. The checklist says VT420.")

(function :name "CUU" :origin :ecma-48 :sequence (:csi "Pn" #\A) :level 1 :x3-64 t
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.22 CUU - CURSOR UP")
            (:doc :dec-std-070 :where "Chapter 5, CUU, Levels 1-4, p. 5-41")
            (:doc :dec-vt510-doc :where "CUU—Cursor Up")
            (:doc :vt100-ug :where "Chapter 3, Control Sequences, CUU – Cursor Up")
            (:doc :fips-86 :where "Section 5, 5.17 CUU")))

(function :name "CUD" :origin :ecma-48 :sequence (:csi "Pn" #\B) :level 1 :x3-64 t
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.19 CUD - CURSOR DOWN")
            (:doc :dec-std-070 :where "Chapter 5, CUD, Levels 1-4, p. 5-43")
            (:doc :dec-vt510-doc :where "CUD—Cursor Down")
            (:doc :vt100-ug :where "Chapter 3, Control Sequences, CUD – Cursor Down")
            (:doc :fips-86 :where "Section 5, 5.14 CUD")))

(function :name "CUF" :origin :ecma-48 :sequence (:csi "Pn" #\C) :level 1 :x3-64 t
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.20 CUF - CURSOR RIGHT")
            (:doc :dec-std-070 :where "Chapter 5, CUF, Levels 1-4, p. 5-45")
            (:doc :dec-vt510-doc :where "CUF—Cursor Forward")
            (:doc :vt100-ug :where "Chapter 3, Control Sequences, CUF – Cursor Forward")
            (:doc :fips-86 :where "Section 5, 5.15 CUF")))

(function :name "CUB" :origin :ecma-48 :sequence (:csi "Pn" #\D) :level 1 :x3-64 t
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.18 CUB - CURSOR LEFT")
            (:doc :dec-std-070 :where "Chapter 5, CUB, Levels 1-4, p. 5-47")
            (:doc :dec-vt510-doc :where "CUB—Cursor Backward")
            (:doc :vt100-ug :where "Chapter 3, Control Sequences, CUB – Cursor Backward")
            (:doc :fips-86 :where "Section 5, 5.13 CUB")))

(function :name "CUP" :origin :ecma-48 :sequence (:csi "Pl;Pc" #\H) :level 1 :x3-64 t
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.21 CUP - CURSOR POSITION")
            (:doc :dec-std-070 :where "Chapter 5, CUP, Levels 1-4, p. 5-49")
            (:doc :dec-vt510-doc :where "CUP—Cursor Position")
            (:doc :vt100-ug :where "Chapter 3, Control Sequences, CUP – Cursor Position")
            (:doc :fips-86 :where "Section 5, 5.16 CUP")))

(function :name "HVP" :origin :ecma-48 :sequence (:csi "Pl;Pc" #\f) :level 1 :x3-64 t
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.63 HVP - CHARACTER AND LINE POSITION")
            (:doc :dec-std-070 :where "Chapter 5, HVP, Levels 1-4, p. 5-51")
            (:doc :dec-vt510-doc :where "HVP—Horizontal and Vertical Position")
            (:doc :vt100-ug :where "Chapter 3, Control Sequences, HVP – Horizontal and Vertical Position")
            (:doc :fips-86 :where "Section 5, 5.47 HVP")))

(function :name "CPR" :origin :ecma-48 :sequence (:csi "Pl;Pc" #\R) :level 1 :x3-64 t
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.14 CPR - ACTIVE POSITION REPORT")
            (:doc :dec-std-070 :where "Chapter 5, CPR, Levels 1-4, p. 5-53")
            (:doc :dec-vt510-doc :where "CPR—Cursor Position Report")
            (:doc :vt100-ug :where "Chapter 3, Control Sequences, CPR – Cursor Position Report – VT100 to Host")
            (:doc :fips-86 :where "Section 5, 5.9 CPR")))

(function :name "DSR" :origin :ecma-48 :sequence (:csi "Ps" #\n) :level 1 :x3-64 t
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.35 DSR - DEVICE STATUS REPORT")
            (:doc :dec-std-070 :where "Chapter 4, Terminal Management, DEVICE STATUS REPORT DSR, Levels 1, 2, 3, 4")
            (:doc :dec-vt510-doc :where "DSR—Device Status Reports")
            (:doc :vt100-ug :where "Chapter 3, Control Sequences, DSR – Device Status Report")
            (:doc :fips-86 :where "Section 5, 5.25 DSR")))

(function :name "DA" :aliases ("DA1") :origin :ecma-48 :sequence (:csi "Ps" #\c) :level 1 :x3-64 t
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.24 DA - DEVICE ATTRIBUTES")
            (:doc :dec-std-070 :where "Chapter 4, Terminal Management, DEVICE ATTRIBUTES (Primary) DA, Levels 1x, 2, 3, 4")
            (:doc :vt100-ug :where "Chapter 3, Control Sequences, DA – Device Attributes")
            (:doc :fips-86 :where "Section 5, 5.19 DA")
            (:doc :dec-vt510-doc :where "DA1—Primary Device Attributes")))

(function :name "ED" :origin :ecma-48 :sequence (:csi "Ps" #\J) :level 1 :x3-64 t
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.39 ED - ERASE IN PAGE")
            (:doc :dec-std-070 :where "Chapter 5, ED, Levels 1-4, p. 5-156")
            (:doc :dec-vt510-doc :where "ED—Erase in Display")
            (:doc :vt100-ug :where "Chapter 3, Control Sequences, ED – Erase In Display")
            (:doc :fips-86 :where "Section 5, 5.29 ED")))

(function :name "EL" :origin :ecma-48 :sequence (:csi "Ps" #\K) :level 1 :x3-64 t
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.41 EL - ERASE IN LINE")
            (:doc :dec-std-070 :where "Chapter 5, EL, Levels 1-4, p. 5-154")
            (:doc :dec-vt510-doc :where "EL—Erase in Line")
            (:doc :vt100-ug :where "Chapter 3, Control Sequences, EL – Erase In Line")
            (:doc :fips-86 :where "Section 5, 5.31 EL")))

(function :name "SGR" :origin :ecma-48 :sequence (:csi "Pm" #\m) :level 1 :x3-64 t
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt220-doc :where "Chapter 4, 4.9.1 Character Attributes (SGR)")
            (:doc :ecma-48-5 :where "8.3.117 SGR - SELECT GRAPHIC RENDITION")
            (:doc :dec-std-070 :where "Chapter 5, SGR, Levels 1-4, p. 5-103")
            (:doc :dec-vt510-doc :where "SGR—Select Graphic Rendition")
            (:doc :vt100-ug :where "Chapter 3, Control Sequences, SGR – Select Graphic Rendition")
            (:doc :fips-86 :where "Section 5, 5.77 SGR")
            (:doc :dec-host-interface-checklist :where "SGR 22, 24, 25, 27, 1st Used VT220"))
  :notes "The base VT100 shows one attribute (underline or reverse) without the Advanced Video Option; bold, blink and the 22/24/25/27 resets follow the checklist's VT100/VT220 split. VT100 UG 3.3.3 ignores unlisted parameters; VT220 RM 4.9.1 explicitly adds 22/24/25/27. Their behaviour is Level 2 although SGR itself is Level 1.")

(function :name "HTS" :origin :ecma-48 :sequence (:esc "H") :level 1 :x3-64 t
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.62 HTS - CHARACTER TABULATION SET")
            (:doc :dec-std-070 :where "Chapter 5, HTS, Levels 1-4, p. 5-69")
            (:doc :dec-vt510-doc :where "HTS—Horizontal Tab Set")
            (:doc :vt100-ug :where "Chapter 3, Control Sequences, HTS – Horizontal Tabulation Set")
            (:doc :fips-86 :where "Section 5, 5.46 HTS")))

(function :name "TBC" :origin :ecma-48 :sequence (:csi "Ps" #\g) :level 1 :x3-64 t
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.154 TBC - TABULATION CLEAR")
            (:doc :dec-std-070 :where "Chapter 5, TBC, Levels 1-4, p. 5-66")
            (:doc :dec-vt510-doc :where "TBC—Tab Clear")
            (:doc :vt100-ug :where "Chapter 3, Control Sequences, TBC – Tabulation Clear")
            (:doc :fips-86 :where "Section 5, 5.91 TBC")))

(function :name "RIS" :origin :ecma-48 :sequence (:esc "c") :level 1 :x3-64 t
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.105 RIS - RESET TO INITIAL STATE")
            (:doc :dec-vt510-doc :where "RIS—Reset to Initial State")
            (:doc :vt100-ug :where "Chapter 3, Control Sequences, RIS – Reset To Initial State")
            (:doc :fips-86 :where "Section 5, 5.72 RIS")))

(function :name "NEL" :origin :ecma-48 :sequence (:esc "E") :level 1 :x3-64 t
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.86 NEL - NEXT LINE")
            (:doc :dec-std-070 :where "Chapter 5, NEL, Levels 1-4, p. 5-64")
            (:doc :dec-vt510-doc :where "NEL—Next Line")
            (:doc :vt100-ug :where "Chapter 3, Control Sequences, NEL – Next Line")
            (:doc :fips-86 :where "Section 5, 5.59 NEL")))

(function :name "RI" :origin :ecma-48 :sequence (:esc "M") :level 1 :x3-64 t
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.104 RI - REVERSE LINE FEED")
            (:doc :dec-std-070 :where "Chapter 5, RI, Levels 1-4, p. 5-36")
            (:doc :vt100-ug :where "Chapter 3, Control Sequences, RI – Reverse Index")
            (:doc :fips-86 :where "Section 5, 5.71 RI")))

(function :name "IND" :origin :ecma-48 :sequence (:esc "D") :level 1 :x3-64 t
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "Annex F, F.8.2 INDEX (IND)")
            (:doc :dec-std-070 :where "Chapter 5, IND, Levels 1-4, p. 5-34")
            (:doc :dec-vt510-doc :where "IND—Index")
            (:doc :vt100-ug :where "Chapter 3, Control Sequences, IND – Index")
            (:doc :fips-86 :where "Section 5, 5.50 IND"))
  :notes "Eliminated from ECMA-48 in the 5th edition (Annex F, F.8.2); defined in X3.64 and earlier ECMA-48 editions, so the origin is ecma-48 as a time slice.")

(function :name "IL" :origin :ecma-48 :sequence (:csi "Pn" #\L) :level 1 :x3-64 t
  :present-on (:dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt220-doc :where "Chapter 4, 4.11 Editing")
            (:doc :ecma-48-5 :where "8.3.67 IL - INSERT LINE")
            (:doc :dec-std-070 :where "Chapter 5, IL, Levels 1x, 2-4, p. 5-146")
            (:doc :dec-vt510-doc :where "IL—Insert Line")
            (:doc :fips-86 :where "Section 5, 5.49 IL")
            (:doc :dec-host-interface-checklist :where "IL, 1st Used VT100")
            (:doc :vt102-ug :where "Chapter 5, Computer Editing"))
  :notes "The checklist says VT100, but the VT100 User Guide has no IL and its VT102 differences appendix lists editing as new; STD 070 gives Level 1 extension. The VT102 UG 5.5.2.21 introduction describes an unchanged cursor; STD 070 and the VT220 RM 4.11 table instead specify column 1. The VT102-specific behaviours follow the latter explicit rule.")

(function :name "DL" :origin :ecma-48 :sequence (:csi "Pn" #\M) :level 1 :x3-64 t
  :present-on (:dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt220-doc :where "Chapter 4, 4.11 Editing")
            (:doc :ecma-48-5 :where "8.3.32 DL - DELETE LINE")
            (:doc :dec-std-070 :where "Chapter 5, DL, Levels 1x, 2-4, p. 5-148")
            (:doc :dec-vt510-doc :where "DL—Delete Line")
            (:doc :fips-86 :where "Section 5, 5.23 DL")
            (:doc :dec-host-interface-checklist :where "DL, 1st Used VT100")
            (:doc :vt102-ug :where "Chapter 5, Computer Editing"))
  :notes "The checklist says VT100; the VT100 User Guide has no DL. Present from the VT102 (STD 070 Level 1 extension). The VT102 UG 5.5.2.21 introduction describes an unchanged cursor; STD 070 and the VT220 RM 4.11 table instead specify column 1. The VT102-specific behaviours follow the latter explicit rule.")

(function :name "DCH" :origin :ecma-48 :sequence (:csi "Pn" #\P) :level 1 :x3-64 t
  :present-on (:dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.26 DCH - DELETE CHARACTER")
            (:doc :dec-std-070 :where "Chapter 5, DCH, Levels 1X, 2-4, p. 5-144")
            (:doc :dec-vt510-doc :where "DCH—Delete Character")
            (:doc :fips-86 :where "Section 5, 5.21 DCH")
            (:doc :vt102-ug :where "Chapter 5, Computer Editing")))

(function :name "ICH" :origin :ecma-48 :sequence (:csi "Pn" #\@) :level 2 :x3-64 t
  :present-on (:dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.64 ICH - INSERT CHARACTER")
            (:doc :dec-std-070 :where "Chapter 5, ICH, Levels 2-4, p. 5-142")
            (:doc :dec-vt510-doc :where "ICH—Insert Character")
            (:doc :fips-86 :where "Section 5, 5.48 ICH")
            (:doc :dec-host-interface-checklist :where "ICH, 1st Used VT102")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.11 Editing"))
  :notes "The checklist says VT102, but the VT102 User Guide documents only IRM for insertion; STD 070 gives Levels 2-4.")

(function :name "ECH" :origin :ecma-48 :sequence (:csi "Pn" #\X) :level 2 :x3-64 t
  :present-on (:dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.38 ECH - ERASE CHARACTER")
            (:doc :dec-std-070 :where "Chapter 5, ECH, Levels 2-4, p. 5-152")
            (:doc :dec-vt510-doc :where "ECH—Erase Character")
            (:doc :fips-86 :where "Section 5, 5.28 ECH")
            (:doc :dec-host-interface-checklist :where "ECH, 1st Used VT100")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.12 Erasing"))
  :notes "The checklist says VT100; neither the VT100 nor the VT102 guide has ECH. STD 070 gives Levels 2-4.")

(function :name "MC" :origin :ecma-48 :sequence (:csi "Ps" #\i) :level 1 :x3-64 t
  :present-on (:dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.82 MC - MEDIA COPY")
            (:doc :dec-std-070 :where "Chapter 7, MC, Levels 1X, 2X, 3X, p. 7-32")
            (:doc :dec-vt510-doc :where "MC—Media Copy")
            (:doc :fips-86 :where "Section 5, 5.57 MC")
            (:doc :vt102-ug :where "Chapter 5, Printing")
            (:doc :dec-host-interface-checklist :where "MC, 1st Used VT220"))
  :notes "Printer port functions; the base VT100 has no printer port. The checklist's VT220 is contradicted by the VT102 guide.")

(function :name "SU" :origin :ecma-48 :sequence (:csi "Pn" #\S) :level 4 :x3-64 t
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.147 SU - SCROLL UP")
            (:doc :dec-std-070 :where "Chapter 5, SU, Levels 3x, 4x (Windowing), p. 5-91")
            (:doc :dec-vt510-doc :where "SU—Pan Down")
            (:doc :fips-86 :where "Section 5, 5.90 SU")
            (:doc :dec-host-interface-checklist :where "SU, 1st Used VT340, VT420"))
  :notes "STD 070 Level 3 windowing extension: the VT330/VT340 have it, the VT320 does not (no page memory), so on the spine it arrives with the VT420.")

(function :name "SD" :origin :ecma-48 :sequence (:csi "Pn" #\T) :level 4 :x3-64 t
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.113 SD - SCROLL DOWN")
            (:doc :dec-std-070 :where "Chapter 5, SD, Levels 3x, 4x (Windowing), p. 5-92")
            (:doc :dec-vt510-doc :where "SD—Pan Up")
            (:doc :fips-86 :where "Section 5, 5.75 SD")
            (:doc :dec-host-interface-checklist :where "SD, 1st Used VT340, VT420"))
  :notes "STD 070 Level 3 windowing extension: the VT330/VT340 have it, the VT320 does not (no page memory), so on the spine it arrives with the VT420.")

(function :name "NP" :origin :ecma-48 :sequence (:csi "Pn" #\U) :level 4 :x3-64 t
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.87 NP - NEXT PAGE")
            (:doc :dec-std-070 :where "Chapter 5, NP, Levels 3x (Windowing), 4, p. 5-77")
            (:doc :dec-vt510-doc :where "NP—Next Page")
            (:doc :fips-86 :where "Section 5, 5.60 NP")
            (:doc :dec-host-interface-checklist :where "NP, 1st Used VT340, VT420"))
  :notes "STD 070 Level 3 windowing extension: the VT330/VT340 have it, the VT320 does not (no page memory), so on the spine it arrives with the VT420.")

(function :name "PP" :origin :ecma-48 :sequence (:csi "Pn" #\V) :level 4 :x3-64 t
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.95 PP - PRECEDING PAGE")
            (:doc :dec-std-070 :where "Chapter 5, PP, Levels 3x (Windowing), 4, p. 5-79")
            (:doc :dec-vt510-doc :where "PP—Preceding Page")
            (:doc :fips-86 :where "Section 5, 5.65 PP")
            (:doc :dec-host-interface-checklist :where "PP, 1st Used VT340, VT420"))
  :notes "STD 070 Level 3 windowing extension: the VT330/VT340 have it, the VT320 does not (no page memory), so on the spine it arrives with the VT420.")

(function :name "PPA" :origin :ecma-48 :sequence (:csi "Pn " #\P) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.96 PPA - PAGE POSITION ABSOLUTE")
            (:doc :dec-std-070 :where "Chapter 5, PPA, Levels 3x (Windowing), 4, p. 5-81")
            (:doc :dec-vt510-doc :where "PPA—Page Position Absolute")
            (:doc :dec-host-interface-checklist :where "PPA, 1st Used VT340, VT420"))
  :notes "STD 070 Level 3 windowing extension present on the VT330/VT340; on the spine it arrives with the VT420.")

(function :name "PPR" :origin :ecma-48 :sequence (:csi "Pn " #\Q) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.98 PPR - PAGE POSITION FORWARD")
            (:doc :dec-std-070 :where "Chapter 5, PPR, Levels 3x (Windowing), 4, p. 5-82")
            (:doc :dec-vt510-doc :where "PPR—Page Position Relative")
            (:doc :dec-host-interface-checklist :where "PPR, 1st Used VT340, VT420"))
  :notes "STD 070 Level 3 windowing extension present on the VT330/VT340; on the spine it arrives with the VT420.")

(function :name "PPB" :origin :ecma-48 :sequence (:csi "Pn " #\R) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.97 PPB - PAGE POSITION BACKWARD")
            (:doc :dec-std-070 :where "Chapter 5, PPB, Levels 3x (Windowing), 4, p. 5-83")
            (:doc :dec-vt510-doc :where "PPB—Page Position Backward")
            (:doc :dec-host-interface-checklist :where "PPB, 1st Used VT340, VT420"))
  :notes "STD 070 Level 3 windowing extension present on the VT330/VT340; on the spine it arrives with the VT420.")

(function :name "CBT" :origin :ecma-48 :sequence (:csi "Pn" #\Z) :level 4 :x3-64 t
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.7 CBT - CURSOR BACKWARD TABULATION")
            (:doc :dec-vt510-doc :where "CBT—Cursor Backward Tabulation")
            (:doc :fips-86 :where "Section 5, 5.3 CBT")
            (:doc :dec-host-interface-checklist :where "CBT, 1st Used VT510"))
  :notes "No STD 070 Levels line; the checklist names the VT510 as first user and the VT510 RM documents it for VT Level 4.")

(function :name "CHA" :origin :ecma-48 :sequence (:csi "Pn" #\G) :level 4 :x3-64 t
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.9 CHA - CURSOR CHARACTER ABSOLUTE")
            (:doc :dec-vt510-doc :where "CHA—Cursor Horizontal Absolute")
            (:doc :fips-86 :where "Section 5, 5.5 CHA")
            (:doc :dec-host-interface-checklist :where "CHA, 1st Used VT510"))
  :notes "No STD 070 Levels line; the checklist names the VT510 as first user and the VT510 RM documents it for VT Level 4.")

(function :name "CHT" :origin :ecma-48 :sequence (:csi "Pn" #\I) :level 4 :x3-64 t
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.10 CHT - CURSOR FORWARD TABULATION")
            (:doc :dec-vt510-doc :where "CHT—Cursor Horizontal Forward Tabulation")
            (:doc :fips-86 :where "Section 5, 5.6 CHT")
            (:doc :dec-host-interface-checklist :where "CHT, 1st Used VT510"))
  :notes "No STD 070 Levels line; the checklist names the VT510 as first user and the VT510 RM documents it for VT Level 4.")

(function :name "CNL" :origin :ecma-48 :sequence (:csi "Pn" #\E) :level 4 :x3-64 t
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.12 CNL - CURSOR NEXT LINE")
            (:doc :dec-vt510-doc :where "CNL—Cursor Next Line")
            (:doc :fips-86 :where "Section 5, 5.7 CNL")
            (:doc :dec-host-interface-checklist :where "CNL, 1st Used VT510"))
  :notes "No STD 070 Levels line; the checklist names the VT510 as first user and the VT510 RM documents it for VT Level 4.")

(function :name "CPL" :origin :ecma-48 :sequence (:csi "Pn" #\F) :level 4 :x3-64 t
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.13 CPL - CURSOR PRECEDING LINE")
            (:doc :dec-vt510-doc :where "CPL—Cursor Previous Line")
            (:doc :fips-86 :where "Section 5, 5.8 CPL")
            (:doc :dec-host-interface-checklist :where "CPL, 1st Used VT510"))
  :notes "No STD 070 Levels line; the checklist names the VT510 as first user and the VT510 RM documents it for VT Level 4.")

(function :name "HPA" :origin :ecma-48 :sequence (:csi "Pn" #\`) :level 4 :x3-64 t
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.57 HPA - CHARACTER POSITION ABSOLUTE")
            (:doc :dec-vt510-doc :where "HPA—Horizontal Position Absolute")
            (:doc :fips-86 :where "Section 5, 5.43 HPA")
            (:doc :dec-host-interface-checklist :where "HPA, 1st Used VT510"))
  :notes "No STD 070 Levels line; the checklist names the VT510 as first user and the VT510 RM documents it for VT Level 4.")

(function :name "HPR" :origin :ecma-48 :sequence (:csi "Pn" #\a) :level 4 :x3-64 t
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.59 HPR - CHARACTER POSITION FORWARD")
            (:doc :dec-vt510-doc :where "HPR—Horizontal Position Relative")
            (:doc :fips-86 :where "Section 5, 5.44 HPR")
            (:doc :dec-host-interface-checklist :where "HPR, 1st Used VT510"))
  :notes "No STD 070 Levels line; the checklist names the VT510 as first user and the VT510 RM documents it for VT Level 4.")

(function :name "VPA" :origin :ecma-48 :sequence (:csi "Pn" #\d) :level 4 :x3-64 t
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.158 VPA - LINE POSITION ABSOLUTE")
            (:doc :dec-vt510-doc :where "VPA—Vertical Line Position Absolute")
            (:doc :fips-86 :where "Section 5, 5.96 VPA")
            (:doc :dec-host-interface-checklist :where "VPA, 1st Used VT510"))
  :notes "No STD 070 Levels line; the checklist names the VT510 as first user and the VT510 RM documents it for VT Level 4.")

(function :name "VPR" :origin :ecma-48 :sequence (:csi "Pn" #\e) :level 4 :x3-64 t
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "8.3.160 VPR - LINE POSITION FORWARD")
            (:doc :dec-vt510-doc :where "VPR—Vertical Position Relative")
            (:doc :fips-86 :where "Section 5, 5.97 VPR")
            (:doc :dec-host-interface-checklist :where "VPR, 1st Used VT510"))
  :notes "No STD 070 Levels line; the checklist names the VT510 as first user and the VT510 RM documents it for VT Level 4.")

(function :name "CCH" :origin :ecma-48 :sequence (:esc "T") :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.8 CCH - CANCEL CHARACTER")
            (:doc :fips-86 :where "Section 5, 5.4 CCH")))

(function :name "CTC" :origin :ecma-48 :sequence (:csi "Ps" #\W) :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.17 CTC - CURSOR TABULATION CONTROL")
            (:doc :fips-86 :where "Section 5, 5.12 CTC")))

(function :name "CVT" :origin :ecma-48 :sequence (:csi "Pn" #\Y) :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.23 CVT - CURSOR LINE TABULATION")
            (:doc :fips-86 :where "Section 5, 5.18 CVT")))

(function :name "DAQ" :origin :ecma-48 :sequence (:csi "Ps" #\o) :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.25 DAQ - DEFINE AREA QUALIFICATION")
            (:doc :fips-86 :where "Section 5, 5.20 DAQ")))

(function :name "DMI" :origin :ecma-48 :sequence (:esc "`") :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.34 DMI - DISABLE MANUAL INPUT")
            (:doc :fips-86 :where "Section 5, 5.24 DMI")))

(function :name "EA" :origin :ecma-48 :sequence (:csi "Ps" #\O) :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.37 EA - ERASE IN AREA")
            (:doc :fips-86 :where "Section 5, 5.26 EA")))

(function :name "EF" :origin :ecma-48 :sequence (:csi "Ps" #\N) :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.40 EF - ERASE IN FIELD")
            (:doc :fips-86 :where "Section 5, 5.30 EF")))

(function :name "EMI" :origin :ecma-48 :sequence (:esc "b") :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.43 EMI - ENABLE MANUAL INPUT")
            (:doc :fips-86 :where "Section 5, 5.32 EMI")))

(function :name "EPA" :origin :ecma-48 :sequence (:esc "W") :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.46 EPA - END OF GUARDED AREA")
            (:doc :fips-86 :where "Section 5, 5.33 EPA")))

(function :name "ESA" :origin :ecma-48 :sequence (:esc "G") :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.47 ESA - END OF SELECTED AREA")
            (:doc :fips-86 :where "Section 5, 5.35 ESA")))

(function :name "FNT" :origin :ecma-48 :sequence (:csi "Ps;Ps " #\D) :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.53 FNT - FONT SELECTION")
            (:doc :fips-86 :where "Section 5, 5.38 FNT")))

(function :name "GSM" :origin :ecma-48 :sequence (:csi "Pn;Pn " #\B) :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.55 GSM - GRAPHIC SIZE MODIFICATION")
            (:doc :fips-86 :where "Section 5, 5.40 GSM")))

(function :name "GSS" :origin :ecma-48 :sequence (:csi "Pn " #\C) :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.56 GSS - GRAPHIC SIZE SELECTION")
            (:doc :fips-86 :where "Section 5, 5.41 GSS")))

(function :name "HTJ" :origin :ecma-48 :sequence (:esc "I") :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.61 HTJ - CHARACTER TABULATION WITH JUSTIFICATION")
            (:doc :fips-86 :where "Section 5, 5.45 HTJ")))

(function :name "INT" :origin :ecma-48 :sequence (:esc "a") :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.68 INT - INTERRUPT")
            (:doc :fips-86 :where "Section 5, 5.51 INT")))

(function :name "JFY" :origin :ecma-48 :sequence (:csi "Ps " #\F) :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.73 JFY - JUSTIFY")
            (:doc :fips-86 :where "Section 5, 5.53 JFY")))

(function :name "MW" :origin :ecma-48 :sequence (:esc "U") :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.83 MW - MESSAGE WAITING")
            (:doc :fips-86 :where "Section 5, 5.58 MW")))

(function :name "PLD" :origin :ecma-48 :sequence (:esc "K") :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.92 PLD - PARTIAL LINE FORWARD")
            (:doc :fips-86 :where "Section 5, 5.62 PLD")))

(function :name "PLU" :origin :ecma-48 :sequence (:esc "L") :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.93 PLU - PARTIAL LINE BACKWARD")
            (:doc :fips-86 :where "Section 5, 5.63 PLU")))

(function :name "PU1" :origin :ecma-48 :sequence (:esc "Q") :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.100 PU1 - PRIVATE USE ONE")
            (:doc :fips-86 :where "Section 5, 5.66 PU1")))

(function :name "PU2" :origin :ecma-48 :sequence (:esc "R") :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.101 PU2 - PRIVATE USE TWO")
            (:doc :fips-86 :where "Section 5, 5.67 PU2")))

(function :name "QUAD" :origin :ecma-48 :sequence (:csi "Ps " #\H) :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.102 QUAD - QUAD")
            (:doc :fips-86 :where "Section 5, 5.69 QUAD")))

(function :name "REP" :origin :ecma-48 :sequence (:csi "Pn" #\b) :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.103 REP - REPEAT")
            (:doc :fips-86 :where "Section 5, 5.70 REP")))

(function :name "SL" :origin :ecma-48 :sequence (:csi "Pn " #\@) :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.121 SL - SCROLL LEFT")
            (:doc :fips-86 :where "Section 5, 5.78 SL")))

(function :name "SR" :origin :ecma-48 :sequence (:csi "Pn " #\A) :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.135 SR - SCROLL RIGHT")
            (:doc :fips-86 :where "Section 5, 5.82 SR")))

(function :name "SPA" :origin :ecma-48 :sequence (:esc "V") :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.129 SPA - START OF GUARDED AREA")
            (:doc :fips-86 :where "Section 5, 5.80 SPA")))

(function :name "SPI" :origin :ecma-48 :sequence (:csi "Pn;Pn " #\G) :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.132 SPI - SPACING INCREMENT")
            (:doc :fips-86 :where "Section 5, 5.81 SPI")))

(function :name "SSA" :origin :ecma-48 :sequence (:esc "F") :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.138 SSA - START OF SELECTED AREA")
            (:doc :fips-86 :where "Section 5, 5.87 SSA")))

(function :name "STS" :origin :ecma-48 :sequence (:esc "S") :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.145 STS - SET TRANSMIT STATE")
            (:doc :fips-86 :where "Section 5, 5.89 STS")))

(function :name "TSS" :origin :ecma-48 :sequence (:csi "Pn " #\E) :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.157 TSS - THIN SPACE SPECIFICATION")
            (:doc :fips-86 :where "Section 5, 5.93 TSS")))

(function :name "VTS" :origin :ecma-48 :sequence (:esc "J") :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.162 VTS - LINE TABULATION SET")
            (:doc :fips-86 :where "Section 5, 5.98 VTS")))

(function :name "SEE" :origin :ecma-48 :sequence (:csi "Ps" #\Q) :x3-64 t :aliases ("SEM")
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.115 SEE - SELECT EDITING EXTENT")
            (:doc :fips-86 :where "Section 5, 5.76 SEM"))
  :notes "X3.64 (FIPS 86) calls it SELECT EDITING EXTENT MODE (SEM); ECMA-48 5th edition names the same CSI Ps Q function SEE.")

(function :name "SCP" :origin :ecma-48 :sequence (:csi "Ps;Ps " #\k)
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "8.3.111 SCP - SELECT CHARACTER PATH"))
  :notes "Used by the Terminal-WG BiDi profile.")

(function :name "GATM" :kind :ansi-mode :number 1 :origin :ecma-48 :sequence (:csi "1" #\h) :level 4 :x3-64 t
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECRQM implementation guideline, p. 5-194")
            (:doc :dec-vt510-doc :where "DECRQM, Table 5-7 ANSI Modes")
            (:doc :dec-vt520-doc :where "Chapter 5, DECRQM, ANSI modes")
            (:doc :ecma-48-5 :where "7.2.7 GATM - GUARDED AREA TRANSFER MODE")
            (:doc :fips-86 :where "Section 5, 5.39 GATM"))
  :notes "Recognised by DECRQM only; permanently reset, not host-settable. Presence records the reportable mode, not implementation of its set-state editing semantics.")

(function :name "KAM" :kind :ansi-mode :number 2 :origin :ecma-48 :sequence (:csi "2" #\h) :level 1 :x3-64 t
  :present-on (:dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "7.2.11 KAM - KEYBOARD ACTION MODE")
            (:doc :fips-86 :where "Section 5, 5.54 KAM")
            (:doc :dec-std-070 :where "Chapter 6, KAM, Levels 1, 2, p. 6-39")
            (:doc :dec-vt510-doc :where "KAM—Keyboard Action Mode")
            (:doc :vt102-ug :where "Chapter 5, Keyboard Action (FDX)")
            (:doc :dec-host-interface-checklist :where "SM/RM 2=KAM, 1st Used VT220")
            (:doc :vt100-ug :where "Chapter 3, Modes, ANSI Specified Modes (permanently set, reset or not applicable)"))
  :notes "The VT100 lists KAM as permanently reset; the VT102 guide documents it (STD 070 Levels 1, 2); the checklist's VT220 is contradicted.")

(function :name "CRM" :kind :ansi-mode :number 3 :origin :ecma-48 :sequence (:csi "3" #\h) :level 4 :x3-64 t
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "7.2.2 CRM - CONTROL REPRESENTATION MODE")
            (:doc :fips-86 :where "Section 5, 5.10 CRM")
            (:doc :dec-vt510-doc :where "CRM—Show Control Character Mode")
            (:doc :dec-host-interface-checklist :where "SM/RM 3=CRM, 1st Used VT510")
            (:doc :vt100-ug :where "Chapter 3, Modes, ANSI Specified Modes (permanently set, reset or not applicable)"))
  :notes "Reset and not settable by the host before the VT510 (the VT100 lists it as permanently reset). VT320 Appendix E Table 2 and STD 070 p. 5-194 allow reporting RESET but host control is unavailable before VT510; :present-on tracks host-settable CRM.")

(function :name "IRM" :kind :ansi-mode :number 4 :origin :ecma-48 :sequence (:csi "4" #\h) :level 1 :x3-64 t
  :present-on (:dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "7.2.10 IRM - INSERTION REPLACEMENT MODE")
            (:doc :fips-86 :where "Section 5, 5.52 IRM")
            (:doc :dec-std-070 :where "Chapter 5, IRM, Levels 1X, 2-4, p. 5-138")
            (:doc :dec-vt510-doc :where "IRM—Insert/Replace Mode")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.22 Inserting and Replacing Characters")
            (:doc :vt100-ug :where "Chapter 3, Modes, ANSI Specified Modes (permanently set, reset or not applicable)"))
  :notes "Permanently reset on the VT100; settable from the VT102 (STD 070 Level 1 extension).")

(function :name "SRTM" :kind :ansi-mode :number 5 :origin :ecma-48 :sequence (:csi "5" #\h) :level 4 :x3-64 t
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECRQM implementation guideline, p. 5-194")
            (:doc :dec-vt510-doc :where "DECRQM, Table 5-7 ANSI Modes")
            (:doc :dec-vt520-doc :where "Chapter 5, DECRQM, ANSI modes")
            (:doc :ecma-48-5 :where "7.2.16 SRTM - STATUS REPORT TRANSFER MODE")
            (:doc :fips-86 :where "Section 5, 5.84 SRTM"))
  :notes "Recognised by DECRQM only; permanently reset, not host-settable. Presence records the reportable mode, not implementation of its set-state editing semantics.")

(function :name "ERM" :kind :ansi-mode :number 6 :origin :ecma-48 :sequence (:csi "6" #\h) :x3-64 t
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "7.2.4 ERM - ERASURE MODE")
            (:doc :fips-86 :where "Section 5, 5.34 ERM")))

(function :name "VEM" :kind :ansi-mode :number 7 :origin :ecma-48 :sequence (:csi "7" #\h) :level 4 :x3-64 t
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECRQM implementation guideline, p. 5-194")
            (:doc :dec-vt510-doc :where "DECRQM, Table 5-7 ANSI Modes")
            (:doc :dec-vt520-doc :where "Chapter 5, DECRQM, ANSI modes")
            (:doc :ecma-48-5 :where "7.2.19 VEM - LINE EDITING MODE")
            (:doc :fips-86 :where "Section 5, 5.95 VEM"))
  :notes "Recognised by DECRQM only; permanently reset, not host-settable. Presence records the reportable mode, not implementation of its set-state editing semantics.")

(function :name "BDSM" :kind :ansi-mode :number 8 :origin :ecma-48 :sequence (:csi "8" #\h)
  :present-on ()
  :sources ((:doc :ecma-48-5 :where "7.2.1 BDSM - BI-DIRECTIONAL SUPPORT MODE")))

(function :name "HEM" :kind :ansi-mode :number 10 :origin :ecma-48 :sequence (:csi "10" #\h) :level 3 :x3-64 t
  :present-on (:dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECRQM implementation guideline, p. 5-194")
            (:doc :dec-vt510-doc :where "DECRQM, Table 5-7 ANSI Modes")
            (:doc :dec-vt520-doc :where "Chapter 5, DECRQM, ANSI modes")
            (:doc :dec-vt320-doc :where "Appendix E, Table 2 ANSI Modes for DECRQM, DECRPM, SM, and RM")
            (:doc :ecma-48-5 :where "7.2.9 HEM - CHARACTER EDITING MODE")
            (:doc :fips-86 :where "Section 5, 5.42 HEM"))
  :notes "Recognised by DECRQM only; permanently reset, not host-settable. Presence records the reportable mode, not implementation of its set-state editing semantics.")

(function :name "PUM" :kind :ansi-mode :number 11 :origin :ecma-48 :sequence (:csi "11" #\h) :level 4 :x3-64 t
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECRQM implementation guideline, p. 5-194")
            (:doc :dec-vt510-doc :where "DECRQM, Table 5-7 ANSI Modes")
            (:doc :dec-vt520-doc :where "Chapter 5, DECRQM, ANSI modes")
            (:doc :ecma-48-5 :where "7.2.13 PUM - POSITIONING UNIT MODE")
            (:doc :fips-86 :where "Section 5, 5.68 PUM"))
  :notes "Recognised by DECRQM only; permanently reset, not host-settable. Presence records the reportable mode, not implementation of its set-state editing semantics.")

(function :name "SRM" :kind :ansi-mode :number 12 :origin :ecma-48 :sequence (:csi "12" #\h) :level 1 :x3-64 t
  :present-on (:dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "7.2.15 SRM - SEND/RECEIVE MODE")
            (:doc :fips-86 :where "Section 5, 5.83 SRM")
            (:doc :dec-std-070 :where "Chapter 5, SRM, Levels 1-4, p. 5-135")
            (:doc :dec-vt510-doc :where "SRM—Local Echo: Send/Receive Mode")
            (:doc :vt102-ug :where "Chapter 5, Local Echo (Keyboard Send-Receive)")
            (:doc :dec-host-interface-checklist :where "SM/RM 12=SRM, 1st Used VT220"))
  :notes "Not in the VT100 guide; documented by the VT102 guide; the checklist says VT220.")

(function :name "FEAM" :kind :ansi-mode :number 13 :origin :ecma-48 :sequence (:csi "13" #\h) :level 4 :x3-64 t
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECRQM implementation guideline, p. 5-194")
            (:doc :dec-vt510-doc :where "DECRQM, Table 5-7 ANSI Modes")
            (:doc :dec-vt520-doc :where "Chapter 5, DECRQM, ANSI modes")
            (:doc :ecma-48-5 :where "7.2.5 FEAM - FORMAT EFFECTOR ACTION MODE")
            (:doc :fips-86 :where "Section 5, 5.36 FEAM"))
  :notes "Recognised by DECRQM only; permanently reset, not host-settable. Presence records the reportable mode, not implementation of its set-state editing semantics.")

(function :name "FETM" :kind :ansi-mode :number 14 :origin :ecma-48 :sequence (:csi "14" #\h) :level 4 :x3-64 t
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECRQM implementation guideline, p. 5-194")
            (:doc :dec-vt510-doc :where "DECRQM, Table 5-7 ANSI Modes")
            (:doc :dec-vt520-doc :where "Chapter 5, DECRQM, ANSI modes")
            (:doc :ecma-48-5 :where "7.2.6 FETM - FORMAT EFFECTOR TRANSFER MODE")
            (:doc :fips-86 :where "Section 5, 5.37 FETM"))
  :notes "Recognised by DECRQM only; permanently reset, not host-settable. Presence records the reportable mode, not implementation of its set-state editing semantics.")

(function :name "MATM" :kind :ansi-mode :number 15 :origin :ecma-48 :sequence (:csi "15" #\h) :level 4 :x3-64 t
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECRQM implementation guideline, p. 5-194")
            (:doc :dec-vt510-doc :where "DECRQM, Table 5-7 ANSI Modes")
            (:doc :dec-vt520-doc :where "Chapter 5, DECRQM, ANSI modes")
            (:doc :ecma-48-5 :where "7.2.12 MATM - MULTIPLE AREA TRANSFER MODE")
            (:doc :fips-86 :where "Section 5, 5.56 MATM"))
  :notes "Recognised by DECRQM only; permanently reset, not host-settable. Presence records the reportable mode, not implementation of its set-state editing semantics.")

(function :name "TTM" :kind :ansi-mode :number 16 :origin :ecma-48 :sequence (:csi "16" #\h) :level 4 :x3-64 t
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECRQM implementation guideline, p. 5-194")
            (:doc :dec-vt510-doc :where "DECRQM, Table 5-7 ANSI Modes")
            (:doc :dec-vt520-doc :where "Chapter 5, DECRQM, ANSI modes")
            (:doc :ecma-48-5 :where "7.2.18 TTM - TRANSFER TERMINATION MODE")
            (:doc :fips-86 :where "Section 5, 5.94 TTM"))
  :notes "Recognised by DECRQM only; permanently reset, not host-settable. Presence records the reportable mode, not implementation of its set-state editing semantics.")

(function :name "SATM" :kind :ansi-mode :number 17 :origin :ecma-48 :sequence (:csi "17" #\h) :level 4 :x3-64 t
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECRQM implementation guideline, p. 5-194")
            (:doc :dec-vt510-doc :where "DECRQM, Table 5-7 ANSI Modes")
            (:doc :dec-vt520-doc :where "Chapter 5, DECRQM, ANSI modes")
            (:doc :ecma-48-5 :where "7.2.14 SATM - SELECTED AREA TRANSFER MODE")
            (:doc :fips-86 :where "Section 5, 5.74 SATM"))
  :notes "Recognised by DECRQM only; permanently reset, not host-settable. Presence records the reportable mode, not implementation of its set-state editing semantics.")

(function :name "TSM" :kind :ansi-mode :number 18 :origin :ecma-48 :sequence (:csi "18" #\h) :level 4 :x3-64 t
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECRQM implementation guideline, p. 5-194")
            (:doc :dec-vt510-doc :where "DECRQM, Table 5-7 ANSI Modes")
            (:doc :dec-vt520-doc :where "Chapter 5, DECRQM, ANSI modes")
            (:doc :ecma-48-5 :where "7.2.17 TSM - TABULATION STOP MODE")
            (:doc :fips-86 :where "Section 5, 5.92 TSM"))
  :notes "Recognised by DECRQM only; permanently reset, not host-settable. Presence records the reportable mode, not implementation of its set-state editing semantics.")

(function :name "EBM" :kind :ansi-mode :number 19 :origin :ecma-48 :sequence (:csi "19" #\h) :level 4 :x3-64 t
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECRQM implementation guideline, p. 5-194")
            (:doc :dec-vt510-doc :where "DECRQM, Table 5-7 ANSI Modes")
            (:doc :dec-vt520-doc :where "Chapter 5, DECRQM, ANSI modes")
            (:doc :ecma-48-5 :where "Annex F, F.5.1 Editing Boundary Mode (EBM)")
            (:doc :fips-86 :where "Section 5, 5.27 EBM")
            (:doc :vt100-ug :where "Chapter 3, Modes, ANSI Specified Modes (permanently set, reset or not applicable)"))
  :notes "Eliminated from ECMA-48 in the 5th edition; part of X3.64. Recognised by DECRQM only; permanently reset, not host-settable. Presence records the reportable mode, not implementation of its set-state editing semantics.")

(function :name "LNM" :kind :ansi-mode :number 20 :origin :ecma-48 :sequence (:csi "20" #\h) :level 1 :x3-64 t
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-48-5 :where "Annex F, F.5.2 LINE FEED/NEW LINE MODE (LF/NL)")
            (:doc :fips-86 :where "Section 5, 5.55 LNM")
            (:doc :dec-std-070 :where "Chapter 5, LNM, Levels 1-4, p. 5-57")
            (:doc :dec-vt510-doc :where "LNM—Line Feed/New Line Mode")
            (:doc :vt100-ug :where "Chapter 3, Control Sequences, LNM – Line Feed/New Line Mode"))
  :notes "Eliminated from ECMA-48 in the 5th edition (Annex F, F.5.2); X3.64 and every DEC terminal keep it. Origin retains the historical ECMA-48 time slice, supported by FIPS 86 5.55, rather than claiming a definition in the fifth edition.")

(function :name "SM" :kind :family :members :ansi-mode :sequence (:csi "Pm" #\h)
  :sources ((:doc :ecma-48-5 :where "8.3.125 SM - SET MODE")
            (:doc :fips-86 :where "Section 5, 5.79 SM")
            (:doc :dec-vt510-doc :where "SM—Set Mode"))
  :notes "Never name SM in :functions or :sequences; name the mode (IRM, LNM, KAM). The validator rejects bare family names.")

(function :name "RM" :kind :family :members :ansi-mode :sequence (:csi "Pm" #\l)
  :sources ((:doc :ecma-48-5 :where "8.3.106 RM - RESET MODE")
            (:doc :fips-86 :where "Section 5, 5.73 RM")
            (:doc :dec-vt510-doc :where "RM—Reset Mode"))
  :notes "Never name RM; name the mode.")

(function :name "DECSET" :kind :family :members :dec-mode :sequence (:csi "?Pm" #\h)
  :sources ((:doc :ctlseqs :where "CSI ? Pm h, DEC Private Mode Set (DECSET)"))
  :notes "xterm's name for SM with a ? parameter. Name the DEC mode (DECAWM, DECOM) instead.")

(function :name "DECRST" :kind :family :members :dec-mode :sequence (:csi "?Pm" #\l)
  :sources ((:doc :ctlseqs :where "CSI ? Pm l, DEC Private Mode Reset (DECRST)"))
  :notes "xterm's name for RM with a ? parameter. Name the DEC mode instead.")

(function :name "LS0" :origin :ecma-35 :sequence (:c0 :si) :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-35-6 :where "9.3.1 SHIFT-IN, SHIFT-OUT, LOCKING-SHIFT TWO, and LOCKING-SHIFT THREE")
            (:doc :ecma-48-5 :where "8.3.75 LS0 - LOCKING-SHIFT ZERO")
            (:doc :dec-std-070 :where "Chapter 3, LS0, Levels 1, 2, 3, p. 3-73")
            (:doc :dec-vt510-doc :where "LS—Locking Shift")
            (:doc :dec-host-interface-checklist :where "LS0, 1st Used VT100"))
  :notes "SI in 7-bit codes. Also ECMA-48 8.3.75.")

(function :name "LS1" :origin :ecma-35 :sequence (:c0 :so) :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-35-6 :where "9.3.1 SHIFT-IN, SHIFT-OUT, LOCKING-SHIFT TWO, and LOCKING-SHIFT THREE")
            (:doc :ecma-48-5 :where "8.3.76 LS1 - LOCKING-SHIFT ONE")
            (:doc :dec-std-070 :where "Chapter 3, LS1, Levels 1, 2, 3, p. 3-74")
            (:doc :dec-vt510-doc :where "LS—Locking Shift")
            (:doc :dec-host-interface-checklist :where "LS1, 1st Used VT100"))
  :notes "SO in 7-bit codes. Also ECMA-48 8.3.76.")

(function :name "LS2" :origin :ecma-35 :sequence (:esc "n") :level 2
  :present-on (:dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-35-6 :where "9.3.1 SHIFT-IN, SHIFT-OUT, LOCKING-SHIFT TWO, and LOCKING-SHIFT THREE")
            (:doc :ecma-48-5 :where "8.3.78 LS2 - LOCKING-SHIFT TWO")
            (:doc :dec-std-070 :where "Chapter 3, LS2, Levels 2, 3, p. 3-75")
            (:doc :dec-vt510-doc :where "LS—Locking Shift")
            (:doc :dec-host-interface-checklist :where "LS2, 1st Used VT220")))

(function :name "LS3" :origin :ecma-35 :sequence (:esc "o") :level 2
  :present-on (:dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-35-6 :where "9.3.1 SHIFT-IN, SHIFT-OUT, LOCKING-SHIFT TWO, and LOCKING-SHIFT THREE")
            (:doc :ecma-48-5 :where "8.3.80 LS3 - LOCKING-SHIFT THREE")
            (:doc :dec-std-070 :where "Chapter 3, LS3, Levels 2, 3, p. 3-76")
            (:doc :dec-vt510-doc :where "LS—Locking Shift")
            (:doc :dec-host-interface-checklist :where "LS3, 1st Used VT220")))

(function :name "LS1R" :origin :ecma-35 :sequence (:esc "~") :level 2
  :present-on (:dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-35-6 :where "9.3.2 LOCKING SHIFT ONE RIGHT, TWO RIGHT, and THREE RIGHT")
            (:doc :ecma-48-5 :where "8.3.77 LS1R - LOCKING-SHIFT ONE RIGHT")
            (:doc :dec-std-070 :where "Chapter 3, LS1R, Levels 2, p. 3-77")
            (:doc :dec-vt510-doc :where "LS—Locking Shift")
            (:doc :dec-host-interface-checklist :where "LS1R, 1st Used VT220")))

(function :name "LS2R" :origin :ecma-35 :sequence (:esc "}") :level 2
  :present-on (:dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-35-6 :where "9.3.2 LOCKING SHIFT ONE RIGHT, TWO RIGHT, and THREE RIGHT")
            (:doc :ecma-48-5 :where "8.3.79 LS2R - LOCKING-SHIFT TWO RIGHT")
            (:doc :dec-std-070 :where "Chapter 3, LS2R, Levels 2, 3, p. 3-78")
            (:doc :dec-vt510-doc :where "LS—Locking Shift")
            (:doc :dec-host-interface-checklist :where "LS2R, 1st Used VT220")))

(function :name "LS3R" :origin :ecma-35 :sequence (:esc "|") :level 2
  :present-on (:dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-35-6 :where "9.3.2 LOCKING SHIFT ONE RIGHT, TWO RIGHT, and THREE RIGHT")
            (:doc :ecma-48-5 :where "8.3.81 LS3R - LOCKING-SHIFT THREE RIGHT")
            (:doc :dec-std-070 :where "Chapter 3, LS3R, Levels 2, 3, p. 3-79")
            (:doc :dec-vt510-doc :where "LS—Locking Shift")
            (:doc :dec-host-interface-checklist :where "LS3R, 1st Used VT220")))

(function :name "SS2" :origin :ecma-35 :sequence (:esc "N") :level 1 :x3-64 t
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-35-6 :where "9.4 Invocation of single graphic characters by means of shift functions")
            (:doc :ecma-48-5 :where "8.3.141 SS2 - SINGLE-SHIFT TWO")
            (:doc :dec-std-070 :where "Chapter 1, 1.6.2 Required Functions, SINGLE SHIFT TWO SS2")
            (:doc :dec-std-070 :where "Chapter 3, SINGLE SHIFT TWO SS2, Levels 1, 2, 3, p. 3-80")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.16 Character Sets and Selection, Single Shift 2 (SS2)")
            (:doc :vt100-tm :where "Appendix A, Single Shift 2 SS2 ESC N, p. A-36")
            (:doc :dec-vt510-doc :where "SS—Single Shifts")
            (:doc :dec-host-interface-checklist :where "SS2, 1st Used VT220"))
  :notes "Also ECMA-48 8.3.141 and X3.64. STD 070 requires it at Level 1 (1.6.2); the VT100 Technical Manual and the VT102 User Guide document ESC N selecting the SET-UP G2 set for one character. The checklist's \"1st Used VT220\" disagrees and is not followed.")

(function :name "SS3" :origin :ecma-35 :sequence (:esc "O") :level 1 :x3-64 t
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-35-6 :where "9.4 Invocation of single graphic characters by means of shift functions")
            (:doc :ecma-48-5 :where "8.3.142 SS3 - SINGLE-SHIFT THREE")
            (:doc :dec-std-070 :where "Chapter 1, 1.6.2 Required Functions, SINGLE SHIFT THREE SS3")
            (:doc :dec-std-070 :where "Chapter 3, SINGLE SHIFT THREE SS3, Levels 1, 2, 3, p. 3-81")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.16 Character Sets and Selection, Single Shift 3 (SS3)")
            (:doc :vt100-tm :where "Appendix A, Single Shift 3 SS3 ESC O, p. A-36")
            (:doc :dec-vt510-doc :where "SS—Single Shifts")
            (:doc :dec-host-interface-checklist :where "SS3, 1st Used VT220"))
  :notes "Also ECMA-48 8.3.142 and X3.64. As SS2: STD 070 Level 1 (1.6.2), documented in the VT100 Technical Manual and the VT102 User Guide; the checklist's \"1st Used VT220\" is not followed.")

(function :name "SCS" :origin :ecma-35 :sequence (:esc "(F") :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :ecma-35-6 :where "14.3 Designation of sets of graphic characters (GnDm and GnDMm)")
            (:doc :dec-std-070 :where "Chapter 5, SCS, Levels 1-4, p. 5-117")
            (:doc :dec-vt510-doc :where "SCS—Select Character Set")
            (:doc :vt100-ug :where "Chapter 3, Control Sequences, SCS – Select Character Set")
            (:doc :dec-host-interface-checklist :where "SCS, 1st Used VT100"))
  :notes "DEC's name for the ECMA-35 designation escape sequences (ESC ( F, ESC ) F; G2/G3 and 96-sets from Level 2). Not ECMA-48 8.3.112 SCS (SET CHARACTER SPACING), which no spine terminal implements.")

(function :name "DECSC" :origin :dec-vt100 :sequence (:esc "7") :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :vt100-ug :where "Chapter 3, Control Sequences, DECSC – Save Cursor (DEC Private)")
            (:doc :dec-std-070 :where "Chapter 5, DECSC, Levels 1-4, p. 5-187")
            (:doc :dec-vt510-doc :where "DECSC—Save Cursor")
            (:doc :dec-host-interface-checklist :where "DECSC, 1st Used VT100")))

(function :name "DECRC" :origin :dec-vt100 :sequence (:esc "8") :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :vt100-ug :where "Chapter 3, Control Sequences, DECRC – Restore Cursor (DEC Private)")
            (:doc :dec-std-070 :where "Chapter 5, DECRC, Levels 1-4, p. 5-189")
            (:doc :dec-vt510-doc :where "DECRC—Restore Cursor")
            (:doc :dec-host-interface-checklist :where "DECRC, 1st Used VT100")))

(function :name "DECSTBM" :origin :dec-vt100 :sequence (:csi "Pt;Pb" #\r) :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :vt100-ug :where "Chapter 3, Control Sequences, DECSTBM – Set Top and Bottom Margins (DEC Private)")
            (:doc :dec-std-070 :where "Chapter 5, DECSTBM, Levels 1-4, p. 5-25")
            (:doc :dec-vt510-doc :where "DECSTBM—Set Top and Bottom Margins")
            (:doc :dec-host-interface-checklist :where "DECSTBM, 1st Used VT100")))

(function :name "DECALN" :origin :dec-vt100 :sequence (:esc "#8") :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :vt100-ug :where "Chapter 3, Control Sequences, DECALN – Screen Alignment Display (DEC Private)")
            (:doc :dec-vt510-doc :where "DECALN—Screen Alignment Pattern")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.19.2 Adjustments (DECALN)")
            (:doc :dec-host-interface-checklist :where "DECALN, 1st Used VT100")))

(function :name "DECDHL" :origin :dec-vt100 :sequence (:esc "#3") :level 1 :aliases ("DECDHLT" "DECDHLB")
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :vt100-ug :where "Chapter 3, Control Sequences, DECDHL – Double Height Line (DEC Private)")
            (:doc :dec-std-070 :where "Chapter 5, DECDHL, Levels 1-4, p. 5-99")
            (:doc :dec-vt510-doc :where "DECDHL—Double-Width, Double-Height Line")
            (:doc :dec-host-interface-checklist :where "DECDHL, 1st Used VT100"))
  :notes "ESC # 3 is the top half and ESC # 4 the bottom half (STD 070 names them DECDHLT and DECDHLB).")

(function :name "DECDWL" :origin :dec-vt100 :sequence (:esc "#6") :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :vt100-ug :where "Chapter 3, Control Sequences, DECDWL – Double-Width Line (DEC Private)")
            (:doc :dec-std-070 :where "Chapter 5, DECDWL, Levels 1-4, p. 5-97")
            (:doc :dec-vt510-doc :where "DECDWL—Double-Width, Single-Height Line")
            (:doc :dec-host-interface-checklist :where "DECDWL, 1st Used VT100")))

(function :name "DECSWL" :origin :dec-vt100 :sequence (:esc "#5") :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :vt100-ug :where "Chapter 3, Control Sequences, DECSWL – Single-width Line (DEC Private)")
            (:doc :dec-std-070 :where "Chapter 5, DECSWL, Levels 1-4, p. 5-96")
            (:doc :dec-vt510-doc :where "DECSWL—Single-Width, Single-Height Line")
            (:doc :dec-host-interface-checklist :where "DECSWL, 1st Used VT100")))

(function :name "DECID" :origin :dec-vt100 :sequence (:esc "Z") :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :vt100-ug :where "Chapter 3, Control Sequences, DECID – Identify Terminal (DEC Private)")
            (:doc :dec-std-070 :where "Chapter 4, Terminal Management, IDENTIFY TERMINAL DECID, Levels 1, 2")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.17.3 Identification (DECID)")
            (:doc :dec-host-interface-checklist :where "DECID, 1st Used VT100"))
  :notes "Kept for compatibility; DEC recommends DA. The VT510 RM has no page for it but answers it.")

(function :name "DECKPAM" :origin :dec-vt100 :sequence (:esc "=") :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :vt100-ug :where "Chapter 3, Control Sequences, DECKPAM – Keypad Application Mode (DEC Private)")
            (:doc :dec-std-070 :where "Chapter 6, DECKPAM, Levels 1,2, p. 6-66")
            (:doc :dec-vt510-doc :where "DECKPAM—Keypad Application Mode")
            (:doc :dec-host-interface-checklist :where "DECKPAM, 1st Used VT100")))

(function :name "DECKPNM" :origin :dec-vt100 :sequence (:esc ">") :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :vt100-ug :where "Chapter 3, Control Sequences, DECKPNM – Keypad Numeric Mode (DEC Private)")
            (:doc :dec-std-070 :where "Chapter 6, DECKPNM, Levels 1,2, p. 6-67")
            (:doc :dec-vt510-doc :where "DECKPNM—Keypad Numeric Mode")
            (:doc :dec-host-interface-checklist :where "DECKPNM, 1st Used VT100")))

(function :name "DECTST" :origin :dec-vt100 :sequence (:csi "4;Ps" #\y) :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :vt100-ug :where "Chapter 3, Control Sequences, DECTST – Invoke Confidence Test")
            (:doc :dec-vt510-doc :where "DECTST—Invoke Confidence Test")
            (:doc :dec-host-interface-checklist :where "DECTST, 1st Used VT100")))

(function :name "DECLL" :origin :dec-vt100 :sequence (:csi "Ps" #\q) :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt510 :dec-vt520)
  :sources ((:doc :vt100-ug :where "Chapter 3, Control Sequences, DECLL – Load LEDS (DEC Private)")
            (:doc :dec-vt510-doc :where "DECLL—Load LEDs")
            (:doc :vt102-ug :where "Appendix E, VT102/VT100 Differences")
            (:doc :dec-host-interface-checklist :where "DECLL, 1st Used VT100"))
  :notes "The VT102 has one programmable indicator instead of four; the VT220, VT320 and VT420 manuals have no DECLL; the VT510 brings it back.")

(function :name "DECREQTPARM" :origin :dec-vt100 :sequence (:csi "Ps" #\x) :level 1
  :present-on (:dec-vt100)
  :sources ((:doc :vt100-ug :where "Chapter 3, Control Sequences, DECREQTPARM – Request Terminal Parameters")
            (:doc :vt102-ug :where "Appendix E, VT102/VT100 Differences"))
  :notes "The VT102 differences appendix drops report parameters (DECREPTPARM); no later DEC manual documents it.")

(function :name "DECREPTPARM" :origin :dec-vt100 :sequence (:csi "Ps;Pp;Pb;Prx;Ptx;Pm;Pc" #\x) :level 1
  :present-on (:dec-vt100)
  :sources ((:doc :vt100-ug :where "Chapter 3, Control Sequences, DECREPTPARM – Report Terminal Parameters")
            (:doc :vt102-ug :where "Appendix E, VT102/VT100 Differences"))
  :notes "The answer to DECREQTPARM; VT100 only.")

(function :name "DECCKM" :kind :dec-mode :number 1 :origin :dec-vt100 :sequence (:csi "?1" #\h) :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :vt100-ug :where "Chapter 3, Control Sequences, DECCKM – Cursor Keys Mode (DEC Private)")
            (:doc :dec-std-070 :where "Chapter 6, DECCKM, Levels 1, 2, p. 6-61")
            (:doc :dec-vt510-doc :where "DECCKM—Cursor Keys Mode")
            (:doc :dec-host-interface-checklist :where "SM/RM DEC Private 1=DECCKM, 1st Used VT100")))

(function :name "DECANM" :kind :dec-mode :number 2 :origin :dec-vt100 :sequence (:csi "?2" #\h) :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :vt100-ug :where "Chapter 3, Control Sequences, DECANM – ANSI/VT52 Mode (DEC Private)")
            (:doc :dec-vt510-doc :where "DECANM—ANSI Mode")
            (:doc :dec-host-interface-checklist :where "SM/RM DEC Private 2=DECANM, 1st Used VT100"))
  :notes "Reset enters VT52 mode; ESC < returns to ANSI mode.")

(function :name "DECCOLM" :kind :dec-mode :number 3 :origin :dec-vt100 :sequence (:csi "?3" #\h) :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :vt100-ug :where "Chapter 3, Control Sequences, DECCOLM – Column Mode (DEC Private)")
            (:doc :dec-std-070 :where "Chapter 5, DECCOLM, Levels 1X,   2X,   3X,   4X, p. 5-71")
            (:doc :dec-vt510-doc :where "DECCOLM—Select 80 or 132 Columns per Page")
            (:doc :dec-host-interface-checklist :where "SM/RM DEC Private 3=DECCOLM, 1st Used VT100")))

(function :name "DECSCLM" :kind :dec-mode :number 4 :origin :dec-vt100 :sequence (:csi "?4" #\h) :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :vt100-ug :where "Chapter 3, Control Sequences, DECSCLM – Scrolling Mode (DEC Private)")
            (:doc :dec-std-070 :where "Chapter 5, DECSCLM, Levels 1-4, p. 5-32")
            (:doc :dec-vt510-doc :where "DECSCLM—Scrolling Mode")
            (:doc :dec-host-interface-checklist :where "SM/RM DEC Private 4=DECSCLM, 1st Used VT100")))

(function :name "DECSCNM" :kind :dec-mode :number 5 :origin :dec-vt100 :sequence (:csi "?5" #\h) :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :vt100-ug :where "Chapter 3, Control Sequences, DECSCNM – Screen Mode (DEC Private)")
            (:doc :dec-std-070 :where "Chapter 5, DECSCNM, Levels 1-4, p. 5-94")
            (:doc :dec-vt510-doc :where "DECSCNM—Screen Mode: Light or Dark Screen")
            (:doc :dec-host-interface-checklist :where "SM/RM DEC Private 5=DECSCNM, 1st Used VT100")))

(function :name "DECOM" :kind :dec-mode :number 6 :origin :dec-vt100 :sequence (:csi "?6" #\h) :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :vt100-ug :where "Chapter 3, Control Sequences, DECOM – Origin Mode (DEC Private)")
            (:doc :dec-std-070 :where "Chapter 5, DECOM, Levels 1-4, p. 5-31")
            (:doc :dec-vt510-doc :where "DECOM—Origin Mode")
            (:doc :dec-host-interface-checklist :where "SM/RM DEC Private 6=DECOM, 1st Used VT100")))

(function :name "DECAWM" :kind :dec-mode :number 7 :origin :dec-vt100 :sequence (:csi "?7" #\h) :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :vt100-ug :where "Chapter 3, Control Sequences, DECAWM – Autowrap Mode (DEC Private)")
            (:doc :dec-vt510-doc :where "DECAWM—Autowrap Mode")
            (:doc :dec-host-interface-checklist :where "SM/RM DEC Private 7=DECAWM, 1st Used VT100")))

(function :name "DECARM" :kind :dec-mode :number 8 :origin :dec-vt100 :sequence (:csi "?8" #\h) :level 1
  :present-on (:dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :vt100-ug :where "Chapter 3, Control Sequences, DECARM – Auto Repeat Mode (DEC Private)")
            (:doc :dec-std-070 :where "Chapter 6, DECARM, Levels 1, 2, p. 6-41")
            (:doc :dec-vt510-doc :where "DECARM—Autorepeat Mode")
            (:doc :dec-host-interface-checklist :where "SM/RM DEC Private 8=DECARM, 1st Used VT100")))

(function :name "DECINLM" :kind :dec-mode :number 9 :origin :dec-vt100 :sequence (:csi "?9" #\h) :level 1
  :present-on (:dec-vt100)
  :sources ((:doc :vt100-ug :where "Chapter 3, Control Sequences, DECINLM – Interlace Mode (DEC Private)")
            (:doc :vt102-ug :where "Appendix E, VT102/VT100 Differences"))
  :notes "The VT102 has no interlace feature; VT100 only.")

(function :name "DECPFF" :kind :dec-mode :number 18 :origin :dec-vt102 :sequence (:csi "?18" #\h) :level 1
  :present-on (:dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 7, DECPFF, Levels 1X, 2X, 3X, p. 7-37")
            (:doc :dec-vt510-doc :where "DECPFF—Print Form Feed Mode")
            (:doc :vt102-ug :where "Chapter 5, Print Termination Character")
            (:doc :dec-host-interface-checklist :where "SM/RM DEC Private 18=DECPFF, 1st Used VT220"))
  :notes "The VT102 guide documents it; the checklist's VT220 is contradicted.")

(function :name "DECPEX" :kind :dec-mode :number 19 :origin :dec-vt102 :sequence (:csi "?19" #\h) :level 1
  :present-on (:dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 7, DECPEX, Levels 1X, 2X, 3X, p. 7-38")
            (:doc :dec-vt510-doc :where "DECPEX—Printer Extent Mode")
            (:doc :vt102-ug :where "Chapter 5, Printer Extent")
            (:doc :dec-host-interface-checklist :where "SM/RM DEC Private 19=DECPEX, 1st Used VT220"))
  :notes "The VT102 guide documents it; the checklist's VT220 is contradicted.")

(function :name "DECTCEM" :kind :dec-mode :number 25 :origin :dec-vt220 :sequence (:csi "?25" #\h) :level 2
  :present-on (:dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECTCEM, Levels 2-4, p. 5-21")
            (:doc :dec-vt510-doc :where "DECTCEM—Text Cursor Enable Mode")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.6.7 Text Cursor Enable Mode (DECTCEM)")
            (:doc :dec-host-interface-checklist :where "SM/RM DEC Private 25=DECTCEM, 1st Used VT220")))

(function :name "DECNRCM" :kind :dec-mode :number 42 :origin :dec-vt220 :sequence (:csi "?42" #\h) :level 2
  :present-on (:dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECNRCM, Levels 1x, 2x, 3x, 4x (NRCS Extension), p. 5-126")
            (:doc :dec-vt510-doc :where "DECNRCM—National Replacement Character Set Mode")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.6.19 Character Set Mode (DECNRCM)")
            (:doc :dec-host-interface-checklist :where "SM/RM DEC Private 42=DECNRCM, 1st Used VT220"))
  :notes "STD 070 calls it a Level 1 extension (NRCS), but neither VT100 guide has it; on the spine it arrives with the VT220.")

(function :name "DECNKM" :kind :dec-mode :number 66 :origin :dec-vt320 :sequence (:csi "?66" #\h) :level 3
  :present-on (:dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 6, DECNKM, Levels 2x, 3, p. 6-68")
            (:doc :dec-vt510-doc :where "DECNKM—Numeric Keypad Mode")
            (:doc :dec-host-interface-checklist :where "SM/RM DEC Private 66=DECNKM, 1st Used VT320")))

(function :name "DECBKM" :kind :dec-mode :number 67 :origin :dec-vt420 :sequence (:csi "?67" #\h) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECBKM—Backarrow Key Mode")
            (:doc :dec-host-interface-checklist :where "SM/RM DEC Private 67=DECBKM, 1st Used VT340, VT420")))

(function :name "DECKBUM" :kind :dec-mode :number 68 :origin :dec-vt320 :sequence (:csi "?68" #\h) :level 3
  :present-on (:dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 6, DECKBUM, Levels 2x, 3, p. 6-57")
            (:doc :dec-vt510-doc :where "DECKBUM—Typewriter or Data Processing Keys")
            (:doc :dec-host-interface-checklist :where "SM/RM DEC Private 68=DECKBUM, 1st Used VT320")))

(function :name "DECLRMM" :kind :dec-mode :number 69 :origin :dec-vt420 :sequence (:csi "?69" #\h) :level 4 :aliases ("DECVSSM")
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECLRMM, Levels 4x (Horizontal Scrolling), p. 5-29")
            (:doc :dec-vt510-doc :where "DECLRMM—Left Right Margin Mode")
            (:doc :dec-host-interface-checklist :where "SM/RM DEC Private 69=DECLRMM, 1st Used VT340, VT420"))
  :notes "The VT420 RM and the checklist call mode 69 DECVSSM (vertical split screen); STD 070 and the VT510 RM call it DECLRMM.")

(function :name "DECXRLM" :kind :dec-mode :number 73 :origin :dec-vt420 :sequence (:csi "?73" #\h) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECXRLM—Transmit Rate Limiting")
            (:doc :dec-host-interface-checklist :where "SM/RM DEC Private 73=DECXRLM, 1st Used VT420"))
  :notes "Also on the VT330/VT340 per their text programming manual.")

(function :name "DECKPM" :kind :dec-mode :number 81 :origin :dec-vt420 :sequence (:csi "?81" #\h) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECKPM—Key Position Mode")
            (:doc :dec-host-interface-checklist :where "SM/RM DEC Private 81=DECKPM, 1st Used VT420")))

(function :name "DECHCCM" :kind :dec-mode :number 60 :origin :dec-vt420 :sequence (:csi "?60" #\h) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECHCCM, Levels 3x, 4x (Windowing), p. 5-85")
            (:doc :dec-vt510-doc :where "DECVCCM—Vertical Cursor-Coupling Mode")
            (:doc :dec-host-interface-checklist :where "SM/RM DEC Private 60=DECHCCM, 1st Used VT340, VT420"))
  :notes "STD 070 Level 3 windowing extension present on the VT330/VT340; on the spine it arrives with the VT420. The VT510 RM documents it under the cursor-coupling pages.")

(function :name "DECVCCM" :kind :dec-mode :number 61 :origin :dec-vt420 :sequence (:csi "?61" #\h) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECVCCM, Levels 3x, 4x (Windowing), p. 5-86")
            (:doc :dec-vt510-doc :where "DECVCCM—Vertical Cursor-Coupling Mode")
            (:doc :dec-host-interface-checklist :where "SM/RM DEC Private 61=DECVCCM, 1st Used VT340, VT420")))

(function :name "DECPCCM" :kind :dec-mode :number 64 :origin :dec-vt420 :sequence (:csi "?64" #\h) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECPCCM, Levels 3x, 4x (Windowing), p. 5-87")
            (:doc :dec-vt510-doc :where "DECPCCM—Page Cursor-Coupling Mode")
            (:doc :dec-host-interface-checklist :where "SM/RM DEC Private 64=DECPCCM, 1st Used VT340, VT420")))

(function :name "DECNCSM" :kind :dec-mode :number 95 :origin :dec-vt510 :sequence (:csi "?95" #\h) :level 4
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECNCSM—Set/Reset No Clearing Screen On Column Change")
            (:doc :dec-host-interface-checklist :where "SM/RM DEC Private 95=DECNCSM, 1st Used VT510")))

(function :name "DECARSM" :kind :dec-mode :number 98 :origin :dec-vt510 :sequence (:csi "?98" #\h) :level 4
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECARSM—Set/Reset Auto Resize Mode")
            (:doc :dec-host-interface-checklist :where "SM/RM DEC Private 98=DECARSM, 1st Used VT510"))
  :notes "The checklist says DECterm and VT420 first used it; the VT420 RM has no DECARSM, so on the spine it is the VT510's.")

(function :name "DECRLM" :kind :dec-mode :number 34 :origin :dec-vt510 :sequence (:csi "?34" #\h) :level 4
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECRLM—Cursor Right to Left Mode")
            (:doc :dec-host-interface-checklist :where "SM/RM DEC Private 34=DECRLM, 1st Used VT510")))

(function :name "DECCRTSM" :kind :dec-mode :number 97 :origin :dec-vt510 :sequence (:csi "?97" #\h) :level 4
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECCRTSM—Set/Reset CRT Save Mode")))

(function :name "DECMCM" :kind :dec-mode :number 99 :origin :dec-vt510 :sequence (:csi "?99" #\h) :level 4
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECMCM—Set/Reset Modem Control Mode")
            (:doc :dec-host-interface-checklist :where "SM/RM DEC Private 99=DECMCM, 1st Used VT510")))

(function :name "DECAAM" :kind :dec-mode :number 100 :origin :dec-vt510 :sequence (:csi "?100" #\h) :level 4
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECAAM—Set/Reset Auto Answerback Mode")
            (:doc :dec-host-interface-checklist :where "SM/RM DEC Private 100=DECAAM, 1st Used VT510")))

(function :name "DECNULM" :kind :dec-mode :number 102 :origin :dec-vt510 :sequence (:csi "?102" #\h) :level 4
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECNULM—Set/Reset Ignoring Null Mode")
            (:doc :dec-host-interface-checklist :where "SM/RM DEC Private 102=DECNULM, 1st Used VT510")))

(function :name "DECHDPXM" :kind :dec-mode :number 103 :origin :dec-vt510 :sequence (:csi "?103" #\h) :level 4
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECHDPXM—Set/Reset Half-Duplex Mode")
            (:doc :dec-host-interface-checklist :where "SM/RM DEC Private 103=DECHDPXM, 1st Used VT510")))

(function :name "DECESKM" :kind :dec-mode :number 104 :origin :dec-vt510 :sequence (:csi "?104" #\h) :level 4
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECESKM—Enable Secondary Keyboard Language Mode")
            (:doc :dec-host-interface-checklist :where "SM/RM DEC Private 104=DECESKM, 1st Used VT510")))

(function :name "DECOSCNM" :kind :dec-mode :number 106 :origin :dec-vt520 :sequence (:csi "?106" #\h) :level 5
  :present-on (:dec-vt520)
  :sources ((:doc :dec-vt520-doc :where "Chapter 5, DECOSCNM—Set/Reset Overscan Mode (VT520 only), p. 5-77"))
  :notes "The checklist says VT510, but the VT520 RM marks it VT520 only and the VT510 RM's DECOSCNM page repeats DECOM.")

(function :name "DECSCL" :origin :dec-vt220 :sequence (:csi "Pl;Pc\"" #\p) :level 2
  :present-on (:dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 4, Terminal Management, SELECT CONFORMANCE LEVEL DECSCL, Levels 1x, 2, 3, 4")
            (:doc :dec-vt510-doc :where "DECSCL—Select Conformance Level")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.3 Compatibility Level (DECSCL)")
            (:doc :dec-host-interface-checklist :where "DECSCL, 1st Used VT220"))
  :notes "Reset semantics are disputed: the VT510 RM calls this a hard reset, unlike the VT220 compatibility-level description; behaviours assert only the undisputed level selection.")

(function :name "DECSTR" :origin :dec-vt220 :sequence (:csi "!" #\p) :level 2
  :present-on (:dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 4, Terminal Management, SOFT TERMINAL RESET DECSTR, Levels 2, 3, 4")
            (:doc :dec-vt510-doc :where "DECSTR—Soft Terminal Reset")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.18.1 Soft Terminal Reset (DECSTR)")
            (:doc :dec-host-interface-checklist :where "DECSTR, 1st Used VT220")))

(function :name "DECSCA" :origin :dec-vt220 :sequence (:csi "Ps\"" #\q) :level 2
  :present-on (:dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECSCA, Levels 2x, 3x, 4x (Selective Erase), p. 5-166")
            (:doc :dec-vt510-doc :where "DECSCA—Select Character Protection Attribute")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.9.2 Select Character Attributes (DECSCA)")
            (:doc :dec-host-interface-checklist :where "DECSCA, 1st Used VT220")))

(function :name "DECSED" :origin :dec-vt220 :sequence (:csi "?Ps" #\J) :level 2
  :present-on (:dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECSED, Levels 2x, 3x, 4x (Selective Erase), p. 5-162")
            (:doc :dec-vt510-doc :where "DECSED—Selective Erase in Display")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.12 Erasing")
            (:doc :dec-host-interface-checklist :where "DECSED, 1st Used VT220"))
  :notes "DEC private, not ECMA-48: never on an ecma-48 edge.")

(function :name "DECSEL" :origin :dec-vt220 :sequence (:csi "?Ps" #\K) :level 2
  :present-on (:dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECSEL, Levels 2x, 3x, 4x (Selective Erase), p. 5-159")
            (:doc :dec-vt510-doc :where "DECSEL—Selective Erase in Line")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.12 Erasing")
            (:doc :dec-host-interface-checklist :where "DECSEL, 1st Used VT220"))
  :notes "DEC private, not ECMA-48: never on an ecma-48 edge.")

(function :name "DA2" :origin :dec-vt220 :sequence (:csi ">Ps" #\c) :level 2
  :present-on (:dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt520-doc :where "Chapter 5, DA2, Secondary Device Attributes")
            (:doc :dec-vt510-doc :where "DA2—Secondary Device Attributes")
            (:doc :dec-std-070 :where "Chapter 4, Terminal Management, DEVICE ATTRIBUTES (Secondary) DA2, Levels 1X, 2, 3, 4")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.17.1.2 Secondary DA")
            (:doc :dec-host-interface-checklist :where "DA2, 1st Used VT220"))
  :notes "STD 070 lists Levels 1x-4, but a VT100 answers CSI > c with its primary DA reply (see m0-design, M1b terminal-simulator). The VT510 RM DA2 reports Pp 61; the VT520 RM DA2 reports 64 for VT520 and 65 for VT525.")

(function :name "DA3" :origin :dec-vt420 :sequence (:csi "=Ps" #\c) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DA3—Tertiary Device Attributes")
            (:doc :dec-vt420-doc :where "Tertiary DA (VT400 Mode Only), p. 233"))
  :notes "Reports the terminal unit ID set by DECSTUI; companion to DECRPTUI.")

(function :name "S7C1T" :origin :dec-vt220 :sequence (:esc " F") :level 2
  :present-on (:dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 3, S7C1T, Levels 2, 3, p. 3-71")
            (:doc :dec-vt510-doc :where "S7C1T—Send C1 Control Character to the Host")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.5.1 Select 7-Bit C1 Control Transmission (S7C1T)")
            (:doc :ecma-35-6 :where "15.2 Announcement of code structure facilities (ACS), final 04/06")
            (:doc :dec-host-interface-checklist :where "S7C1T, 1st Used VT220"))
  :notes "DEC reuses the ECMA-35 announcer ESC SP F to select how replies carry C1 controls; ECMA-35 gives the sequence a different (announcing) meaning, so the function is DEC's. The VT220 RM prints crossed final-byte columns for S7C1T/S8C1T; the sequence follows STD 070, cited first.")

(function :name "S8C1T" :origin :dec-vt220 :sequence (:esc " G") :level 2
  :present-on (:dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 3, S8C1T, Levels 2, 3, p. 3-72")
            (:doc :dec-vt510-doc :where "S8C1T—Send C1 Control Character to the Host")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.5.2 Select 8-Bit C1 Control Transmission (S8C1T)")
            (:doc :ecma-35-6 :where "15.2 Announcement of code structure facilities (ACS), final 04/07")
            (:doc :dec-host-interface-checklist :where "S8C1T, 1st Used VT220"))
  :notes "As S7C1T: the ECMA-35 announcer ESC SP G given a DEC meaning. The VT220 RM prints crossed final-byte columns for S7C1T/S8C1T; the sequence follows STD 070, cited first.")

(function :name "DECUDK" :origin :dec-vt220 :sequence (:dcs "Pc;Pl|Ky/St") :level 2
  :present-on (:dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 11, DECUDK, Levels 2X, p. 11-6")
            (:doc :dec-vt510-doc :where "DECUDK—User Defined Keys")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.15 User Defined Keys (DECUDK)")
            (:doc :dec-host-interface-checklist :where "DECUDK, 1st Used VT220")))

(function :name "DECDLD" :origin :dec-vt220 :sequence (:dcs "Pfn;Pcn;Pe;Pcmw;Pw;Pt;Pcmh;Pcss{Dscs Sxbp1;Sxbp2;...") :level 2
  :present-on (:dec-vt220 :dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECDLD—Dynamically Redefinable Character Sets")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.16 Down-Line-Loadable Character Set")
            (:doc :dec-host-interface-checklist :where "DECDLD, 1st Used VT220")))

(function :name "DECRQM" :origin :dec-vt320 :sequence (:csi "Pa$" #\p) :level 3
  :present-on (:dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECRQM, Levels 2x (TSI), 3-4, p. 5-193")
            (:doc :dec-vt510-doc :where "DECRQM—Request Mode - Host To Terminal")
            (:doc :dec-host-interface-checklist :where "DECRQM, 1st Used VT320"))
  :notes "STD 070 Level 2 TSI extension; the VT220 RM has no DECRQM, so on the spine it is Level 3. The ?Pd form asks about DEC modes.")

(function :name "DECRPM" :origin :dec-vt320 :sequence (:csi "Pa;Ps$" #\y) :level 3
  :present-on (:dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECRPM, Levels 2x (TSI), 3-4, p. 5-195")
            (:doc :dec-vt510-doc :where "DECRPM—Report Mode - Terminal To Host")
            (:doc :dec-host-interface-checklist :where "DECRPM, 1st Used VT320")))

(function :name "DECRQSS" :origin :dec-vt320 :sequence (:dcs "$qD...D") :level 3
  :present-on (:dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECRQSS, Levels 2x (TSI), 3-4, p. 5-196")
            (:doc :dec-vt510-doc :where "DECRQSS—Request Selection or Setting")
            (:doc :dec-host-interface-checklist :where "DECRQSS, 1st Used VT320")))

(function :name "DECRPSS" :origin :dec-vt320 :sequence (:dcs "Ps$rD...D") :level 3
  :present-on (:dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECRPSS, Levels 2x (TSI), 3-4, p. 5-197")
            (:doc :dec-vt510-doc :where "DECRPSS—Report Selection or Setting")
            (:doc :dec-host-interface-checklist :where "DECRPSS, 1st Used VT320"))
  :notes "The validity digit is disputed: the manuals say 0 means valid, VT420 hardware (per vttest) and xterm send 1.")

(function :name "DECRQPSR" :origin :dec-vt320 :sequence (:csi "Ps$" #\w) :level 3
  :present-on (:dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECRQPSR, Levels 2x (TSI), 3-4, p. 5-198")
            (:doc :dec-vt510-doc :where "DECRQPSR—Request Presentation State Report")
            (:doc :dec-host-interface-checklist :where "DECRQPSR, 1st Used VT320")))

(function :name "DECCIR" :origin :dec-vt320 :sequence (:dcs "1$uD...D") :level 3
  :present-on (:dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECCIR, Levels 2x (TSI), 3-4, p. 5-200")
            (:doc :dec-vt510-doc :where "DECCIR—Cursor Information Report (Terminal to Host)")
            (:doc :dec-host-interface-checklist :where "DECCIR, 1st Used VT320")))

(function :name "DECTABSR" :origin :dec-vt320 :sequence (:dcs "2$uD...D") :level 3
  :present-on (:dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECTABSR, Levels 2x (TSI), 3-4, p. 5-204")
            (:doc :dec-vt510-doc :where "DECTABSR—Tab Stop Report")
            (:doc :dec-host-interface-checklist :where "DECTABSR, 1st Used VT320")))

(function :name "DECRSPS" :origin :dec-vt320 :sequence (:dcs "Ps$tD...D") :level 3
  :present-on (:dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECRSPS, Levels 2x (TSI), 3-4, p. 5-205")
            (:doc :dec-vt510-doc :where "DECRSPS—Restore Presentation State")
            (:doc :dec-host-interface-checklist :where "DECRSPS, 1st Used VT320")))

(function :name "DECRQTSR" :origin :dec-vt320 :sequence (:csi "Ps$" #\u) :level 3
  :present-on (:dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECRQTSR, Levels 2x (TSI), 3-4, p. 5-206")
            (:doc :dec-vt510-doc :where "DECRQTSR—Request Terminal State Report")
            (:doc :dec-host-interface-checklist :where "DECRQTSR, 1st Used VT320")))

(function :name "DECTSR" :origin :dec-vt320 :sequence (:dcs "1$sD...D") :level 3
  :present-on (:dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECTSR, Levels 2x (TSI) , 3-4, p. 5-207")
            (:doc :dec-vt510-doc :where "DECTSR—Terminal State Report—Terminal to Host")
            (:doc :dec-host-interface-checklist :where "DECTSR, 1st Used VT320")))

(function :name "DECRSTS" :origin :dec-vt320 :sequence (:dcs "1$pD...D") :level 3
  :present-on (:dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECRSTS, Levels 2x (TSI), 3-4, p. 5-208")
            (:doc :dec-vt510-doc :where "DECRSTS—Restore Terminal State")
            (:doc :dec-host-interface-checklist :where "DECRSTS, 1st Used VT320")))

(function :name "DECSASD" :origin :dec-vt320 :sequence (:csi "Ps$" #\}) :level 3
  :present-on (:dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 14, DECSASD, Levels 2x, 3, 4, p. 14-11")
            (:doc :dec-vt510-doc :where "DECSASD—Select Active Status Display")
            (:doc :dec-host-interface-checklist :where "DECSASD, 1st Used VT340, VT320")))

(function :name "DECSSDT" :origin :dec-vt320 :sequence (:csi "Ps$" #\~) :level 3
  :present-on (:dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 14, DECSSDT, Levels 2x, 3, 4, p. 14-12")
            (:doc :dec-vt510-doc :where "DECSSDT—Select Status Display (Line) Type")
            (:doc :dec-host-interface-checklist :where "DECSSDT, 1st Used VT340, VT320")))

(function :name "DECAUPSS" :origin :dec-vt320 :sequence (:dcs "Ps!uDscs") :level 3
  :present-on (:dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECAUPSS, Levels 2x (a-bit Interface Architecture), 3-4, p. 5-123")
            (:doc :dec-vt510-doc :where "DECAUPSS—Assigning User-Preferred Supplemental Sets")
            (:doc :dec-host-interface-checklist :where "DECAUPSS, 1st Used VT320")))

(function :name "DECRQUPSS" :origin :dec-vt320 :sequence (:csi "&" #\u) :level 3
  :present-on (:dec-vt320 :dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECRQUPSS, Levels 2x (a-bit Interface Architecture), 3-4, p. 5-125")
            (:doc :dec-vt510-doc :where "DECRQUPSS—User-Preferred Supplemental Set")
            (:doc :dec-host-interface-checklist :where "DECRQUPSS, 1st Used VT320")))

(function :name "DECSCPP" :origin :dec-vt420 :sequence (:csi "Pn$" #\|) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECSCPP, Levels 3X (Windowing), 4, p. 5-73")
            (:doc :dec-vt510-doc :where "DECSCPP—Select 80 or 132 Columns per Page")
            (:doc :dec-host-interface-checklist :where "DECSCPP, 1st Used VT340, VT420"))
  :notes "STD 070 Level 3 windowing extension present on the VT330/VT340; on the spine it arrives with the VT420.")

(function :name "DECSLPP" :origin :dec-vt420 :sequence (:csi "Pn" #\t) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECSLPP, Levels 3X (Windowing), 4, p. 5-75")
            (:doc :dec-vt510-doc :where "DECSLPP—Set Lines Per Page")
            (:doc :dec-host-interface-checklist :where "DECSLPP, 1st Used VT340, VT420"))
  :notes "Shares CSI Ps t with xterm's window operations (XTWINOPS), which xterm separates by Ps >= 24.")

(function :name "DECXCPR" :origin :dec-vt420 :sequence (:csi "?6" #\n) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECXCPR, Levels 3x (Windowing), 4, p. 5-55")
            (:doc :dec-vt510-doc :where "DECXCPR—Extended Cursor Position")
            (:doc :dec-host-interface-checklist :where "DECXCPR, 1st Used VT340, VT420")))

(function :name "DECRQDE" :origin :dec-vt420 :sequence (:csi "\"" #\v) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECRQDE, Levels 3x, 4x (Windowing), p. 5-88")
            (:doc :dec-vt510-doc :where "DECRQDE—Request Displayed Extent")
            (:doc :dec-host-interface-checklist :where "DECRQDE, 1st Used VT340, VT420")))

(function :name "DECSNLS" :origin :dec-vt420 :sequence (:csi "Pn*" #\|) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECSNLS, Levels Documented Exception (Windowing), p. 5-89")
            (:doc :dec-vt510-doc :where "DECSNLS—Set Lines Per Screen")
            (:doc :dec-host-interface-checklist :where "DECSNLS, 1st Used VT420")))

(function :name "DECSLRM" :origin :dec-vt420 :sequence (:csi "Pl;Pr" #\s) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECSLRM, Levels 4x (Horizontal Scrolling), p. 5-27")
            (:doc :dec-vt510-doc :where "DECSLRM—Set Left and Right Margins")
            (:doc :dec-host-interface-checklist :where "DECSLRM, 1st Used VT420"))
  :notes "Only while DECLRMM is set; otherwise CSI s is SCOSC on the VT510 and xterm.")

(function :name "DECFI" :origin :dec-vt420 :sequence (:esc "9") :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECFI, Levels 4x (Horizontal Scrolling), p. 5-37")
            (:doc :dec-vt510-doc :where "DECFI—Forward Index")
            (:doc :dec-host-interface-checklist :where "DECFI, 1st Used VT420")))

(function :name "DECBI" :origin :dec-vt420 :sequence (:esc "6") :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECBI, Levels 4x (Horizontal Scrolling), p. 5-39")
            (:doc :dec-vt510-doc :where "DECBI—Back Index")
            (:doc :dec-host-interface-checklist :where "DECBI, 1st Used VT420")))

(function :name "DECIC" :origin :dec-vt420 :sequence (:csi "Pn'" #\}) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECIC, Levels 4x (Horizontal Scrolling), p. 5-150")
            (:doc :dec-vt510-doc :where "DECIC—Insert Column")
            (:doc :dec-host-interface-checklist :where "DECIC, 1st Used VT420")))

(function :name "DECDC" :origin :dec-vt420 :sequence (:csi "Pn'" #\~) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECDC, Levels 4x (Horizontal Scrolling), p. 5-151")
            (:doc :dec-vt510-doc :where "DECDC—Delete Column")
            (:doc :dec-host-interface-checklist :where "DECDC, 1st Used VT420")))

(function :name "DECCRA" :origin :dec-vt420 :sequence (:csi "Pts;Pls;Pbs;Prs;Pps;Ptd;Pld;Ppd$" #\v) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECCRA, Levels 4, p. 5-169")
            (:doc :dec-vt510-doc :where "DECCRA—Copy Rectangular Area")
            (:doc :dec-host-interface-checklist :where "DECCRA, 1st Used VT420")))

(function :name "DECFRA" :origin :dec-vt420 :sequence (:csi "Pch;Pt;Pl;Pb;Pr$" #\x) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECFRA, Levels 4, p. 5-170")
            (:doc :dec-vt510-doc :where "DECFRA—Fill Rectangular Area")
            (:doc :dec-host-interface-checklist :where "DECFRA, 1st Used VT420")))

(function :name "DECERA" :origin :dec-vt420 :sequence (:csi "Pt;Pl;Pb;Pr$" #\z) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECERA, Levels 4, p. 5-171")
            (:doc :dec-vt510-doc :where "DECERA—Erase Rectangular Area")
            (:doc :dec-host-interface-checklist :where "DECERA, 1st Used VT420")))

(function :name "DECSERA" :origin :dec-vt420 :sequence (:csi "Pt;Pl;Pb;Pr$" #\{) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECSERA, Levels 4, p. 5-172")
            (:doc :dec-vt510-doc :where "DECSERA—Selective Erase Rectangular Area")
            (:doc :dec-host-interface-checklist :where "DECSERA, 1st Used VT420")))

(function :name "DECCARA" :origin :dec-vt420 :sequence (:csi "Pt;Pl;Pb;Pr;Ps$" #\r) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECCARA, Levels 4, p. 5-173")
            (:doc :dec-vt510-doc :where "DECCARA—Change Attributes in Rectangular Area")
            (:doc :dec-host-interface-checklist :where "DECCARA, 1st Used VT420")))

(function :name "DECRARA" :origin :dec-vt420 :sequence (:csi "Pt;Pl;Pb;Pr;Ps$" #\t) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECRARA, Levels 4, p. 5-175")
            (:doc :dec-vt510-doc :where "DECRARA—Reverse Attributes in Rectangular Area")
            (:doc :dec-host-interface-checklist :where "DECRARA, 1st Used VT420"))
  :notes "The checklist misspells it DCERARA.")

(function :name "DECSACE" :origin :dec-vt420 :sequence (:csi "Ps*" #\x) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECSACE, Levels 4, p. 5-177")
            (:doc :dec-vt510-doc :where "DECSACE—Select Attribute Change Extent")
            (:doc :dec-host-interface-checklist :where "DECSACE, 1st Used VT420")))

(function :name "DECRQCRA" :origin :dec-vt420 :sequence (:csi "Pid;Pp;Pt;Pl;Pb;Pr*" #\y) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECRQCRA, Levels 4, p. 5-179")
            (:doc :dec-vt510-doc :where "DECRQCRA—Request Checksum of Rectangular Area")
            (:doc :ctlseqs :where "CSI Pi ; Pg ; Pt ; Pl ; Pb ; Pr * y, Request Checksum of Rectangular Area (DECRQCRA)")
            (:doc :dec-host-interface-checklist :where "DECRQCRA, 1st Used VT420")))

(function :name "DECCKSR" :origin :dec-vt420 :sequence (:dcs "Pid!~D...D") :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECCKSR—Memory Checksum Report")
            (:doc :dec-host-interface-checklist :where "DECCKSR, 1st Used VT420")))

(function :name "DECDMAC" :origin :dec-vt420 :sequence (:dcs "Pid;Pdt;Pen!zD...D") :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECDMAC, Levels 4, p. 5-182")
            (:doc :dec-vt510-doc :where "DECDMAC—Define Macro")
            (:doc :dec-host-interface-checklist :where "DECDMAC, 1st Used VT420")))

(function :name "DECINVM" :origin :dec-vt420 :sequence (:csi "Pid*" #\z) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECINVM, Levels 4, p. 5-184")
            (:doc :dec-vt510-doc :where "DECINVM—Invoke Macro")
            (:doc :dec-host-interface-checklist :where "DECINVM, 1st Used VT420")))

(function :name "DECMSR" :origin :dec-vt420 :sequence (:csi "Pn*" #\{) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 5, DECMSR, Levels 4, p. 5-185")
            (:doc :dec-vt510-doc :where "DECMSR—Macro Space Report")
            (:doc :dec-host-interface-checklist :where "DECMSR, 1st Used VT420")))

(function :name "DECRPTUI" :origin :dec-vt420 :sequence (:dcs "!|D...D") :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 4, Terminal Management, REPORT TERMINAL UNIT ID DECRPTUI, Levels 4")
            (:doc :dec-vt510-doc :where "DECRPTUI—Report Terminal Unit ID")
            (:doc :dec-host-interface-checklist :where "DECRPTUI, 1st Used VT420")))

(function :name "DECSR" :origin :dec-vt420 :sequence (:csi "Pr+" #\p) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECSR—Secure Reset")
            (:doc :dec-vt420-doc :where "Secure Reset (DECSR)")
            (:doc :dec-host-interface-checklist :where "DECSR, 1st Used VT420")))

(function :name "DECSRC" :origin :dec-vt420 :sequence (:csi "Pr*" #\q) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 4, Terminal Management, SECURE RESET CONFIRMATION DECSRC, Levels 4")
            (:doc :dec-vt510-doc :where "DECSRC—Secure Reset Confirmation")
            (:doc :dec-host-interface-checklist :where "DECSRC, 1st Used VT420")))

(function :name "DECELF" :origin :dec-vt420 :sequence (:csi "Pf1;Pc1+" #\q) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECELF—Enable Local Functions")))

(function :name "DECLFKC" :origin :dec-vt420 :sequence (:csi "Pk1;Pf1*" #\}) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECLFKC—Local Function Key Control")
            (:doc :dec-host-interface-checklist :where "DECLFKC, 1st Used VT420")))

(function :name "DECSMKR" :origin :dec-vt420 :sequence (:csi "Pk1;Pf1+" #\r) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECSMKR—Select Modifier Key Reporting")
            (:doc :dec-host-interface-checklist :where "DECSMKR, 1st Used VT420")))

(function :name "DECSCUSR" :origin :dec-vt510 :sequence (:csi "Ps " #\q) :level 4
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :ctlseqs :where "CSI Ps SP q, Set cursor style (DECSCUSR)")
            (:doc :dec-vt510-doc :where "DECSCUSR—Set Cursor Style")
            (:doc :dec-host-interface-checklist :where "DECSCUSR, 1st Used VT510"))
  :notes "VT510/VT520 define Ps 0-4 only; bar styles 5/6 are xterm extensions (ctlseqs DECSCUSR).")

(function :name "DECST8C" :origin :dec-vt510 :sequence (:csi "?5" #\W) :level 4
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECST8C—Set Tab at Every 8 Columns")
            (:doc :dec-host-interface-checklist :where "DECST8C, 1st Used VT420PC"))
  :notes "The checklist names the VT420 PC variant (outside the spine); the VT420 RM has no DECST8C, the VT510 RM does.")

(function :name "DECRPDE" :origin :dec-vt420 :sequence (:csi "Ph;Pw;Pml;Pmt;Pmp\"" #\w) :level 4
  :present-on (:dec-vt420 :dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECRPDE—Report Displayed Extent")
            (:doc :dec-host-interface-checklist :where "DECRQDE, 1st Used VT340, VT420")))

(function :name "DECTID" :origin :dec-vt510 :sequence (:csi "Ps," #\q) :level 4
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt520-doc :where "Chapter 5, DECTID, Select Terminal ID")
            (:doc :dec-vt510-doc :where "DECTID—Select Terminal ID")
            (:doc :dec-host-interface-checklist :where "DECTID, 1st Used VT510"))
  :notes "Selector Ps 10 denotes VT510 in the VT510 RM and VT520 in the VT520 RM; it selects the native model, not a universal model number.")

(function :name "DECTME" :origin :dec-vt510 :sequence (:csi "Ps " #\~) :level 4
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECTME—Terminal Mode Emulation")
            (:doc :dec-host-interface-checklist :where "DECTME, 1st Used VT510")))

(function :name "DECSWBV" :origin :dec-vt510 :sequence (:csi "Ps " #\t) :level 4
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECSWBV—Set Warning Bell Volume")
            (:doc :dec-host-interface-checklist :where "DECSWBV, 1st Used VT510")))

(function :name "DECSMBV" :origin :dec-vt510 :sequence (:csi "Ps " #\u) :level 4
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECSMBV—Set Margin Bell Volume")
            (:doc :dec-host-interface-checklist :where "DECSMBV, 1st Used VT510")))

(function :name "DECSCS" :origin :dec-vt510 :sequence (:csi "Ps;Pn*" #\r) :level 4
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECSCS—Select Communication Speed")
            (:doc :dec-host-interface-checklist :where "DECSCS, 1st Used VT510")))

(function :name "DECSSCLS" :origin :dec-vt510 :sequence (:csi "Ps " #\p) :level 4
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECSSCLS—Set Scroll Speed")
            (:doc :dec-host-interface-checklist :where "DECSSCLS, 1st Used VT510")))

(function :name "DECAC" :origin :dec-vt520 :sequence (:csi "Ps;Pf;Pb," #\|) :level 5
  :present-on (:dec-vt520)
  :sources ((:doc :dec-vt520-doc :where "Chapter 5, DECAC—Assign Color, p. 5-16")
            (:doc :ctlseqs :where "CSI Ps ; Pf ; Pb , |, Assign Color (DECAC), VT525"))
  :notes "VT525 colour model; optional (:required nil) for behaviours.")

(function :name "DECATC" :origin :dec-vt520 :sequence (:csi "Ps;Pf;Pb," #\}) :level 5
  :present-on (:dec-vt520)
  :sources ((:doc :dec-vt520-doc :where "Chapter 5, DECATC—Alternate Text Color, p. 5-22")
            (:doc :ctlseqs :where "CSI Ps ; Pf ; Pb , }, Alternate Text Colors (DECATC), VT525"))
  :notes "VT525 only.")

(function :name "DECSWT" :origin :dec-vt520 :sequence (:osc "21;Pt") :level 5
  :present-on (:dec-vt520)
  :sources ((:doc :dec-vt520-doc :where "Chapter 5, DECSWT—Set Window Title, p. 5-156")
            (:doc :ctlseqs :where "OSC Ps ; Pt ST, Ps = 2 1, Change Window Title to Pt (DECSWT), VT520"))
  :notes "The VT520 window title; xterm uses OSC 21 differently and documents the VT520 meaning.")

(function :name "DECSIXEL" :origin :dec-sixel :sequence (:dcs "P1;P2;P3qD...D")
  :present-on ()
  :sources ((:doc :dec-std-070 :where "Chapter 9, Sixel Graphics Extension")
            (:doc :ctlseqs :where "DCS P1 ; P2 ; P3 q s..s ST, Sixel Graphics"))
  :notes "The sixel device control string. ctlseqs gives it no mnemonic; ttest names it DECSIXEL for the sixel-modern edge.")

(function :name "XTVERSION" :origin :xterm-queries :sequence (:csi ">Ps" #\q)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI > Ps q, Report xterm name and version (XTVERSION)")))

(function :name "XTGETTCAP" :origin :xterm-queries :sequence (:dcs "+qPt")
  :present-on ()
  :sources ((:doc :ctlseqs :where "DCS + q Pt ST, Request Termcap/Terminfo String (XTGETTCAP)")))

(function :name "XTREPORTSGR" :origin :xterm-queries :sequence (:csi "Pt;Pl;Pb;Pr#" #\|)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI Pt ; Pl ; Pb ; Pr # |, Report selected graphic rendition (XTREPORTSGR)")))

(function :name "XTCHECKSUM" :origin :xterm-queries :sequence (:csi "Ps#" #\y)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI Ps # y, Select checksum extension (XTCHECKSUM)"))
  :notes "Selects the DECRQCRA checksum recipe (xterm resource checksumExtension).")

(function :name "XTWINOPS" :origin :xterm-winops :sequence (:csi "Ps;Ps;Ps" #\t)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI Ps ; Ps ; Ps t, Window manipulation (XTWINOPS)"))
  :notes "Historical origin: SunView shelltool for ops 1-8, 11, 13, 14, 18; dtterm for 20/21; xterm for the rest. Homed in xterm-winops, where it is tested.")

(function :name "XTSMTITLE" :origin :xterm-title :sequence (:csi ">Ps;Ps" #\t)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI > Ps ; Ps t, Set one or more features of the title modes (XTSMTITLE)")))

(function :name "XTRMTITLE" :origin :xterm-title :sequence (:csi ">Ps;Ps" #\T)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI > Ps ; Ps T, Reset title mode features (XTRMTITLE)")))

(function :name "XTTITLEPOS" :origin :xterm-title :sequence (:csi "#" #\S)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI # S, Report position on title-stack (XTTITLEPOS)")))

(function :name "OSC0" :origin :xterm-title :sequence (:osc "0;Pt")
  :present-on ()
  :sources ((:doc :ctlseqs :where "OSC Ps ; Pt ST, Ps = 0, Change Icon Name and Window Title to Pt"))
  :notes "ctlseqs gives OSC 0 no mnemonic; ttest names OSC functions OSCn. Historical origin dtterm.")

(function :name "OSC1" :origin :xterm-title :sequence (:osc "1;Pt")
  :present-on ()
  :sources ((:doc :ctlseqs :where "OSC Ps ; Pt ST, Ps = 1, Change Icon Name to Pt"))
  :notes "Historical origin dtterm.")

(function :name "OSC2" :origin :xterm-title :sequence (:osc "2;Pt")
  :present-on ()
  :sources ((:doc :ctlseqs :where "OSC Ps ; Pt ST, Ps = 2, Change Window Title to Pt"))
  :notes "Historical origin dtterm.")

(function :name "OSC4" :origin :xterm-color-control :sequence (:osc "4;c;spec")
  :present-on ()
  :sources ((:doc :ctlseqs :where "OSC Ps ; Pt ST, Ps = 4 ; c ; spec, Change Color Number c")))

(function :name "OSC10" :origin :xterm-color-control :sequence (:osc "10;Pt")
  :present-on ()
  :sources ((:doc :ctlseqs :where "OSC Ps ; Pt ST, Ps = 1 0, Change VT100 text foreground color to Pt")))

(function :name "OSC11" :origin :xterm-color-control :sequence (:osc "11;Pt")
  :present-on ()
  :sources ((:doc :ctlseqs :where "OSC Ps ; Pt ST, Ps = 1 1, Change VT100 text background color to Pt")))

(function :name "XTPUSHCOLORS" :origin :xterm-color-control :sequence (:csi "Pm#" #\P)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI # P, Push current dynamic- and ANSI-palette colors onto stack (XTPUSHCOLORS)")))

(function :name "XTPOPCOLORS" :origin :xterm-color-control :sequence (:csi "Pm#" #\Q)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI # Q, Pop stack to set dynamic- and ANSI-palette colors (XTPOPCOLORS)")))

(function :name "XTREPORTCOLORS" :origin :xterm-color-control :sequence (:csi "#" #\R)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI # R, Report the current entry on the palette stack (XTREPORTCOLORS)")))

(function :name "OSC52" :origin :osc-52-clipboard :sequence (:osc "52;Pc;Pd")
  :present-on ()
  :sources ((:doc :ctlseqs :where "OSC Ps ; Pt ST, Ps = 5 2, Manipulate Selection Data")))

(function :name "XTMODKEYS" :origin :xterm-modified-keys :sequence (:csi ">Pp;Pv" #\m)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI > Pp ; Pv m, Set/reset key modifier options (XTMODKEYS)")))

(function :name "XTQMODKEYS" :origin :xterm-modified-keys :sequence (:csi "?Pp" #\m)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI ? Pp m, Query key modifier options (XTQMODKEYS)")))

(function :name "XTFMTKEYS" :origin :xterm-modified-keys :sequence (:csi ">Pp;Pv" #\f)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI > Pp ; Pv f, Set/reset key format options (XTFMTKEYS)")))

(function :name "XTQFMTKEYS" :origin :xterm-modified-keys :sequence (:csi "?Pp" #\f)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI ? Pp f, Query key format options (XTQFMTKEYS)"))
  :notes "ctlseqs specifies a CSI ? Pp m reply; f is the query final, not the reply final.")

(function :name "XTPUSHSGR" :origin :xterm :sequence (:csi "Pm#" #\{)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI # {, Push video attributes onto stack (XTPUSHSGR)")))

(function :name "XTPOPSGR" :origin :xterm :sequence (:csi "#" #\})
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI # }, Pop video attributes from stack (XTPOPSGR)")))

(function :name "XTSMGRAPHICS" :origin :xterm :sequence (:csi "?Pi;Pa;Pv" #\S)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI ? Pi ; Pa ; Pv S, Set or request graphics attribute (XTSMGRAPHICS)")))

(function :name "XTQALLOWED" :origin :xterm :sequence (:osc "60")
  :present-on ()
  :sources ((:doc :ctlseqs :where "OSC Ps ; Pt ST, Ps = 6 0, Query allowed features (XTQALLOWED)")))

(function :name "XTQDISALLOWED" :origin :xterm :sequence (:osc "61;Pt")
  :present-on ()
  :sources ((:doc :ctlseqs :where "OSC Ps ; Pt ST, Ps = 6 1, Query disallowed features (XTQDISALLOWED)")))

(function :name "XTQALLOWABLE" :origin :xterm :sequence (:osc "62;Pt")
  :present-on ()
  :sources ((:doc :ctlseqs :where "OSC Ps ; Pt ST, Ps = 6 2, Query allowable features (XTQALLOWABLE)")))

(function :name "XTSAVE" :origin :xterm :sequence (:csi "?Pm" #\s)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI ? Pm s, Save DEC Private Mode Values (XTSAVE)")))

(function :name "XTRESTORE" :origin :xterm :sequence (:csi "?Pm" #\r)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI ? Pm r, Restore DEC Private Mode Values (XTRESTORE)")))

(function :name "XTREVWRAP" :kind :dec-mode :number 45 :origin :xterm :sequence (:csi "?45" #\h)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI ? Pm h, Ps = 4 5, Reverse-wraparound mode (XTREVWRAP)")))

(function :name "?9" :kind :dec-mode :number 9 :origin :xterm-mouse :sequence (:csi "?9" #\h)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI ? Pm h, Ps = 9, Send Mouse X & Y on button press (X10 mouse)"))
  :notes "ctlseqs gives this private mode no mnemonic; ttest names unnamed private modes ?N.")

(function :name "?1000" :kind :dec-mode :number 1000 :origin :xterm-mouse :sequence (:csi "?1000" #\h)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI ? Pm h, Ps = 1 0 0 0, Send Mouse X & Y on button press and release"))
  :notes "ctlseqs gives this private mode no mnemonic; ttest names unnamed private modes ?N.")

(function :name "?1002" :kind :dec-mode :number 1002 :origin :xterm-mouse :sequence (:csi "?1002" #\h)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI ? Pm h, Ps = 1 0 0 2, Use Cell Motion Mouse Tracking"))
  :notes "ctlseqs gives this private mode no mnemonic; ttest names unnamed private modes ?N.")

(function :name "?1003" :kind :dec-mode :number 1003 :origin :xterm-mouse :sequence (:csi "?1003" #\h)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI ? Pm h, Ps = 1 0 0 3, Use All Motion Mouse Tracking"))
  :notes "ctlseqs gives this private mode no mnemonic; ttest names unnamed private modes ?N.")

(function :name "?1004" :kind :dec-mode :number 1004 :origin :xterm-mouse :sequence (:csi "?1004" #\h)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI ? Pm h, Ps = 1 0 0 4, Send FocusIn/FocusOut events"))
  :notes "ctlseqs gives this private mode no mnemonic; ttest names unnamed private modes ?N.")

(function :name "?1005" :kind :dec-mode :number 1005 :origin :xterm-mouse :sequence (:csi "?1005" #\h)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI ? Pm h, Ps = 1 0 0 5, Enable UTF-8 Mouse Mode"))
  :notes "ctlseqs gives this private mode no mnemonic; ttest names unnamed private modes ?N.")

(function :name "?1006" :kind :dec-mode :number 1006 :origin :xterm-mouse :sequence (:csi "?1006" #\h)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI ? Pm h, Ps = 1 0 0 6, Enable SGR Mouse Mode"))
  :notes "ctlseqs gives this private mode no mnemonic; ttest names unnamed private modes ?N.")

(function :name "?1015" :kind :dec-mode :number 1015 :origin :xterm-mouse :sequence (:csi "?1015" #\h)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI ? Pm h, Ps = 1 0 1 5, Enable urxvt Mouse Mode"))
  :notes "Historical origin rxvt-unicode; homed in xterm-mouse where it is tested. ctlseqs gives it no mnemonic.")

(function :name "?1016" :kind :dec-mode :number 1016 :origin :xterm-mouse :sequence (:csi "?1016" #\h)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI ? Pm h, Ps = 1 0 1 6, Enable SGR Mouse PixelMode"))
  :notes "ctlseqs gives this private mode no mnemonic; ttest names unnamed private modes ?N.")

(function :name "?47" :kind :dec-mode :number 47 :origin :xterm-alt-screen :sequence (:csi "?47" #\h)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI ? Pm h, Ps = 4 7, Use Alternate Screen Buffer"))
  :notes "ctlseqs gives this private mode no mnemonic; ttest names unnamed private modes ?N.")

(function :name "ED3" :origin :xterm-alt-screen :sequence (:csi "3" #\J)
  :present-on ()
  :sources ((:doc :ctlseqs :where "Functions using CSI: ED, Ps = 3, Erase Saved Lines"))
  :notes "Xterm's saved-lines selector does not add to the ECMA-48 ED parameters.")

(function :name "?1047" :kind :dec-mode :number 1047 :origin :xterm-alt-screen :sequence (:csi "?1047" #\h)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI ? Pm h, Ps = 1 0 4 7, Use Alternate Screen Buffer"))
  :notes "ctlseqs gives this private mode no mnemonic; ttest names unnamed private modes ?N.")

(function :name "?1048" :kind :dec-mode :number 1048 :origin :xterm-alt-screen :sequence (:csi "?1048" #\h)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI ? Pm h, Ps = 1 0 4 8, Save cursor as in DECSC"))
  :notes "ctlseqs gives this private mode no mnemonic; ttest names unnamed private modes ?N.")

(function :name "?1049" :kind :dec-mode :number 1049 :origin :xterm-alt-screen :sequence (:csi "?1049" #\h)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI ? Pm h, Ps = 1 0 4 9, Save cursor as in DECSC and use Alternate Screen Buffer, clearing it first"))
  :notes "ctlseqs gives this private mode no mnemonic; ttest names unnamed private modes ?N.")

(function :name "?2004" :kind :dec-mode :number 2004 :origin :bracketed-paste :sequence (:csi "?2004" #\h)
  :present-on ()
  :sources ((:doc :ctlseqs :where "CSI ? Pm h, Ps = 2 0 0 4, Set bracketed paste mode"))
  :notes "ctlseqs gives this private mode no mnemonic; ttest names unnamed private modes ?N.")

(function :name "OSC104" :origin :xterm-color-control :sequence (:osc "104;c")
  :sources ((:doc :ctlseqs :where "Operating System Commands, Ps = 104, Reset Color Number c")))

(function :name "OSC110" :origin :xterm-color-control :sequence (:osc "110")
  :sources ((:doc :ctlseqs :where "Operating System Commands, Ps = 110, Reset VT100 text foreground color")))

(function :name "OSC111" :origin :xterm-color-control :sequence (:osc "111")
  :sources ((:doc :ctlseqs :where "Operating System Commands, Ps = 111, Reset VT100 text background color")))

(function :name "?2026" :origin :synchronized-output-2026 :sequence (:csi "?2026" #\h)
  :kind :dec-mode :number 2026
  :sources ((:doc :synchronized-output-2026-doc :where "Semantics; Feature detection")))

(function :name "?2027" :origin :terminal-unicode-core :sequence (:csi "?2027" #\h)
  :kind :dec-mode :number 2027
  :sources ((:doc :terminal-unicode-core-doc :where "Feature and Mode State Detection; Mode Switching; Semantics")))

(function :name "?2048" :origin :in-band-resize-2048 :sequence (:csi "?2048" #\h)
  :kind :dec-mode :number 2048
  :sources ((:doc :in-band-resize-2048-doc :where "Detection and Enabling; Reports")))

(function :name "OSC8" :origin :osc8-hyperlinks :sequence (:osc "8;;URI")
  :sources ((:doc :osc8-hyperlinks-doc :where "The escape sequence; A note on opening/closing hyperlinks")))

(function :name "KITTY-KEYBOARD" :origin :kitty-keyboard-protocol :sequence (:csi "=1" #\u)
  :sources ((:doc :kitty-keyboard-protocol-doc :where "Progressive enhancement; Key codes")))

(function :name "KITTY-GRAPHICS" :origin :kitty-graphics-protocol :sequence (:apc "Gi=1,a=q,t=d,f=24,s=1,v=1;AAAA")
  :sources ((:doc :kitty-graphics-protocol-doc :where "Querying support and available transmission mediums; Transferring pixel data")))

(function :name "KITTY-KEYBOARD-QUERY" :origin :kitty-keyboard-protocol :sequence (:csi "?" #\u)
  :present-on ()
  :sources ((:doc :kitty-keyboard-protocol-doc :where "Progressive enhancement"))
  :notes "Documentation name for querying the current enhancement flags; the reply is CSI ? flags u.")

(function :name "KITTY-KEYBOARD-FLAGS" :origin :kitty-keyboard-protocol :sequence (:csi "=flags;mode" #\u)
  :present-on ()
  :sources ((:doc :kitty-keyboard-protocol-doc :where "Progressive enhancement"))
  :notes "Documentation name for flag replacement (mode 1, the default), bitwise addition (2) and removal (3); not a new encoding.")

(function :name "KITTY-KEYBOARD-PUSH" :origin :kitty-keyboard-protocol :sequence (:csi ">flags" #\u)
  :present-on ()
  :sources ((:doc :kitty-keyboard-protocol-doc :where "Progressive enhancement"))
  :notes "Documentation name for saving flags and selecting new flags, defaulting to zero, on the current screen's stack.")

(function :name "KITTY-KEYBOARD-POP" :origin :kitty-keyboard-protocol :sequence (:csi "<number" #\u)
  :present-on ()
  :sources ((:doc :kitty-keyboard-protocol-doc :where "Progressive enhancement"))
  :notes "Documentation name for popping entries from the current screen's flag stack; the default count is one.")

(function :name "?1001" :kind :dec-mode :number 1001 :origin :xterm-mouse :sequence (:csi "?1001" #\h)
  :present-on ()
  :sources ((:doc :ctlseqs :where "Mouse Tracking; Highlight tracking"))
  :notes "Unnamed private mode for highlight tracking; use only with the bounded host-feedback handshake.")

(function :name "XTHIGHLIGHT" :origin :xterm-mouse :sequence (:csi "func;startx;starty;firstrow;lastrow" #\T)
  :present-on ()
  :sources ((:doc :ctlseqs :where "Highlight tracking")
            (:doc :xterm-button-source :where "TrackMouse and EndExtend; nonempty selection and short-form endpoint conditions"))
  :notes "Documentation name for host feedback during mode 1001 highlight tracking, not the unrelated scroll-down function.")

(function :name "DECSKCV" :origin :dec-vt510 :sequence (:csi "Ps " #\r) :level 4
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECSKCV—Set Key Click Volume")
            (:doc :dec-host-interface-checklist :where "Audible Indicators, p.6; DECSKCV, 1st Used VT510")
            (:doc :dec-vt520-doc :where "Chapter 5, DECSKCV, p. 5-135")))

(function :name "DECSLCK" :origin :dec-vt510 :sequence (:csi "Ps " #\v) :level 4
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECSLCK—Set Lock Key Style")
            (:doc :dec-host-interface-checklist :where "Keyboard Processing, p.9; DECSLCK, 1st Used VT510")
            (:doc :dec-vt520-doc :where "Chapter 5, DECSLCK, p. 5-135")))

(function :name "DECSPP" :origin :dec-vt510 :sequence (:csi "Ps1;Ps2;Ps3;Ps4+" #\w) :level 4
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECSPP—Set Port Parameter")
            (:doc :dec-host-interface-checklist :where "Terminal Communication, p.11; DECSPP, 1st Used VT510")
            (:doc :dec-vt520-doc :where "Chapter 5, DECSPP, p. 5-142")))

(function :name "DECSTRL" :origin :dec-vt510 :sequence (:csi "Ps1;Ps2\"" #\u) :level 4
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECSTRL—Set Transmit Rate Limit")
            (:doc :dec-host-interface-checklist :where "Terminal Communication, p.11; DECSTRL, 1st Used VT510")
            (:doc :dec-vt520-doc :where "Chapter 5, DECSTRL, p. 5-152")))

(function :name "DECSPPCS" :origin :dec-vt510 :sequence (:csi "Pn*" #\p) :level 4
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECSPPCS—Select ProPrinter Character Set")
            (:doc :dec-host-interface-checklist :where "Printing, p.10; DECSPPCS, 1st Used VT510")
            (:doc :dec-vt520-doc :where "Chapter 5, DECSPPCS, p. 5-143")))

(function :name "DECSFC" :origin :dec-vt510 :sequence (:csi "Ps1;Ps2;Ps3;Ps4*" #\s) :level 4
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECSFC—Select Flow Control")
            (:doc :dec-host-interface-checklist :where "Terminal Communication, p.11; DECSFC, 1st Used VT510")
            (:doc :dec-vt520-doc :where "Chapter 5, DECSFC, p. 5-133")))

(function :name "DECSCP" :origin :dec-vt510 :sequence (:csi "Ps1;Ps2*" #\u) :level 4
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECSCP—Select Communication Port")
            (:doc :dec-host-interface-checklist :where "Terminal Communication, p.11; DECSCP, 1st Used VT510")
            (:doc :dec-vt520-doc :where "Chapter 5, DECSCP, p. 5-124"))
  :notes "Available serial and parallel port parameter values differ by model; this record does not assert identical parameter universes.")

(function :name "DECSDPT" :origin :dec-vt510 :sequence (:csi "Ps)" #\p) :level 4
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECSDPT—Select Digital Printed Data Type")
            (:doc :dec-host-interface-checklist :where "Printing, p.10; DECSDPT, 1st Used VT510")
            (:doc :dec-vt520-doc :where "Chapter 5, DECSDPT, p. 5-129")))

(function :name "DECSPRTT" :origin :dec-vt510 :sequence (:csi "Ps$" #\s) :level 4
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECSPRTT—Select Printer Type")
            (:doc :dec-host-interface-checklist :where "Printing, p.10; DECSPRTT, 1st Used VT510")
            (:doc :dec-vt520-doc :where "Chapter 5, DECSPRTT, p. 5-144")))

(function :name "DECSDDT" :origin :dec-vt510 :sequence (:csi "Ps$" #\q) :level 4
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECSDDT—Select Disconnect Delay Time")
            (:doc :dec-host-interface-checklist :where "Terminal Communication, p.11; DECSDDT, 1st Used VT510")
            (:doc :dec-vt520-doc :where "Chapter 5, DECSDDT, p. 5-128")))

(function :name "DECLTOD" :origin :dec-vt510 :sequence (:csi "Ps1;Ps2," #\p) :level 4
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECLTOD—Load Time of Day")
            (:doc :dec-host-interface-checklist :where "Terminal Management, p.3; DECLTOD, 1st Used VT510")
            (:doc :dec-vt520-doc :where "Chapter 5, DECLTOD, p. 5-72")))

(function :name "DECKBD" :origin :dec-vt510 :sequence (:csi "Ps1;Ps2 " #\}) :level 4
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECKBD—Keyboard Language Selection")
            (:doc :dec-host-interface-checklist :where "Keyboard Processing, p.9; DECKBD, 1st Used VT510")
            (:doc :dec-vt520-doc :where "Chapter 5, DECKBD, p. 5-63"))
  :notes "VT510 and VT520 function-page encodings use SP } (7/13); VT520 Chapter 4 summary prints SP g. Parameter values are keyboard-model dependent.")

(function :name "DECRQKT" :origin :dec-vt510 :sequence (:csi "Ps," #\u) :level 4
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECRQKT—Request Key Type")
            (:doc :dec-host-interface-checklist :where "Soft Key Mapping, p.10; DECRQKT, 1st Used VT510")
            (:doc :dec-vt520-doc :where "Chapter 5, DECRQKT, p. 5-107")))

(function :name "DECHEM" :aliases ("DECHCEM") :kind :dec-mode :number 36
  :origin :dec-vt510 :sequence (:csi "?36" #\h) :level 4
  :present-on (:dec-vt510 :dec-vt520)
  :sources ((:doc :dec-vt510-doc :where "DECHEM—Hebrew Encoding Mode; SM/RM and DECRQM mode 36")
            (:doc :dec-vt520-doc :where "Chapter 5, DECHEM, p. 5-57 and Table 5-3; Chapter 4 private mode table and Appendix F reset under DECHCEM")
            (:doc :dec-host-interface-checklist :where "Mode States p.7 and Keyboard Processing p.9, DECHCEM, 1st Used VT510"))
  :notes "Both names refer to the same ?36 set/reset mode, not DECHCCM (?60 horizontal cursor coupling). The Level 4 classification refers to the first documented model, not a mandatory Level 4 feature. The xterm stand-ins ignore mode changes; a permanently reset mode report is not evidence of Hebrew encoding. No current subject is known to implement the mode transition.")

(function :name "DECSTUI" :origin :dec-vt420 :sequence (:dcs "!{D...D") :level 4
  :present-on (:dec-vt420 :dec-vt520)
  :sources ((:doc :dec-std-070 :where "Chapter 4, Set Terminal Unit ID, p.26; VT420 service conditions and 7/11 final byte")
            (:doc :dec-vt420-doc :where "Chapter 4, Table 4-1, p. 86; listed as ignored in Level 1")
            (:doc :dec-host-interface-checklist :where "Terminal Management p.3, DECSTUI, 1st Used VT420")
            (:doc :dec-vt520-doc :where "Chapter 5, DECSTUI, p.5-153; Appendix F; compare Chapter 4 terminal ID summary"))
  :notes "Restricted write of four hexadecimal pairs to nonvolatile memory, normally ignored unless its checksum is invalid or the internal service jumper is set. The function page, Appendix F and STD 070 specify !{; the VT520 summary's !f and n/a for VT420 contradict those primary descriptions. The VT520 availability line says Level 4 or higher, but the service note on the same page specifies Level 4 mode. A Level 5 service write is not established. No current subject is known to implement the write; reading a unit ID through DA3 or DECRPTUI does not show write support. VT510 write support is unconfirmed.")

(function :name "DECCTR" :origin :dec-vt330-vt340 :sequence (:dcs "2$sD...D") :level 3
  :present-on (:dec-vt330-vt340 :dec-vt520)
  :sources ((:doc :dec-vt330-vt340-doc :where "VT300 Reports, pp. 206–209; VT340 color report and VT330 refusal; VT300 control summary")
            (:doc :dec-std-070 :where "Section 5.6.3.4, p. 5-109, optional TSI and Color Text at levels 2x, 3x and 4x")
            (:doc :dec-vt520-doc :where "Section 4.7.4 color table forms, Chapter 5 DECCTR and DECTSR, and Appendix F"))
  :notes "This entry is the terminal-to-host color-table report, not DECRQTSR's CSI request or DECRSTS's DCS restore. Level 3 is the earliest documented implementing model here, the VT340; VT330 returns a refusal, and later support in the VT520 family is on VT525. The reply is 2$s, not the 2$p restore form printed under Response on VT520 p. 5-114. No color-table feature is implied for all terminals at one of the optional extension levels.")

(function :name "DECSTGLT" :origin :dec-vt330-vt340 :sequence (:csi "Ps)" #\{) :level 3
  :present-on (:dec-vt330-vt340 :dec-vt520)
  :sources ((:doc :dec-vt330-vt340-doc :where "Select Text/Graphics Look-Up Table Mode, pp. 187–188; final byte 7/11")
            (:doc :dec-std-070 :where "Select Text/Graphics Look-Up Table, p. 5-113, Level 3 documented exception")
            (:doc :dec-vt520-doc :where "Chapter 5, DECSTGLT, p. 5-151"))
  :notes "The VT300 manual's closing-brace glyph disagrees with its numeric final byte 7/11; STD 070 and the VT520 manual both confirm the opening brace. The earliest color-model witness is VT340; the later VT525 adds selector 3 and uses different mapping defaults. This is not a mandatory Level 3 feature or a claim of support on the monochrome models.")

(function :name "DECES" :origin :dec-vt330-vt340 :sequence (:csi "&" #\x) :level 3
  :present-on (:dec-vt330-vt340 :dec-vt420 :dec-vt520)
  :sources ((:doc :dec-vt330-vt340-doc :where "Session Management, pp. 249–256, Enable Session Command, bytes 9/11 2/6 7/8")
            (:doc :dec-vt420-doc :where "Chapter 14, Enable Session Command, p. 303")
            (:doc :dec-host-interface-checklist :where "Terminal Communication p.11, DECES, 1st Used VT340, VT420")
            (:doc :dec-std-070 :where "p. 5-215, Session Management Extension")
            (:doc :dec-vt520-doc :where "Sections 4.7.1 and 5, DECES p. 5-53"))
  :notes "Makes the receiving session active. The earliest level here describes the documented VT300 session extension, not all Level 3 terminals. The checklist names VT340 and VT420; their manuals agree on the bytes and the direct VT420 evidence outweighs the VT520 summary's n/a. The VT330/VT340 family ID represents the early manual and does not infer support on every variant.")
