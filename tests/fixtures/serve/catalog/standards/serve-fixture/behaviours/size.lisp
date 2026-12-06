(behaviour :id serve-fixture/handshake/size :origin :serve-fixture :status :draft
  :title "Peer reports 24 rows and 80 columns" :description "Read the geometry reported by the synthetic peer during negotiation."
  :plain-title "A text client reports its screen size" :explain "The client reports how many rows and columns it has when it connects."
  :you-should-see "No picture is drawn. The client reports 24 rows and 80 columns."
  :sources ((:doc :fixture)) :exemplar (:system :serve-fixture-telnet :caveat "Synthetic negotiation only; no real client or drawing claim.")
  :area :handshake :observability (:reply) :encoding-axis :any :detection :none
  :tests ((test :slug :reported :kind :reply :steps ((:expect-serve-size)))
          (test :slug :demo :kind :reply :steps ((:expect-serve-size) (:snapshot)))))
