import fcntl
import runpy
import json
import os
import pathlib
import re
import shlex
import signal
import socket
import stat
import subprocess
import sys
import time

repo = pathlib.Path(sys.argv[1]).resolve()
root = pathlib.Path(sys.argv[2]).absolute()
group = sys.argv[3]
receipts = runpy.run_path(str(repo / 'tests/e2e-fixture-receipts.py'))
expected = receipts['resource_keys'](group)
rows = []
guard_status = cleanup_status = lease_guard_status = None
guard_command = ['python3', '-I', str(repo / 'tests/e2e-resource-guards.py'), str(root / 'guards')]
root.mkdir(mode=0o700)
(root / 'command.txt').write_text(shlex.join(['python3', '-I', *sys.argv]) + '\n')
(root / 'control.log').write_text('')
(root / 'media-manifest.lisp').write_text('nil\n')
(root / 'result.lisp').write_text('(:fixture :resource-faults :status :partial :reason "Matrix has not completed")\n')
catalog = root / 'catalog'
behaviours = catalog / 'standards/resource/behaviours'
behaviours.mkdir(parents=True)
(catalog / 'subjects').mkdir()
(catalog / 'standards/index.lisp').write_text(
    '(standard :id :resource :kind :spec :status :draft :name "Resource fault fixture")\n')
(catalog / 'standards/sources.lisp').write_text(
    '(source :id :fixture :title "Local fixture" :url "https://example.invalid/fixture" '
    ':edition "1" :retrieved "2026-11-16")\n')
for adapter in ('xterm', 'foot', 'kitty'):
    (catalog / f'subjects/{adapter}.lisp').write_text(
        f'(subject :id :{adapter} :program "{adapter}" :version "fixture" :declared-claims (:resource) '
        f':config (:backend :tty :e2e-adapter :{adapter}) '
        ':plain-title "Disposable terminal" :explain "An owned resource-fault terminal.")\n')
steps = '\n'.join(['(:input (:press :a) (:expect-input (:bytes 97)))'] * 20)
(behaviours / 'resource.lisp').write_text('''
(behaviour :id resource/input/transaction :origin :resource :status :draft
 :title "Resource faults" :description "Exercise cleanup on the public scheduler."
 :plain-title "A line appears after controlled typing"
 :explain "Twenty controlled letters are collected, then a line is drawn."
 :you-should-see "RESOURCE FINISHED on the first row."
 :sequences ((:csi "2" #\\J :name "Erase")) :sources ((:doc :fixture))
 :exemplar (:system :xterm :caveat "Disposable fixture, not standards evidence.")
 :area :input :observability (:reply) :encoding-axis :any :detection :none
 :tests ((test :slug :first :kind :reply :steps (
 (:input (:paste "resource-selection" :selection :primary) (:expect-input (:utf8 "resource-selection")))
''' + steps + '''
 (:send (:text "RESOURCE FINISHED")) (:snapshot)))
 (test :slug :next :kind :reply :steps ((:input (:press :a) (:expect-input (:bytes 97)))))))
''')


def processes():
    result = {}
    for entry in pathlib.Path('/proc').iterdir():
        if not entry.name.isdigit():
            continue
        try:
            fields = (entry / 'stat').read_text().rsplit(')', 1)[1].split()
            args = [s.decode() for s in (entry / 'cmdline').read_bytes().split(b'\0') if s]
            result[int(entry.name)] = {'start': fields[19], 'parent': int(fields[1]),
                                       'state': fields[0], 'args': args}
        except (OSError, UnicodeError, IndexError, ValueError):
            pass
    return result


def descendants(table, pid):
    owned = {pid}
    while True:
        expanded = owned | {p for p, info in table.items() if info['parent'] in owned}
        if expanded == owned:
            return owned
        owned = expanded


def live(identities):
    table = processes()
    return [pid for pid, start in identities.items() if pid in table
            and table[pid]['start'] == start and table[pid]['state'] not in ('Z', 'X')]


def marked_processes(work):
    marked = {}
    marker = str(work).encode() + b'/'
    for pid, info in processes().items():
        try:
            environment = pathlib.Path(f'/proc/{pid}/environ').read_bytes().split(b'\0')
            if any(pair.partition(b'=')[2].startswith(marker) for pair in environment):
                marked[pid] = info['start']
        except OSError:
            pass
    return marked


