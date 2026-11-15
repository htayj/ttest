(known :subject :tmux-in-xterm :version "3.8"
       :entries (("dec-vt100/reports/cpr-honours-origin-mode#home-of-region" :fail :since "2026-11-15T113020Z-0257" :note "observed (:cursor 5 1), expected (:cursor 1 1)")
                 ("dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion" :fail :since "2026-11-15T113020Z-0257" :note "observed (:cursor 7 4), expected (:cursor 3 4)")
                 ("dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp" :fail :since "2026-11-15T120030Z-3ee8" :note "observed (:cursor 5 1), expected (:cursor 1 1)")
                 ("dec-vt100/cursor/cup-honours-origin-mode#relative-line" :unobservable :since "2026-11-15T113020Z-0257" :note "assumes dec-vt100/reports/cpr-honours-origin-mode, which came out fail")
                 ("dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region" :unobservable :since "2026-11-15T113020Z-0257" :note "assumes dec-vt100/reports/cpr-honours-origin-mode, which came out fail")
                 ("dec-vt100/reports/da1-vt100-parameters#da1" :fail :since "2026-11-15T113020Z-0257" :note "observed (:reply \"CSI ?1;2;4c\"), expected (:reply (:csi :private \"?\" :params (6) :final #\\c))")
                 ("dec-vt100/wrap/decawm-pending-wrap#advance" :fail :since "2026-11-15T113020Z-0257" :note "observed (:cursor 1 81), expected (:cursor 1 80)")
                 ("dec-vt100/wrap/decawm-pending-wrap#mid-screen" :fail :since "2026-11-15T113020Z-0257" :note "observed (:cursor 5 81), expected (:cursor 5 80)")))
