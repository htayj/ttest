(in-package #:ttest)

(defun git-object-id (kind bytes)
  (let ((digest (ironclad:make-digest :sha1)))
    (ironclad:update-digest digest (sb-ext:string-to-octets (format nil "~(~A~) ~D~C" kind (length bytes) #\Nul)
                                                            :external-format :ascii))
    (ironclad:update-digest digest bytes)
    (ironclad:byte-array-to-hex-string (ironclad:produce-digest digest))))

(defun git-tree-entries (bytes &key directories)
  (loop for start = 0 then (+ end 21) while (< start (length bytes))
        for space = (position 32 bytes :start start)
        for end = (position 0 bytes :start space)
        when (or (not directories) (string= "40000" (sb-ext:octets-to-string bytes :start start :end space :external-format :ascii)))
        collect (cons (sb-ext:octets-to-string bytes :start (1+ space) :end end :external-format :utf-8)
                      (ironclad:byte-array-to-hex-string bytes :start (1+ end) :end (+ end 21)))))

(defun reference-trees (root)
  (let ((file (and root (probe-file (merge-pathnames "standards/reference-trees.lisp" root))))
        (trees (make-id-table)))
    (when file
      (loop for (kind hex) in (read-data-file file)
            for bytes = (ironclad:hex-string-to-byte-array hex)
            for id = (git-object-id kind bytes)
            do (setf (gethash id trees)
                     (ecase kind
                       (:commit (let ((line (sb-ext:octets-to-string bytes :end (position 10 bytes) :external-format :ascii)))
                                  (when (uiop:string-prefix-p "tree " line) (subseq line 5))))
                       (:tree (setf (gethash (list :directories id) trees)
                                    (git-tree-entries bytes :directories t))
                              (git-tree-entries bytes))))))
    trees))

(defvar *reference-trees* nil)

(defun witnessed-revision-blob (revision relative)
  (when *reference-trees*
    (let ((tree (gethash revision *reference-trees*)))
      (when (stringp tree)
        (reduce (lambda (id name) (cdr (assoc name (gethash id *reference-trees*) :test #'equal)))
                (split-path relative) :initial-value tree)))))
