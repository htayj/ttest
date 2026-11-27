(subject :id :plan9port-9term :program "9term" :nixpkgs-attr "plan9port" :version "0-unstable-2025-11-10"
  :declared-claims (:dumb :plan9port-rio-text)
  :config (:backend :bell :e2e-adapter :plan9port-9term :render-profile :bell-transcript
           :claim-bindings ((:plan9port-rio-text :implementation "plan9port" :era "late" :text-fixture "plan9port"))
           :font "fixed/unicode.6x13.font" :pixels (700 460) :term "dumb" :tabstop 4)
  :plain-title "plan9port 9term in an isolated X11 window"
  :explain "9term from Plan 9 from User Space, running on a private display with a pinned bundled font. Its text is read back as raw bytes through 9term's own text endpoint, not from a character grid, because 9term lays out proportional text and has no cursor addressing. It is a host reimplementation of the Plan 9 text window, not native Plan 9 or 9front."
  :notes "Host-only Bell subject (M5 lane B). 9term sets TERM=dumb for its child; that is a declared claim, not a result. Admission uses the CPR-free Bell policy: one owned drawable traced through the X server to the supervised devdraw, a text endpoint whose listener belongs to the supervised 9term, and a challenge written by the fixture child and read back through that endpoint. Typed input needs passive delivery on the owned window, the exact typed marker at the end of its body, and one matching submitted line from the child. Not an origin exemplar for any research-muxterm behaviour. Uses the host-only profile and late Plan 9 UTF; the early era is not executed.")