def mounts(work):
    return [line for line in pathlib.Path('/proc/self/mountinfo').read_text().splitlines()
            if line.split()[4] == str(work) or line.split()[4].startswith(str(work) + '/')]


def socket_paths(work):
    return [str(p) for p in work.rglob('*') if stat.S_ISSOCK(p.lstat().st_mode)]


def lease_metadata(path):
    directory = os.open(path.parent, os.O_RDONLY | os.O_DIRECTORY | os.O_NOFOLLOW)
    try:
        parent = os.fstat(directory)
        assert parent.st_uid == os.getuid() and stat.S_IMODE(parent.st_mode) == 0o700
        descriptor = os.open(path.name, os.O_RDONLY | os.O_NONBLOCK | os.O_NOFOLLOW, dir_fd=directory)
        try:
            before = os.fstat(descriptor)
            assert stat.S_ISREG(before.st_mode) and before.st_uid == os.getuid()
            assert before.st_size == 0 and before.st_nlink == 1
            fcntl.flock(descriptor, fcntl.LOCK_EX | fcntl.LOCK_NB)
            after = os.stat(path.name, dir_fd=directory, follow_symlinks=False)
            current = os.fstat(descriptor)
            assert (before.st_dev, before.st_ino) == (after.st_dev, after.st_ino)
            assert stat.S_ISREG(after.st_mode) and after.st_uid == os.getuid()
            assert after.st_nlink == current.st_nlink == 1 and after.st_size == current.st_size == 0
            return {'path': str(path), 'device': after.st_dev, 'inode': after.st_ino,
                    'uid': after.st_uid, 'size': 0, 'links': 1, 'unlocked': True,
                    'classification': 'preserved coordination metadata'}
        finally:
            os.close(descriptor)
    finally:
        os.close(directory)


def verify_lease_guard(directory):
    directory.mkdir(mode=0o700)
    path = directory / 'lease'
    path.touch()
    identity = path.stat().st_ino
    assert lease_metadata(path)['unlocked']
    rejected = []

    def reject(name):
        try:
            lease_metadata(path)
        except (OSError, AssertionError):
            rejected.append(name)
        else:
            raise AssertionError('Unsafe lease metadata accepted: ' + name)

    with path.open('rb') as held:
        fcntl.flock(held, fcntl.LOCK_EX | fcntl.LOCK_NB)
        reject('held-lock')
    path.write_text('residue')
    reject('nonempty')
    path.write_bytes(b'')
    alias = directory / 'alias'
    os.link(path, alias)
    reject('hardlink')
    alias.unlink()
    path.rename(alias)
    path.symlink_to(alias)
    reject('symlink')
    path.unlink()
    path.mkdir()
    reject('directory')
    path.rmdir()
    alias.rename(path)
    directory.chmod(0o755)
    reject('shared-root')
    directory.chmod(0o700)
    assert lease_metadata(path)['inode'] == identity
    assert path.exists()
    return {'status': 'done', 'rejected': rejected, 'preserved_inode': identity}


def write_receipt(finalized=False):
    receipt = {'fixture': 'resource-faults', 'group': group, 'finalized': finalized,
        'expected': [list(key) for key in expected],
        'guards': {'command': guard_command, 'exit': guard_status}, 'cleanup-regressions': {'exit': cleanup_status},
        'lease-metadata-guards': {'exit': lease_guard_status}, 'rows': rows}
    receipt['status'] = 'done' if receipts['resource_complete'](receipt, group) else 'partial'
    receipts['atomic_text'](root / 'media-manifest.lisp', receipts['media_inventory'](root))
    receipts['atomic_text'](root / 'result.json', json.dumps(receipt, indent=2))
    receipts['atomic_text'](root / 'result.lisp', receipts['resource_lisp'](receipt))
    (root / 'control.log').write_text('\n'.join(row['adapter'] + ' ' + row['fault'] + ' ' + row['status']
                                            + ' ' + row.get('error', '') for row in rows) + '\n')


