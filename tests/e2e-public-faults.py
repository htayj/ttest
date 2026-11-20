import json
import os
import pathlib
import signal
import stat
import subprocess
import sys
import time

def publication_matrix(repo, root):
    import shutil

    root.mkdir(mode=0o700)
    rows = []
    receipt = root / 'result.json'
    (root / 'command.txt').write_text(' '.join(sys.argv) + '\n')
    translations = f'{repo}//:{root}/test-build//'
    test_env = dict(os.environ, ASDF_OUTPUT_TRANSLATIONS=translations, TTEST_CORE='')
    bootstrap = root / 'build.lisp'
    bootstrap.write_text('(require :asdf)\n(pushnew :ttest-publication-fault-tests *features*)\n'
                         '(asdf:load-system :ttest/e2e :force t)\n')
    with (root / 'build.log').open('w') as log:
        build = subprocess.run(['sbcl', '--script', str(bootstrap)], env=test_env, stdout=log,
                               stderr=subprocess.STDOUT)
    if build.returncode:
        receipt.write_text(json.dumps({'status': 'partial', 'build_exit': build.returncode}))
        (root / 'result.lisp').write_text('(:fixture :publication-faults :status :partial :reason "Test build failed")\n')
        raise SystemExit(69)

    consumer = root / 'consumers.lisp'
    consumer.write_text(r'''
(require :asdf)
(asdf:load-system :ttest/e2e)
(in-package :ttest)
(let* ((root (uiop:ensure-directory-pathname (first (uiop:command-line-arguments))))
       (catalog (load-catalog root))
       (path (merge-pathnames "results/xterm/generation.lisp" root))
       (repeat (sibling-pathname path ".repeat.lisp"))
       (expected (equal "complete" (second (uiop:command-line-arguments))))
       (failing (equal "failing" (third (uiop:command-line-arguments))))
       (review (merge-pathnames "review.lisp" root))
       (answer (make-hash-table :test #'equal)))
  (write-data-forms '((review :source-citation "Local publication fixture"
                      :reviewer "Automated test, not human approval"
                      :observation "Disposable importer exercise only"
                      :date "2026-11-16" :defects "Never promote this fixture.")) review)
  (labels ((probe (name function accept)
             (let ((succeeded (handler-case (progn (funcall function) t) (error () nil))))
               (setf (gethash name answer) (if succeeded "accept" "reject"))
               (assert (eq succeeded accept)))))
    (probe "read-run" (lambda () (let ((run (read-run path)))
                                    (assert (getf (run-e2e run) :admitted))
                                    (assert (eq (if failing :fail :pass)
                                                (result-conformance-outcome (first (run-results run))))))) expected)
    (probe "read-repeat" (lambda () (let ((run (read-run repeat)))
                                      (assert (eq (if failing :fail :pass)
                                                  (result-conformance-outcome (first (run-results run))))))) expected)
    (probe "exemplar" (lambda ()
                        (let ((imports (import-exemplars-with-storage
                                        catalog path (merge-pathnames "library/" root) root root)))
                          (assert (= 1 (length imports)))
                          (assert (eq failing (not (null (import-problem-p (first imports)))))))) expected)
    (probe "baseline" (lambda ()
                        (let* ((run (read-run path))
                               (item (paired-static-evidence run "fault/input/transaction#first" "default"))
                               (source (checked-media-path (uiop:pathname-directory-pathname path)
                                                           (getf item :path) (getf item :sha256))))
                          (read-golden
                           (import-regression-baseline
                            path repeat review (merge-pathnames "goldens/" root)
                            :test-id "fault/input/transaction#first" :snapshot "default"
                            :region '(:cells 1 1 24 80)
                            :storage-admission (measured-storage-admission root root source))))) expected)
    (let ((visible (not (null (run-pathnames root)))))
      (probe "report" (lambda () (let ((text (readme-text catalog root)))
                                  (assert (or expected (not (latest-runs catalog root))))
                                  (write-text-file (merge-pathnames "report.md" root) text)))
             (or expected (not visible)))
      (probe "site" (lambda () (write-site catalog root (merge-pathnames "site/" root)))
             (or expected (not visible)))
      (setf (gethash "advertised" answer) (if (and expected visible) "yes" "no"))))
  (with-open-file (stream (merge-pathnames "consumers.json" root) :direction :output :if-exists :supersede)
    (write-string (com.inuoe.jzon:stringify answer) stream)))
''')

    def generation(name, edge=None, normal=False, failing=False):
        case = root / name
        catalog = case / 'catalog'
        behaviours = catalog / 'standards/fault/behaviours'
        behaviours.mkdir(parents=True)
        (catalog / 'subjects').mkdir()
        (catalog / 'standards/index.lisp').write_text(
            '(standard :id :fault :kind :spec :status :draft :name "Publication fixture")\n')
        (catalog / 'standards/sources.lisp').write_text(
            '(source :id :fixture :title "Local fixture" :url "https://example.invalid/fixture" '
            ':edition "1" :retrieved "2026-11-16")\n')
        (catalog / 'subjects/xterm.lisp').write_text(
            '(subject :id :xterm :program "xterm" :version "fixture" :declared-claims (:fault) '
            ':config (:backend :tty :e2e-adapter :xterm) '
            ':plain-title "Disposable terminal" :explain "An owned publication fixture.")\n')
        (behaviours / 'fault.lisp').write_text(r'''
(behaviour :id fault/input/transaction :origin :fault :status :draft
 :title "Publication fixture" :description "Acquire real paired evidence."
 :plain-title "A short line appears after one key"
 :explain "A controlled key is collected and the words PUBLICATION FINISHED are drawn."
 :you-should-see "PUBLICATION FINISHED on the first row."
 :sequences ((:csi "2" #\J :name "Erase")) :sources ((:doc :fixture))
 :exemplar (:system :xterm :caveat "Disposable test, not a standards exemplar.")
 :area :input :observability (:reply) :encoding-axis :any :detection :none
 :tests ((test :slug :first :kind :reply :steps (
 (:input (:press :a) (:expect-input (:bytes EXPECTED)))
 (:send (:text "PUBLICATION FINISHED")) (:snapshot)))))
'''.replace('EXPECTED', '98' if failing else '97'))
        work = case / 'work'
        output = catalog / 'results/xterm/generation.lisp'
        events = case / 'events.jsonl'
        env = dict(os.environ if normal else test_env,
                   TTEST_PUBLICATION_ROOT=str(case), TTEST_PUBLICATION_RECEIPT=str(events),
                   TTEST_PUBLICATION_FAULT=edge or '')
        command = [str(repo / 'bin/ttest'), 'e2e', '--terminal', 'xterm', '--catalog-root', str(catalog),
                   '--standard', 'fault', '--include-draft', '--repeat-captures', '2', '--timeout', '90',
                   '--work-dir', str(work), '--out', str(output)]
        row = {'name': name, 'edge': edge, 'command': command, 'status': 'partial'}
        rows.append(row)
        with (case / 'generation.log').open('w') as log:
            row['exit'] = subprocess.run(command, env=env, stdout=log, stderr=subprocess.STDOUT,
                                         timeout=120).returncode
        observed = [json.loads(line) for line in events.read_text().splitlines()] if events.exists() else []
        row['events'] = observed
        admissions = list(work.glob('instances/*/*/admission.lisp'))
        row['admissions'] = len(admissions)
        assert admissions, 'No real same-instance admission'
        complete = pathlib.Path(str(output) + '.complete.lisp').exists()
        row['complete'] = complete
        if normal:
            assert not observed and row['exit'] == 0 and complete, row
        elif edge:
            assert observed and observed[-1]['edge'] == edge, row
            assert row['exit'] != 0, row
        else:
            assert complete and row['exit'] == 0, row
        row['sockets'] = [str(p) for p in work.rglob('*') if stat.S_ISSOCK(p.lstat().st_mode)]
        row['mounts'] = [line for line in pathlib.Path('/proc/self/mountinfo').read_text().splitlines()
                         if line.split()[4] == str(work) or line.split()[4].startswith(str(work) + '/')]
        assert not row['sockets'] and not row['mounts'], row
        shutil.rmtree(work)
        with (case / 'consumers.log').open('w') as log:
            result = subprocess.run(['sbcl', '--script', str(consumer), str(catalog),
                                     'complete' if complete else 'incomplete',
                                     'failing' if failing else 'passing'],
                                    stdout=log, stderr=subprocess.STDOUT, timeout=60)
        assert result.returncode == 0, f'Consumer mismatch: {case}/consumers.log'
        row['consumers'] = json.loads((catalog / 'consumers.json').read_text())
        row['conformance_expected'] = 'fail' if failing else 'pass'
        row['exemplar_policy_refusal'] = bool(failing and complete)
        row['status'] = 'done'
        receipt.write_text(json.dumps(rows, indent=2))
        return observed

    try:
        generation('normal-cli-guard', 'before-link:catalog/results/xterm/generation.lisp.repeat.lisp', normal=True)
        observed = generation('discovery')
        edges = [record['edge'] for record in observed]
        assert len(edges) == len(set(edges)), 'Ambiguous publication selectors'
        for replay in (1, 2):
            for phase in ('before', 'after'):
                prefix = f'{phase}-rename:catalog/results/xterm/generation.lisp.evidence/{replay}/1/'
                assert any(edge.startswith(prefix) and edge.endswith('.png') for edge in edges), prefix
                assert (f'{phase}-link:catalog/results/xterm/generation.lisp.evidence/{replay}/1/'
                        'semantic-config.lisp') in edges
                for ending, operation in [('shard.lisp', 'link'), ('shard.lisp.complete.lisp', 'rename'),
                                          ('shard.lisp', 'finished')]:
                    assert f'{phase}-{operation}:work/instances/{replay}/1/{ending}' in edges
        for ending, operation in [('generation.lisp', 'link'), ('generation.lisp.repeat.lisp', 'link'),
                                  ('generation.lisp.card.txt', 'link'), ('generation.lisp.card.md', 'link'),
                                  ('generation.lisp.complete.lisp', 'rename'),
                                  ('generation.lisp.repeat.lisp.complete.lisp', 'rename')]:
            for phase in ('before', 'after'):
                assert f'{phase}-{operation}:catalog/results/xterm/{ending}' in edges
        assert sum('finished:' in edge for edge in edges) == 4, 'Missing finished edges'
        for ordinal, edge in enumerate(edges):
            generation(f'edge-{ordinal:02}', edge)
        generation('complete-failing', failing=True)
        (root / 'matrix.tsv').write_text('edge\tcomplete\tread-run\tread-repeat\texemplar\tbaseline\treport\tsite\tadvertised\n' +
            ''.join('\t'.join([row['edge'] or row['name'], str(row['complete'])] +
                              [row['consumers'][key] for key in ('read-run', 'read-repeat', 'exemplar', 'baseline',
                                                                'report', 'site', 'advertised')]) + '\n' for row in rows))
        (root / 'result.lisp').write_text(
            f'(:fixture :publication-faults :status :done :edges {len(edges)} :generations {len(rows)})\n')
        (root / 'control.log').write_text(f'{len(edges)} actual publication edges; all consumers matched.\n')
    except Exception as error:
        if rows:
            rows[-1]['error'] = str(error)
        receipt.write_text(json.dumps(rows, indent=2))
        (root / 'result.lisp').write_text('(:fixture :publication-faults :status :partial :reason "See result.json")\n')
        (root / 'control.log').write_text(str(error) + '\n')
        raise SystemExit(69)


