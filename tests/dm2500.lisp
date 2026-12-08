(in-package #:ttest/tests)

(define-test dm2500)

(defparameter *tput-dm2500-cup*
  '(((0 0) 12 96 96) ((4 9) 12 105 100) ((11 39) 12 71 107) ((23 79) 12 47 119) ((0 79) 12 47 96)
    ((23 0) 12 96 119) ((0 31) 12 127 96) ((0 32) 12 64 96) ((0 63) 12 95 96) ((0 64) 12 32 96)))

(defparameter *tput-dm2500-strings*
  '((:clear 30 30 127) (:home 2) (:el 23) (:cuu1 26) (:cuf1 28) (:cub1 8) (:cud1 10) (:ind 10) (:bel 7)
    (:smso 14) (:rmso 24 29) (:dch1 16 8 24 29) (:dl1 16 26 24 29) (:ich1 16 28 24 29)
    (:il1 16 10 24 29 24 29) (:smdc 16) (:rmdc 24 29) (:smir 16) (:rmir 255 255 24 29)))

(defun dm2500-encoding () (t::find-encoding :dm2500))

(define-test (dm2500 terminfo-cursor-address-vectors)
  (true (typep (dm2500-encoding) 't::dm2500-encoding))
  (loop for ((row col) . bytes) in *tput-dm2500-cup* do
    (is equal bytes (t::dm2500-address (1+ row) (1+ col)))
    (is equal bytes (t::dm2500-octets :address (1+ row) (1+ col)))
    (is equalp (coerce bytes '(vector (unsigned-byte 8))) (t::encode (dm2500-encoding) (cons :bytes bytes)))
    (is equal (list (list :address (1+ row) (1+ col))) (t::dm2500-parse bytes)))
  (dolist (bad '((0 1) (1 0) (25 1) (1 81) (1.5 2)))
    (fail (apply #'t::dm2500-address bad) 't::protocol-error)))

(define-test (dm2500 terminfo-string-vectors)
  (loop for (name . bytes) in *tput-dm2500-strings* do
    (is equal bytes (t::dm2500-octets name)))
  (is equal '(30) (t::dm2500-octets :master-reset))
  (is equal '(31) (t::dm2500-octets :master-reset-alternate))
  (fail (t::dm2500-octets :home 1) 't::protocol-error)
  (fail (t::dm2500-octets :decaln) 't::protocol-error))

(define-test (dm2500 output-parse-follows-dmchat-addressing)
  (is equal '((:function :master-reset) (:address 5 10) (:text "A") (:function :return) (:function :down) (:text "B"))
      (t::dm2500-parse #(30 12 105 100 65 13 10 66)))
  (is equal '((:address-cancelled) (:function :cancel) (:text "A")) (t::dm2500-parse #(12 105 24 65)))
  (is equal '((:address 5 10) (:address-cancelled) (:function :master-reset)) (t::dm2500-parse #(12 105 100 12 30)))
  (is equal '((:address 1 1) (:text "A")) (t::dm2500-parse #(12 105 12 96 96 65)))
  (is equal '((:address 1 32)) (t::dm2500-parse #(12 127 96)))
  (is equal '((:address-incomplete)) (t::dm2500-parse #(12 105)))
  (is equal '((:pad) (:pad) (:function :cancel) (:function :roll)) (t::dm2500-parse #(255 255 24 29)))
  (is equal '((:text "ok") (:ignored 1) (:ignored 27)) (t::dm2500-parse #(111 107 1 27)))
  (fail (t::dm2500-parse #(256)) 't::protocol-error))

(define-test (dm2500 encoding-refuses-ecma-48-and-reports)
  (let ((encoding (dm2500-encoding)))
    (is equalp #(97 98 97 98) (t::encode encoding '(:repeat 2 (:text "ab"))))
    (is equalp #(12 96 96 35) (t::encode encoding '(:repeat 1 (:bytes 12 96 96) (:text "#"))))
    (dolist (form '((:csi "2" #\J) (:esc "#8") (:osc "0;x") (:c0 :cr) (:decscl :probed)
                    (:repeat 2 (:csi "" #\H)) (:text "café") (:text "a
b") :text))
      (fail (t::encode encoding form) 't::protocol-error))
    (let ((decoder (t::make-decoder encoding)))
      (is equal '() (t::decode encoding decoder #()))
      (fail (t::decode encoding decoder #(27 91 49 59 49 82)) 't::protocol-error))))

(define-test (dm2500 admission-pattern-uses-the-codec-address)
  (let ((encoding (dm2500-encoding)))
    (is equalp (t::join-octets (list #(31) (coerce (t::dm2500-address 1 1) 'vector) #(35)
                                     (coerce (t::dm2500-address 24 80) 'vector) #(35)
                                     (coerce (t::dm2500-address 13 41) 'vector)))
        (t::join-octets (mapcar (lambda (form) (t::encode encoding form))
                                (t::chat-draw-forms :medley-dmchat '((0 0) (79 23)) '(40 12)))))))

(defun dm2500-catalog (&rest extra)
  (apply #'catalog-of
         '(standard :id :dm2500 :kind :hardware :status :draft :encoding :dm2500)
         '(standard :id :medley-chat-dm2500 :kind :profile :status :draft :encoding :dm2500 :includes (:dm2500))
         '(subject :id :medley-dmchat :program "medley-dmchat" :reference t
                   :config (:backend :tty :e2e-adapter :medley-dmchat))
         '(subject :id :dm-hardware :program "dm-hardware" :reference t)
         `(behaviour :id dm2500/cursor/home :origin :dm2500 :status :draft
                     :sequences ((:bytes 2))
                     :tests ((test :slug :one :kind :screen :steps ((:send (:bytes 2) (:text "H"))
                                                                     (:expect-grid (:cell 1 1 "H"))))))
         extra))

(defun dm2500-record (status subject &key (standard "dm2500"))
  (t::parse-verification-form
   `(verification :behaviour dm2500/cursor/home :status ,status
                  :source-audit (:date "2026-12-08" :agent "t" :result :confirmed)
                  :reference ((:subject ,subject :run "r" :outcome :pass :tier 1)))
   standard nil))

(define-test (dm2500 emulation-never-promotes-an-origin-record)
  (let* ((catalog (dm2500-catalog))
         (record (dm2500-record :verified :medley-dmchat)))
    (is equal "dm2500" (t::emulated-standard catalog "medley-dmchat"))
    (false (t::emulated-standard catalog "dm-hardware"))
    (setf (t::standard-reference-impl (t::find-standard catalog "dm2500")) '(:subjects (:medley-dmchat)))
    (is eq :draft (t::record-supported-status catalog record))
    (setf (t::standard-reference-impl (t::find-standard catalog "dm2500")) nil)
    (setf (t::behaviour-exemplar (t::find-behaviour catalog "dm2500/cursor/home")) '(:system "medley-dmchat"))
    (is eq :draft (t::record-supported-status catalog record))
    (is eq :draft (t::record-supported-status catalog (dm2500-record :verified :medley-dmchat :standard "medley-chat-dm2500")))
    (setf (t::behaviour-exemplar (t::find-behaviour catalog "dm2500/cursor/home")) '(:system "dm-hardware"))
    (is eq :verified (t::record-supported-status catalog (dm2500-record :verified :dm-hardware))))
  (let ((catalog (dm2500-catalog)))
    (setf (t::catalog-verifications catalog) (list (dm2500-record :draft :medley-dmchat)))
    (true (has-error-p catalog ":reference subject medley-dmchat only emulates dm2500"))
    (setf (t::catalog-verifications catalog) (list (dm2500-record :draft :dm-hardware)))
    (false (has-error-p catalog "only emulates"))))

(define-test (dm2500 emulation-is-never-a-reference-subject-or-exemplar)
  (dolist (standard '("dm2500" "medley-chat-dm2500"))
    (let ((catalog (dm2500-catalog)))
      (setf (t::standard-reference-impl (t::find-standard catalog standard)) '(:subjects (:medley-dmchat)))
      (true (has-error-p catalog ":reference-impl names an emulation of dm2500"))))
  (let ((catalog (dm2500-catalog)))
    (setf (t::standard-reference-impl (t::find-standard catalog "dm2500")) '(:subjects (:dm-hardware)))
    (false (has-error-p catalog ":reference-impl names an emulation")))
  (let ((catalog (dm2500-catalog)))
    (setf (t::behaviour-exemplar (t::find-behaviour catalog "dm2500/cursor/home")) '(:system "medley-dmchat"))
    (true (has-error-p catalog ":exemplar :system medley-dmchat only emulates dm2500")))
  (let ((catalog (dm2500-catalog `(override :of dm2500/cursor/home :in :medley-chat-dm2500
                                            :exemplar (:system :medley-dmchat)
                                            :tests ((test :slug :one :kind :screen
                                                          :steps ((:send (:bytes 2)) (:expect-grid (:cell 1 1 " ")))))))))
    (true (has-error-p catalog ":exemplar :system medley-dmchat only emulates dm2500")))
  (let ((catalog (dm2500-catalog)))
    (setf (t::behaviour-exemplar (t::find-behaviour catalog "dm2500/cursor/home")) '(:system "dm-hardware"))
    (false (has-error-p catalog "only emulates"))))

(define-test (dm2500 strict-encoding-refuses-ecma-48-sends)
  (let ((catalog (dm2500-catalog)))
    (false (has-error-p catalog "cannot send")))
  (let ((catalog (dm2500-catalog `(behaviour :id dm2500/erase/clear :origin :dm2500 :status :draft
                                             :sequences ((:bytes 30))
                                             :tests ((test :slug :one :kind :screen
                                                           :steps ((:send (:csi "2" #\J) (:bytes 30))
                                                                   (:expect-grid (:cell 1 1 " ")))))))))
    (true (has-error-p catalog ":dm2500 standard dm2500 cannot send"))
    (is = 1 (count-if (lambda (message) (search "cannot send" message)) (error-messages catalog)))))
