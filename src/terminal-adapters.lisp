(in-package #:ttest)

;; The planner, live controller and report reader agree on how each
;; adapter can launch a test. Each row gives a route, its normal capture
;; policy and its render profiles, default first. The live probes still
;; have to establish which observations are available in each instance.
(defparameter *terminal-adapter-policies*
  '((:alacritty   :session :m3-static :m4-glyph)
    (:common-term :pair    :m3-static)
    (:contour     :session :m3-static)
    (:foot        :session :m3-static :m4-glyph)
    (:ghostty     :session :m3-static :m4-glyph)
    (:ghostty-vt  :library)
    (:kitty       :session :m3-static :m4-glyph)
    (:rio         :session :m3-static)
    (:st          :session :m3-static :m4-glyph)
    (:telnet      :telnet)
    (:tmux        :session :m3-static)
    (:urxvt       :session :m3-static :m4-glyph)
    (:vt100       :session :m4-glyph)
    (:wezterm     :session :m3-static :m4-glyph)
    (:xterm       :session :m3-static :m4-glyph :m3-blink)))

(defun adapter-acquisition (adapter)
  (second (assoc adapter *terminal-adapter-policies*)))

(defun adapter-render-profiles (adapter)
  (cddr (assoc adapter *terminal-adapter-policies*)))

(defun standard-session-profile (adapter)
  (first (adapter-render-profiles adapter)))

(defun adapter-glyph-case-p (adapter case)
  (and (member :m4-glyph (adapter-render-profiles adapter))
       (or (glyph-case-group (case-steps case)) (glyph-scaled-test-p case))))

(defun xterm-eight-bit-p (subject-id)
  (member subject-id '("xterm-220-8bit" "xterm-220-nrcs") :test #'equal))

(defun adapter-case-acquisition (adapter case isolation &key subject-id entry)
  (ecase (adapter-acquisition adapter)
    (:library :library)
    (:telnet :telnet)
    ((:pair :session)
     ;; Eight-bit xterm prints graphics as shifted ASCII. A grid-only
     ;; demonstration also needs the measured tiles of the glyph profile.
     ;; This choice does not make the case a glyph oracle.
     (cond ((or (adapter-glyph-case-p adapter case)
                (and (eq adapter :xterm) (xterm-eight-bit-p subject-id) entry
                     (native-text-graphics adapter case) (native-text-case-p entry case adapter)))
            :glyph)
           ((or (eq (adapter-acquisition adapter) :pair) (eq isolation :isolated-shortcut)) :pair)
           (isolation :single)
           (t :session)))))
