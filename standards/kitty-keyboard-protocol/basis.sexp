(basis :of kitty-keyboard-protocol/keyboard/base-layout-alternate-key
  :basis :documented
  :evidence ((:doc :kitty-keyboard-protocol-doc :where "Key codes, lines 161–181" :states "When alternate keys are requested, the report can identify the same physical position on a US keyboard. Two colons before that number mean there is no shifted letter."))
  :audit (:date "2026-11-27" :by "KV review"))

(basis :of kitty-keyboard-protocol/keyboard/detect-before-da1
  :basis :documented
  :evidence ((:doc :kitty-keyboard-protocol-doc :where "Detection of support for this protocol, lines 444–450" :states "Ask for the keyboard settings, then the terminal identity. An identity reply without an earlier settings reply means the terminal did not report support. Zero is a settings value; the time limit belongs to the test."))
  :audit (:date "2026-11-27" :by "KV review"))

(basis :of kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords
  :basis :documented
  :evidence ((:doc :kitty-keyboard-protocol-doc :where "Disambiguate escape codes, lines 353–374" :states "The escape key and the listed ASCII shortcuts get distinguishable reports. Enter, Tab and Backspace retain their old forms until all-key reporting is requested."))
  :audit (:date "2026-11-27" :by "KV review"))

(basis :of kitty-keyboard-protocol/keyboard/editing-key-release-gated
  :basis :documented
  :evidence ((:doc :kitty-keyboard-protocol-doc :where "Report event types, lines 381–391" :states "Requesting event types alone does not make Enter, Tab or Backspace report their release. Requesting all keys as well removes that exception."))
  :audit (:date "2026-11-27" :by "KV review"))

(basis :of kitty-keyboard-protocol/keyboard/functional-key-codes
  :basis :documented
  :evidence ((:doc :kitty-keyboard-protocol-doc :where "Functional key definitions, lines 591–671" :states "Function and navigation keys have assigned codes. Some have more than one permitted representation. Being in the table does not mean a keyboard can produce the key."))
  :audit (:date "2026-11-27" :by "KV review"))

(basis :of kitty-keyboard-protocol/keyboard/keypad-distinct-identity
  :basis :documented
  :evidence ((:doc :kitty-keyboard-protocol-doc :where "Disambiguate escape codes; Functional key definitions" :states "Keypad keys have their own identities in enhanced reports, including separate numbers for digit and navigation keys. The lock key’s own report must also account for its change of state."))
  :audit (:date "2026-11-27" :by "KV review"))

(basis :of kitty-keyboard-protocol/keyboard/legacy-c0-keys
  :basis :documented
  :evidence ((:doc :kitty-keyboard-protocol-doc :where "Legacy functional keys, lines 525–540" :states "The table specifies what Enter, Escape, Backspace, Tab and Space send alone and with the listed modifiers. The terminal’s Backspace entry identifies the permitted Backspace swap."))
  :audit (:date "2026-11-27" :by "KV review"))

(basis :of kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map
  :finding :disputed
  :owner "Kitty keyboard protocol" :ref "KB0 origin and comparison columns"
  :evidence ((:doc :kitty-keyboard-protocol-doc :where "Legacy text keys, lines 556–579; Legacy ctrl mapping of ASCII keys" :states "Ctrl+Shift is outside the listed legacy combinations and uses an explicit key report."))
  :notes "Reaching some symbols on the US keyboard takes Shift. Kitty maps the resulting symbol to a control byte; the written rule for that physical Ctrl+Shift chord calls for a key report."
  :audit (:date "2026-11-27" :by "KV review"))

(basis :of kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode
  :basis :documented
  :evidence ((:doc :kitty-keyboard-protocol-doc :where "Legacy functional keys, lines 486–510" :states "Cursor-key mode changes the sequence for a plain arrow key; it does not change the sequence for a modified arrow. Compare the codes with the terminal’s own key descriptions."))
  :audit (:date "2026-11-27" :by "KV review"))

(basis :of kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys
  :basis :documented
  :evidence ((:doc :kitty-keyboard-protocol-doc :where "Legacy functional keys, lines 475–510" :states "In Kitty’s normal mode the arrows, Home and End send a short cursor command. A modifier adds a number. Other terminals use the codes in their own terminal descriptions."))
  :audit (:date "2026-11-27" :by "KV review"))

