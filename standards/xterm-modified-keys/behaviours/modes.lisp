(behaviour :id xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys :origin :xterm
  :title "XTMODKEYS 4 ; Pv sets modifyOtherKeys, XTQMODKEYS 4 reports it, and XTMODKEYS 4 alone restores the initial value"
  :description "CSI > 4 ; Pv m sets the modifyOtherKeys resource to Pv; CSI ? 4 m asks for it and is answered in the XTMODKEYS form CSI > 4 ; Pv m. CSI > 4 m (no value) resets the resource to its initial value, which is 0 with xterm's default resources."
  :plain-title "Asking the keyboard to report Ctrl and Alt combinations in full"
  :explain "Ordinarily a terminal cannot tell a program about some key combinations, such as Ctrl together with a digit or Ctrl+Shift+a letter. A program like an editor can switch on an extended keyboard setting that spells such combinations out, ask the terminal whether the setting is on, and switch it back to the default when it exits."
  :you-should-see "The extended keyboard setting (number 4) was set to level 2 and the terminal was asked for it: the first \"Terminal answered:\" line must read ESC [ > 4 ; 2 m. Then the setting was returned to its default and asked for again: the second line must read ESC [ > 4 ; 0 m. Each must match the \"Correct answer:\" line above it. A 0 in the first answer means the setting was ignored; \"(no answer)\" means the terminal cannot report it."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where modifyOtherKeys comes from, so it is the reference itself; the picture is xterm's own window.")
  :sequences ((:csi ">4;2" #\m :name "XTMODKEYS")
              (:csi "?4" #\m :name "XTQMODKEYS"))
  :area :modes :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Functions using CSI, CSI > Pp ; Pv m, Set/reset key modifier options (XTMODKEYS), Pp = 4, modifyOtherKeys; \"If the second parameter is omitted, the resource is reset to its initial value\"")
            (:doc :ctlseqs :where "Functions using CSI, CSI ? Pp m, Query key modifier options (XTQMODKEYS), \"formatted as an XTMODKEYS control\"")
            (:doc :xterm-man :where "RESOURCES, VT100 Widget Resources, modifyOtherKeys"))
  :status :verified
  :notes "Setting storage only, per m2-design 1.3: the key encodings need key injection (M3). The reset test assumes the subject runs with xterm's default modifyOtherKeys resource (0), as every ttest subject does."
  :tests ((test :slug :set-and-query :kind :reply
            :steps ((:send (:csi ">4;2" #\m) (:csi "?4" #\m))
                    (:expect-reply (:csi :private ">" :params (4 2) :final #\m)))
            :restore ((:send (:csi ">4" #\m))))
          (test :slug :reset-to-initial :kind :reply
            :steps ((:send (:csi ">4;2" #\m) (:csi ">4" #\m) (:csi "?4" #\m))
                    (:expect-reply (:csi :private ">" :params (4 0) :final #\m)))
            :restore ((:send (:csi ">4" #\m))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking the keyboard to report Ctrl and Alt combinations in full")
                           (:csi "3;1" #\H)
                           (:text "The extended keyboard setting (number 4) was set to level 2. Asked for it:")
                           (:csi "4;1" #\H) (:text "Correct answer:      ESC [ > 4 ; 2 m")
                           (:csi "7;1" #\H)
                           (:text "Then it was returned to its default (level 0). Asked for it again:")
                           (:csi "8;1" #\H) (:text "Correct answer:      ESC [ > 4 ; 0 m")
                           (:csi "11;1" #\H) (:text "Each pair of lines should match."))
                    (:send (:csi ">4;2" #\m) (:csi "?4" #\m))
                    (:expect-reply (:csi :private ">" :params (4 2) :final #\m))
                    (:show-observation :at (5 1) :label "Terminal answered:   ")
                    (:send (:csi ">4" #\m) (:csi "?4" #\m))
                    (:expect-reply (:csi :private ">" :params (4 0) :final #\m))
                    (:show-observation :at (9 1) :label "Terminal answered:   ")
                    (:snapshot))
            :restore ((:send (:csi ">4" #\m))))))

(behaviour :id xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss :origin :xterm
  :title "DECRQSS > Pp m reports a key modifier option as DCS 1 $ r > Pp ; Pv m ST"
  :description "xterm extends DECRQSS with the selector > Pp m: DCS $ q > 4 m ST is answered DCS 1 $ r > 4 ; Pv m ST, carrying the current modifyOtherKeys value in the same XTMODKEYS form as XTQMODKEYS."
  :plain-title "Asking for the keyboard setting through the general settings report"
  :explain "Besides its own question for the extended keyboard setting, xterm also answers it through the general \"report a setting\" mechanism that DEC terminals use for their own settings. Programs that already use that mechanism can read the keyboard setting the same way."
  :you-should-see "The extended keyboard setting (number 4) was set to level 2, then requested through the general settings report. The line \"Terminal answered:\" must read DECRQSS \">4m\" answered \">4;2m\" (flag 1), like the line \"Correct answer:\" above it. \"answered nothing\" means the terminal does not know this setting; \"(no answer)\" means it does not answer settings reports at all."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where this report comes from, so it is the reference itself; the picture is xterm's own window.")
  :sequences ((:csi ">4;2" #\m :name "XTMODKEYS")
              (:dcs "$q>4m" :name "XTQMODKEYS"))
  :area :modes :observability (:status) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Device-Control functions, DCS $ q Pt ST, Request Status String (DECRQSS), > Pm m -> XTQMODKEYS (xterm)"))
  :status :verified
  :notes "The DECRQSS route is the observation; when a terminal does not answer DECRQSS the result is unobservable, not a failure."
  :tests ((test :slug :reported :kind :status
            :steps ((:send (:csi ">4;2" #\m))
                    (:expect-status ">4m" :params (4 2)))
            :restore ((:send (:csi ">4" #\m))))
          (test :slug :demo :kind :status
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking for the keyboard setting through the general settings report")
                           (:csi "3;1" #\H)
                           (:text "The extended keyboard setting (number 4) was set to level 2 and then")
                           (:csi "4;1" #\H) (:text "requested through the general settings report.")
                           (:csi "6;1" #\H) (:text "Correct answer:      DECRQSS \">4m\" answered \">4;2m\" (flag 1)")
                           (:csi "9;1" #\H)
                           (:text "\"answered nothing\" means the terminal does not know this setting.")
                           (:csi ">4;2" #\m))
                    (:expect-status ">4m" :params (4 2))
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:snapshot))
            :restore ((:send (:csi ">4" #\m))))))
