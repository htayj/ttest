(behaviour :id dec-vt52/reports/esc-z-identifies-as-vt52 :origin :dec-vt100
  :title "ESC Z is answered with ESC / Z"
  :description "In the VT100's VT52 compatibility mode, the identify request ESC Z is answered with the three characters ESC / Z. This is the compatibility-mode identifier, not the identifier of a physical VT52."
  :plain-title "Identifying VT52 compatibility mode"
  :explain "A program can ask whether a terminal is using the older VT52 commands. A VT100 in that compatibility mode answers with a fixed three-character code. A physical VT52 has a different identifier."
  :you-should-see "The terminal was switched to VT52 commands and asked to identify itself. The line \"Terminal answered:\" shows ESC / Z, matching the correct compatibility-mode answer printed above it. \"(no answer)\" or a different code does not match the VT100's VT52-mode reply."
  :exemplar (:system :terminal-simulator-vt100 :stand-in t :caveat "Stand-in: the VT52 mode of genuine DEC VT100 firmware running in an emulator (terminal-simulator), not a VT52; MAME's vt52 driver replaces it when ROMs are available. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:esc "Z") (:esc "/Z"))
  :area :reports :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.5 Valid VT52 Mode Control Sequences, Identify (response ESC / Z)")
            (:doc :dec-std-070 :where "Appendix A, VT52 Emulation, A.7 Control Functions, IDENTIFY"))
  :notes "The test leaves VT52 mode (ESC <) in the same write as the request, so the runner's ANSI sentinel (DA1) is understood; the VT52 answer is already queued by then."
  :status :verified-provisional
  :tests ((test :slug :answered :kind :reply
            :steps ((:send (:esc "<") (:decscl :probed) (:csi "?2" #\l) (:esc "Z") (:esc "<"))
                    (:expect-reply (:esc :intermediate "/" :final #\Z)))
            :restore ((:send (:decscl :probed))))
          (test :slug :demo :kind :reply :geometry (24 80)
            :steps ((:send (:esc "<") (:decscl :probed) (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Identifying VT52 compatibility mode")
                           (:csi "3;1" #\H) (:text "The terminal was switched to VT52 commands and asked to identify itself.")
                           (:csi "5;1" #\H) (:text "Correct answer:      ESC / Z"))
                    (:send (:esc "<") (:csi "?2" #\l) (:esc "Z") (:esc "<"))
                    (:expect-reply (:esc :intermediate "/" :final #\Z))
                    (:show-observation :at (6 1) :label "Terminal answered:   ")
                    (:send (:csi "9;1" #\H))
                    (:snapshot))
            :restore ((:send (:decscl :probed))))))
