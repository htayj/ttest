(defsystem "ttest"
  :description "Terminal conformance scorecard"
  :license "GPL-3.0-or-later"
  :depends-on ("sb-posix" "sb-bsd-sockets" "com.inuoe.jzon" "pngload" "ironclad")
  :serial t
  :components ((:module "src"
                :serial t
                :components ((:file "package")
                             (:file "conditions")
                             (:file "sequences")
                             (:file "parser")
                             (:file "match")
                             (:file "model")
                             (:file "reader")
                             (:file "kitty-keyboard")
                             (:file "catalog")
                             (:file "terminal-adapters")
                             (:file "graph")
                             (:file "registry")
                             (:file "encoding")
                             (:file "transport")
                             (:file "control")
                             (:file "session")
                             (:file "input")
                             (:file "readback")
                             (:file "pixels")
                             (:file "tmux-pane")
                             (:file "link-readback")
                             (:file "native-sgr")
                             (:file "glyph-atlas")
                             (:file "vt100-chart")
                             (:file "capture")
                             (:file "unicode-width")
                             (:file "glyph")
                             (:file "glyph-scaled")
                             (:file "cursor-readback")
                             (:file "style-chart")
                             (:file "xterm-print")
                             (:file "runner")
                             (:file "rgb-placement")
                             (:file "bell-observation")
                             (:file "linux-vt-observation")
                             (:file "reset-timing-observation")
                             (:file "framing")
                             (:file "telnet")
                             (:file "supdup")
                             (:file "dm2500")
                             (:file "chaos")
                             (:file "results")
                             (:file "common-term-engine")
                             (:file "reference-trees")
                             (:file "reference-scope")
                             (:file "row-coverage")
                             (:file "verification")
                             (:file "basis")
                             (:file "document")
                             (:file "appearance")
                             (:file "scorecard")
                             (:file "views")
                             (:file "matrix")
                             (:file "report")
                             (:file "guide")
                             (:file "acquisitions")
                             (:file "site")
                             (:file "cli")
                             (:file "serve")
                             (:file "serve-steps")
                             (:file "check"))))
  :in-order-to ((test-op (test-op "ttest/tests"))))

(defsystem "ttest/linux-vt-identity"
  :depends-on ("ttest")
  :components ((:file "src/linux-vt-identity")))

(defsystem "ttest/linux-vt-admission"
  :depends-on ("ttest/e2e" "ttest/linux-vt-identity")
  :components ((:file "src/e2e/linux-vt-admission")))

(defsystem "ttest/linux-vt"
  :description "QEMU guest relay transport for the Linux kernel VT"
  :depends-on ("ttest/linux-vt-admission")
  :components ((:file "src/e2e/linux-vt-transport")))

(defsystem "ttest/bell-admission"
  :depends-on ("ttest/e2e")
  :serial t
  :components ((:file "src/e2e/bell-fixture") (:file "src/e2e/bell-admission")
               (:file "src/e2e/bell-layout") (:file "src/e2e/bell-input") (:file "src/e2e/adapters/plan9port-9term") (:file "src/e2e/adapters/acme-win") (:file "src/e2e/bell-alert") (:file "src/e2e/bell-hold")))

(defsystem "ttest/linux-pilot"
  :description "Non-voting Linux VT gate discriminators"
  :depends-on ("ttest/linux-vt-identity")
  :components ((:file "src/linux-pilot")))

(defsystem "ttest/e2e-route-fixtures"
  :description "Fake non-VT chat, serial and dial-in routes for the selected-case path"
  :depends-on ("ttest/e2e")
  :components ((:file "tests/e2e-route-fixtures")))

(defsystem "ttest/mame-route-fixture"
  :description "Synthetic firmware program and readback for the ROM-free serial route"
  :depends-on ("ttest/e2e")
  :components ((:file "tests/mame-route-fixture")))

