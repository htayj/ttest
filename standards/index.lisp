(standard :id :ecma-48 :kind :spec :tier 0 :status :draft
  :name "ECMA-48 Control Functions for Coded Character Sets (5th edition)"
  :summary "The control-function library every ANSI-style terminal selects from; equivalent to ISO/IEC 6429."
  :parameters ((:text-fixture :type :enum :values ("plan9port")))
  :reference-impl (:subjects (:terminal-simulator-vt100) :cross-check (:ghostty-vt :xterm-420)
                   :notes "The VT100 is the first main implementer, not the standard; xterm and ghostty-vt are second voices.")
  :sources ((:doc :ecma-48-5)))

(standard :id :ansi-x3-64 :kind :spec :tier 0 :status :stub
  :name "ANSI X3.64-1979 Additional Controls for Use with ASCII (FIPS PUB 86)"
  :summary "A 1979 time-slice of ECMA-48 (SGR without colour); no behaviours of its own until OCR shows a difference."
  :includes ((:ecma-48 :functions (APC CBT CCH CHA CHT CNL CPL CPR CSI CTC CUB CUD CUF CUP CUU CVT DA
                                   DAQ DCH DCS DL DMI DSR EA ECH ED EF EL EMI EPA ESA FNT GSM GSS HPA
                                   HPR HTJ HTS HVP ICH IL IND INT JFY MC MW NEL NP OSC PLD PLU PM PP
                                   PU1 PU2 QUAD REP RI RIS SD SEE SGR SL SPA SPI SR SS2 SS3 SSA ST STS
                                   SU TBC TSS VPA VPR VTS
                                   CRM EBM ERM FEAM FETM GATM HEM IRM KAM LNM MATM PUM SATM SRM SRTM
                                   TSM TTM VEM)))
  :notes "The function list is FIPS 86 section 5 (X3.64-1979) with SM/RM replaced by the eighteen modes X3.64 defines; FIPS 86's SEM is ECMA-48's SEE. The registry's :x3-64 flag marks the same set for ttest functions --check-deltas."
  :sources ((:doc :fips-86 :where "Section 5, Control Functions and Definitions")))

(standard :id :ecma-35 :kind :spec :tier 0 :status :draft
  :name "ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)"
  :reference-impl (:subjects (:terminal-simulator-vt100) :cross-check (:ghostty-vt (:xterm-420 :max-level 1)))
  :sources ((:doc :ecma-35-6)))

(standard :id :ecma-6-iso-646 :kind :spec :tier 0 :status :stub
  :name "ECMA-6 / ISO/IEC 646 7-bit Coded Character Set (IRV and national variants)"
  :sources ((:doc :ecma-6-6)))

(standard :id :ecma-43 :kind :spec :tier 0 :status :stub
  :name "ECMA-43 / ISO/IEC 4873 8-bit Coded Character Set Structure and Rules (3rd edition)"
  :includes (:ecma-6-iso-646 :ecma-35)
  :sources ((:doc :ecma-43-3)))

(standard :id :itu-t416-sgr-color :kind :spec :tier 0 :status :stub
  :name "ITU-T T.416 / ISO/IEC 8613-6 SGR 38/48 colour sub-parameters"
  :includes ((:ecma-48 :functions (SGR)))
  :sources ((:doc :itu-t416)))

(standard :id :dec-std-070 :kind :spec :tier 1 :status :stub
  :name "DEC STD 070 Video Systems Reference Manual"
  :summary "DEC's architecture for its video terminals and the source of conformance levels; cited for level metadata, never an includes target."
  :sources ((:doc :dec-std-070)))

(standard :id :dec-std-138 :kind :spec :tier 1 :status :stub
  :name "DEC STD 138 Registry of Control Functions for Character-Imaging Devices"
  :summary "Provenance stub: no public copy; cited by DEC STD 070."
  :sources ((:doc :dec-std-070 :where "reference list, EL-00138-00")))

(standard :id :dec-std-169 :kind :spec :tier 1 :status :stub
  :name "DEC STD 169 DEC Standard Coded Graphic Character Sets"
  :summary "Provenance stub: no public copy; cited by DEC STD 070."
  :sources ((:doc :dec-std-070 :where "reference list, EL-00169-00")))

(standard :id :dec-vt05 :kind :hardware :tier 1 :status :stub
  :name "DEC VT05 Alphanumeric Display Terminal"
  :sources ((:doc :dec-vt05-doc)))

(standard :id :dec-vt52 :kind :hardware :tier 1 :status :draft
  :name "DEC VT52 DECscope"
  :parameters ((:vt52-personality :type :enum :values ("native")))
  :summary "The VT52 escape set, also reachable as the VT52 mode of later DEC terminals."
  :reference-impl (:subjects (:terminal-simulator-vt100) :stand-in t
                   :notes "The VT100 firmware's VT52 mode, not a VT52; MAME vt52 replaces it when ROMs exist.")
  :sources ((:doc :dec-std-070 :where "Appendix A, VT52 emulation")
            (:doc :dec-vt52-doc)))

(standard :id :dec-vt55 :kind :hardware :tier 1 :status :stub
  :name "DEC VT55 DECgraphic Scope"
  :includes (:dec-vt52)
  :sources ((:doc :dec-vt55-doc)))

(standard :id :dec-vt61 :kind :hardware :tier 1 :status :stub
  :name "DEC VT61/VT62 DECscope (block-mode VT52 derivative)"
  :includes (:dec-vt52)
  :sources ((:doc :dec-vt61-doc)))

