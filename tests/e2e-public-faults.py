import json
import os
import pathlib
import signal
import stat
import subprocess
import sys
import time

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
            if args and pathlib.Path(args[0]).name == 'sbcl' and '--job' in args and str(work / 'job.lisp') in args:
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
