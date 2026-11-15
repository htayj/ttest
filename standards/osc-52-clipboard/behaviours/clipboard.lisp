(behaviour :id osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection :origin :xterm
  :title "OSC 52 ; Pc ; data sets a selection and OSC 52 ; Pc ; ? reports it back in base64"
  :description "OSC 52 ; Pc ; Pd ST with Pd a base64 string makes the decoded data the content of the selection named by Pc (c clipboard, p primary, …). OSC 52 ; Pc ; ? asks for the selection, which the terminal reports as OSC 52 ; Pc ; base64 ST using the same protocol."
  :plain-title "Copying to the clipboard from a program, and reading it back"
  :explain "A program running in the terminal, even on another computer over ssh, can put text on the desktop's clipboard by sending it through the terminal, so that copying in a remote editor lands in the local clipboard. A program can also ask what is on the clipboard. Because this lets programs read the clipboard, many terminals switch the reading half off by default."
  :you-should-see "The word ttest was put on the clipboard (sent as dHRlc3Q=, its base64 spelling), then the terminal was asked what the clipboard holds. The line \"Terminal answered:\" must read ESC ] 5 2 ; c ; d H R l c 3 Q = ESC \\, like the line \"Correct answer:\" above it. Other letters after c ; mean the clipboard holds something else; \"(no answer)\" means the terminal does not let programs read the clipboard, so the copy could not be checked."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed, which xterm requires before it lets programs set or read selections. xterm is where OSC 52 comes from, so it is the reference itself; the picture is xterm's own window.")
  :sequences ((:osc "52;Pc;Pd" :name "OSC52"))
  :area :clipboard :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Operating System Commands, OSC Ps ; Pt ST, Ps = 5 2, Manipulate Selection Data; \"If the second parameter is a ? , xterm replies to the host with the selection data encoded using the same protocol\"")
            (:doc :xterm-man :where "RESOURCES, VT100 Widget Resources, allowWindowOps; disallowedWindowOps, GetSelection and SetSelection"))
  :status :verified
  :notes "Reading the selection is GetSelection, one of the window operations xterm disallows by default; a terminal that copies but refuses to report is unsupported here because the copy cannot be observed in-band. xterm 412 crashed (segmentation fault, under Xvfb) on OSC 52 ; c ; ! — data that is neither base64 nor ?, which ctlseqs says clears the selection — so no test sends it."
  :tests ((test :slug :clipboard :kind :reply
            :steps ((:send (:osc "52;c;aGVsbG8=") (:osc "52;c;?"))
                    (:expect-reply (:osc :terminator :st :payload "52;c;aGVsbG8="))))
          (test :slug :primary :kind :reply
            :steps ((:send (:osc "52;p;d29ybGQ=") (:osc "52;p;?"))
                    (:expect-reply (:osc :terminator :st :payload "52;p;d29ybGQ="))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Copying to the clipboard from a program, and reading it back")
                           (:csi "3;1" #\H)
                           (:text "The word ttest was put on the clipboard, sent in base64 as dHRlc3Q=, and")
                           (:csi "4;1" #\H) (:text "then the terminal was asked what the clipboard holds.")
                           (:csi "6;1" #\H)
                           (:text "Correct answer:      ESC ] 5 2 ; c ; d H R l c 3 Q = ESC \\")
                           (:csi "9;1" #\H)
                           (:text "Other letters after c ; mean the clipboard holds something else."))
                    (:send (:osc "52;c;dHRlc3Q=") (:osc "52;c;?"))
                    (:expect-reply (:osc :terminator :st :payload "52;c;dHRlc3Q="))
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:snapshot)))))