(standard :id :dec-vt100 :kind :hardware :tier 1 :status :draft
  :name "DEC VT100 (strict; AVO optional)"
  :summary "The VT100 as documented, without the VT102 editing functions; the Advanced Video Option may be present."
  :includes ((:ecma-48 :functions (CUP CUU CUD CUF CUB HVP ED EL SGR LNM DSR CPR DA HTS TBC RIS
                                   IND NEL RI NUL ENQ BEL BS HT LF VT FF CR CAN SUB DEL CSI ESC)
                        :except ("ecma-48/sgr/sgr-cancel-codes-clear-one-rendition"))
             (:ecma-35 :functions (SCS LS0 LS1 SS2 SS3))
             (:dec-vt52 :under (:mode :decanm :reset) :enter (:csi "?2" #\l) :exit (:esc #\<)))
  :reference-impl (:subjects (:terminal-simulator-vt100) :cross-check (:ghostty-vt (:xterm-420 :max-level 1))
                   :notes "Genuine VT100 firmware without the Advanced Video Option; MAME vt100 is MACHINE_NOT_WORKING.")
  :identify (:da1 ("?1;2" "?1;0"))
  :sources ((:doc :vt100-ug) (:doc :dec-std-070 :where "Appendix C")))

(standard :id :dec-vt102 :kind :hardware :tier 1 :level 1 :status :draft
  :name "DEC VT102 (DEC Level 1)"
  :summary "The DEC Level 1 baseline: the VT100 with AVO plus DCH, IL, DL, IRM and the printer port, identifying as CSI ? 6 c."
  :includes ((:dec-vt100 :except ("dec-vt100/reports/decreqtparm-reply-shape"))
             (:ecma-48 :functions (DCH IL DL IRM MC KAM SRM)))
  :identify (:da1 ("?6"))
  :reference-impl (:subjects (:xterm-102) :max-level 1 :stand-in t :cross-check (:ghostty-vt)
                   :notes "No VT102 emulator exists; xterm with decTerminalID 102 stands in.")
  :sources ((:doc :vt102-ug)
            (:doc :dec-std-070 :where "Chapter 1, section 1.6 Level 1 Conformance")))

(standard :id :dec-vt125 :kind :hardware :tier 1 :level 1 :status :stub
  :name "DEC VT125 (VT102 + first-generation ReGIS)"
  :includes (:dec-vt102 :dec-regis)
  :identify (:da1 ("?12"))
  :sources ((:doc :dec-vt125-doc)))

(standard :id :dec-vt131 :kind :hardware :tier 1 :level 1 :status :stub
  :name "DEC VT131 / VT132 (VT102 with block mode)"
  :includes (:dec-vt102)
  :sources ((:doc :dec-vt131-doc)))

(standard :id :dec-vt220 :kind :hardware :tier 1 :level 2 :status :draft
  :name "DEC VT220 (DEC Level 2)"
  :includes ((:dec-vt102)
             (:ecma-48 :functions (ICH ECH DCS ST SGR))
             (:ecma-35 :functions (LS2 LS3 LS1R LS2R LS3R)))
  :reference-impl (:subjects (:xterm-220 :xterm-220-8bit) :max-level 2 :stand-in t :cross-check (:ghostty-vt)
                   :notes "No VT220 emulator runs without ROMs; xterm with decTerminalID 220 stands in (MAME vt240 later).")
  :notes "SGR is reselected here for cancellation parameters 22/24/25/27 (VT220 RM 4.9.1); the VT100 ignores these parameters (UG 3.3.3), so its edge excludes that behaviour."
  :sources ((:doc :dec-vt220-doc :where "4.9.1 Character Attributes (SGR)")))

(standard :id :dec-vt240 :kind :hardware :tier 1 :level 2 :status :stub
  :name "DEC VT240 / VT241 (VT220 + ReGIS + sixel + Tektronix)"
  :includes (:dec-vt220 :dec-regis :dec-sixel)
  :emulates (:tek-4014)
  :sources ((:doc :dec-vt240-doc)))

(standard :id :dec-vt320 :kind :hardware :tier 1 :level 3 :status :draft
  :name "DEC VT320 (DEC Level 3)"
  :includes (:dec-vt220 (:ecma-48 :functions (OSC PM APC)))
  :reference-impl (:subjects (:xterm-320) :max-level 3 :stand-in t :cross-check (:ghostty-vt)
                   :notes "No VT320 emulator; xterm with decTerminalID 320 stands in.")
  :notes "OSC, PM and APC strings are ignored through ST (VT320 manual Appendix E, C1 controls); the level also adds DEC reports (DECRQM, DECRQSS, DECRQPSR). HEM is reportable but permanently reset (Appendix E Table 2), so its ECMA-48 editing semantics are not included despite registry presence."
  :sources ((:doc :dec-vt320-doc)
            (:doc :dec-vt330-vt340-doc :where "substitute for the unavailable VT320 Programmer Reference Manual")))

(standard :id :dec-vt330-vt340 :kind :hardware :tier 1 :level 3 :status :stub
  :name "DEC VT330 / VT340 / VT340+ (Level 3 graphics terminals)"
  :includes (:dec-vt320 :dec-regis :dec-sixel (:ecma-48 :functions (NP PP PPA PPB PPR)))
  :emulates (:tek-4014)
  :sources ((:doc :dec-vt330-vt340-doc)))

(standard :id :dec-vt382 :kind :hardware :tier 1 :level 3 :status :stub
  :name "DEC VT382 (Kanji / Hangul / Thai Level 3 terminals)"
  :includes (:dec-vt320 :dec-sixel)
  :sources ((:doc :dec-vt382-doc)))

(standard :id :dec-vt420 :kind :hardware :tier 1 :level 4 :status :draft
  :name "DEC VT420 (DEC Level 4)"
  :includes ((:dec-vt320)
             (:ecma-48 :functions (SU SD NP PP PPA PPB PPR)))
  :reference-impl (:subjects (:xterm-420) :max-level 4 :stand-in t :cross-check (:ghostty-vt)
                   :notes "No VT420 emulator; xterm with decTerminalID 420 stands in and is the only DECRQCRA reference.")
  :notes "STD 070 p. 5-194 lists EBM FEAM FETM GATM MATM PUM SATM SRTM TSM TTM VEM as reportable but permanently reset. Registry presence records DECRQM recognition; these modes are omitted from the ECMA-48 edge because their set-state semantics are unavailable."
  :sources ((:doc :dec-vt420-doc)
            (:doc :dec-std-070 :where "Chapter 5, DECRQM implementation guideline, p. 5-194")))

(standard :id :dec-vt510 :kind :hardware :tier 1 :level 4 :status :stub
  :name "DEC VT510 (Level 4 text terminal with PC/ANSI emulations)"
  :includes ((:dec-vt420)
             (:ecma-48 :functions (CBT CHA CHT CNL CPL HPA HPR VPA VPR CRM)))
  :emulates (:wyse-60 :wyse-50 :wyse-120-150 :tvi-950 :tvi-925 :tvi-910 :adds-viewpoint-a2
             :sco-ansi-console :pcterm)
  :identify (:da1 ("?64"))
  :sources ((:doc :dec-vt510-doc)))

(standard :id :dec-vt520 :kind :hardware :tier 1 :level 5 :status :draft
  :name "DEC VT520 / VT525 (DEC Level 5)"
  :includes (:dec-vt510)
  :identify (:da1 ("?65"))
  :notes "DECSCUSR, DECST8C, DECTID and DECNCSM originate on the VT510; their behaviours live here while dec-vt510 remains a stub (VT510 RM function entries; VT520 RM chapter 5)."
  :reference-impl (:subjects (:xterm-520 :xterm-525) :max-level 5 :stand-in t :cross-check (:ghostty-vt)
                   :notes "No VT520 emulator runs; xterm with decTerminalID 520 stands in.")
  :sources ((:doc :dec-vt520-doc)))

(standard :id :dec-sixel :kind :protocol :tier 2 :status :stub
  :name "DEC Sixel Graphics"
  :detection (:da1-feature 4)
  :sources ((:doc :dec-std-070 :where "Chapter 9, Sixel Graphics Extension")))

(standard :id :dec-regis :kind :protocol :tier 2 :status :stub
  :name "DEC ReGIS (Remote Graphic Instruction Set)"
  :detection (:da1-feature 3)
  :sources ((:doc :dec-std-070 :where "Chapter 8, ReGIS Graphics Extension")))

(standard :id :sixel-modern :kind :protocol :tier 2 :status :stub
  :name "Sixel as implemented by modern emulators (DEC sixel plus the xterm deltas)"
  :includes (:dec-sixel (:xterm :functions (DECSIXEL XTSMGRAPHICS)))
  :sources ((:doc :vt3xx-gp :where "Chapter 14, Sixel Graphics")))

(standard :id :tek-4010 :kind :hardware :tier 2 :status :stub :encoding :tek
  :name "Tektronix 4010 / 4012 / 4013 storage-tube graphics terminal"
  :sources ((:doc :tek-4010-doc)))

(standard :id :tek-4014 :kind :hardware :tier 2 :status :stub :encoding :tek
  :name "Tektronix 4014 / 4015 (with Enhanced Graphics Module)"
  :includes (:tek-4010)
  :sources ((:doc :tek-4014-doc)))

(standard :id :tek-4105 :kind :hardware :tier 2 :status :stub :encoding :tek
  :name "Tektronix 4105 colour raster terminal (4100-series command language)"
  :includes (:tek-4014)
  :sources ((:doc :tek-4105-doc)))

(standard :id :tek-4107 :kind :hardware :tier 2 :status :stub :encoding :tek
  :name "Tektronix 4107 / 4109 (segments, views, pixel operations)"
  :includes (:tek-4105)
  :sources ((:doc :tek-4107-doc)))

(standard :id :xterm :kind :emulator :tier 3 :status :draft
  :name "XTerm extensions (xterm-originated control functions, modes and protocols)"
  :includes (:xterm-mouse :xterm-modified-keys :bracketed-paste :osc-52-clipboard
             :xterm-color-control :xterm-extended-sgr-color :xterm-alt-screen :xterm-title
             :xterm-queries :xterm-winops
             (:itu-t416-sgr-color :functions (SGR))
             (:ecma-48 :functions (CUP CPR))
             (:ecma-35 :functions (SCS LS0 LS1 LS2 LS3 LS1R LS2R LS3R SS2 SS3)))
  :deviates (:dec-vt220 :dec-vt420)
  :adopts (:aixterm-bright-colors :dec-sixel :dec-regis)
  :reference-impl (:subjects (:xterm-420 :xterm) :cross-check (:ghostty-vt))
  :sources ((:doc :ctlseqs :where "Secondary DA; Tertiary DA; CUP; Device Status Report, Ps = 6 (CPR)")))

(standard :id :xterm-terminal :kind :profile :tier 3 :status :draft
  :name "xterm, the terminal (default VT420 personality plus its own extensions)"
  :summary "What a program written for xterm relies on: the VT420 it acts as by default, and xterm's own control functions, modes and protocols."
  :includes ((:dec-vt420 :except (dec-vt220/reports/da2-reply-shape
                                   dec-vt420/reports/da3-reports-unit-id))
             :xterm)
  :emulates (:dec-vt52 :dec-vt100 :dec-vt102 :dec-vt125 :dec-vt131 :dec-vt220 :dec-vt240
             :dec-vt320 :dec-vt330-vt340 :dec-vt382 :dec-vt420 :dec-vt510 :dec-vt520 :tek-4014)
  :notes "xterm's own secondary and tertiary device attributes replies (xterm/queries/da2-has-three-parameters, xterm/queries/da3-uses-zero-unit-id) take the place of the DEC ones, which are excluded on the VT420 edge."
  :sources ((:doc :xterm-man :where "decTerminalID resource; the build default is vt420 (configure --with-terminal-id)")
            (:doc :ctlseqs)))

(standard :id :sunview-shelltool :kind :emulator :tier 3 :status :stub
  :name "Sun SunView shelltool / cmdtool (1986)"
  :summary "Origin node for XTWINOPS 1-8, 11, 13, 14, 18 and OSC I/l/L; holds no behaviours."
  :sources ((:doc :ctlseqs :where "XTWINOPS history")))

(standard :id :dtterm :kind :emulator :tier 3 :status :stub
  :name "CDE dtterm"
  :summary "Origin node for CSI 20/21 t and OSC 0/1/2 per the ctlseqs history; holds no behaviours."
  :sources ((:doc :dtterm-5)))

(standard :id :aixterm :kind :emulator :tier 3 :status :stub
  :name "IBM AIX aixterm (and the HFT console)"
  :summary "Origin node for SGR 90-97 / 100-107; holds no behaviours."
  :sources ((:doc :ctlseqs :where "SGR, aixterm colors")))

(standard :id :xterm-mouse :kind :protocol :tier 4 :status :draft :origin :xterm
  :name "XTerm mouse tracking (9, 1000-1007, 1015, 1016, alternate scroll)"
  :detection (:decrqm 1000)
  :notes "1015 behaviours carry :origin :rxvt-unicode."
  :reference-impl (:subjects (:xterm-420 :xterm) :cross-check (:ghostty-vt))
  :sources ((:doc :ctlseqs :where "Mouse Tracking")))

(standard :id :xterm-modified-keys :kind :protocol :tier 4 :status :draft :origin :xterm
  :name "XTerm keyboard encoding extensions (modifyOtherKeys, formatOtherKeys, PC-style keys)"
  :deviates (:dec-vt220)
  :reference-impl (:subjects (:xterm-420 :xterm) :cross-check (:ghostty-vt))
  :sources ((:doc :ctlseqs :where "PC-Style Function Keys")))

(standard :id :bracketed-paste :kind :protocol :tier 4 :status :draft :origin :xterm
  :name "Bracketed paste (DECSET 2004) and xterm readline paste modes"
  :detection (:decrqm 2004)
  :reference-impl (:subjects (:xterm-420 :xterm) :cross-check (:ghostty-vt))
  :sources ((:doc :ctlseqs :where "Bracketed Paste Mode")))

(standard :id :osc-52-clipboard :kind :protocol :tier 4 :status :draft :origin :xterm
  :name "OSC 52 Manipulate Selection Data"
  :reference-impl (:subjects (:xterm-420) :cross-check (:ghostty-vt))
  :sources ((:doc :ctlseqs :where "OSC 52")))

(standard :id :xterm-color-control :kind :protocol :tier 4 :status :draft :origin :xterm
  :name "XTerm palette and dynamic colour control (OSC 4/5/6, 10-19, 104-119, XTPUSHCOLORS)"
  :reference-impl (:subjects (:xterm-420) :cross-check (:ghostty-vt))
  :sources ((:doc :ctlseqs :where "Operating System Commands")))

(standard :id :xterm-extended-sgr-color :kind :protocol :tier 4 :status :draft :origin :xterm
  :name "Indexed (88/256) and direct-colour SGR 38/48"
  :deviates (:ecma-48 :itu-t416-sgr-color)
  :notes "Semicolon direct colour carries :origin :konsole."
  :reference-impl (:subjects (:xterm-420) :cross-check (:ghostty-vt))
  :sources ((:doc :ctlseqs :where "SGR")))

(standard :id :xterm-alt-screen :kind :protocol :tier 4 :status :draft :origin :xterm
  :name "XTerm alternate screen buffer (47, 1046-1049, ED 3)"
  :detection (:decrqm 1049)
  :reference-impl (:subjects (:xterm-420) :cross-check (:ghostty-vt))
  :sources ((:doc :ctlseqs :where "The Alternate Screen Buffer")))

(standard :id :xterm-title :kind :protocol :tier 4 :status :draft :origin :xterm
  :name "XTerm window and icon titles (OSC 0/1/2, title stack, title modes)"
  :notes "OSC 0/1/2 and CSI 20/21 t carry :origin :dtterm."
  :reference-impl (:subjects (:xterm-420) :cross-check (:ghostty-vt))
  :sources ((:doc :ctlseqs :where "Title Modes")))

(standard :id :xterm-queries :kind :protocol :tier 4 :status :draft :origin :xterm
  :name "XTerm identification and state queries (XTGETTCAP, XTVERSION, XTREPORTSGR, XTCHECKSUM)"
  :reference-impl (:subjects (:xterm-420) :cross-check (:ghostty-vt))
  :sources ((:doc :ctlseqs :where "Device-Control functions")))

(standard :id :xterm-winops :kind :protocol :tier 4 :status :draft :origin :sunview-shelltool
  :name "XTWINOPS window manipulation (CSI Ps;Ps;Ps t)"
  :conflicts-with ((:ansi-bbs :note "CSI t is SyncTERM 24-bit colour"))
  :notes "Per-op origins: sunview-shelltool for 1-8, 11, 13, 14, 18; dtterm for 20/21; xterm for the rest."
  :reference-impl (:subjects (:xterm-420) :cross-check (:ghostty-vt))
  :sources ((:doc :ctlseqs :where "XTWINOPS")))

(standard :id :aixterm-bright-colors :kind :protocol :tier 4 :status :stub :origin :aixterm
  :name "aixterm 16-colour SGR (90-97 / 100-107)"
  :deviates (:ecma-48)
  :sources ((:doc :ctlseqs :where "SGR, aixterm colors")))

(standard :id :rxvt :kind :emulator :tier 3 :status :stub
  :name "rxvt (classic, 2.x) own extensions"
  :includes (:dec-vt102)
  :adopts (:xterm-mouse :xterm-alt-screen :xterm-color-control :xterm-title)
  :deviates (:xterm :dec-vt220)
  :sources ((:doc :rxvt-doc)))

(standard :id :rxvt-unicode :kind :emulator :tier 3 :status :stub
  :name "rxvt-unicode (urxvt) own extensions"
  :includes (:rxvt)
  :adopts (:xterm-mouse :bracketed-paste :xterm-alt-screen :xterm-extended-sgr-color
           :aixterm-bright-colors)
  :deviates (:xterm :ecma-48)
  :sources ((:doc :rxvt-unicode-doc)))

(standard :id :eterm :kind :emulator :tier 3 :status :stub
  :name "Eterm (Enlightenment terminal) own extensions"
  :includes (:rxvt)
  :sources ((:doc :eterm-doc)))

(standard :id :aterm :kind :profile :tier 3 :status :stub
  :name "aterm (AfterStep terminal)"
  :includes (:rxvt)
  :sources ((:doc :aterm-doc)))

(standard :id :mrxvt :kind :emulator :tier 3 :status :stub
  :name "mrxvt (multi-tabbed rxvt)"
  :includes (:rxvt)
  :sources ((:doc :mrxvt-doc)))

(standard :id :st :kind :profile :tier 3 :status :stub
  :name "st (suckless simple terminal)"
  :includes ((:dec-vt102 :without (:dec-vt52)
              :except (dec-vt100/modes/deccolm-selects-column-count
                       dec-vt100/modes/deccolm-clears-screen-and-homes
                       dec-vt100/modes/decanm-reset-enters-vt52-mode
                       dec-vt100/lines/decdwl-halves-line-width
                       dec-vt100/lines/decdhl-halves-line-width
                       dec-vt100/lines/erase-restores-single-width
                       dec-vt102/printer/decpex-selects-print-extent
                       dec-vt102/printer/decpff-controls-form-feed
                       dec-vt100/rendering/decdwl-doubles-glyph-width
                       dec-vt100/rendering/decdhl-draws-two-halves)))
  :adopts (:xterm-mouse :bracketed-paste :osc-52-clipboard :xterm-alt-screen
           :xterm-extended-sgr-color)
  :notes "The retained DEC edge is a provisional test selection, not a full VT102 claim. st 0.9.3 tsetmode ignores DECANM, DECCOLM, DECPEX and DECPFF; tdectest implements alignment only, not double-width or double-height lines. MC printer operations remain selected independently of printer-sink observability."
  :sources ((:doc :st-doc :where "st 0.9.3 st.c, tsetmode and tdectest")))

(standard :id :putty :kind :emulator :tier 3 :status :stub
  :name "PuTTY / pterm terminal emulation"
  :adopts (:xterm-mouse :bracketed-paste :xterm-alt-screen :supdup)
  :emulates (:dec-vt52 :dec-vt102 :dec-vt220 :sco-ansi-console :linux-console)
  :sources ((:doc :putty-doc)))

(standard :id :tera-term :kind :emulator :tier 3 :status :stub
  :name "Tera Term control function set"
  :emulates (:dec-vt100 :dec-vt220 :dec-vt320 :dec-vt382 :tek-4010)
  :notes "The catalog's profile-of ecma-48 awaits a function list."
  :sources ((:doc :tera-term-doc)))

(standard :id :securecrt :kind :profile :tier 3 :status :stub
  :name "SecureCRT (VanDyke) emulations"
  :emulates (:dec-vt100 :dec-vt220 :dec-vt320 :sco-ansi-console :linux-console :wyse-50 :tvi-925)
  :sources ((:doc :securecrt-doc)))

(standard :id :kitty :kind :emulator :tier 3 :status :draft
  :name "kitty terminal protocol extensions"
  :includes (:kitty-keyboard-protocol :kitty-graphics-protocol :kitty-text-sizing-osc66
             :kitty-desktop-notifications-osc99 :kitty-pointer-shapes-osc22
             :kitty-color-protocol-osc21 :kitty-clipboard-osc5522 :kitty-dnd-osc72
             :kitty-remote-control :styled-underlines)
  :deviates (:xterm :ecma-48)
  :reference-impl (:subjects (:kitty) :cross-check (:ghostty-vt))
  :sources ((:doc :kitty-doc)))

(standard :id :kitty-terminal :kind :profile :tier 3 :status :stub
  :name "kitty, the terminal"
  :summary "What a program written for kitty relies on. Only kitty's own protocols are listed so far; its VT base is not yet audited."
  :includes (:kitty)
  :sources ((:doc :kitty-doc)))

(standard :id :ghostty :kind :emulator :tier 3 :status :stub
  :name "Ghostty VT behaviour and own clarifications"
  :sources ((:doc :ghostty-doc)))

(standard :id :wezterm :kind :emulator :tier 3 :status :stub
  :name "WezTerm own escape-sequence extensions"
  :adopts (:tmux-control-mode :sixel-modern)
  :deviates (:itu-t416-sgr-color :mintty)
  :notes "SGR 73-75 originate in mintty; DCS 1000 q is tmux control mode."
  :sources ((:doc :wezterm-doc)))

(standard :id :iterm2 :kind :emulator :tier 3 :status :stub
  :name "iTerm2 proprietary escape codes"
  :includes (:iterm2-inline-images :osc9-notification :iterm2-session-status-osc21337)
  :adopts (:osc8-hyperlinks :osc7-cwd)
  :deviates (:xterm)
  :sources ((:doc :iterm2-doc)))

(standard :id :contour :kind :emulator :tier 3 :status :stub
  :name "Contour VT extensions"
  :includes (:terminal-unicode-core :color-scheme-updates-2031 :synchronized-output-2026)
  :adopts (:sixel-modern)
  :sources ((:doc :contour-doc)))

(standard :id :foot :kind :emulator :tier 3 :status :stub
  :name "foot own extensions"
  :adopts (:sixel-modern)
  :deviates (:xterm)
  :sources ((:doc :foot-doc)))

(standard :id :vte :kind :emulator :tier 3 :status :stub
  :name "VTE (GNOME Terminal, Console, Ptyxis, ...) own extensions"
  :includes (:osc8-hyperlinks)
  :adopts (:sixel-modern)
  :sources ((:doc :vte-doc)))

(standard :id :mintty :kind :emulator :tier 3 :status :stub
  :name "mintty control sequences"
  :adopts (:sixel-modern)
  :deviates (:xterm)
  :notes "Owns SGR 73-75 (superscript/subscript, mintty 3.0.1)."
  :sources ((:doc :mintty-doc)))

(standard :id :windows-terminal :kind :emulator :tier 3 :status :stub
  :name "Windows Terminal extensions"
  :includes (:win32-input-mode)
  :adopts (:sixel-modern)
  :sources ((:doc :windows-terminal-doc)))

(standard :id :alacritty :kind :emulator :tier 3 :status :stub
  :name "Alacritty (no own extensions)"
  :sources ((:doc :alacritty-doc)))

(standard :id :rio :kind :emulator :tier 3 :status :stub
  :name "Rio terminal own extensions"
  :includes (:glyph-protocol)
  :sources ((:doc :rio-doc)))

(standard :id :konsole :kind :emulator :tier 3 :status :stub
  :name "Konsole own extensions"
  :adopts (:sixel-modern)
  :deviates (:xterm)
  :sources ((:doc :konsole-doc)))

(standard :id :terminology :kind :emulator :tier 3 :status :stub
  :name "Terminology (Enlightenment) extended escapes"
  :deviates (:ecma-35)
  :sources ((:doc :terminology-doc)))

(standard :id :xtermjs :kind :emulator :tier 3 :status :stub
  :name "xterm.js"
  :adopts (:sixel-modern)
  :sources ((:doc :xtermjs-doc)))

(standard :id :mlterm :kind :emulator :tier 3 :status :stub
  :name "mlterm configuration protocol"
  :adopts (:sixel-modern)
  :sources ((:doc :mlterm-doc)))

(standard :id :tabby :kind :emulator :tier 3 :status :stub
  :name "Tabby (xterm.js-based terminal; not nixpkgs#tabby)"
  :sources ((:doc :tabby-doc)))

(standard :id :warp :kind :emulator :tier 3 :status :stub
  :name "Warp shell-integration DCS hooks"
  :sources ((:doc :warp-doc)))

(standard :id :ratty :kind :emulator :tier 3 :status :stub
  :name "Ratty (orhun/ratty) and the Ratty Graphics Protocol"
  :sources ((:doc :ratty-doc)))

(standard :id :apple-terminal :kind :emulator :tier 3 :status :stub
  :name "macOS Terminal.app"
  :includes (:osc7-cwd)
  :sources ((:doc :wezterm-shell-integration)))

(standard :id :libvterm :kind :emulator :tier 3 :status :stub
  :name "libvterm (Neovim / Vim :terminal / emacs-libvterm)"
  :adopts (:fixterms)
  :notes "nixpkgs#libvterm-neovim 0.3.3; nixpkgs#libvterm is a different library."
  :sources ((:doc :libvterm-doc)))

(standard :id :hterm :kind :emulator :tier 3 :status :stub
  :name "hterm (ChromeOS Terminal / Secure Shell)"
  :adopts (:osc9-notification :osc777-notify :iterm2-inline-images)
  :sources ((:doc :hterm-doc)))

(standard :id :domterm :kind :emulator :tier 3 :status :stub
  :name "DomTerm"
  :adopts (:osc133-semantic-prompts)
  :sources ((:doc :domterm-doc)))

(standard :id :zutty :kind :emulator :tier 3 :status :stub
  :name "Zutty"
  :notes "Claims VT52-VT520 emulation and regression-tests against vttest; a second oracle, scored through subject claims."
  :sources ((:doc :zutty-doc)))

(standard :id :kermit-95 :kind :emulator :tier 3 :status :stub
  :name "Kermit 95 (ckwin) terminal emulations"
  :emulates (:dec-vt52 :dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dg-dasher-d200 :dg-dasher-d4xx
             :hazeltine-1500 :heath-h19 :hp-2621 :hpterm :ibm-3151 :at386-console
             :sco-ansi-console :sun-console :tvi-910 :tvi-925 :tvi-950 :wyse-30 :wyse-50 :wyse-60
             :wyse-120-150 :wyse-370 :qnx-console :sni-97801-ba80 :aixterm)
  :adopts (:avatar)
  :sources ((:doc :kermit-95-doc)))

(standard :id :hpterm :kind :emulator :tier 3 :status :stub
  :name "HP-UX hpterm"
  :emulates (:hp-2392a)
  :sources ((:doc :hpterm-doc)))

(standard :id :kitty-keyboard-protocol :kind :protocol :tier 4 :status :draft :origin :kitty
  :name "kitty comprehensive keyboard protocol (CSI u progressive enhancement)"
  :reference-impl (:subjects (kitty) :cross-check (ghostty-vt))
  :detection (:query (:csi "?" #\u) (:csi :private "?" :params (:int) :final #\u))
  :deviates (:fixterms :xterm-modified-keys)
  :sources ((:doc :kitty-keyboard-protocol-doc)))

(standard :id :kitty-graphics-protocol :kind :protocol :tier 4 :status :draft :origin :kitty
  :name "kitty terminal graphics protocol (APC G)"
  :reference-impl (:subjects (kitty))
  :sources ((:doc :kitty-graphics-protocol-doc)))

(standard :id :kitty-text-sizing-osc66 :kind :protocol :tier 4 :status :stub :origin :kitty
  :name "kitty text sizing protocol (OSC 66)"
  :sources ((:doc :kitty-text-sizing-osc66-doc)))

(standard :id :kitty-desktop-notifications-osc99 :kind :protocol :tier 4 :status :stub :origin :kitty
  :name "kitty desktop notifications (OSC 99)"
  :sources ((:doc :kitty-desktop-notifications-osc99-doc)))

(standard :id :kitty-pointer-shapes-osc22 :kind :protocol :tier 4 :status :stub :origin :kitty
  :name "Mouse pointer shapes (OSC 22, kitty-specified)"
  :conflicts-with ((:xterm :note "xterm's own OSC 22 pointer names"))
  :sources ((:doc :kitty-pointer-shapes-osc22-doc)))

(standard :id :kitty-color-protocol-osc21 :kind :protocol :tier 4 :status :stub :origin :kitty
  :name "kitty colour control (OSC 21) and colour stack (OSC 30001/30101)"
  :sources ((:doc :kitty-color-protocol-osc21-doc)))

(standard :id :kitty-clipboard-osc5522 :kind :protocol :tier 4 :status :stub :origin :kitty
  :name "kitty clipboard protocol (OSC 5522)"
  :sources ((:doc :kitty-clipboard-osc5522-doc)))

(standard :id :kitty-dnd-osc72 :kind :protocol :tier 4 :status :stub :origin :kitty
  :name "kitty drag and drop protocol (OSC 72)"
  :sources ((:doc :kitty-dnd-osc72-doc)))

(standard :id :kitty-remote-control :kind :protocol :tier 4 :status :stub :origin :kitty
  :name "kitty remote control (DCS @kitty-cmd / kitten @)"
  :sources ((:doc :kitty-remote-control-doc)))

(standard :id :styled-underlines :kind :protocol :tier 4 :status :stub :origin :unverified
  :name "Styled and coloured underlines (SGR 4:n, 58, 59)"
  :deviates (:itu-t416-sgr-color :ecma-48)
  :notes "kitty origin is plausible but undated; mintty and hterm have variants."
  :sources ((:doc :styled-underlines-doc)))

(standard :id :iterm2-inline-images :kind :protocol :tier 4 :status :stub :origin :iterm2
  :name "iTerm2 Inline Images Protocol (OSC 1337 File= / MultipartFile)"
  :sources ((:doc :iterm2-inline-images-doc)))

(standard :id :iterm2-session-status-osc21337 :kind :protocol :tier 4 :status :stub :origin :iterm2
  :name "iTerm2 session status (OSC 21337)"
  :sources ((:doc :iterm2-session-status-osc21337-doc)))

(standard :id :synchronized-output-2026 :kind :protocol :tier 4 :status :draft
  :origin (:disputed :iterm2 :contour)
  :name "Synchronized output (DEC private mode 2026)"
  :detection (:decrqm 2026)
  :notes "foot attributes 2026 to terminal-wg, which has no catalog id."
  :reference-impl (:subjects () :unavailable-reference "Contour origin adapter is outside this wave; origin remains disputed with iTerm2."
                   :cross-check (ghostty-vt kitty ghostty))
  :sources ((:doc :synchronized-output-2026-doc)))

(standard :id :color-scheme-updates-2031 :kind :protocol :tier 4 :status :stub :origin :contour
  :name "Dark/light colour-scheme reports (DEC 2031, DSR ?996 / CSI ? 997 n)"
  :detection (:decrqm 2031)
  :sources ((:doc :color-scheme-updates-2031-doc)))

(standard :id :visibility-reports-2033 :kind :protocol :tier 4 :status :stub :origin :unverified
  :name "Terminal visibility reports (DEC 2033)"
  :detection (:decrqm 2033)
  :notes "Origin is the rockorager spec (no catalog id). The query is DSR ?998; the reply is CSI ? 999 ; 1|2 n."
  :sources ((:doc :visibility-reports-2033-doc)))

(standard :id :in-band-resize-2048 :kind :protocol :tier 4 :status :draft :origin :unverified
  :name "In-band window resize notifications (DEC 2048)"
  :detection (:decrqm 2048)
  :notes "Origin is the rockorager spec (no catalog id)."
  :reference-impl (:subjects () :unavailable-reference "Originating implementation is not established; library observations are cross-checks only."
                   :cross-check (ghostty-vt ghostty foot))
  :sources ((:doc :in-band-resize-2048-doc)))

(standard :id :osc8-hyperlinks :kind :protocol :tier 4 :status :draft
  :origin (:disputed :vte :iterm2)
  :name "OSC 8 hyperlinks"
  :reference-impl (:subjects () :unavailable-reference "VTE origin adapter is outside this wave; origin remains disputed with iTerm2."
                   :cross-check (ghostty-vt))
  :sources ((:doc :osc8-hyperlinks-doc)))

(standard :id :osc133-semantic-prompts :kind :protocol :tier 4 :status :stub :origin :unverified
  :name "Semantic prompts / shell integration (OSC 133, FinalTerm lineage)"
  :notes "FinalTerm has no catalog id; the Bothner extensions are DomTerm's."
  :sources ((:doc :osc133-semantic-prompts-doc)))

(standard :id :vscode-shell-integration-osc633 :kind :protocol :tier 4 :status :stub
  :origin :unverified
  :name "VS Code terminal shell integration (OSC 633)"
  :includes (:osc133-semantic-prompts)
  :sources ((:doc :vscode-shell-integration-osc633-doc)))

(standard :id :conemu-osc9 :kind :protocol :tier 4 :status :stub :origin :unverified
  :name "ConEmu OSC 9 subcommands (9;1 .. 9;12)"
  :conflicts-with ((:osc9-notification :note "OSC 9"))
  :notes "ConEmu has no catalog id."
  :sources ((:doc :conemu-osc9-doc)))

(standard :id :osc9-4-progress :kind :protocol :tier 4 :status :stub :origin :unverified
  :name "OSC 9;4 progress reports"
  :notes "From ConEmu; adopted by mintty and Windows Terminal. OSC 7501 rev 0.4 supersedes it once a 7501 report arrives."
  :sources ((:doc :mintty-doc :where "OSC 9;4")))

(standard :id :osc9-notification :kind :protocol :tier 4 :status :stub :origin :iterm2
  :name "iTerm2 OSC 9 desktop notification"
  :deviates (:conemu-osc9)
  :conflicts-with ((:conemu-osc9 :note "OSC 9"))
  :sources ((:doc :iterm2-doc :where "OSC 9")))

(standard :id :osc777-notify :kind :protocol :tier 4 :status :stub
  :origin (:disputed :rxvt-unicode :terminology :vte)
  :name "OSC 777 notify convention"
  :sources ((:doc :osc777-notify-doc)))

(standard :id :osc3008-context :kind :protocol :tier 4 :status :stub :origin :unverified
  :name "UAPI.15 hierarchical context signalling (OSC 3008)"
  :sources ((:doc :osc3008-context-doc)))

(standard :id :osc7501-program-status :kind :protocol :tier 4 :status :stub :origin :unverified
  :name "Program Status Protocol (OSC 7501, rev 0.4)"
  :notes "Authored by Mitchell Hashimoto (Ghostty / Superlogical); pin the revision."
  :sources ((:doc :osc7501-program-status-doc)))

(standard :id :osc7-cwd :kind :protocol :tier 4 :status :stub :origin :apple-terminal
  :name "OSC 7 working directory (file:// URL)"
  :sources ((:doc :iterm2-doc :where "OSC 7")))

(standard :id :glyph-protocol :kind :protocol :tier 4 :status :stub :origin :rio
  :name "Glyph Protocol (APC 25a1; runtime PUA glyph registration)"
  :sources ((:doc :glyph-protocol-doc)))

(standard :id :win32-input-mode :kind :protocol :tier 4 :status :stub :origin :windows-terminal
  :name "win32-input-mode (DECSET 9001 key-event encoding)"
  :detection (:decrqm 9001)
  :sources ((:doc :windows-terminal-doc)))

(standard :id :fixterms :kind :protocol :tier 4 :status :stub
  :name "fixterms (LeoNerd: CSI codepoint;modifier u)"
  :sources ((:doc :fixterms-doc)))

(standard :id :tmux-terminfo-extensions :kind :protocol :tier 4 :status :stub :origin :tmux
  :name "tmux/screen user-defined terminfo capabilities (Tc, RGB, Smulx, Setulc, Ss/Se, Ms, Sync)"
  :sources ((:doc :tmux-doc :where "TERMINFO EXTENSIONS")))

(standard :id :ncurses-user-caps :kind :protocol :tier 4 :status :stub
  :name "ncurses user_caps(5) extended terminfo capabilities"
  :includes (:tmux-terminfo-extensions)
  :sources ((:doc :ncurses-user-caps-doc)))

(standard :id :tmux-control-mode :kind :protocol :tier 4 :status :stub :origin :tmux
  :name "tmux control mode (tmux -C / -CC)"
  :sources ((:doc :tmux-control-mode-doc)))

(standard :id :unicode-uax11-east-asian-width :kind :spec :tier 5 :status :stub
  :name "Unicode UAX #11 East Asian Width (as applied to cell width)"
  :parameters ((:unicode :type :version))
  :sources ((:doc :uax11)))

(standard :id :unicode-uax29-grapheme-clusters :kind :spec :tier 5 :status :stub
  :name "Unicode UAX #29 extended grapheme clusters (as applied to terminals)"
  :parameters ((:unicode :type :version))
  :sources ((:doc :uax29)))

(standard :id :unicode-uts51-emoji-presentation :kind :spec :tier 5 :status :stub
  :name "Unicode UTS #51 emoji presentation, VS15/VS16 and ZWJ as they bear on width"
  :parameters ((:unicode :type :version))
  :includes (:unicode-uax11-east-asian-width :unicode-uax29-grapheme-clusters)
  :sources ((:doc :uts51)))

(standard :id :unicode-uax9-bidi :kind :spec :tier 5 :status :stub
  :name "Unicode UAX #9 bidirectional algorithm"
  :parameters ((:unicode :type :version))
  :sources ((:doc :uax9)))

(standard :id :ecma-tr-53 :kind :spec :tier 5 :status :stub
  :name "ECMA TR/53 Handling of bidirectional text in ECMA-48"
  :sources ((:doc :ecma-tr-53-doc)))

(standard :id :wcwidth-spec :kind :protocol :tier 5 :status :draft
  :name "wcwidth specification (python-wcwidth, measured by ucs-detect)"
  :parameters ((:unicode :type :version))
  :includes (:unicode-uts51-emoji-presentation)
  :deviates (:terminal-unicode-core)
  :reference-impl (:subjects () :unavailable-reference "The numerical reference is a pinned algorithm artifact, not a reference terminal; terminal observations are cross-checks only."
                   :cross-check (ghostty-vt))
  :sources ((:doc :wcwidth-spec-doc)))

(standard :id :terminal-unicode-core :kind :protocol :tier 5 :status :draft :origin :contour
  :name "Terminal Unicode Core (DEC mode 2027 grapheme clustering)"
  :parameters ((:unicode :type :version))
  :includes (:unicode-uts51-emoji-presentation)
  :deviates (:wcwidth-spec)
  :detection (:decrqm 2027)
  :reference-impl (:subjects () :unavailable-reference "Contour origin adapter is outside this wave; mode-positive library observations are cross-checks only."
                   :cross-check (ghostty-vt))
  :sources ((:doc :terminal-unicode-core-doc)))

(standard :id :terminal-wg-bidi :kind :protocol :tier 5 :status :stub
  :name "Terminal-WG BiDi in Terminal Emulators (ECMA-48 BDSM/SCP profile)"
  :includes (:unicode-uax9-bidi (:ecma-48 :functions (BDSM SCP)))
  :deviates (:ecma-48 :ecma-tr-53)
  :sources ((:doc :terminal-wg-bidi-doc)))

(standard :id :linux-console :kind :emulator :tier 6 :status :draft
  :name "Linux virtual console (VT / fbcon / vgacon, TERM=linux)"
  :parameters ((:kernel :type :version))
  :includes ((:dec-vt102 :without (:dec-vt52)
              :except (dec-vt100/modes/deccolm-selects-column-count)))
  :adopts (:xterm-mouse
           (:xterm-alt-screen :when (>= :kernel "6.18"))
           (:bracketed-paste :when (>= :kernel "6.16")))
  :deviates (:xterm :dec-vt102 :xterm-alt-screen :bracketed-paste :ecma-48)
  :notes "The L2 linux-gates ledger pairs upstream ancestry with cold fbcon receipts: 2004 from v6.16 (80fa7a033785; cold-6_15/6_16 bracketed-paste), visible 1049 from v6.18 (23743ba64709; cold-6_17/6_18 alternate-screen), and the tested colon RGB forms from v7.1 (fa4268cfe899; cold-7_0/7_1 colon-colour). The pinned v6.18 restores visible cells, not the Unicode shadow (5eb608319bb5; review-6_18/7_0 alternate-screen). There are no 47/1047/1048 or DECRQM claims, and the Linux extension to ECMA-48 SGR maps RGB operands to palette attributes, not a claim of T.416 conformance. DECCOLM column-count selection requires an external resizecons-style hardware change; clearing and homing remain selected."
  :sources ((:doc :console-codes-4 :where "DEC Private Mode (DECSET/DECRST), ESC [ ? 3 h; resizecons prerequisite")))

(standard :id :kmscon :kind :emulator :tier 6 :status :stub
  :name "kmscon / libtsm (TERM=kmscon)"
  :includes (:dec-vt220)
  :adopts (:xterm-mouse :xterm-alt-screen)
  :deviates (:linux-console)
  :sources ((:doc :kmscon-doc)))

(standard :id :freebsd-teken :kind :emulator :tier 6 :status :stub
  :name "FreeBSD vt(4) console with teken (TERM=xterm)"
  :includes ((:dec-vt100 :without (:dec-vt52)))
  :notes "Never delivers replies (termteken_respond is #if 0)."
  :sources ((:doc :freebsd-teken-doc)))

(standard :id :freebsd-cons25 :kind :emulator :tier 6 :status :stub
  :name "FreeBSD syscons cons25 emulation"
  :deviates (:sco-ansi-console :dec-vt100)
  :notes "The catalog's profile-of ecma-48 awaits a function list."
  :sources ((:doc :freebsd-cons25-doc)))

(standard :id :bsd-wscons-vt100 :kind :emulator :tier 6 :status :stub
  :name "NetBSD/OpenBSD wscons wsemul_vt100"
  :includes ((:dec-vt220 :without (:dec-vt52)))
  :sources ((:doc :bsd-wscons-vt100-doc)))

(standard :id :sun-console :kind :emulator :tier 6 :status :stub
  :name "Sun workstation console (TERM=sun)"
  :notes "The catalog's profile-of ecma-48 awaits a function list."
  :sources ((:doc :sun-console-doc)))

(standard :id :illumos-tem :kind :emulator :tier 6 :status :stub
  :name "illumos/Solaris x86 tem (TERM=sun-color)"
  :includes (:sun-console)
  :adopts (:xterm-extended-sgr-color :aixterm-bright-colors)
  :sources ((:doc :illumos-tem-doc)))

(standard :id :gnu-hurd-console :kind :emulator :tier 6 :status :stub
  :name "GNU Hurd console server (TERM=hurd)"
  :notes "The catalog's profile-of ecma-48 awaits a source read and a function list."
  :sources ((:doc :gnu-hurd-console-doc)))

(standard :id :at386-console :kind :emulator :tier 6 :status :stub
  :name "AT386 console (SVR4/UnixWare display(7), GNU Mach kd.c)"
  :includes (:ansi-x3-64)
  :deviates (:ecma-48 :itu-t416-sgr-color)
  :sources ((:doc :at386-console-doc)))

(standard :id :sco-ansi-console :kind :emulator :tier 6 :status :stub
  :name "SCO OpenServer / XENIX console (SCO ANSI)"
  :includes (:ansi-x3-64)
  :deviates (:ecma-48 :ansi-sys)
  :sources ((:doc :sco-ansi-console-doc)))

(standard :id :qnx-console :kind :emulator :tier 6 :status :stub
  :name "QNX console (QNX ANSI, qansi)"
  :sources ((:doc :kermit-95-termtypes)))

(standard :id :windows-conhost-vt :kind :emulator :tier 6 :status :stub
  :name "Windows Console Host (conhost/OpenConsole) VT processing"
  :parameters ((:build :type :version))
  :includes ((:dec-vt520)
             (:dec-vt52 :under (:mode :decanm :reset) :enter (:csi "?2" #\l) :exit (:esc #\<))
             (:win32-input-mode))
  :adopts (:dec-sixel :xterm-mouse :bracketed-paste :synchronized-output-2026
           :terminal-unicode-core :conemu-osc9 :osc133-semantic-prompts :osc8-hyperlinks)
  :notes "Source DA1 is ?61;4;6;7;14;21;22;23;24;28;32;42c, contradicting Microsoft Learn's ?1;0c."
  :sources ((:doc :windows-conhost-vt-doc)))

(standard :id :windows-conpty :kind :protocol :tier 6 :status :stub
  :name "Windows Pseudoconsole (ConPTY) host-terminal protocol"
  :includes (:win32-input-mode)
  :notes "Hosted by windows-conhost-vt; version-keyed before and after 1.22."
  :sources ((:doc :windows-conpty-doc)))

(standard :id :ansi-sys :kind :emulator :tier 6 :status :stub
  :name "MS-DOS / PC-DOS ANSI.SYS console driver"
  :deviates (:ecma-48 :ansi-x3-64)
  :conflicts-with ((:dec-vt420 :note "CSI s is SCOSC here and DECSLRM with DECLRMM"))
  :sources ((:doc :ms-dos-source) (:doc :ansi-sys-6-22)))

(standard :id :ansi-bbs :kind :emulator :tier 6 :status :stub
  :name "ANSI-BBS dialect (BANSI, CTerm/SyncTERM, ANSI music, DoorWay)"
  :includes (:ansi-sys)
  :deviates (:ecma-48)
  :sources ((:doc :ansi-bbs-doc)))

(standard :id :ansi-art :kind :protocol :tier 6 :status :stub
  :name "ANSI art rendering (CP437, iCE colours, SAUCE, 80-column immediate wrap)"
  :includes (:ansi-sys)
  :deviates (:ecma-48)
  :sources ((:doc :ansi-art-doc)))

(standard :id :avatar :kind :protocol :tier 6 :status :stub
  :name "AVATAR / AVT/0+ BBS terminal protocol (FSC-0025, FSC-0037)"
  :sources ((:doc :avatar-doc)))

(standard :id :ripscrip :kind :protocol :tier 6 :status :stub
  :name "RIPscrip 1.54 BBS vector graphics"
  :sources ((:doc :ripscrip-doc)))

(standard :id :gnu-screen :kind :emulator :tier 7 :status :stub
  :name "GNU screen virtual terminal (TERM=screen)"
  :includes ((:dec-vt100 :without (:dec-vt52)
              :except (dec-vt100/lines/decdwl-halves-line-width
                       dec-vt100/lines/decdhl-halves-line-width
                       dec-vt100/lines/erase-restores-single-width
                       dec-vt100/rendering/decdwl-doubles-glyph-width
                       dec-vt100/rendering/decdhl-draws-two-halves)))
  :notes "The retained DEC edge is a provisional test selection. The manual explicitly excludes double-high and double-wide characters, including dependent line-width interactions."
  :sources ((:doc :gnu-screen-doc :where "Bugs: unsupported double-high and double-wide characters")))

(standard :id :tmux :kind :emulator :tier 7 :status :stub
  :name "tmux virtual terminal and outer-terminal feature model"
  :includes (:tmux-terminfo-extensions :tmux-control-mode)
  :adopts (:xterm-mouse :bracketed-paste :synchronized-output-2026 :color-scheme-updates-2031
           :dec-sixel :kitty-graphics-protocol :osc8-hyperlinks)
  :notes "Implements screen's ESC k title; those behaviours are homed here with :origin :gnu-screen."
  :sources ((:doc :tmux-doc)))

(standard :id :dvtm :kind :profile :tier 7 :status :stub
  :name "dvtm virtual terminal"
  :includes ((:rxvt :without (:dec-vt52)) (:dec-vt100 :without (:dec-vt52)))
  :sources ((:doc :dvtm-doc)))

(standard :id :mosh :kind :profile :tier 7 :status :stub
  :name "mosh terminal emulator subset"
  :adopts (:xterm-mouse :bracketed-paste :osc-52-clipboard)
  :notes "The catalog's profile-of ecma-48 awaits a function list."
  :sources ((:doc :mosh-doc)))

(standard :id :emacs-term :kind :emulator :tier 7 :status :stub
  :name "Emacs term.el / ansi-term (TERM=eterm-color)"
  :includes ((:dec-vt100 :without (:dec-vt52)))
  :sources ((:doc :emacs-term-doc)))

(standard :id :zellij :kind :emulator :tier 7 :status :stub
  :name "Zellij terminal multiplexer"
  :sources ((:doc :zellij-doc)))

(standard :id :lsi-adm3a :kind :hardware :tier 8 :status :stub
  :name "Lear Siegler ADM-3A"
  :sources ((:doc :lsi-adm3a-doc)))

(standard :id :lsi-adm5 :kind :hardware :tier 8 :status :stub
  :name "Lear Siegler ADM-5"
  :includes (:lsi-adm3a)
  :sources ((:doc :lsi-adm5-doc)))

(standard :id :lsi-adm31 :kind :hardware :tier 8 :status :stub
  :name "Lear Siegler ADM-31 (protected fields)"
  :includes (:lsi-adm3a)
  :sources ((:doc :lsi-adm31-doc)))

(standard :id :tvi-912-920 :kind :hardware :tier 8 :status :stub
  :name "TeleVideo TVI-912 / TVI-920"
  :includes (:lsi-adm3a)
  :sources ((:doc :tvi-912-920-doc)))

(standard :id :tvi-910 :kind :hardware :tier 8 :status :stub
  :name "TeleVideo Model 910 / 910 Plus"
  :includes (:lsi-adm3a)
  :deviates (:tvi-912-920)
  :sources ((:doc :tvi-910-doc)))

(standard :id :tvi-925 :kind :hardware :tier 8 :status :stub
  :name "TeleVideo 925"
  :includes (:tvi-912-920 :tvi-910)
  :sources ((:doc :tvi-925-doc)))

(standard :id :tvi-950 :kind :hardware :tier 8 :status :stub
  :name "TeleVideo 950 (incl. 955 variant)"
  :includes (:tvi-912-920)
  :sources ((:doc :tvi-950-doc)))

(standard :id :qume-qvt102 :kind :hardware :tier 8 :status :stub
  :name "Qume QVT-101/102/108"
  :includes (:tvi-912-920)
  :deviates (:tvi-912-920)
  :sources ((:doc :qume-qvt102-doc)))

(standard :id :wyse-30 :kind :hardware :tier 8 :status :stub
  :name "Wyse WY-30 / 30+ / 35 native mode"
  :sources ((:doc :kermit-95-termtypes :where "WY30")))

(standard :id :wyse-50 :kind :hardware :tier 8 :status :stub
  :name "Wyse WY-50 / WY-50+ native mode"
  :emulates (:tvi-910 :tvi-912-920 :tvi-925 :hazeltine-1500 :adds-viewpoint-a2)
  :sources ((:doc :wyse-50-doc)))

(standard :id :wyse-60 :kind :hardware :tier 8 :status :stub
  :name "Wyse WY-60 native mode"
  :includes (:wyse-50)
  :emulates (:tvi-910 :tvi-912-920 :tvi-925 :tvi-950 :adds-viewpoint-a2 :hazeltine-1500 :lsi-adm3a
             :lsi-adm5 :lsi-adm31 :ibm-3101 :dg-dasher-d200 :dec-vt52 :dec-vt100 :pcterm)
  :notes "The catalog says 14 and 22 personalities in two places; reconcile against the WY-60 manual."
  :sources ((:doc :wyse-60-doc)))

(standard :id :wyse-120-150 :kind :hardware :tier 8 :status :stub
  :name "Wyse WY-120 / WY-150 / WY-160 native mode"
  :includes (:wyse-60)
  :sources ((:doc :wyse-120-150-doc)))

(standard :id :wyse-325 :kind :hardware :tier 8 :status :stub
  :name "Wyse WY-325 native (WY-60 native + colour)"
  :includes (:wyse-60)
  :sources ((:doc :wyse-325-doc)))

(standard :id :wyse-370 :kind :hardware :tier 8 :status :stub
  :name "Wyse WY-370 (VT320-like with colour)"
  :sources ((:doc :kermit-95-termtypes :where "WY370")))

(standard :id :hazeltine-1500 :kind :hardware :tier 8 :status :stub
  :name "Hazeltine 1500 (tilde lead-in)"
  :sources ((:doc :hazeltine-1500-doc)))

(standard :id :heath-h19 :kind :hardware :tier 8 :status :stub
  :name "Heathkit H19 / Zenith Z19 (Heath mode; Z29 variant)"
  :includes (:dec-vt52)
  :deviates (:dec-vt52)
  :sources ((:doc :heath-h19-doc)))

(standard :id :hp-264x :kind :hardware :tier 8 :status :stub
  :name "HP 2640-series terminal language (2640/2641/2644/2645)"
  :sources ((:doc :hp-264x-doc)))

(standard :id :hp-2392a :kind :hardware :tier 8 :status :stub
  :name "HP 2392A / 2394A / 700/92 HP terminal mode"
  :includes (:hp-264x)
  :sources ((:doc :hp-2392a-doc)))

(standard :id :ibm-3101 :kind :hardware :tier 8 :status :stub
  :name "IBM 3101 ASCII Display Terminal"
  :deviates (:dec-vt52)
  :sources ((:doc :ibm-3101-doc)))

(standard :id :ibm-3151 :kind :hardware :tier 8 :status :stub
  :name "IBM 3151 ASCII Display Station native mode"
  :emulates (:ibm-3101 :lsi-adm3a :lsi-adm5 :adds-viewpoint-a2 :hazeltine-1500 :tvi-910
             :tvi-912-920 :tvi-925)
  :sources ((:doc :ibm-3151-doc)))

(standard :id :dg-dasher-d200 :kind :hardware :tier 8 :status :stub
  :name "Data General DASHER D100/D200/D210/D211 native mode"
  :sources ((:doc :dg-dasher-d200-doc)))

(standard :id :dg-dasher-d4xx :kind :hardware :tier 8 :status :stub
  :name "Data General D217/D413/D463 native and Unix modes"
  :includes (:dg-dasher-d200)
  :emulates (:dec-vt320 :dec-vt100 :dec-vt52 :tek-4010)
  :sources ((:doc :dg-dasher-d4xx-doc)))

(standard :id :adds-viewpoint-a2 :kind :hardware :tier 8 :status :stub
  :name "ADDS Viewpoint (A2 mode) / Viewpoint 60"
  :sources ((:doc :adds-viewpoint-a2-doc)))

(standard :id :annarbor-ambassador :kind :hardware :tier 8 :status :stub
  :name "Ann Arbor Ambassador (early ANSI X3.64, up to 60 lines)"
  :includes (:ansi-x3-64)
  :sources ((:doc :annarbor-ambassador-doc)))

(standard :id :beehive-superbee :kind :hardware :tier 8 :status :stub
  :name "Beehive Super Bee / B100 / B150"
  :sources ((:doc :beehive-superbee-doc)))

(standard :id :datapoint-3300 :kind :hardware :tier 8 :status :stub
  :name "Datapoint 3300 / 3360"
  :sources ((:doc :datapoint-3300-doc)))

(standard :id :soroc-iq120 :kind :hardware :tier 8 :status :stub
  :name "Soroc IQ 120 / IQ 140"
  :includes (:lsi-adm3a)
  :deviates (:lsi-adm3a)
  :sources ((:doc :soroc-iq120-doc)))

(standard :id :sni-97801-ba80 :kind :hardware :tier 8 :status :stub
  :name "Siemens Nixdorf 97801-5xx and BA80"
  :sources ((:doc :kermit-95-termtypes :where "97801, BA80")))

(standard :id :att-610-family :kind :hardware :tier 8 :status :stub
  :name "AT&T 610 / 4410 / 4425 / 5420 / 605 terminals"
  :summary "Origin node for DECSET 12 (blinking cursor); included by att-730-wproc-plus."
  :sources ((:doc :ncurses-terminfo :where "att610, att610+cvis")))

(standard :id :pcterm :kind :spec :tier 8 :status :stub
  :name "PCTerm scan-code keyboard personality (DEC and Wyse)"
  :sources ((:doc :vt510-dectme)))

(standard :id :petscii-c64 :kind :hardware :tier 8 :status :stub
  :name "Commodore 64 screen editor / PETSCII control codes"
  :sources ((:doc :syncterm-manual)))

(standard :id :atascii :kind :hardware :tier 8 :status :stub
  :name "Atari 8-bit ATASCII control codes"
  :sources ((:doc :syncterm-manual)))

(standard :id :atari-st-vt52 :kind :emulator :tier 8 :status :stub
  :name "Atari ST TOS console (VT52 plus colour and cursor extensions)"
  :includes (:dec-vt52)
  :sources ((:doc :syncterm-manual :where "AtariST+VT52")))

(standard :id :videotex-cept :kind :spec :tier 8 :status :stub
  :name "CEPT T/TE 06-01 videotex (ETS 300 072, ITU-T T.101 Data Syntax II)"
  :sources ((:doc :videotex-cept-doc)))

(standard :id :its-td-codes :kind :protocol :tier 9 :status :draft :encoding :supdup :transport :host
  :name "ITS terminal output buffer codes (%TD display codes 0200-0233)"
  :sources ((:doc :itstty)))

(standard :id :its-itp :kind :protocol :tier 9 :status :stub :encoding :supdup :transport :host
  :name "ITS Intelligent Terminal Protocol (034 escapes)"
  :sources ((:doc :itstty :where "node J, The Intelligent Terminal Protocol")))

(standard :id :sail-charset :kind :spec :tier 9 :status :stub
  :name "Stanford/ITS extended ASCII (SAIL graphics) and the 12-bit TV input set"
  :sources ((:doc :rfc-734 :where "STANFORD/ITS CHARACTER SET")))

(standard :id :supdup :kind :protocol :tier 9 :status :draft :encoding :supdup :transport :host
  :name "SUPDUP display protocol (RFC 734 / 747, AIM-644)"
  :includes (:its-td-codes :its-itp :sail-charset)
  :sources ((:doc :rfc-734)))

(standard :id :supdup-graphics :kind :protocol :tier 9 :status :stub :encoding :supdup
  :transport :host
  :name "SUPDUP Graphics Extension (RFC 746)"
  :includes (:supdup)
  :sources ((:doc :rfc-746)))

(standard :id :supdup-local-editing :kind :protocol :tier 9 :status :stub :encoding :supdup
  :transport :host
  :name "SUPDUP local editing and line saving (AIM-643/644)"
  :includes (:supdup)
  :sources ((:doc :aim-643)))

(standard :id :dumb :kind :profile :tier 10 :status :draft
  :name "Dumb terminal (terminfo dumb: am, cr, cud1, bel, ind)"
  :includes ((:ecma-48 :functions (BEL CR LF)))
  :sources ((:doc :ncurses-terminfo :where "dumb")))

(standard :id :telnet-nvt :kind :protocol :tier 9 :status :draft :transport :host
  :name "TELNET Network Virtual Terminal (RFC 854)"
  :includes (:dumb)
  :sources ((:doc :rfc-854)))

(standard :id :telnet-supdup-options :kind :protocol :tier 9 :status :stub :encoding :supdup
  :transport :host
  :name "TELNET SUPDUP option (RFC 736) and SUPDUP-OUTPUT option (RFC 749)"
  :includes (:supdup :telnet-nvt)
  :sources ((:doc :rfc-736)))

(standard :id :its-imlac-escape :kind :protocol :tier 9 :status :stub :encoding :supdup
  :transport :host
  :name "ITS Imlac (PDS-1) display convention over TELNET (0177 escapes)"
  :includes (:its-td-codes :telnet-nvt)
  :sources ((:doc :cadr-supdup-source :where "supdup.lisp.323 lines 2773-2781")))

(standard :id :its-tv :kind :hardware :tier 9 :status :stub :encoding :supdup :transport :host
  :name "MIT AI Lab Knight TV (TV-11)"
  :includes (:supdup-graphics :its-td-codes)
  :sources ((:doc :its-tv-source)))

(standard :id :dm2500 :kind :hardware :tier 9 :status :draft :encoding :dm2500
  :name "Datamedia Elite 2500"
  :notes "Every behaviour is a draft: no Datamedia manual is available, and the entries come from terminfo and Medley's DMCHAT. DMCHAT is the only runnable implementation and is never origin evidence or an exemplar here. The aap/vt05 project's dm2500 emulation (no attributes, no swallowed line feed after a return) is a possible cross-check for the subset it implements; it is not built."
  :sources ((:doc :ncurses-terminfo :where "dm2500, dmchat") (:doc :medley-dmchat)))

(standard :id :symbolics-3600-login :kind :protocol :tier 9 :status :stub :transport :host
  :name "Symbolics 3600-LOGIN remote login protocol"
  :notes "Documented only in proprietary Genera source; cite behaviour only. No encoding keyword fits yet."
  :sources ((:doc :genera-networks)))

(standard :id :genera-x364-profile :kind :profile :tier 9 :status :stub
  :name "What Genera's remote-login server emits to an x3.64 terminal"
  :includes ((:ecma-48 :functions (CUP ED EL ECH ICH DCH IL DL CUF HPA VPA RI SGR BEL)))
  :sources ((:doc :genera-networks :where "The Remote Login Capability for ASCII Terminals")))

(standard :id :cadr-supdup :kind :profile :tier 9 :status :stub :encoding :supdup :transport :host
  :name "MIT CADR Supdup window (BASIC-SUPDUP flavor)"
  :includes (:supdup-graphics :supdup-local-editing :supdup :its-itp)
  :sources ((:doc :cadr-supdup-source)))

(standard :id :cadr-telnet :kind :profile :tier 9 :status :stub :transport :host
  :name "MIT CADR TELNET window (BASIC-TELNET, Imlac simulation, SUPDUP-OUTPUT)"
  :includes (:telnet-supdup-options :its-imlac-escape :telnet-nvt)
  :sources ((:doc :cadr-supdup-source :where "BASIC-TELNET")))

(standard :id :genera-terminal :kind :profile :tier 9 :status :stub :transport :host
  :name "Genera Terminal program simulators (VT100 subset, Ambassador, Imlac, SUPDUP)"
  :includes ((:dec-vt100 :functions (CUU CUD CUF CUB CUP HVP ED EL SGR DECSTBM)
                         :except (dec-vt100/cursor/cup-honours-origin-mode
                                  dec-vt100/reports/cpr-honours-origin-mode
                                  dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode))
             (:ecma-48 :functions (ICH CNL CPL CHA IL DL DCH ECH HPA HPR VPA VPR)))
  :adopts (:supdup :supdup-graphics :its-imlac-escape)
  :emulates (:annarbor-ambassador)
  :notes "No DECSC/DECRC, DECAWM, DECOM, DA, DSR/CPR, TBC, SM/RM or DECALN; SGR honours only its first parameter."
  :sources ((:doc :genera-networks :where "Connection Keywords, :Terminal Simulator")))

(standard :id :medley-chat-dm2500 :kind :profile :tier 9 :status :draft :encoding :dm2500
  :name "Medley CHAT DMCHAT (Datamedia 2500 emulator)"
  :includes (:dm2500)
  :sources ((:doc :medley-dmchat)))

(standard :id :medley-chat-vt100 :kind :profile :tier 9 :status :draft
  :name "Medley CHAT VTCHAT (partial VT100)"
  :includes ((:dec-vt100 :without (:dec-vt52)))
  :notes "VTCHAT is still the provisional selection of dec-vt100. ME2 diagnostics (generations mef-f272a0cdb-diag-v2 and mef-f272a0cdb-diag-repeat) observed that every byte reaches VTCHAT with its eighth bit cleared: 0301 draws A, 0215 acts as CR and 0233 as ESC. No behaviour in this profile covers eight-bit bytes, so no override records it."
  :sources ((:doc :medley-vtchat)))

(standard :id :medley-chat-tek4010 :kind :profile :tier 9 :status :stub :encoding :tek
  :name "Medley Lispusers TEK4010CHAT"
  :includes (:tek-4010)
  :notes "Source only in the Medley repository; no compiled LCOM, so untested."
  :sources ((:doc :medley-tek4010chat)))

(standard :id :ti-explorer-vt100 :kind :profile :tier 9 :status :stub :transport :host
  :name "TI Explorer VT100 emulator (Telnet-based VT100 frame)"
  :includes ((:dec-vt100 :functions (CUP HVP ED EL HTS TBC HT SGR DECSTBM DSR CPR DA DECDHL DECDWL
                                     DECSWL SCS DECCOLM DECKPAM DECKPNM)
                         :except (dec-vt100/cursor/cup-honours-origin-mode
                                  dec-vt100/reports/cpr-honours-origin-mode
                                  dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode))
             (:telnet-nvt))
  :notes "No cursor-key mode, ANSI/VT52 switching, origin mode or scrolling mode; CPR answers with the scroll margins."
  :sources ((:doc :ti-explorer-networking)))

(standard :id :lmi-lambda-unix-console :kind :profile :tier 9 :status :stub
  :name "LMI Lambda+ Unix-processor console window (H19-style escapes)"
  :includes (:heath-h19)
  :notes "Lineage edge only; the H19 subset (about 22 ESC sequences) needs a function list, and nothing runs today."
  :sources ((:doc :lmi-lamtty)))

(standard :id :lispm-window-output-semantics :kind :reference :tier 9 :status :stub
  :name "Lisp Machine window (TV:SHEET) text-output semantics"
  :summary "Lineage and oracle notes for the SUPDUP goldens; never scored, never an origin."
  :sources ((:doc :lispm-window-system)))

(standard :id :plan9-utf :kind :spec :tier 10 :status :draft
  :name "Plan 9 UTF (Thompson/Pike UTF-8 as in Plan 9 libc), by era"
  :parameters ((:era :type :enum :values ("early" "late")))
  :notes "Inferno is a profile of the late era (21-bit runes). Deviates from RFC 3629, which has no catalog id."
  :sources ((:doc :plan9-utf-doc)))

(standard :id :plan9-keyboard-runes :kind :spec :tier 10 :status :stub
  :name "Plan 9 special keys as private-use runes"
  :includes (:plan9-utf)
  :sources ((:doc :plan9-keyboard-runes-doc)))

(standard :id :plan9-cons :kind :protocol :tier 10 :status :stub :encoding :plan9-cons
  :transport :host
  :name "Plan 9 /dev/cons + /dev/consctl line discipline"
  :includes (:plan9-keyboard-runes :plan9-utf)
  :sources ((:doc :plan9-cons-doc)))

(standard :id :9front-kbdfs :kind :emulator :tier 10 :status :stub :encoding :plan9-cons
  :transport :host
  :name "9front kbdfs console and keyboard-event files"
  :includes (:plan9-cons)
  :deviates (:plan9-cons)
  :sources ((:doc :9front-kbdfs-doc)))

(standard :id :plan9-rio-text :kind :emulator :tier 10 :status :draft :encoding :plan9-cons
  :name "8½/rio text-window semantics"
  :parameters ((:release :type :enum :values ("4e" "9front")))
  :includes (:plan9-cons)
  :deviates (:research-muxterm)
  :notes "Output-point behaviours carry :origin :research-muxterm; alternatives cover encoding, hold and line discipline."
  :sources ((:doc :plan9-rio-text-doc)))

(standard :id :plan9port-rio-text :kind :profile :tier 10 :status :draft :encoding :plan9-cons
  :name "Plan 9 from User Space: 9term text window"
  :parameters ((:implementation :type :enum :values ("plan9port")))
  :includes ((:dumb :except (ecma-48/controls/cr-moves-to-line-home
                             ecma-48/controls/lf-moves-to-following-line))
             (:plan9-rio-text :without (:plan9-cons))
             :plan9-utf)
  :notes "Host reimplementation only. Does not bind a native rio release or claim a /dev/consctl implementation. The transcript LF fixture does not establish column preservation."
  :sources ((:doc :plan9port-bell-source :where "src/cmd/9term/9term.c and wind.c")))

(standard :id :plan9port-win-text :kind :profile :tier 10 :status :draft :encoding :plan9-cons
  :name "Plan 9 from User Space: acme win text-window subset"
  :includes ((:plan9port-rio-text :except (plan9-rio-text/input/hold-defers-delivery)))
  :notes "Shared retained-text, submitted-line and late UTF observations; win does not implement 9term's hold discipline. Backspace is a non-equivalent comparison."
  :sources ((:doc :plan9port-bell-source :where "src/cmd/9term/win.c and rcstart.c")))

(standard :id :inferno-keyboard :kind :spec :tier 10 :status :stub
  :name "Inferno special-key runes and compose"
  :deviates (:plan9-keyboard-runes)
  :sources ((:doc :inferno-keyboard-doc)))

(standard :id :inferno-cons :kind :protocol :tier 10 :status :stub :encoding :plan9-cons
  :name "Inferno /dev/cons + /dev/consctl"
  :includes (:plan9-utf :inferno-keyboard)
  :adopts (:plan9-cons)
  :deviates (:plan9-cons)
  :sources ((:doc :inferno-cons-doc)))

(standard :id :blit-rom-term :kind :hardware :tier 10 :status :stub :transport :host
  :name "Bell Labs Blit stand-alone ROM terminal ('rob Sep 82')"
  :deviates (:dec-vt52)
  :sources ((:doc :blit-rom-term-doc)))

(standard :id :blit-mpx-protocol :kind :protocol :tier 10 :status :stub :encoding :blit-mpx
  :transport :host
  :name "Blit mpx/mpxterm multiplexed packet protocol (1982)"
  :sources ((:doc :blit-mpx-protocol-doc)))

(standard :id :blit-mpxterm-window :kind :emulator :tier 10 :status :stub :encoding :plan9-cons
  :transport :host
  :name "Blit mpxterm default layer terminal process"
  :sources ((:doc :blit-mpxterm-window-doc)))

(standard :id :research-ttyld :kind :spec :tier 10 :status :stub :transport :host
  :name "Research Unix V8-V10 tty_ld stream line discipline"
  :sources ((:doc :research-ttyld-doc)))

(standard :id :research-mux-protocol :kind :protocol :tier 10 :status :stub
  :encoding :research-mux :transport :host
  :name "Research Unix V8-V10 mux host-jerq protocol"
  :parameters ((:version :type :enum :values (8 10)))
  :deviates (:blit-mpx-protocol :att-xt-protocol)
  :notes "MAXPKTDSIZE is 64 in V8 and 124 in V10; mesg_ld is the host-side substrate."
  :sources ((:doc :research-mux-v8-proto) (:doc :research-mux-9)))

(standard :id :research-muxterm :kind :emulator :tier 10 :status :stub :encoding :plan9-cons
  :transport :host
  :name "Research mux default layer terminal (muxterm, the 'Unix point')"
  :parameters ((:version :type :enum :values (8 10)))
  :includes (:research-ttyld)
  :deviates (:blit-mpxterm-window :ecma-48)
  :notes "V8 inserts CR as a glyph, V10 drops it."
  :sources ((:doc :research-mux-9) (:doc :research-muxterm-v8-window)))

(standard :id :dmd-5620-native :kind :hardware :tier 10 :status :stub :transport :library
  :name "Teletype/AT&T DMD 5620 resident terminal (vitty)"
  :parameters ((:firmware :type :enum :values ("8;7;3" "8;7;5")))
  :includes ((:ecma-48 :functions (CUU CUD CUF CUB CUP HVP ED EL SU SD ICH DCH IL DL SGR DA BEL BS
                                   HT LF CR)))
  :deviates (:ecma-48)
  :identify (:da1 ("?8;7;5" "?8;7;3"))
  :sources ((:doc :dmd-5620-vitty)))

(standard :id :dmd-5620-layer-window :kind :profile :tier 10 :status :stub :encoding :att-xt
  :transport :library
  :name "DMD 5620 layersys windowproc under AT&T layers"
  :includes (:dmd-5620-native)
  :notes "Overrides: ESC c clears the window and rings the bell; CSI v and CSI h are absent; replies travel in xt C_SENDNCHARS."
  :sources ((:doc :dmd-5620-windowproc)))

(standard :id :att-xt-protocol :kind :protocol :tier 10 :status :stub :encoding :att-xt
  :transport :host
  :name "AT&T xt / layers protocol (regular and network xt, agent calls)"
  :adopts (:blit-mpx-protocol)
  :deviates (:blit-mpx-protocol)
  :sources ((:doc :xtproto-5)))

(standard :id :att-630-windowproc :kind :hardware :tier 10 :status :stub
  :name "AT&T 630 MTG Windowproc (ANSI X3.64 subset)"
  :includes ((:ecma-48 :functions (CUU CUD CUF CUB CUP HVP ED EL SU SD ICH DCH IL DL SGR DA DSR CPR
                                   IRM IND RI BEL BS HT LF CR)))
  :deviates (:dmd-5620-native)
  :identify (:da1 ("?8;8;6"))
  :notes "Uses the 5620 id scheme (ESC[?8;T;Vc, CSI F, CSI q, CSI v); those behaviours carry :origin :dmd-5620-native. Document-only."
  :sources ((:doc :att-630-users-guide)))

(standard :id :att-730-wproc-plus :kind :hardware :tier 10 :status :stub
  :name "AT&T 730/730X MTG Wproc+ (600-family compatible, 4014 emulator)"
  :includes (:att-630-windowproc :att-610-family :tek-4014)
  :identify (:da1 ("?8;8;8"))
  :sources ((:doc :att-730-users-guide)))

(standard :id :teletype-4400-5400-ansi :kind :hardware :tier 10 :status :stub
  :name "Teletype 4410/5410, 4418/5418, 4424, 4425/5425 display terminals"
  :emulates (:dec-vt100)
  :deviates (:ecma-48)
  :origin (:disputed :att-610-family)
  :notes "Lineage to att-610-family is unverified; the 4424 is largely non-ANSI. Document-only."
  :sources ((:doc :teletype-4400-5400-doc)))

(standard :id :hp-2621 :kind :hardware :tier 10 :status :stub
  :name "HP 2621 (needed by the V8 in-layer hp emulator)"
  :includes (:hp-264x)
  :sources ((:doc :research-term-9)))

(standard :id :terminal-conventions :kind :de-facto :tier 5 :status :stub
  :name "Unwritten conventions shared by terminals"
  :summary "Behaviour no standard states but the major terminals agree on. Each rule names the terminals observed agreeing.")
