(behaviour :id xterm/queries/xtsmgraphics-answers-in-same-form :origin :xterm
  :title "XTSMGRAPHICS answers a read request with CSI ? Pi ; Ps ; Pv S"
  :description "CSI ? Pi ; Pa ; Pv S sets or reads a graphics attribute (Pi 1: number of colour registers, 2: sixel geometry, 3: ReGIS geometry). The terminal replies in the same form, CSI ? Pi ; Ps ; Pv S, with Ps the status (0 success, 1 error in Pi, 2 error in Pa, 3 failure) and Pv the value on success; an xterm build that supports graphics but has them disabled at run time answers with a failure status."
  :plain-title "Asking how many colours are available for pictures"
  :explain "Terminals that can show pictures inside the text keep a set of colour slots for them. A program that wants to draw a picture can ask how many slots there are, or whether pictures are available at all, and a terminal that supports this question answers either way. A terminal with picture support built in but switched off still answers that pictures are unavailable."
  :you-should-see "The terminal was asked how many colour slots it has for pictures. The line \"Terminal answered:\" must have the form of the line \"Correct answer:\" above it: ESC [ ? 1 ;, a status number, and possibly ; and the number of slots, then S. Status 0 means success; xterm set up as a VT420, which has no picture support, answers ESC [ ? 1 ; 3 S, status 3 meaning \"not available\". \"(no answer)\" means the terminal ignored the question."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420), which turns xterm's sixel and ReGIS graphics off, so the reference answers with the failure status. xterm is where XTSMGRAPHICS comes from; the picture is xterm's own window.")
  :sequences ((:csi "?1;1;0" #\S :name "XTSMGRAPHICS"))
  :area :queries :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Functions using CSI, CSI ? Pi ; Pa ; Pv S, Set or request graphics attribute (XTSMGRAPHICS); \"xterm replies with a control sequence of the same form\"")
            (:doc :xterm-man :where "RESOURCES, VT100 Widget Resources, decGraphicsID"))
  :status :verified
  :notes "Only the reply's form is checked: whether graphics are available depends on the configuration (xterm.man, decGraphicsID: graphics come with the DEC models 125, 240, 241, 330, 340 and 382, chosen by decGraphicsID or decTerminalID; xterm-420 has neither, so it answers with status 3)."
  :tests ((test :slug :colour-registers :kind :reply
            :steps ((:send (:csi "?1;1;0" #\S))
                    (:expect-reply (:csi :private "?" :params (1 (:one-of 0 1 2 3) :*) :final #\S))))
          (test :slug :sixel-geometry :kind :reply
            :steps ((:send (:csi "?2;1;0" #\S))
                    (:expect-reply (:csi :private "?" :params (2 (:one-of 0 1 2 3) :*) :final #\S))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking how many colours are available for pictures")
                           (:csi "3;1" #\H)
                           (:text "The terminal was asked how many colour slots it has for pictures.")
                           (:csi "5;1" #\H)
                           (:text "Correct answer:      ESC [ ? 1 ; status ; slots S   (or ESC [ ? 1 ; 3 S)")
                           (:csi "8;1" #\H)
                           (:text "Status 0 means success; 3 means pictures are not available. A build with")
                           (:csi "9;1" #\H)
                           (:text "picture support disabled at run time still answers. No answer is a failure."))
                    (:send (:csi "?1;1;0" #\S))
                    (:expect-reply (:csi :private "?" :params (1 (:one-of 0 1 2 3) :*) :final #\S))
                    (:show-observation :at (6 1) :label "Terminal answered:   ")
                    (:snapshot)))))

(behaviour :id xterm/queries/xtqallowed-lists-allowed-features :origin :xterm
  :title "OSC 60 is answered OSC 60 ; list and OSC 61 ; feature is answered OSC 61 ; list"
  :description "OSC 60 (XTQALLOWED) asks which optional feature categories are allowed at run time; the terminal replies OSC 60 ; Pt ST with Pt a comma-separated list of resource names such as allowWindowOps. OSC 61 ; name (XTQDISALLOWED) asks which sub-features of that category would be disallowed if the category were off, and is answered OSC 61 ; Pt ST."
  :plain-title "Asking which risky features the user has allowed"
  :explain "Some terminal features, such as reading the clipboard or the window title, can be misused, so users can switch them off. A program can ask which of these feature groups are allowed instead of trying each and waiting for answers that never come."
  :you-should-see "The terminal was asked which feature groups are allowed. The line \"Terminal answered:\" (it may run over several lines) must start ESC ] 6 0 ; and continue with names separated by commas, such as a l l o w W i n d o w O p s, ending with ESC \\. xterm set up for ttest allows six groups. \"(no answer)\" means the terminal does not support the question."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where these queries come from, so it is the reference itself; the picture is xterm's own window.")
  :sequences ((:osc "60" :name "XTQALLOWED")
              (:osc "61;Pt" :name "XTQDISALLOWED"))
  :area :queries :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Operating System Commands, OSC Ps ; Pt ST, Ps = 6 0, Query allowed features (XTQALLOWED)")
            (:doc :ctlseqs :where "Operating System Commands, OSC Ps ; Pt ST, Ps = 6 1, Query disallowed features (XTQDISALLOWED)"))
  :status :verified
  :notes "The lists depend on the configuration, so the tests check the reply's form. ttest's probe uses the same two queries to record a subject's policy in the run header."
  :tests ((test :slug :allowed :kind :reply
            :steps ((:send (:osc "60"))
                    (:expect-reply (:osc :terminator :st :payload (:prefix "60;")))))
          (test :slug :disallowed :kind :reply
            :steps ((:send (:osc "61;allowWindowOps"))
                    (:expect-reply (:osc :terminator :st :payload (:prefix "61;")))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking which risky features the user has allowed")
                           (:csi "3;1" #\H)
                           (:text "The terminal was asked which groups of optional features are allowed.")
                           (:csi "5;1" #\H)
                           (:text "Correct answer:      ESC ] 6 0 ; then names separated by commas, ESC \\")
                           (:csi "7;1" #\H)
                           (:text "The answer below may run over several lines. No answer is a failure."))
                    (:send (:osc "60"))
                    (:expect-reply (:osc :terminator :st :payload (:prefix "60;")))
                    (:show-observation :at (9 1) :label "Terminal answered:   ")
                    (:snapshot)))))
