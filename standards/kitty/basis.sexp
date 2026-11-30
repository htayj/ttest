(basis :of kitty/sgr/sgr-221-resets-only-bold
  :basis :documented
  :evidence ((:doc :kitty-misc-doc :where "Independent control of bold and faint SGR properties" :states "SGR 221 cancels bold independently of faint, unlike SGR 22 which cancels both."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of kitty/sgr/sgr-222-resets-only-faint
  :basis :documented
  :evidence ((:doc :kitty-misc-doc :where "Independent control of bold and faint SGR properties" :states "SGR 222 cancels faint independently of bold; it is not the shared SGR 22 reset."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))