(defsystem "ttest/tests"
  :depends-on ("ttest/linux-vt" "ttest/bell-admission" "ttest/linux-pilot" "ttest/e2e-route-fixtures"
               "ttest/mame-route-fixture" "parachute")
  :serial t
  :components ((:module "tests"
                :serial t
                :components ((:file "package")
                             (:file "fake-terminal")
                             (:file "sequences")
                             (:file "parser")
                             (:file "match")
                             (:file "catalog")
                             (:file "graph")
                             (:file "verification")
                             (:file "session")
                             (:file "input")
                             (:file "readback")
                             (:file "runner")
                             (:file "reset-timing-observation")
                             (:file "framing")
                             (:file "telnet")
                             (:file "supdup")
                             (:file "dm2500")
                             (:file "chaos")
                             (:file "serve-steps")
                             (:file "tmux-pane")
                             (:file "link-readback")
                             (:file "results")
                             (:file "row-coverage")
                             (:file "basis")
                             (:file "linux-pilot")
                             (:file "linux-vt-admission")
                             (:file "linux-vt-transport")
                             (:file "bell-admission")
                             (:file "bell-9term")
                             (:file "bell-acme")
                             (:file "scorecard")
                             (:file "views")
                             (:file "loans")
                             (:file "report")
                             (:file "pixels")
                             (:file "rgb-placement")
                             (:file "capture")
                             (:file "unicode-width")
                             (:file "glyph")
                             (:file "appearance")
                             (:file "glyph-scaled")
                             (:file "control")
                             (:file "e2e")
                             (:file "e2e-routes")
                             (:file "firmware-admission")
                             (:file "mame-route")
                             (:file "e2e-medley")
                             (:file "x11-input")
                             (:file "kitty-keyboard")
                             (:file "bitmap-cpu")
                             (:file "common-term")
                             (:file "glyph-atlas")
                             (:file "site")
                             (:file "guide")
                             (:file "cli")
                             (:file "common-term-engine")
                             (:file "check"))))
  :perform (test-op (op c)
             (declare (ignore op c))
             (let ((report (uiop:symbol-call :parachute :test :ttest/tests)))
               (unless (eq :passed (uiop:symbol-call :parachute :status report))
                 (error "ttest/tests failed")))))

(defsystem "ttest/ghostty-vt"
  :description "In-process libghostty-vt backend for ttest"
  :depends-on ("ttest" "cffi" "cffi-libffi")
  :components ((:module "src"
                :components ((:file "ghostty-vt")
                             (:file "ghostty-input" :depends-on ("ghostty-vt")))))
  :in-order-to ((test-op (test-op "ttest/ghostty-vt/tests"))))

(defsystem "ttest/ghostty-vt/tests"
  :depends-on ("ttest/ghostty-vt" "ttest/tests")
  :components ((:module "tests"
                :components ((:file "ghostty-vt")
                             (:file "ghostty-input" :depends-on ("ghostty-vt")))))
  :perform (test-op (op c)
             (declare (ignore op c))
             (let ((report (uiop:symbol-call :parachute :test
                                             (uiop:find-symbol* '#:ghostty-vt '#:ttest/tests))))
               (unless (eq :passed (uiop:symbol-call :parachute :status report))
                 (error "ttest/ghostty-vt/tests failed")))))

(defsystem "ttest/common-term-engine/tests"
  :description "Tests against the pinned common-term engine child process"
  :depends-on ("ttest/tests")
  :components ((:module "tests" :components ((:file "common-term-engine-live"))))
  :perform (test-op (op c)
             (declare (ignore op c))
             (let ((report (uiop:symbol-call :parachute :test
                                             (uiop:find-symbol* '#:common-term-engine-live '#:ttest/tests))))
               (unless (eq :passed (uiop:symbol-call :parachute :status report))
                 (error "ttest/common-term-engine/tests failed")))))

(defsystem "ttest/e2e"
  :description "Isolated real-terminal controller and adapters"
  :depends-on ("ttest")
  :serial t
  :components ((:module "src/e2e"
                :serial t
                :components ((:file "protocol")
                             (:file "adapter")
                             (:file "display")
                             (:file "alacritty-grid")
                             (:file "harness")
                             (:file "wayland")
                             (:module "adapters"
                              :serial t
                              :components ((:file "xterm")
                                           (:file "alacritty")
                                           (:file "urxvt")
                                           (:file "st")
                                           (:file "kitty")
                                           (:file "ghostty")
                                           (:file "wezterm")
                                           (:file "foot")
                                           (:file "vt100")
                                           (:file "rio")
                                           (:file "contour")))
                             (:file "preflight")
                             (:file "keyboard")
                             (:file "x11-input")
                             (:file "bitmap-cpu")
                             (:file "common-term-adapter" :pathname "adapters/common-term")
                             (:file "tmux-adapter" :pathname "adapters/tmux")
                             (:file "warm-check")
                             (:file "serve-admission")
                             (:file "serve-client")
                             (:file "firmware-admission")
                             (:file "mame-route" :pathname "adapters/mame")
                             (:file "chat-admission")
                             (:file "medley-route" :pathname "adapters/medley")))))
