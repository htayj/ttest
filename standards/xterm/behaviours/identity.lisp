(behaviour :id xterm/queries/da2-has-three-parameters :origin :xterm
  :alternative-to dec-vt220/reports/da2-reply-shape
  :title "xterm secondary DA returns exactly three numeric parameters"
  :description "For an omitted or zero request parameter, xterm answers secondary DA with CSI > Pp ; Pv ; Pc c. The configured terminal type and xterm patch version vary; this clarification checks exactly three numeric fields, not a particular emulated model or patch."
  :plain-title "Three numbers in xterm's model and version answer"
  :explain "A program can ask xterm which model it is imitating and which version it runs. xterm's answer contains three numbers. This checks the number of fields, not whether the model number proves that every feature of that model works."
  :you-should-see "The page asks for model and version information. Expected shows ESC [ > followed by three numbers separated by semicolons and a final c. Observed shows the actual coded reply on row 7. The numbers may differ from the labels, but there must be exactly three."
  :exemplar (:system :xterm
             :caveat "Native xterm on an owned X display, not DEC firmware. The adapter currently configures decTerminalID 420; the assertion does not depend on that model or a fixed xterm patch number.")
  :sequences ((:csi ">0" #\c :name "DA2"))
  :area :queries :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Functions using CSI, CSI > Ps c, Send Device Attributes (Secondary DA); response CSI > Pp ; Pv ; Pc c"))
  :status :verified
  :notes "This is an xterm-specific narrowing of the inherited DEC reply shape, not a new origin for DA2. The base DEC rule deliberately accepts a variable number of option parameters; it is not changed. No model-number-to-capability inference is made."
  :tests ((test :slug :omitted :kind :reply
            :steps ((:send (:csi ">" #\c))
                    (:expect-reply (:csi :private ">" :params (:int :int :int) :final #\c))))
          (test :slug :zero :kind :reply
            :steps ((:send (:csi ">0" #\c))
                    (:expect-reply (:csi :private ">" :params (:int :int :int) :final #\c))))
          (test :slug :demo :kind :reply :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H)
                           (:text "Three numbers in xterm's model and version answer")
                           (:csi "3;1" #\H) (:text "The model and version request was sent with a zero parameter.")
                           (:csi "5;1" #\H) (:text "Expected: ESC [ > model ; version ; cartridge c")
                           (:csi "9;1" #\H) (:text "Exactly three numbers; their values are configuration dependent."))
                    (:send (:csi ">0" #\c))
                    (:expect-reply (:csi :private ">" :params (:int :int :int) :final #\c))
                    (:show-observation :at (7 1) :label "Observed: ")
                    (:snapshot)))))

(behaviour :id xterm/queries/da3-uses-zero-unit-id :origin :xterm
  :alternative-to dec-vt420/reports/da3-reports-unit-id
  :title "xterm tertiary DA reports zeros for the site code and serial number"
  :description "xterm answers the tertiary DA request with DECRPTUI whose eight hexadecimal digits are all zero, rather than identifying a unique physical terminal."
  :plain-title "xterm's unit number is eight zeros"
  :explain "A physical terminal can have a factory identification number. xterm does not invent a unique serial number for this question: it answers with eight zeros. Programs must not use that answer to distinguish xterm windows."
  :you-should-see "Expected shows ESC P ! | followed by eight zeros and ESC backslash. Observed on row 7 should show the same coded answer. A different unit number or no answer does not match xterm's documented policy."
  :exemplar (:system :xterm
             :caveat "Native xterm configured by the adapter as a VT420 on an owned X display. This is xterm's documented identity policy, not a DEC hardware exemplar.")
  :sequences ((:csi "=0" #\c :name "DA3"))
  :area :queries :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Functions using CSI, CSI = Ps c, Send Device Attributes (Tertiary DA); xterm uses zeros for the site code and serial number in DECRPTUI"))
  :status :verified
  :notes "DA3 remains DEC VT420-origin. This own clarification specializes its payload for xterm without weakening or rehoming the inherited eight-hex-digit rule. It is tested at the adapter's configured VT420 identity, not as a requirement on xterm's VT100 configuration."
  :tests ((test :slug :omitted :kind :reply
            :steps ((:send (:csi "=" #\c))
                    (:expect-reply (:dcs :terminator :st :intermediate "!" :final #\| :payload "00000000"))))
          (test :slug :zero :kind :reply
            :steps ((:send (:csi "=0" #\c))
                    (:expect-reply (:dcs :terminator :st :intermediate "!" :final #\| :payload "00000000"))))
          (test :slug :demo :kind :reply :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H)
                           (:text "xterm's unit number is eight zeros")
                           (:csi "3;1" #\H) (:text "The terminal was asked for its unit identification number.")
                           (:csi "5;1" #\H) (:text "Expected: ESC P ! | 0 0 0 0 0 0 0 0 ESC \\")
                           (:csi "9;1" #\H) (:text "Zeros are xterm's policy, not a unique hardware serial number."))
                    (:send (:csi "=0" #\c))
                    (:expect-reply (:dcs :terminator :st :intermediate "!" :final #\| :payload "00000000"))
                    (:show-observation :at (7 1) :label "Observed: ")
                    (:snapshot)))))
