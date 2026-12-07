(behaviour :id f4-firmware-route/drawing/native-cells :origin :f4-firmware-route :status :draft
  :title "Native cell drawing over the firmware serial route"
  :description "Clear the fake screen, address row 6 column 28 with VT52 direct cursor addressing and draw five letters."
  :plain-title "The word ROUTE drawn through the firmware serial route"
  :explain "The fake firmware program clears its screen, moves to row 6, column 28 with ESC Y and draws ROUTE."
  :you-should-see "ROUTE on row 6, starting at column 28, on an otherwise empty screen."
  :sources ((:doc :fixture))
  :exemplar (:system :f4-fake-firmware :caveat "Synthetic route fixture, not standards evidence.")
  :area :drawing :observability (:reply) :encoding-axis :any :detection :none
  :tests ((test :slug :native :kind :reply
                :steps ((:send (:bytes 27 72 27 74) (:bytes 27 89 37 59) (:text "ROUTE"))
                        (:expect-firmware-cells 6 28 "ROUTE")))
          (test :slug :ansi-abort :kind :reply
                :steps ((:send (:bytes 27 91 54 110))
                        (:expect-firmware-cells 6 28 "ROUTE")))
          (test :slug :demo :kind :reply
                :steps ((:send (:bytes 27 72 27 74) (:bytes 27 89 37 59) (:text "ROUTE"))
                        (:expect-firmware-cells 6 28 "ROUTE") (:snapshot)))))
