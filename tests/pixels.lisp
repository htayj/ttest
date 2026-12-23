(in-package #:ttest/tests)

(define-test pixels)
(define-test e2e-semantic-config)

(define-test semantic-config-canonicalization
  :parent e2e-semantic-config
  (let* ((left '(:schema 1 :font-size 12 :palette ("000000" "ffffff")
                 :printer-policy (:form-feed nil :attributes 0)
                 :run-id "first" :home "/private/first" :socket "/private/a"))
         (right '(:socket "/private/b" :home "/private/second" :run-id "second"
                  :printer-policy (:attributes 0 :form-feed nil)
                  :palette ("000000" "ffffff") :font-size 12 :schema 1)))
    (is equal (t::semantic-config-fingerprint left) (t::semantic-config-fingerprint right))
    (false (equal (t::canonical-fingerprint left) (t::canonical-fingerprint right)))
    (dolist (mutation '((:font-size 13) (:palette ("010101" "ffffff"))
                        (:printer-policy (:form-feed t :attributes 0))))
      (let ((changed (copy-tree right)))
        (setf (getf changed (first mutation)) (second mutation))
        (false (equal (t::semantic-config-fingerprint left) (t::semantic-config-fingerprint changed)))))
    (fail (t::semantic-config-fingerprint '(:unknown-setting 1)))
    (fail (t::semantic-config-fingerprint '(:font-size 12 :font-size 13)))
    (is equal "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad"
        (t::sha256-octets #(97 98 99)))))

(defun pixel-fixture (width height)
  (let ((rgba (make-array (* 4 width height) :element-type '(unsigned-byte 8) :initial-element 0)))
    (loop for offset from 3 below (length rgba) by 4 do (setf (aref rgba offset) 255))
    (t::make-pixel-image :width width :height height :rgba rgba)))

(define-test pixel-mutations
  :parent pixels
  (let* ((baseline (pixel-fixture 4 4))
         (actual (pixel-fixture 4 4))
         (palette (append '((0 0 0) (255 255 255)) (make-list 14 :initial-element '(255 0 0)))))
    (is eq :visual-match (t::compare-pixel-images baseline actual :rgba-exact))
    (setf (aref (t::pixel-image-rgba actual) 0) 255
          (aref (t::pixel-image-rgba actual) 1) 255
          (aref (t::pixel-image-rgba actual) 2) 255)
    (is eq :visual-mismatch (t::compare-pixel-images baseline actual :rgba-exact))
    (is equal '(0) (nth-value 1 (t::compare-pixel-images baseline actual :rgba-exact)))
    (is eq :visual-match (t::compare-pixel-images baseline actual :palette-cells :cell-size '(4 4) :palette palette))
    (is = 0 (t::nearest-palette-index #(128 0 0 255) 0 '((127 0 0) (129 0 0))))
    (is equal '(0) (t::palette-cell-indices actual '(4 4) palette))
    (is equal '(0 0 4 4) (t::cell-region-pixels '(:cells 1 1 1 1) '(4 4)))
    (is equal '(4 8 8 12) (t::cell-region-pixels '(:cells 3 2 5 3) '(4 4)))
    (fail (t::pixel-region baseline '(1 1 4 4)))
    (fail (t::palette-cell-indices actual '(3 4) palette))
    (is eq :visual-unconfirmed (t::compare-pixel-images baseline (pixel-fixture 2 2) :rgba-exact))
    (let ((region (t::pixel-region actual '(0 0 1 1))))
      (is equalp #(255 255 255 255) (t::pixel-image-rgba region)))))

(define-test portable-media-paths
  :parent pixels
  (dolist (path '("run.lisp.evidence/demo.png" "a.gif")) (true (t::portable-media-path-p path)))
  (dolist (path '("/private/demo.png" "../demo.png" "a/../demo.png" "a//b" "a\\b" "" "a:foo"))
    (false (t::portable-media-path-p path))))

(defun pixel-environment-fixture ()
  (list :schema 1 :terminal :xterm :version "fixture" :package-store "/nix/store/fixture"
        :nixpkgs "fixture" :adapter-rev "fixture" :semantic-config-sha256 (make-string 64 :initial-element #\a)
        :display :xvfb :display-version "fixture" :renderer "software fixture" :driver-store "/nix/store/driver"
        :font-files (list (list "fixture.ttf" (make-string 64 :initial-element #\b)))
        :font-size 12 :dpi 96 :scale 1 :palette (make-list 16 :initial-element "000000")
        :locale "C.UTF-8" :keyboard-layout "us" :render-profile :m3-static
        :cell-size '(1 1) :geometry '(4 4) :crop '(0 0 4 4)))

(defun write-pixel-fixture (path)
  (report-write-octets
   path (apply #'report-octets
               '(137 80 78 71 13 10 26 10 0 0 0 13 73 72 68 82 0 0 0 4 0 0 0 4 8 6 0 0 0
                 169 241 158 126 0 0 0 17 73 68 65 84 120 156 99 96 96 96 248 143 134 73 21 0 0
                 6 90 15 241 44 192 164 73 0 0 0 0 73 69 78 68 174 66 96 130))))

(define-test environment-admission
  :parent e2e-semantic-config
  (let* ((environment (pixel-environment-fixture))
         (hash (t::environment-fingerprint environment)))
    (true (t::environment-p environment))
    (is = 64 (length hash))
    (dolist (mutation '((:font-size 13) (:renderer "different") (:crop (0 0 3 4))))
      (let ((changed (copy-tree environment)))
        (setf (getf changed (first mutation)) (second mutation))
        (false (equal hash (t::environment-fingerprint changed)))))
    (dolist (mutation '((:font-files (("/private/font.ttf" "bad"))) (:geometry (0 80))
                        (:semantic-config-sha256 "bad") (:unknown-setting t)))
      (let ((changed (copy-tree environment)))
        (setf (getf changed (first mutation)) (second mutation))
        (false (t::environment-p changed))))
    (fail (t::environment-fingerprint nil))
    (let ((text (t::capture-environment-text environment)))
      (true (search (format nil "grid ~{~D~^ × ~}; crop ~{~D~^ ~}; environment ~A."
                            (getf environment :geometry) (getf environment :crop) hash)
                    text))
      (false (find #\Newline text)))))

(define-test decoded-rgba
  :parent pixels
  (with-results-directory (root)
    (let ((path (merge-pathnames "fixture.png" root)))
      (write-pixel-fixture path)
      (let ((image (t::load-pixel-image path)))
        (is = 4 (t::pixel-image-width image))
        (is = 4 (t::pixel-image-height image))
        (is equalp (t::pixel-image-rgba (pixel-fixture 4 4)) (t::pixel-image-rgba image))
        ;; Two loads are independent even if neither needs conversion.
        (let ((other (t::load-pixel-image path)))
          (setf (aref (t::pixel-image-rgba image) 3) 0)
          (is = 255 (aref (t::pixel-image-rgba other) 3))
          (is = 255 (aref (t::pixel-image-rgba (t::load-pixel-image path)) 3)))))))

(define-test blank-region-stride
  :parent pixels
  (let* ((color '(7 104 205 33))
         (image (t::solid-pixel-image 7 5 color))
         (data (t::pixel-image-rgba image))
         (region '(2 1 3 2)))
    (false (t::pixel-image-nonblank-p image color))
    (loop for y below 5 do
      (loop for x below 7 do
        (loop for i from (* 4 (+ x (* 7 y))) repeat 4 do
          (incf (aref data i))
          (is eq (and (<= 2 x 4) (<= 1 y 2)) (t::pixel-image-nonblank-p image color region))
          (true (t::pixel-image-nonblank-p image color))
          (decf (aref data i)))))
    (dolist (bad '((-1 0 1 1) (0 0 0 1) (0 0 1 0) (2 1 6 2) (2 1 3 5) (2 1 1/2 1)))
      (fail (t::pixel-image-nonblank-p image color bad))
      (fail (t::pixel-region image bad)))))

(define-test decoded-subbyte-grayscale
  :parent pixels
  (with-results-directory (root)
    (let ((path (merge-pathnames "two-pixels.png" root)))
      (report-write-octets path (report-octets
                                 137 80 78 71 13 10 26 10 0 0 0 13 73 72 68 82 0 0 0 2 0 0 0
                                 1 1 0 0 0 0 220 89 66 39 0 0 0 10 73 68 65 84 120 156 99 112 0
                                 0 0 66 0 65 41 55 244 239 0 0 0 0 73 69 78 68 174 66 96 130))
      (is equalp #(0 0 0 255 255 255 255 255) (t::pixel-image-rgba (t::load-pixel-image path))))))

(define-test bounded-stable-capture
  :parent pixels
  (let ((time 0) (calls 0))
    (multiple-value-bind (descriptor image metadata)
        (t::settle-pixel-capture
         (lambda () (incf calls) (values (pixel-fixture 4 4) "frame"))
         :nonblank nil :now (lambda () time) :pause (lambda (ms) (incf time ms)))
      (declare (ignore image))
      (is equal "frame" descriptor)
      (is = 5 calls)
      (is = 200 (getf metadata :elapsed-ms))))
  (let ((time 0) (calls 0))
    (t::settle-pixel-capture (lambda () (incf calls) (values (pixel-fixture 4 4) "frame"))
                             :settle :immediate :now (lambda () time) :pause (lambda (ms) (incf time ms)))
    (is = 1 calls)
    (is = 0 time))
  (let ((time 0) (calls 0))
    (fail (t::settle-pixel-capture
           (lambda ()
             (incf calls)
             (let ((image (pixel-fixture 4 4)))
               (setf (aref (t::pixel-image-rgba image) 0) (mod calls 2))
               (values image "frame")))
           :nonblank nil :now (lambda () time) :pause (lambda (ms) (incf time ms))))
    (is = 2000 time))
  (let ((time 0))
    (fail (t::settle-pixel-capture (lambda () (values (pixel-fixture 4 4) "blank"))
                                  :now (lambda () time) :pause (lambda (ms) (incf time ms))))
    (is = 1500 time)))
