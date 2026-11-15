(defpackage #:ttest/tests
  (:use #:cl #:parachute)
  (:local-nicknames (#:t #:ttest)))

(in-package #:ttest/tests)

(defun fixture-root ()
  (merge-pathnames "tests/fixtures/m1/" (t::system-root)))

(defun fixture-catalog ()
  (t::load-catalog (fixture-root)))