(basis :of kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys
  :basis :documented
  :evidence ((:doc :kitty-keyboard-protocol-doc :where "Legacy functional keys, lines 475–523" :states "Kitty’s Insert, Delete, Page Up, Page Down and Menu reports end in a tilde. A modifier adds its own number. Other terminals use their own terminal descriptions."))
  :audit (:date "2026-11-27" :by "KV review"))

(basis :of kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12
  :basis :documented
  :evidence ((:doc :kitty-keyboard-protocol-doc :where "Legacy functional keys, lines 475–523" :states "In Kitty, F1 through F4 use a short letter code without modifiers. F5 through F12 use numbered codes ending in a tilde. Other terminals use their own terminal descriptions."))
  :audit (:date "2026-11-27" :by "KV review"))

(basis :of kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence
  :basis :documented
  :evidence ((:doc :kitty-keyboard-protocol-doc :where "Legacy functional keys, lines 542–543" :states "Without disambiguation a keypad key reports like its non-keypad counterpart. It need not match another terminal’s encoding."))
  :audit (:date "2026-11-27" :by "KV review"))

(basis :of kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix
  :finding :disputed
  :owner "Kitty keyboard protocol" :ref "KB0 origin and comparison columns"
  :evidence ((:doc :kitty-keyboard-protocol-doc :where "Legacy text keys, lines 556–579; Legacy ctrl mapping of ASCII keys" :states "Ctrl+Shift is outside the listed legacy combinations and uses an explicit key report."))
  :notes "The written rule calls for a key report for Ctrl+Shift on digits and punctuation. Kitty instead applies its legacy Control mapping to the shifted character for some of these chords."
  :audit (:date "2026-11-27" :by "KV review"))

(basis :of kitty-keyboard-protocol/keyboard/lock-modifier-bits
  :basis :documented
  :evidence ((:doc :kitty-keyboard-protocol-doc :where "Modifiers, lines 203–219" :states "Each enabled lock contributes a bit. A lock key’s own report already has to show the change made by that press. Showing it only on the next letter is too late."))
  :audit (:date "2026-11-27" :by "KV review"))

(basis :of kitty-keyboard-protocol/keyboard/modifier-as-key
  :basis :documented
  :evidence ((:doc :kitty-keyboard-protocol-doc :where "Report all keys as escape codes; Modifiers; Functional key definitions" :states "All-key reporting includes modifier key presses. Event reporting adds releases. Scroll Lock has key number 57359; this tests its identity, not a Scroll Lock state bit."))
  :audit (:date "2026-11-27" :by "KV review"))

(basis :of kitty-keyboard-protocol/keyboard/repeat-event
  :basis :documented
  :evidence ((:doc :kitty-keyboard-protocol-doc :where "Event types; Report event types" :states "With event reporting, a first press, a repeat and a release use types 1, 2 and 3. Without it, a repeat looks like another press. The number of repeats is not fixed."))
  :audit (:date "2026-11-27" :by "KV review"))

(basis :of kitty-keyboard-protocol/keyboard/shifted-alternate-key
  :basis :documented
  :evidence ((:doc :kitty-keyboard-protocol-doc :where "Key codes, lines 154–169; Report alternate keys" :states "The main code stays unshifted. An optional second code can identify the shifted character, but only when Shift is down."))
  :audit (:date "2026-11-27" :by "KV review"))

(basis :of kitty-keyboard-protocol/keyboard/stack-full-evicts-oldest
  :basis :documented
  :evidence ((:doc :kitty-keyboard-protocol-doc :where "Progressive enhancement, lines 321–331" :states "Pushing onto a full settings stack discards its oldest entry. The specification does not choose the stack size; eight is specific to the implementations tested here."))
  :audit (:date "2026-11-27" :by "KV review"))

(basis :of kitty-keyboard-protocol/keyboard/super-hyper-meta-mask
  :basis :documented
  :evidence ((:doc :kitty-keyboard-protocol-doc :where "Modifiers, lines 195–219; Report all keys as escape codes" :states "Super, Hyper and Meta have distinct values. When several are held their bits combine; the report of the modifier key itself includes the effect of the event."))
  :audit (:date "2026-11-27" :by "KV review"))
