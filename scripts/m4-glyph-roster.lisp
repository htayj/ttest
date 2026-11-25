(:render-profile :m4-glyph
 :repeat-captures 2
 :include-draft t
 :slices
 ((:charset
   "dec-vt100/charset/special-graphics-draws-lines#line-pieces"
   "dec-vt100/charset/special-graphics-draws-lines#ascii-unaffected"
   "dec-vt100/charset/scs-uk-set-shows-pound#pound"
   "dec-vt100/cursor/decsc-saves-character-set#restores-line-drawing"
   "dec-vt100/cursor/decsc-saves-character-set#restores-ascii"
   "ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics"
   "ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again"
   "ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so"
   "ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so"
   "ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si"
   "ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts"
   "ecma-35/designation/designation-survives-locking-shifts#after-several-shifts"
   "ecma-35/designation/designation-survives-locking-shifts#until-redesignated"
   "ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored"
   "ecma-35/invocation/ss2-invokes-g2-for-one-character#scored"
   "ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored"
   "ecma-35/invocation/ss3-invokes-g3-for-one-character#scored")
  (:decstr
   "dec-vt220/reset/decstr-resets-character-sets#g0-designation"
   "dec-vt220/reset/decstr-resets-character-sets#locking-shift"))
 :subjects
 ((:subject "xterm" :terminal :xterm :standard "dec-vt420" :max-level 4 :oracles (:in-frame :raster) :slices (:charset :decstr))
  (:subject "xterm-102" :terminal :xterm :standard "dec-vt102" :max-level 1 :oracles (:in-frame :raster) :slices (:charset))
  (:subject "xterm-220" :terminal :xterm :standard "dec-vt220" :max-level 2 :oracles (:in-frame :raster) :slices (:charset :decstr))
  (:subject "xterm-320" :terminal :xterm :standard "dec-vt320" :max-level 3 :oracles (:in-frame :raster) :slices (:charset :decstr))
  (:subject "xterm-420" :terminal :xterm :standard "dec-vt420" :max-level 4 :oracles (:in-frame :raster) :slices (:charset :decstr))
  (:subject "xterm-520" :terminal :xterm :standard "dec-vt520" :max-level 5 :oracles (:in-frame :raster) :slices (:charset :decstr))
  (:subject "xterm-525" :terminal :xterm :standard "dec-vt520" :max-level 5 :oracles (:in-frame :raster) :slices (:charset :decstr))
  (:subject "xterm-220-udk" :terminal :xterm :standard "dec-vt220" :max-level 2 :oracles (:in-frame :raster) :slices (:charset :decstr))
  (:subject "foot" :terminal :foot :standard "dec-vt102" :oracles (:in-frame) :slices (:charset))
  (:subject "alacritty" :terminal :alacritty :standard "dec-vt102" :oracles (:in-frame) :slices (:charset))
  (:subject "ghostty" :terminal :ghostty :standard "dec-vt102" :oracles (:in-frame) :slices (:charset))
  (:subject "wezterm" :terminal :wezterm :standard "dec-vt102" :oracles (:in-frame) :slices (:charset))
  (:subject "kitty" :terminal :kitty :standard "dec-vt102" :oracles (:in-frame) :slices (:charset))))
