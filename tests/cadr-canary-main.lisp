(in-package #:cadr-usim)

(defun marked-title (x payload)
  (let ((title (chaos-ascii-octets payload)))
    (x-request x 18 0 (cat (le 4 (x-window x)) (le 4 39) (le 4 31) (le 1 8) (le 3 0) (le 4 (length title)) title))
    (let ((reply (x-reply x 20 0 (cat (le 4 (x-window x)) (le 4 39) (le 4 31) (le 4 0) (le 4 1024)))))
      (unless (and (= 8 (aref reply 1)) (= 31 (u32 reply 8)) (zerop (u32 reply 12))
                   (= (length title) (u32 reply 16)) (equalp title (subseq reply 32 (+ 32 (length title)))))
        (error "Synthetic title readback failed")))))
