(behaviour :id :terminal-unicode-core/width/disable :origin :contour :title
 "The cluster switch reports off after disabling" :description
 "The program changes the cluster switch, asks the terminal for its state, and displays the answer. This tests the switch report, not any text-rendering promise while the switch is off."
 :plain-title "The cluster switch reports off after disabling" :explain
 "The program changes the cluster switch, asks the terminal for its state, and displays the answer. This tests the switch report, not any text-rendering promise while the switch is off."
 :you-should-see "The Observed state line should say ?2027 is reset (2)." :exemplar
 (:system :ghostty :stand-in t :caveat
  "Ghostty diagnostic cross-check only, not a Contour original. This illustration checks mode-state reporting, not the wcwidth numerical algorithm.")
 :sequences ((:csi "?2027" #\h :name "?2027") (:csi "?2027" #\l :name "?2027")) :area :rendering :observability (:cursor :mode)
 :encoding-axis :utf-8 :detection :none :sources
 ((:doc :terminal-unicode-core-doc :where "Mode Switching; Feature and Mode State Detection")) :status :draft
 :notes
 "Availability and mode-state reporting only, not a duplicate definition of DECRQM framing. Silence is unobservable. Rendering while mode 2027 is off is undefined by Core. Contour unavailable; all new rules remain draft."
 :tests
 ((test :slug :scored :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:send (:csi "?2027" #\h)) (:expect-mode (:dec 2027) :set) (:send (:csi "?2027" #\l))
    (:expect-mode (:dec 2027) :reset))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :demo :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:send (:csi "2" #\J))
    (:send (:csi "1;1" #\H) (:text "The cluster switch reports off after disabling"))
    (:send (:csi "?2027" #\h)) (:expect-mode (:dec 2027) :set) (:send (:csi "?2027" #\l))
    (:expect-mode (:dec 2027) :reset) (:show-observation :at (4 1) :label "Observed state: ")
    (:snapshot))
   :restore ((:send (:csi "?2027" #\l))))))