if len(sys.argv) > 1 and sys.argv[1] == '--publication-matrix':
    publication_matrix(pathlib.Path(sys.argv[2]).resolve(), pathlib.Path(sys.argv[3]).absolute())
    raise SystemExit(0)


repo = pathlib.Path(sys.argv[1]).resolve()
root = pathlib.Path(sys.argv[2]).absolute()
root.mkdir(mode=0o700)
catalog = root / 'catalog'
behaviours = catalog / 'standards/fault/behaviours'
behaviours.mkdir(parents=True)
(catalog / 'subjects').mkdir()
(catalog / 'standards/index.lisp').write_text(
    '(standard :id :fault :kind :spec :status :draft :name "Public fault fixture")\n')
(catalog / 'standards/sources.lisp').write_text(
    '(source :id :fixture :title "Local fault fixture" :url "https://example.invalid/fixture" '
    ':edition "1" :retrieved "2026-11-16")\n')
for adapter in ('xterm', 'foot'):
    (catalog / f'subjects/{adapter}.lisp').write_text(
        f'(subject :id :{adapter} :program "{adapter}" :version "fixture" :declared-claims (:fault) '
        f':config (:backend :tty :e2e-adapter :{adapter}) '
        ':plain-title "Disposable terminal" :explain "An owned terminal for fault tests.")\n')
