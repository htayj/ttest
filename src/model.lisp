(in-package #:ttest)

(defstruct standard
  (id "" :type string)
  name
  summary
  kind
  tier
  level
  (includes '() :type list)
  (emulates '() :type list)
  (adopts '() :type list)
  (parameters '() :type list)
  (encoding :ecma-48 :type keyword)
  (transport :inside :type keyword)
  reference-impl
  identify
  sources
  status
  origin
  detection
  (conflicts-with '() :type list)
  (deviates '() :type list)
  notes)

(defstruct edge
  (target "" :type string)
  (functions '() :type list)
  (except '() :type list)
  (without '() :type list)
  (under '() :type list)
  enter
  exit
  when)

(defstruct adoption
  (target "" :type string)
  min-version
  when)

(defstruct parameter-spec
  name
  (type :version :type keyword)
  (values '() :type list))

(defstruct conflict
  (target "" :type string)
  note)

(defstruct behaviour
  (id "" :type string)
  (home "" :type string)
  origin
  alternative-to
  title
  description
  (sequences '() :type list)
  area
  observability
  encoding-axis
  detection
  (required t)
  when
  level
  level-justified
  min-version
  requires-config
  (assumes '() :type list)
  sources
  status
  (required-rows '() :type list)
  (tests '() :type list)
  notes
  plain-title
  explain
  you-should-see
  exemplar)

(defstruct ttest-case
  (id "" :type string)
  (slug nil :type (or null keyword))
  kind
  requires
  (geometry '(:probe))
  (setup '() :type list)
  (steps '() :type list)
  (restore '() :type list))

(defstruct override
  (of "" :type string)
  (in "" :type string)
  description
  (tests '() :type list)
  notes
  sources
  plain-title
  explain
  you-should-see
  exemplar)

(defun exemplar-system (exemplar)
  (getf exemplar :system))

(defun exemplar-caveat (exemplar)
  (getf exemplar :caveat))

(defun exemplar-stand-in (exemplar)
  (getf exemplar :stand-in))

(defstruct subject
  (id "" :type string)
  program
  nixpkgs-attr
  (flake-attr nil :type (or null string))
  version
  (declared-claims '() :type list)
  config
  launch
  no-probe
  reference
  notes
  plain-title
  explain)

(defstruct source
  (id "" :type string)
  title
  url
  edition
  retrieved
  local)

(defstruct versions
  nixpkgs
  (attrs '() :type list)
  (flake '() :type list))

(defstruct problem
  (severity :error :type (member :error :warning))
  (message "" :type string)
  where)

(defstruct resolved
  behaviour
  (tests '() :type list)
  (provenance '() :type list)
  overridden-in
  context
  plain-title
  explain
  you-should-see
  exemplar)

(defun make-id-table ()
  (make-hash-table :test 'equal))

(defstruct catalog
  (root nil)
  (require-presentation t)
  (standards (make-id-table) :type hash-table)
  (behaviours (make-id-table) :type hash-table)
  (overrides (make-id-table) :type hash-table)
  (subjects (make-id-table) :type hash-table)
  (sources (make-id-table) :type hash-table)
  (versions nil)
  (width-samples (make-id-table) :type hash-table)
  (standard-order '() :type list)
  (behaviours-by-home (make-id-table) :type hash-table)
  (locations (make-id-table) :type hash-table)
  (duplicates '() :type list)
  (functions (make-id-table) :type hash-table)
  (function-order '() :type list)
  (verifications '() :type list)
  current-support)
