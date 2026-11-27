(subject :id :linux-console-5.15 :program "qemu-system-x86_64" :version "5.15.226"
  :declared-claims (:linux-console) :no-probe t
  :config (:backend :linux-vt :term "linux" :render-profile :fbcon :geometry (48 128)
           :claim-bindings ((:linux-console :kernel "5.15")))
  :plain-title "Linux 5.15.226 framebuffer console"
  :explain "The Linux kernel's first virtual console in a headless QEMU guest, using framebuffer rendering. The serial link carries observations and commands to the guest relay; the escape sequences are interpreted by the kernel on tty1, not on the serial port.")
