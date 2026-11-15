(subject :id :ghostty-vt :program "libghostty-vt" :nixpkgs-attr "libghostty-vt"
  :declared-claims (:dec-vt102 :ecma-48)
  :config (:backend :ghostty-vt
           :geometry (24 80)
           :effects (:write-pty)
           :source-rev "22d13172cde98a0a4dda05d3d6a3fcb0dd8ed018")
  :launch nil
  :plain-title "libghostty-vt, Ghostty's terminal library (no window)"
  :explain "The terminal-emulation library from the Ghostty project, driven directly by ttest with no window and no tty. It is not the Ghostty application, so these results say nothing about Ghostty itself. Its pictures are drawn by ttest from the library's screen contents, not screenshots."
  :notes "The libghostty-vt C library driven in-process (ttest run --backend ghostty-vt); no tty, no window. Only the write_pty effect is wired, so every reply is the library's own default: DA1/DA2 come from its built-in device attributes, XTVERSION reports libghostty, and XTWINOPS 18t goes unanswered (the size effect is not set), so the geometry is probed by CPR. Its version is the libghostty-vt package version, a ghostty main-branch snapshot (source rev in :config) that is not the ghostty application release; results here are not evidence for the ghostty subject.")