steps = '\n'.join(['(:input (:press :a) (:expect-input (:bytes 97)))'] * 45)
(behaviours / 'fault.lisp').write_text(r'''
(behaviour :id fault/input/transaction :origin :fault :status :draft
 :title "Acquisition fault" :description "Exercise the public scheduler after admission."
 :plain-title "Input completes before a picture is taken"
 :explain "Controlled keys are collected before a line of text is drawn."
 :you-should-see "ACQUISITION FINISHED on the first row."
 :sequences ((:csi "2" #\J :name "Erase")) :sources ((:doc :fixture))
 :exemplar (:system :xterm :caveat "Disposable fixture, not a standards exemplar.")
 :area :input :observability (:reply) :encoding-axis :any :detection :none
 :tests ((test :slug :first :kind :reply :steps (
''' + steps + r'''
 (:send (:text "ACQUISITION FINISHED")) (:snapshot)))
 (test :slug :next :kind :reply :steps ((:input (:press :a) (:expect-input (:bytes 97)))))))
''')


def controller_pids(work):
    matches = []
    for entry in pathlib.Path('/proc').iterdir():
        if not entry.name.isdigit():
            continue
        try:
            args = [s.decode() for s in (entry / 'cmdline').read_bytes().split(b'\0') if s]
            if (args and pathlib.Path(args[0]).name in ('sbcl', 'ttest-core')
                    and args[-2:] == ['--job', str(work / 'job.lisp')]):
                matches.append(int(entry.name))
        except (OSError, UnicodeError):
            pass
    return matches


