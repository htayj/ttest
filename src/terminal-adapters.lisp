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

(defun adapter-case-acquisition (adapter case isolation)
  (ecase (adapter-acquisition adapter)
    (:library :library)
    (:telnet :telnet)
    ((:pair :session)
     (cond ((adapter-glyph-case-p adapter case) :glyph)
           ((eq (adapter-acquisition adapter) :pair) :pair)
           (isolation :single)
           (t :session)))))
