(standard :id :ecma-48 :kind :spec :tier 1 :status :draft
  :name "ECMA-48 Control Functions for Coded Character Sets (5th edition)"
  :summary "The control-function library every ANSI-style terminal selects from; equivalent to ISO/IEC 6429."
  :sources ((:doc :ecma-48-5)))

(standard :id :dec-std-070 :kind :spec :status :stub
  :name "DEC STD 070 Video Systems Reference Manual"
  :summary "DEC's architecture for its video terminals and the source of conformance levels; cited for level metadata, never an includes target."
  :sources ((:doc :dec-std-070)))

(standard :id :dec-vt52 :kind :hardware :tier 1 :status :stub
  :name "DEC VT52 DECscope"
  :summary "The VT52 escape set, also reachable as the VT52 mode of later DEC terminals."
  :sources ((:doc :dec-std-070 :where "Appendix A, VT52 emulation")))

(standard :id :dec-vt100 :kind :hardware :tier 1 :status :draft
  :name "DEC VT100 (strict; AVO optional)"
  :summary "The VT100 as documented, without the VT102 editing functions; the Advanced Video Option may be present."
  :includes ((:ecma-48 :functions (CUP CUU CUD CUF CUB HVP ED EL SGR SM RM DSR CPR DA HTS TBC RIS
                                   IND NEL RI BEL BS HT LF VT FF CR))
             (:dec-vt52 :under (:mode :decanm :reset) :enter (:csi "?2" #\l) :exit (:esc #\<)))
  :reference-impl (:terminal-simulator :profile :no-avo :notes "MAME vt100 is MACHINE_NOT_WORKING")
  :identify (:da1 ("?1;2" "?1;0"))
  :sources ((:doc :vt100-ug) (:doc :dec-std-070 :where "Appendix C")))

(standard :id :dec-vt102 :kind :hardware :tier 1 :level 1 :status :draft
  :name "DEC VT102 (DEC Level 1)"
  :summary "The DEC Level 1 baseline: the VT100 with AVO plus DCH, IL, DL and IRM, identifying as CSI ? 6 c."
  :includes ((:dec-vt100)
             (:ecma-48 :functions (DCH IL DL IRM)))
  :identify (:da1 ("?6"))
  :sources ((:doc :vt102-ug)
            (:doc :dec-std-070 :where "Chapter 1, section 1.6 Level 1 Conformance")))
