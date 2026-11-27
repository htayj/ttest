(in-package #:ttest)

(defun bell-ruler-geometry (subject)
  (ecase subject
    (:plan9port-9term (values 16 27 113))
    (:acme-win (values 15 99 114))))

(defun bell-ruler-texts ()
  (let ((half (apply #'concatenate 'string (make-list 7 :initial-element "0123456789"))))
    (values (concatenate 'string "A" half half) (concatenate 'string "A" half) half)))

(defun bell-ruler-layout (image subject retained)
  (multiple-value-bind (x y columns) (bell-ruler-geometry subject)
    (multiple-value-bind (full head half) (bell-ruler-texts)
      (unless (equalp retained (utf8-octets (format nil "~A~%~A~%~A" full head half)))
        (return-from bell-ruler-layout (list :outcome :fail :retained :mismatch)))
      (unless (and (= 700 (pixel-image-width image)) (= 460 (pixel-image-height image)))
        (return-from bell-ruler-layout nil))
      (let ((alphabet "A0123456789") (rows (floor (- (pixel-image-height image) y) 13)))
        (flet ((cell (row col)
                 (pixel-image-rgba (pixel-region image (list (+ x (* 6 col)) (+ y (* 13 row)) 6 13)))))
          (loop for control from 1 below (1- rows)
                for tiles = (loop for col below 11 collect (cell control col))
                for blank = (cell control 72)
                do (flet ((row-matches (row text)
                            (loop for col below columns always
                              (equalp (cell row col)
                                      (if (< col (length text)) (nth (position (char text col) alphabet) tiles) blank)))))
                     (when (and (= 11 (length (remove-duplicates tiles :test #'equalp))) (not (member blank tiles :test #'equalp))
                                (row-matches control head) (row-matches (1+ control) half))
                       (let ((split (and (= control 2) (row-matches 0 (subseq full 0 columns))
                                         (row-matches 1 (subseq full columns)))))
                         (return-from bell-ruler-layout
                           (list :outcome (if split :pass :fail) :continuous-rows control
                                 :continuous (when split (list columns (- (length full) columns)))
                                 :explicit (list (length head) (length half))))))))
          nil)))))
