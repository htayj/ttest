(behaviour :id kitty/sgr/sgr-221-resets-only-bold :origin :kitty
  :title "SGR 221 resets bold while preserving faint"
  :description "After both bold and faint have been selected, SGR 221 removes bold without removing faint. This is kitty's independent intensity reset, not ECMA-48 SGR 22, which resets both."
  :plain-title "Turning off bold without turning off faint"
  :explain "Bold makes text heavier and faint makes it dimmer. A program can combine the two. This kitty extension lets it remove just bold while keeping faint, instead of removing both styles together."
  :you-should-see "Row 5 shows a directly selected FAINT sample. Row 7 shows the same word after both styles were selected and only bold was removed. Both samples should look alike: dim but not heavy. Row 9 is a plain sample for comparison. The small coded reply near the bottom reports style state; it is not proof of the pixels."
  :exemplar (:system :kitty
             :caveat "Native kitty on an owned virtual X display. This is kitty's own extension; a state reply and an unreviewed image remain separate observations, not automatic appearance verification.")
  :sequences ((:csi "221" #\m :name "SGR"))
  :area :sgr :observability (:status :reply :reports-only) :encoding-axis :any :detection :none
  :sources ((:doc :kitty-misc-doc :where "Independent control of bold and faint SGR properties; SGR 221 and 222"))
  :status :draft
  :notes "Homed in kitty as a documented own specialization of SGR, using the existing kitty deviates ecma-48 edge. No new protocol home or inherited ECMA rule is claimed. DECRQSS reads state, not appearance. The DECRQSS observer accepts the equivalent minimal rendition spellings with optional leading 0 and optional 22 before the remaining style. Kitty reports 0;22;2 or 0;22;1: 22 clears both intensities before the final parameter reapplies only the retained one. The existing :sgr-set matcher does not interpret reset parameters, so a bounded explicit reply alternative avoids a false failure without changing that matcher. A missing observer remains unobservable; screenshots alone do not establish conformance."
  :tests ((test :slug :scored :kind :status
            :steps ((:send (:csi "0;1;2" #\m) (:csi "221" #\m))
                    (:via (:decrqss
                            (:send (:dcs "$qm"))
                            (:expect-reply (:or (:dcs :params (1) :intermediate "$" :final #\r :payload "2m")
                                     (:dcs :params (1) :intermediate "$" :final #\r :payload "0;2m")
                                     (:dcs :params (1) :intermediate "$" :final #\r :payload "22;2m")
                                     (:dcs :params (1) :intermediate "$" :final #\r :payload "0;22;2m"))))))
            :restore ((:send (:csi "0" #\m))))
          (test :slug :demo :kind :status :geometry (24 80)
            :steps ((:send (:csi "0" #\m) (:csi "2" #\J) (:csi "1;1" #\H) (:text "Turning off bold without turning off faint")
                           (:csi "4;1" #\H) (:text "Directly selected faint:")
                           (:csi "5;1" #\H) (:csi "2" #\m) (:text "FAINT SAMPLE") (:csi "0" #\m)
                           (:csi "6;1" #\H) (:text "Both styles, then remove only bold:")
                           (:csi "7;1" #\H) (:csi "1;2" #\m) (:csi "221" #\m) (:text "FAINT SAMPLE"))
                    (:via (:decrqss
                            (:send (:dcs "$qm"))
                            (:expect-reply (:or (:dcs :params (1) :intermediate "$" :final #\r :payload "2m")
                                     (:dcs :params (1) :intermediate "$" :final #\r :payload "0;2m")
                                     (:dcs :params (1) :intermediate "$" :final #\r :payload "22;2m")
                                     (:dcs :params (1) :intermediate "$" :final #\r :payload "0;22;2m")))))
                    (:send (:csi "0" #\m) (:csi "9;1" #\H) (:text "PLAIN SAMPLE")
                           (:csi "11;1" #\H) (:text "Rows 5 and 7 should match. Row 9 has neither intensity style.")
                           (:csi "13;1" #\H) (:text "Expected state: only SGR 2 (faint); reply is state, not appearance."))
                    (:show-observation :at (15 1) :label "Observed state: ")
                    (:snapshot))
            :restore ((:send (:csi "0" #\m))))))

(behaviour :id kitty/sgr/sgr-222-resets-only-faint :origin :kitty
  :title "SGR 222 resets faint while preserving bold"
  :description "After both bold and faint have been selected, SGR 222 removes faint without removing bold. This is kitty's independent intensity reset, not ECMA-48 SGR 22, which resets both."
  :plain-title "Turning off faint without turning off bold"
  :explain "Bold makes text heavier and faint makes it dimmer. A program can combine the two. This kitty extension lets it remove just faint while keeping bold, instead of removing both styles together."
  :you-should-see "Row 5 shows a directly selected BOLD sample. Row 7 shows the same word after both styles were selected and only faint was removed. Both samples should look alike: heavy but not dim. Row 9 is a plain sample for comparison. The small coded reply near the bottom reports style state; it is not proof of the pixels."
  :exemplar (:system :kitty
             :caveat "Native kitty on an owned virtual X display. This is kitty's own extension; a state reply and an unreviewed image remain separate observations, not automatic appearance verification.")
  :sequences ((:csi "222" #\m :name "SGR"))
  :area :sgr :observability (:status :reply :reports-only) :encoding-axis :any :detection :none
  :sources ((:doc :kitty-misc-doc :where "Independent control of bold and faint SGR properties; SGR 221 and 222"))
  :status :draft
  :notes "Homed in kitty as a documented own specialization of SGR, using the existing kitty deviates ecma-48 edge. No new protocol home or inherited ECMA rule is claimed. DECRQSS reads state, not appearance. The DECRQSS observer accepts the equivalent minimal rendition spellings with optional leading 0 and optional 22 before the remaining style. Kitty reports 0;22;2 or 0;22;1: 22 clears both intensities before the final parameter reapplies only the retained one. The existing :sgr-set matcher does not interpret reset parameters, so a bounded explicit reply alternative avoids a false failure without changing that matcher. A missing observer remains unobservable; screenshots alone do not establish conformance."
  :tests ((test :slug :scored :kind :status
            :steps ((:send (:csi "0;1;2" #\m) (:csi "222" #\m))
                    (:via (:decrqss
                            (:send (:dcs "$qm"))
                            (:expect-reply (:or (:dcs :params (1) :intermediate "$" :final #\r :payload "1m")
                                     (:dcs :params (1) :intermediate "$" :final #\r :payload "0;1m")
                                     (:dcs :params (1) :intermediate "$" :final #\r :payload "22;1m")
                                     (:dcs :params (1) :intermediate "$" :final #\r :payload "0;22;1m"))))))
            :restore ((:send (:csi "0" #\m))))
          (test :slug :demo :kind :status :geometry (24 80)
            :steps ((:send (:csi "0" #\m) (:csi "2" #\J) (:csi "1;1" #\H) (:text "Turning off faint without turning off bold")
                           (:csi "4;1" #\H) (:text "Directly selected bold:")
                           (:csi "5;1" #\H) (:csi "1" #\m) (:text "BOLD SAMPLE") (:csi "0" #\m)
                           (:csi "6;1" #\H) (:text "Both styles, then remove only faint:")
                           (:csi "7;1" #\H) (:csi "1;2" #\m) (:csi "222" #\m) (:text "BOLD SAMPLE"))
                    (:via (:decrqss
                            (:send (:dcs "$qm"))
                            (:expect-reply (:or (:dcs :params (1) :intermediate "$" :final #\r :payload "1m")
                                     (:dcs :params (1) :intermediate "$" :final #\r :payload "0;1m")
                                     (:dcs :params (1) :intermediate "$" :final #\r :payload "22;1m")
                                     (:dcs :params (1) :intermediate "$" :final #\r :payload "0;22;1m")))))
                    (:send (:csi "0" #\m) (:csi "9;1" #\H) (:text "PLAIN SAMPLE")
                           (:csi "11;1" #\H) (:text "Rows 5 and 7 should match. Row 9 has neither intensity style.")
                           (:csi "13;1" #\H) (:text "Expected state: only SGR 1 (bold); reply is state, not appearance."))
                    (:show-observation :at (15 1) :label "Observed state: ")
                    (:snapshot))
            :restore ((:send (:csi "0" #\m))))))