rows = []
try:
    for mode, adapter in [('kill-controller', 'xterm'), ('kill-controller', 'foot'),
                          ('capture-failure', 'xterm'), ('normal', 'xterm'), ('normal', 'foot')]:
        name = f'{mode}-{adapter}'
        work = root / f'{name}-work'
        output = root / f'{name}.lisp'
        row = {'name': name, 'status': 'partial'}
        rows.append(row)
        command = [str(repo / 'bin/ttest'), 'e2e', '--terminal', adapter, '--catalog-root', str(catalog),
                   '--standard', 'fault', '--include-draft', '--repeat-captures', '1', '--timeout', '120',
                   '--work-dir', str(work), '--out', str(output)]
        row['command'] = command
        with (root / f'{name}.log').open('w') as log:
            process = subprocess.Popen(command, stdout=log, stderr=subprocess.STDOUT)
            try:
                admission = work / 'instances/1/1/admission.lisp'
                deadline = time.monotonic() + 100
                while not admission.exists() and process.poll() is None and time.monotonic() < deadline:
                    time.sleep(.005)
                assert admission.exists(), 'No actual admission'
                row['admitted'] = True
                if mode == 'kill-controller':
                    pids = controller_pids(work)
                    assert len(pids) == 1, pids
                    row['controller'] = pids[0]
                    os.kill(pids[0], signal.SIGKILL)
                elif mode == 'capture-failure':
                    (work / 'instances/1/1/captures').chmod(0o500)
                row['exit'] = process.wait(timeout=140)
            finally:
                if process.poll() is None:
                    process.terminate()
                    process.wait(timeout=10)
        row['sockets'] = [str(p) for p in work.rglob('*') if stat.S_ISSOCK(p.lstat().st_mode)]
        row['mounts'] = [line for line in pathlib.Path('/proc/self/mountinfo').read_text().splitlines()
                         if line.split()[4] == str(work) or line.split()[4].startswith(str(work) + '/')]
        row['complete'] = pathlib.Path(str(output) + '.complete.lisp').exists()
        assert not row['sockets'] and not row['mounts'], row
        if mode == 'normal':
            assert row['exit'] == 0 and row['complete'], row
        else:
            assert row['exit'] != 0 and not row['complete'] and not output.exists(), row
            assert not (work / 'instances/1/2/plan.lisp').exists(), 'Scheduler advanced after fault'
            assert not (work / 'aggregate.lisp').exists(), 'Fault produced aggregate'
        row['status'] = 'done'
        (root / 'result.json').write_text(json.dumps(rows, indent=2))
except Exception as error:
    if rows:
        rows[-1]['error'] = str(error)
    (root / 'result.json').write_text(json.dumps(rows, indent=2))
    raise SystemExit(69)
