(behaviour :id synchronized-output-2026/modes/sync-mode-is-stored :origin (:disputed :iterm2 :contour)
  :title "Mode 2026 stores set and reset state"
  :description "Setting and clearing private mode 2026 are reflected by DECRQM, with the standard dollar-intermediate DECRPM reply."
  :plain-title "Remembering the screen-update switch"
  :explain "Programs can briefly hold visible updates while drawing. This example turns that switch on and off, then displays the reported off state."
  :you-should-see "The terminal answer should say the switch is reset (2), matching Correct answer. The scored check also asks while the switch is set."
  :exemplar (:system :ghostty :stand-in t
             :caveat "Ghostty diagnostic cross-check only, not an originating implementation or original exemplar. Contour is unavailable; origin remains disputed with iTerm2.")
  :sequences ((:csi "?2026" #\h :name "?2026"))
  :area :modes :observability (:mode) :encoding-axis :any :detection :none
  :sources ((:doc :synchronized-output-2026-doc :where "Feature detection; Using the feature"))
  :status :draft
  :notes "V4 independently audited the pinned primary source on 2026-11-16. Contour/iTerm2 origin evidence remains unavailable; kitty and Ghostty observations are cross-checks only, so this rule remains draft. Mode-query silence is unobservable, not proof of unsupported behavior."
  :tests ((test :slug :stored :kind :mode :geometry (24 80)
            :steps ((:send (:csi "?2026" #\h))
                    (:expect-mode (:dec 2026) :set)
                    (:send (:csi "?2026" #\l))
                    (:expect-mode (:dec 2026) :reset))
            :restore ((:send (:csi "?2026" #\l))))
          (test :slug :demo :kind :mode :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:text "Remembering the screen-update switch") (:csi "3;1" #\H) (:text "The update hold was enabled and then explicitly disabled.") (:csi "5;1" #\H) (:text "Correct answer:      DECRQM says ?2026 is reset (2)"))
                    (:send (:csi "?2026" #\h))
                    (:expect-mode (:dec 2026) :set)
                    (:send (:csi "?2026" #\l))
                    (:expect-mode (:dec 2026) :reset)
                    (:show-observation :at (6 1) :label "Terminal answered:   ")
                    (:snapshot))
            :restore ((:send (:csi "?2026" #\l))))))

(behaviour :id synchronized-output-2026/reports/sync-keeps-parser-running :origin (:disputed :iterm2 :contour)
  :title "CPR reflects drawing performed while mode 2026 is set"
  :description "The parser applies positioning and text while synchronized output is set, and answers CPR before the explicit release."
  :plain-title "Drawing commands still run while updates are held"
  :explain "Holding the visible picture must not stop the terminal reading drawing instructions or answering questions. Three letters advance the cursor three places before updates are released."
  :you-should-see "ABC appears on row 5 after release. Terminal answered should report row 5, column 13; that answer was collected before the hold was released."
  :exemplar (:system :ghostty :stand-in t
             :caveat "Ghostty diagnostic cross-check only, not an originating implementation or original exemplar. Contour is unavailable; origin remains disputed with iTerm2.")
  :sequences ((:csi "?2026" #\h :name "?2026"))
  :area :reports :observability (:mode :cursor) :encoding-axis :any :detection :none
  :sources ((:doc :synchronized-output-2026-doc :where "Semantics, processing incoming text and sequences"))
  :status :draft
  :notes "V4 independently audited the pinned primary source on 2026-11-16. Contour/iTerm2 origin evidence remains unavailable; kitty and Ghostty observations are cross-checks only, so this rule remains draft. Mode-query silence is unobservable, not proof of unsupported behavior. This is the 2026 interaction, not a duplicate of the base CPR rule."
  :tests ((test :slug :cpr-during-hold :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "?2026" #\h))
                    (:expect-mode (:dec 2026) :set)
                    (:send (:csi "5;10" #\H) (:text "ABC"))
                    (:expect-cursor 5 13)
                    (:send (:csi "?2026" #\l)))
            :restore ((:send (:csi "?2026" #\l))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:text "Drawing commands still run while updates are held") (:csi "3;1" #\H) (:text "ABC is drawn at row 5, column 10 while the visible picture is held.") (:csi "7;1" #\H) (:text "Correct answer:      row 5, column 13"))
                    (:send (:csi "?2026" #\h))
                    (:expect-mode (:dec 2026) :set)
                    (:send (:csi "5;10" #\H) (:text "ABC"))
                    (:expect-cursor 5 13)
                    (:send (:csi "?2026" #\l))
                    (:show-observation :at (8 1) :label "Terminal answered:   ")
                    (:snapshot))
            :restore ((:send (:csi "?2026" #\l))))))

(behaviour :id synchronized-output-2026/rendering/sync-holds-until-explicit-release :origin (:disputed :iterm2 :contour)
  :title "Synchronized output holds a rendered frame and releases the new frame explicitly"
  :description "A red WAIT patch is rendered before mode 2026 is set. Green DONE is then drawn internally. Short timed held and released captures document rendering around explicit DECRST, never RIS."
  :plain-title "Hold keeps WAIT; explicit release shows DONE"
  :explain "A program can finish drawing a replacement picture before showing it. This demo replaces a red WAIT patch with green DONE while a short hold is active, then explicitly releases the hold."
  :you-should-see "The before image and held animation should show red WAIT. After explicit release, green DONE should appear in the released animation. Read actual capture timestamps; early change is an observation, not a claim about a universal timeout."
  :exemplar (:system :ghostty :stand-in t
             :caveat "Ghostty diagnostic cross-check only, not an originating implementation or original exemplar. Contour is unavailable; origin remains disputed with iTerm2.")
  :sequences ((:csi "?2026" #\h :name "?2026"))
  :area :rendering :observability (:mode :pixels) :encoding-axis :any :detection :none
  :sources ((:doc :synchronized-output-2026-doc :where "Semantics; Using the feature; Timeout"))
  :status :draft
  :notes "V4 independently audited the pinned primary source on 2026-11-16. Contour/iTerm2 origin evidence remains unavailable; kitty and Ghostty observations are cross-checks only, so this rule remains draft. Mode-query silence is unobservable, not proof of unsupported behavior. Visual conformance remains unconfirmed without independent review; the automated assertion checks only explicit release state. Five frames at 20 ms sample a bounded 80 ms nominal interval, not a required timeout or periodic behavior. GIF timestamps include acquisition overhead. Library snapshots cannot establish pixel timing. V4b re-verification finds the shared admitted CLI still rejects capture.timestamps_ms on kitty and Ghostty. Conditional admitted runs using only the proposed timestamp-validator patch in a scratch source snapshot complete both cold starts: decoded before and held frames show red WAIT, and post-explicit-release frames show green DONE. These are bounded sampled observations, not coverage of unsampled gaps or a universal timeout. The schema patch remains outside this owner's shared-source scope; conditional evidence is not unpatched-harness acceptance. See the verification sidecar and private-docs/m3-jobs/m3b-hf-V4b.org."
  :tests ((test :slug :held-frame :kind :mode :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:text "Hold keeps WAIT; explicit release shows DONE") (:csi "3;1" #\H) (:text "Before / held / released captures show the same labelled patch.") (:csi "7;1" #\H) (:text "Short sampling window only; no universal timeout is asserted.") (:csi "9;1" #\H) (:text "Pixel meaning needs review; mode-state success is not visual proof."))
                    (:send (:csi "5;1" #\H) (:csi "41;97" #\m) (:text "WAIT") (:csi "0" #\m) (:csi "?25" #\l))
                    (:snapshot :name "before")
                    (:send (:csi "?2026" #\h))
                    (:send (:csi "5;1" #\H) (:csi "42;30" #\m) (:text "DONE") (:csi "0" #\m))
                    (:snapshot :name "held" :settle :immediate :animation (:frames 5 :interval-ms 20 :period-ms 40 :region-cells (5 1 5 4)))
                    (:send (:csi "?2026" #\l))
                    (:expect-mode (:dec 2026) :reset)
                    (:snapshot :name "released" :settle :immediate :animation (:frames 5 :interval-ms 20 :period-ms 40 :region-cells (5 1 5 4))))
            :restore ((:send (:csi "?2026" #\l))
                      (:send (:csi "?25" #\h))))
          (test :slug :demo :kind :mode :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:text "Hold keeps WAIT; explicit release shows DONE") (:csi "3;1" #\H) (:text "Before / held / released captures show the same labelled patch.") (:csi "7;1" #\H) (:text "Short sampling window only; no universal timeout is asserted.") (:csi "9;1" #\H) (:text "Pixel meaning needs review; mode-state success is not visual proof."))
                    (:send (:csi "5;1" #\H) (:csi "41;97" #\m) (:text "WAIT") (:csi "0" #\m) (:csi "?25" #\l))
                    (:snapshot :name "before")
                    (:send (:csi "?2026" #\h))
                    (:send (:csi "5;1" #\H) (:csi "42;30" #\m) (:text "DONE") (:csi "0" #\m))
                    (:snapshot :name "held" :settle :immediate :animation (:frames 5 :interval-ms 20 :period-ms 40 :region-cells (5 1 5 4)))
                    (:send (:csi "?2026" #\l))
                    (:expect-mode (:dec 2026) :reset)
                    (:snapshot :name "released" :settle :immediate :animation (:frames 5 :interval-ms 20 :period-ms 40 :region-cells (5 1 5 4))))
            :restore ((:send (:csi "?2026" #\l))
                      (:send (:csi "?25" #\h))))))