write_receipt()
try:
    lease_guard = verify_lease_guard(root / 'lease-metadata-guards')
    lease_guard_status = 0
except Exception as error:
    lease_guard = {'status': 'partial', 'error': repr(error)}
    lease_guard_status = 69
(root / 'lease-metadata-guards.json').write_text(json.dumps(lease_guard, indent=2))
with (root / 'guards.log').open('w') as log:
    guard_status = subprocess.run(guard_command, stdout=log, stderr=subprocess.STDOUT).returncode
cleanup_environment = dict(os.environ, TTEST_RESOURCE_ROOT=str(repo) + '/', TTEST_RESOURCE_OUT=str(root / 'cleanup') + '/')
with (root / 'cleanup.log').open('w') as log:
    cleanup_status = subprocess.run(['sbcl', '--script', str(repo / 'tests/e2e-resource-cleanup.lisp')],
                                    env=cleanup_environment, stdout=log, stderr=subprocess.STDOUT).returncode

for adapter in dict.fromkeys(adapter for adapter, _ in expected):
    for mode in [mode for candidate, mode in expected if candidate == adapter]:
        row = {'adapter': adapter, 'fault': mode, 'status': 'partial', 'cells': {}}
        rows.append(row)
        write_receipt()
        name = f'{adapter}-{mode}'
        work = root / f'{name}-work'
        output = root / f'{name}.lisp'
        identities = {}
        display = None
        process = None
        irrelevant = ((adapter == 'foot' and mode in ('Xvfb-death', 'X-event-receiver-death'))
                      or (adapter != 'foot' and mode in ('sway-death', 'native-receiver-death')))
        effective = 'success' if irrelevant else mode
        row['fault_applicability'] = 'absent-by-construction; run success control' if irrelevant else 'injected'
        command = [str(repo / 'bin/ttest'), 'e2e', '--terminal', adapter, '--catalog-root', str(catalog),
                   '--standard', 'resource', '--include-draft', '--repeat-captures', '1',
                   '--timeout', '35' if effective == 'watchdog-timeout' else '120',
                   '--work-dir', str(work), '--out', str(output)]
        row['command'] = command
        try:
            with (root / f'{name}.log').open('w') as log:
                process = subprocess.Popen(command, stdout=log, stderr=subprocess.STDOUT)
                deadline = time.monotonic() + 145
                injected = effective == 'success'
                while process.poll() is None and time.monotonic() < deadline:
                    table = processes()
                    owned = descendants(table, process.pid)
                    for pid in owned:
                        if pid in table:
                            identities[pid] = table[pid]['start']
                    admitted = (work / 'instances/1/1/admission.lisp').exists()
                    if admitted:
                        row['admitted'] = True
                    target = []
                    if effective in ('native-receiver-death', 'X-input-receiver-death'):
                        receiver = 'ttest-e2e-wayland-receiver' if effective == 'native-receiver-death' else 'ttest-e2e-xevent'
                        target = [p for p in owned if table.get(p, {}).get('args')
                                  and pathlib.Path(table[p]['args'][0]).name == receiver
                                  and '--state' not in table[p]['args']]
                    elif admitted and not injected:
                        for pid in owned:
                            args = table.get(pid, {}).get('args', [])
                            if not args:
                                continue
                            program = pathlib.Path(args[0]).name
                            if effective in ('controller-SIGKILL', 'watchdog-timeout'):
                                match = (program in ('sbcl', 'ttest-core')
                                         and args[-2:] == ['--job', str(work / 'job.lisp')])
                            elif effective == 'terminal-death':
                                match = program == adapter
                            elif effective == 'Xvfb-death':
                                match = program == 'Xvfb'
                            elif effective == 'sway-death':
                                match = program == 'sway'
                            elif effective == 'X-event-receiver-death':
                                match = program == 'ttest-e2e-xgeometry'
                            else:
                                match = False
                            if match:
                                target.append(pid)
                        if effective == 'terminal-death' and adapter == 'xterm':
                            terminal = int((work / 'instances/1/1/terminal.pid').read_text())
                            row['terminal_candidates'] = sorted(target)
                            target = receipts['resource_terminal_target'](table, target, terminal)
                        if effective == 'case-error':
                            (work / 'instances/1/1/captures').chmod(0o500)
                            row['injection'] = 'capture directory made non-writable after admission'
                            injected = True
                    if target and not injected:
                        assert len(target) == 1, target
                        sig = signal.SIGSTOP if effective == 'watchdog-timeout' else signal.SIGKILL
                        os.kill(target[0], sig)
                        row['injection'] = {'pid': target[0], 'start': identities[target[0]], 'signal': sig.name}
                        injected = True
                    if (work / 'display/display').exists():
                        display = (work / 'display/display').read_text().strip()
                    time.sleep(.005)
                assert process.poll() is not None, 'Public CLI exceeded fixture deadline'
                row['exit'] = process.returncode
                assert injected, 'Requested fault target never appeared'
            if effective == 'watchdog-timeout':
                assert 'exceeded watchdog' in (root / f'{name}.log').read_text(), 'Not a watchdog timeout'
            deadline = time.monotonic() + 6
            while live(identities) and time.monotonic() < deadline:
                time.sleep(.02)
            identities.update(marked_processes(work))
            survivors = live(identities)
            sockets = socket_paths(work)
            external = []
            leases = []
            if display:
                number = display.lstrip(':')
                external = [str(p) for p in [pathlib.Path(f'/tmp/.X{number}-lock'),
                            pathlib.Path(f'/tmp/.X11-unix/X{number}')] if p.exists()]
                lease = pathlib.Path(f'/tmp/ttest-e2e-displays-{os.getuid()}/{number}')
                if lease.exists() or lease.is_symlink():
                    leases.append(lease_metadata(lease))
            buses = []
            for config in work.rglob('dbus.conf'):
                buses.extend(re.findall(r'unix:abstract=([^<]+)', config.read_text()))
            unix = pathlib.Path('/proc/net/unix').read_text().splitlines()
            remaining_buses = [address for address in buses if any('@' + address == line.split()[-1] for line in unix)]
            row['observations'] = {'surviving_processes': survivors, 'socket_paths': sockets,
                                   'external_X_paths': external, 'mounts': mounts(work),
                                   'private_buses': remaining_buses, 'lease_metadata': leases,
                                   'observed_process_identities': identities}
            row['cells']['processes'] = 'zero' if not survivors else 'residue'
            row['cells']['X/Wayland-sockets'] = 'zero' if not sockets and not external else 'residue'
            row['cells']['control-sockets'] = 'zero' if not any('control-' in p for p in sockets) else 'residue'
            row['cells']['mounts'] = 'zero' if not mounts(work) else 'residue'
            row['cells']['private-bus'] = 'zero' if not remaining_buses else 'residue'
            row['cells']['lease-files'] = ('zero live leases: verified empty/unlocked coordination metadata'
                                           if leases else 'zero')
            for resource in ('windows', 'input-devices/held-state', 'selections'):
                row['cells'][resource] = ('zero: owned server and all observed descendants gone'
                                         if not survivors and not sockets and not external else 'unproved')
            complete = pathlib.Path(str(output) + '.complete.lisp').exists()
            row['complete'] = complete
            if effective == 'success':
                assert row['exit'] == 0 and complete, 'Success control failed'
            else:
                assert row['exit'] != 0 and not complete and not output.exists(), 'Fault published a run'
                assert not (work / 'instances/1/2/plan.lisp').exists(), 'Scheduler advanced after fault'
            if all(value.startswith('zero') for value in row['cells'].values()):
                row['status'] = 'done'
        except Exception as error:
            row['error'] = repr(error)
        finally:
            if process is not None and process.poll() is None:
                process.terminate()
                try:
                    process.wait(timeout=10)
                except subprocess.TimeoutExpired:
                    process.kill()
                    process.wait(timeout=5)
            write_receipt()
        print(adapter, mode, row['status'], row.get('error', ''), flush=True)
try:
    write_receipt(finalized=True)
    receipts['verify_resource'](root, group)
except (AssertionError, KeyError, OSError, TypeError, ValueError) as error:
    write_receipt()
    print(str(error), file=sys.stderr)
    raise SystemExit(69)
