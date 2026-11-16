(behaviour :id in-band-resize-2048/modes/resize-mode-is-stored :origin :unverified
  :title "Mode 2048 stores set and reset state with normative DECRPM syntax"
  :description "DECRQM reports 2048 set after enable and reset after disable. The initial notification is captured before querying mode storage."
  :plain-title "Remembering the resize-report switch"
  :explain "Programs can ask for automatic messages whenever the window size changes. This example turns that switch on and off and displays the reported off state."
  :you-should-see "Terminal answered should say reset (2), matching Correct answer. The initial size message is collected separately before the switch is queried."
  :exemplar (:system :ghostty :stand-in t
             :caveat "Diagnostic cross-check only, not an originating implementation or original exemplar. Protocol origin is unverified; Ghostty and foot are cross-check candidates.")
  :sequences ((:csi "?2048" #\h :name "?2048"))
  :area :modes :observability (:mode :input) :encoding-axis :any :detection :none
  :sources ((:doc :in-band-resize-2048-doc :where "Detection and Enabling; Implementation Notes, first enable"))
  :status :draft
  :notes "V4 independently audited the pinned primary source on 2026-11-16. Gist history and implementation comments do not establish the first implementation; origin remains unverified and Ghostty/foot runs are cross-checks only. This rule remains draft. Requires admitted raw-input and external-resize routes. Normative Detection and Enabling includes the dollar intermediate in DECRQM/DECRPM; the Example reply omits it and is not the oracle. Colon subparameters are ignored by the resize-report matcher. Pixels are independently measured text-area pixels, excluding padding. The enable segment accepts either a valid current-size report or silence so mode storage is not scored as an enable-notification claim; the latter has its own rule."
  :tests ((test :slug :stored :kind :mode :geometry (24 80)
            :setup ((:send (:csi "?2048" #\l)))
            :steps ((:input (:send (:csi "?2048" #\h)) (:expect-input (:one-of (:bytes) (:resize-report 24 80 :pixels :measured))))
                    (:expect-mode (:dec 2048) :set)
                    (:send (:csi "?2048" #\l))
                    (:expect-mode (:dec 2048) :reset))
            :restore ((:send (:csi "?2048" #\l))))
          (test :slug :demo :kind :mode :geometry (24 80)
            :setup ((:send (:csi "?2048" #\l)))
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:text "Remembering the resize-report switch") (:csi "3;1" #\H) (:text "The report switch was enabled and then explicitly disabled.") (:csi "5;1" #\H) (:text "Correct answer:      DECRQM says ?2048 is reset (2)"))
                    (:input (:send (:csi "?2048" #\h)) (:expect-input (:one-of (:bytes) (:resize-report 24 80 :pixels :measured))))
                    (:expect-mode (:dec 2048) :set)
                    (:send (:csi "?2048" #\l))
                    (:expect-mode (:dec 2048) :reset)
                    (:show-observation :at (6 1) :label "Terminal answered:   ")
                    (:snapshot))
            :restore ((:send (:csi "?2048" #\l))))))

(behaviour :id in-band-resize-2048/reports/resize-enable-notifies :origin :unverified
  :title "Turning size messages on sends the current size"
  :description "First enabling mode 2048 emits a current-size notification without an ordinary query."
  :plain-title "Turning size messages on sends the current size"
  :explain "A program should learn the current window size as soon as it requests automatic size messages. This demo enables messages in a 24-row, 80-column window."
  :you-should-see "The fixed Gesture label names the action. Expected escaped bytes describes the size message; H and W mean independently measured text height and width in pixels, not the window padding. Observed escaped bytes should show the actual message, with escape written visibly. If the screen formatter says no answer, that is a renderer limitation: consult the raw run record, not that placeholder."
  :exemplar (:system :ghostty :stand-in t
             :caveat "Diagnostic cross-check only, not an originating implementation or original exemplar. Protocol origin is unverified; Ghostty and foot are cross-check candidates.")
  :sequences ((:csi "?2048" #\h :name "?2048"))
  :area :reports :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :in-band-resize-2048-doc :where "Implementation Notes, first enable; Reports"))
  :status :draft
  :notes "V4 independently audited the pinned primary source on 2026-11-16. Gist history and implementation comments do not establish the first implementation; origin remains unverified and Ghostty/foot runs are cross-checks only. This rule remains draft. Requires admitted raw-input and external-resize routes. Normative Detection and Enabling includes the dollar intermediate in DECRQM/DECRPM; the Example reply omits it and is not the oracle. Colon subparameters are ignored by the resize-report matcher. Pixels are independently measured text-area pixels, excluding padding. V4 inspected real media: the shared input formatter displays (no answer) even for successfully received report bytes. The screen caveat discloses this defect but does not satisfy escaped-byte demo acceptance; raw records, not the placeholder, establish the byte observation. Captures after external resize additionally require a shared session-epoch propagation fix. No ordinary session query occurs between the external action and raw expectation."
  :tests ((test :slug :notification :kind :reply :geometry (24 80)
            :setup ((:send (:csi "?2048" #\l)))
            :steps ((:input (:send (:csi "?2048" #\h)) (:expect-input (:resize-report 24 80 :pixels :measured))))
            :restore ((:send (:csi "?2048" #\l))))
          (test :slug :demo :kind :reply :geometry (24 80)
            :setup ((:send (:csi "?2048" #\l)))
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:text "Turning size messages on sends the current size") (:csi "3;1" #\H) (:text "Gesture: enable size messages") (:csi "5;1" #\H) (:text "Expected escaped bytes: \\x1b[48;24;80;H;Wt") (:csi "8;1" #\H) (:text "Screen input formatting may be unavailable; inspect raw run observation."))
                    (:input (:send (:csi "?2048" #\h)) (:expect-input (:resize-report 24 80 :pixels :measured)))
                    (:show-observation :at (6 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "?2048" #\l))))))

(behaviour :id in-band-resize-2048/reports/resize-reenable-notifies :origin :unverified
  :title "Turning size messages on again sends another message"
  :description "Enabling mode 2048 while already enabled emits a new current-size notification without an ordinary query."
  :plain-title "Turning size messages on again sends another message"
  :explain "Asking again for size messages should send the current size again, even though the switch is already on. This demo enables the switch, requests it again, and displays the second request's captured input. An absent first message is checked by a separate rule."
  :you-should-see "The fixed Gesture label names the action. Expected escaped bytes describes the size message; H and W mean independently measured text height and width in pixels, not the window padding. Observed escaped bytes should show the actual message, with escape written visibly. If the screen formatter says no answer, that is a renderer limitation: consult the raw run record, not that placeholder."
  :exemplar (:system :ghostty :stand-in t
             :caveat "Diagnostic cross-check only, not an originating implementation or original exemplar. Protocol origin is unverified; Ghostty and foot are cross-check candidates.")
  :sequences ((:csi "?2048" #\h :name "?2048"))
  :area :reports :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :in-band-resize-2048-doc :where "Implementation Notes, repeated enable; Reports"))
  :status :draft
  :notes "V4 independently audited the pinned primary source on 2026-11-16. Gist history and implementation comments do not establish the first implementation; origin remains unverified and Ghostty/foot runs are cross-checks only. This rule remains draft. Requires admitted raw-input and external-resize routes. Normative Detection and Enabling includes the dollar intermediate in DECRQM/DECRPM; the Example reply omits it and is not the oracle. Colon subparameters are ignored by the resize-report matcher. Pixels are independently measured text-area pixels, excluding padding. V4 inspected real media: the shared input formatter displays (no answer) even for successfully received report bytes. The screen caveat discloses this defect but does not satisfy escaped-byte demo acceptance; raw records, not the placeholder, establish the byte observation. Captures after external resize additionally require a shared session-epoch propagation fix. No ordinary session query occurs between the external action and raw expectation."
  :tests ((test :slug :notification :kind :reply :geometry (24 80)
            :setup ((:send (:csi "?2048" #\l)))
            :steps ((:input (:send (:csi "?2048" #\h)) (:expect-input (:one-of (:bytes) (:resize-report 24 80 :pixels :measured))))
                    (:input (:send (:csi "?2048" #\h)) (:expect-input (:resize-report 24 80 :pixels :measured))))
            :restore ((:send (:csi "?2048" #\l))))
          (test :slug :demo :kind :reply :geometry (24 80)
            :setup ((:send (:csi "?2048" #\l)))
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:text "Turning size messages on again sends another message") (:csi "3;1" #\H) (:text "Gesture: enable the already-enabled switch") (:csi "5;1" #\H) (:text "Expected escaped bytes: \\x1b[48;24;80;H;Wt") (:csi "8;1" #\H) (:text "Screen input formatting may be unavailable; inspect raw run observation."))
                    (:input (:send (:csi "?2048" #\h)) (:expect-input (:one-of (:bytes) (:resize-report 24 80 :pixels :measured))))
                    (:input (:send (:csi "?2048" #\h)) (:expect-input (:resize-report 24 80 :pixels :measured)))
                    (:show-observation :at (6 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "?2048" #\l))))))

(behaviour :id in-band-resize-2048/reports/resize-completion-notifies :origin :unverified
  :title "Resizing the window sends its completed new size"
  :description "An external resize while mode 2048 is enabled emits a completed text-area size report before any ordinary query."
  :plain-title "Resizing the window sends its completed new size"
  :explain "When a window is resized from outside, the program should receive its new usable size after the terminal has applied the change. This demo changes the actual window from 24 by 80 to 30 by 100, records that size, then restores the original window size before taking the picture."
  :you-should-see "The fixed Gesture label names the action. Expected escaped bytes describes the size message; H and W mean independently measured text height and width in pixels, not the window padding. Observed escaped bytes should show the actual message, with escape written visibly. If the screen formatter says no answer, that is a renderer limitation: consult the raw run record, not that placeholder."
  :exemplar (:system :ghostty :stand-in t
             :caveat "Diagnostic cross-check only, not an originating implementation or original exemplar. Protocol origin is unverified; Ghostty and foot are cross-check candidates.")
  :sequences ((:csi "?2048" #\h :name "?2048"))
  :area :reports :observability (:input :cursor) :encoding-axis :any :detection :none
  :sources ((:doc :in-band-resize-2048-doc :where "Implementation Notes, internal resize completion; Reports, text-area sizes and colon subparameters"))
  :status :draft
  :notes "V4 independently audited the pinned primary source on 2026-11-16. Gist history and implementation comments do not establish the first implementation; origin remains unverified and Ghostty/foot runs are cross-checks only. This rule remains draft. Requires admitted raw-input and external-resize routes. Normative Detection and Enabling includes the dollar intermediate in DECRQM/DECRPM; the Example reply omits it and is not the oracle. Colon subparameters are ignored by the resize-report matcher. Pixels are independently measured text-area pixels, excluding padding. V4 inspected real media: the shared input formatter displays (no answer) even for successfully received report bytes. The screen caveat discloses this defect but does not satisfy escaped-byte demo acceptance; raw records, not the placeholder, establish the byte observation. Captures after external resize additionally require a shared session-epoch propagation fix. No ordinary session query occurs between the external action and raw expectation."
  :tests ((test :slug :notification :kind :reply :geometry (24 80)
            :setup ((:send (:csi "?2048" #\l)))
            :steps ((:input (:send (:csi "?2048" #\h)) (:expect-input (:one-of (:bytes) (:resize-report 24 80 :pixels :measured))))
                    (:expect-mode (:dec 2048) :set)
                    (:input (:resize 30 100) (:expect-input (:resize-report 30 100 :pixels :measured)))
                    (:send (:csi "999;999" #\H))
                    (:expect-cursor 30 100)
                    (:send (:csi "?2048" #\l))
                    (:input (:resize 24 80) (:expect-input (:bytes) :timeout-ms 500 :quiet-ms 500)))
            :restore ((:send (:csi "?2048" #\l))))
          (test :slug :demo :kind :reply :geometry (24 80)
            :setup ((:send (:csi "?2048" #\l)))
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:text "Resizing the window sends its completed new size") (:csi "3;1" #\H) (:text "Gesture: externally resize to 30 rows, 100 columns") (:csi "5;1" #\H) (:text "Expected escaped bytes: \\x1b[48;30;100;H;Wt") (:csi "8;1" #\H) (:text "Screen input formatting may be unavailable; inspect raw run observation."))
                    (:input (:send (:csi "?2048" #\h)) (:expect-input (:one-of (:bytes) (:resize-report 24 80 :pixels :measured))))
                    (:expect-mode (:dec 2048) :set)
                    (:input (:resize 30 100) (:expect-input (:resize-report 30 100 :pixels :measured)))
                    (:show-observation :at (6 1) :label "Observed escaped bytes: ")
                    (:send (:csi "999;999" #\H))
                    (:expect-cursor 30 100)
                    (:show-observation :at (10 1) :label "Completed grid: ")
                    (:send (:csi "?2048" #\l))
                    (:input (:resize 24 80) (:expect-input (:bytes) :timeout-ms 500 :quiet-ms 500))
                    (:snapshot))
            :restore ((:send (:csi "?2048" #\l))))))

(behaviour :id in-band-resize-2048/reports/resize-reset-suppresses :origin :unverified
  :title "Turning size messages off stops automatic updates"
  :description "After mode 2048 is reset, an external resize produces no automatic input during a bounded observation, while an independent CPR still answers."
  :plain-title "Turning size messages off stops automatic updates"
  :explain "Turning automatic messages off should stop size-change messages, not stop the terminal answering questions. This demo resizes the actual window with messages off, listens briefly for silence, then separately checks cursor reporting. It restores the original window size before taking the picture."
  :you-should-see "Expected escaped bytes says empty; Observed escaped bytes should show an empty capture, not a size message. The separately labelled channel-health answer should report row 12, column 7. If the screen formatter says no answer, that is a renderer limitation: consult the raw run record, not that placeholder."
  :exemplar (:system :ghostty :stand-in t
             :caveat "Diagnostic cross-check only, not an originating implementation or original exemplar. Protocol origin is unverified; Ghostty and foot are cross-check candidates.")
  :sequences ((:csi "?2048" #\h :name "?2048"))
  :area :reports :observability (:input :cursor) :encoding-axis :any :detection :none
  :sources ((:doc :in-band-resize-2048-doc :where "Detection and Enabling, DECRST; Implementation Notes"))
  :status :draft
  :notes "V4 independently audited the pinned primary source on 2026-11-16. Gist history and implementation comments do not establish the first implementation; origin remains unverified and Ghostty/foot runs are cross-checks only. This rule remains draft. Requires admitted raw-input and external-resize routes. Normative Detection and Enabling includes the dollar intermediate in DECRQM/DECRPM; the Example reply omits it and is not the oracle. Colon subparameters are ignored by the resize-report matcher. Pixels are independently measured text-area pixels, excluding padding. V4 inspected real media: the shared input formatter displays (no answer) even for successfully received report bytes. The screen caveat discloses this defect but does not satisfy escaped-byte demo acceptance; raw records, not the placeholder, establish the byte observation. Captures after external resize additionally require a shared session-epoch propagation fix. No ordinary session query occurs between the external action and raw expectation."
  :tests ((test :slug :notification :kind :reply :geometry (24 80)
            :setup ((:send (:csi "?2048" #\l)))
            :steps ((:input (:send (:csi "?2048" #\h)) (:expect-input (:one-of (:bytes) (:resize-report 24 80 :pixels :measured))))
                    (:expect-mode (:dec 2048) :set)
                    (:send (:csi "?2048" #\l))
                    (:input (:resize 30 100) (:expect-input (:bytes) :timeout-ms 500 :quiet-ms 500))
                    (:send (:csi "12;7" #\H))
                    (:expect-cursor 12 7)
                    (:send (:csi "?2048" #\l))
                    (:input (:resize 24 80) (:expect-input (:bytes) :timeout-ms 500 :quiet-ms 500)))
            :restore ((:send (:csi "?2048" #\l))))
          (test :slug :demo :kind :reply :geometry (24 80)
            :setup ((:send (:csi "?2048" #\l)))
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:text "Turning size messages off stops automatic updates") (:csi "3;1" #\H) (:text "Gesture: disable messages; externally resize to 30 x 100") (:csi "5;1" #\H) (:text "Expected escaped bytes: (empty for bounded 500 ms observation)") (:csi "8;1" #\H) (:text "Screen input formatting may be unavailable; inspect raw run observation."))
                    (:input (:send (:csi "?2048" #\h)) (:expect-input (:one-of (:bytes) (:resize-report 24 80 :pixels :measured))))
                    (:expect-mode (:dec 2048) :set)
                    (:send (:csi "?2048" #\l))
                    (:input (:resize 30 100) (:expect-input (:bytes) :timeout-ms 500 :quiet-ms 500))
                    (:show-observation :at (6 1) :label "Observed escaped bytes: ")
                    (:send (:csi "12;7" #\H))
                    (:expect-cursor 12 7)
                    (:show-observation :at (10 1) :label "Channel health: ")
                    (:send (:csi "?2048" #\l))
                    (:input (:resize 24 80) (:expect-input (:bytes) :timeout-ms 500 :quiet-ms 500))
                    (:snapshot))
            :restore ((:send (:csi "?2048" #\l))))))
