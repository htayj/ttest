import errno
import hashlib
import json
import os
from pathlib import Path
import pwd
import runpy
import subprocess
import sys
import tempfile
import threading
import time
from unittest import mock


HERE = Path(__file__).resolve().parent
TEST = runpy.run_path(str(HERE / 'cadr-vault-canary.py'))
LEASE = TEST['LEASE']
HOST = runpy.run_path(str(HERE.parent / 'scripts/cadr-host-acceptance.py'))
SIZES = dict(usim=1409544, **{'disk-sys-303-0.img': 269562880, 'extra.hosts': 262, 'promh.mcr': 20480,
                               'promh.sym': 3130, 'ucadr.sym': 83270, 'ucadr.mcr.323': 116736})


PHASES = ('copy', 'negotiation', 'export')


def program(phase):
    values = ' '.join(json.dumps(s) for s in TEST['strings'](TEST['CONFIG']))
    main = ((HERE / 'cadr-canary-emitter.lisp').read_text() + '\n(in-package #:cadr-usim)\n'
            '(defun mc6-window (x) (cl-user::mc6-emit (lambda (text) (marked-title x text)) '
            "'(" + values + ')))\n' + (HERE / 'cadr-canary-main.lisp').read_text())
    if phase == 'title':
        return main + "\n(let ((x (x-open))) (x-map x 320 200) (mc6-window x) (uiop:quit 23))\n"
    delay = '(sleep 60)' if phase == 'negotiation' else ''
    return main + "\n(run (first (uiop:command-line-arguments)) :window-ready #'mc6-window :connected (lambda () " + delay + " (uiop:quit 23)))\n"


def title(core):
    with tempfile.TemporaryDirectory() as directory:
        root = Path(directory)
        markers = TEST['trailers']()
        inputs = root / 'inputs'
        LEASE['synthetic_inputs'](inputs, {k: v.encode() for k, v in markers.items()})
        TEST['WRITERS']['place'](root, inputs)
        script = root / 'title.lisp'
        script.write_text((HERE / 'cadr-usim-surrogate.lisp').read_text() + program('title'))
        child = subprocess.run(['xvfb-run', '-a', '-s', '-nolisten tcp', core, '--script', script], cwd=root,
                               capture_output=True, timeout=30)
        assert child.returncode == 23, f'title readback exit {child.returncode}'
        payload = (root / 'surrogate-output').read_bytes()
        assert set(payload.decode().split()) == {*markers.values(), *TEST['strings'](TEST['CONFIG'])}
        assert payload in child.stdout and payload in child.stderr
    print('MC-6 owned Xvfb: WM_NAME read back, both streams and file marked, surrogate exited 23')


def make_inputs(scratch, directory, core, phase):
    markers = TEST['trailers']()
    (scratch / 'markers.json').write_text(json.dumps(markers))
    main = program(phase)
    contents = LEASE['usim_surrogate'](scratch, core, main.encode())
    directory.mkdir(mode=0o700)
    rows = ['Staged path (relative to this manifest) | bytes | SHA-256 | museum source path (relative to inspection checkout)']
    for name, size in SIZES.items():
        trailer = markers[name].encode()
        path = directory / name
        with path.open('xb') as stream:
            stream.write(contents.get(name, b'synthetic\n'))
            assert stream.tell() < size - len(trailer)
            stream.seek(size - len(trailer))
            stream.write(trailer)
        path.chmod(0o500 if name == 'usim' else 0o400)
        with path.open('rb') as stream:
            digest = hashlib.file_digest(stream, 'sha256').hexdigest()
        rows.append(f'{name} | {size} | {digest} | synthetic')
    manifest = directory / 'MANIFEST.txt'
    manifest.write_text('\n'.join(rows) + '\n')
    manifest.chmod(0o400)
    return LEASE['sha'](manifest)


def prepare(scratch, peer, cell, phase):
    def inputs(work, directory, core):
        return make_inputs(work, directory, core, phase)
    _, _, private, _, generations = LEASE['layout'](scratch, peer, cell, 'mc6-' + phase, inputs)
    assert len(generations) == 1 and not list((private / 'arm').iterdir())
    print('MC-6 prepared one same-size synthetic booking; unarmed')


VANISHED = LEASE['VANISHED']


def sample(pid, maxima):
    rss = 0
    for child in set(LEASE['tree'](pid)):
        proc = Path('/proc', str(child))
        try:
            fields = dict(row.split(':', 1) for row in (proc / 'status').read_text().splitlines())
            vault = any(' /dev/shm ' in row and ' - tmpfs ttest-vault ' in row
                        for row in (proc / 'mountinfo').read_text().splitlines())
            usage = os.statvfs(proc / 'root/dev/shm') if vault else None
        except (FileNotFoundError, ProcessLookupError, PermissionError):
            continue
        except OSError as error:
            if error.errno in VANISHED:
                continue
            raise
        rss += int(fields.get('VmRSS', '0').split()[0]) * 1024
        if usage is not None:
            maxima['vault_used_bytes'] = max(maxima['vault_used_bytes'], (usage.f_blocks - usage.f_bfree) * usage.f_frsize)
    maxima['tree_rss_bytes'] = max(maxima['tree_rss_bytes'], rss)


def monitor(job, maxima, failures):
    try:
        while job.poll() is None:
            sample(job.pid, maxima)
            time.sleep(.2)
    except BaseException as error:
        failures.append(error)


def survived(failures):
    if failures:
        raise RuntimeError('MC-6 vault sampler died; the run fails') from failures[0]


class FakeJob:
    pid = 10

    def __init__(self, polls):
        self.polls = polls

    def poll(self):
        self.polls -= 1
        return None if self.polls >= 0 else 0


def fake_proc(broken, error, reads):
    original = Path.read_text
    vault = '9 1 0:5 / /dev/shm rw - tmpfs ttest-vault rw\n'
    plain = '9 1 0:5 / /dev/shm rw - tmpfs tmpfs rw\n'

    def read_text(path, *args, **kwargs):
        parts = path.parts
        if parts[:2] != ('/', 'proc'):
            return original(path, *args, **kwargs)
        pid, name = int(parts[2]), parts[3]
        reads.append((pid, name))
        if pid == broken and name == 'mountinfo':
            raise error
        if name == 'status':
            return f'Name:\tfake\nVmRSS:\t{pid} kB\n'
        return vault if pid == 12 else plain

    def statvfs(path):
        assert Path(path).parts[:3] == ('/', 'proc', '12')
        return type('Usage', (), dict(f_blocks=300, f_bfree=100, f_frsize=4096))()

    return (mock.patch.dict(LEASE, tree=lambda pid: [pid, 11, 12]),
            mock.patch.object(Path, 'read_text', autospec=True, side_effect=read_text),
            mock.patch.object(os, 'statvfs', side_effect=statvfs))


def monitored(polls, broken, error):
    reads, maxima, failures = [], dict(vault_used_bytes=0, tree_rss_bytes=0), []
    tree, text, stat = fake_proc(broken, error, reads)
    with tree, text, stat:
        worker = threading.Thread(target=monitor, args=(FakeJob(polls), maxima, failures))
        worker.start()
        worker.join(10)
    assert not worker.is_alive()
    return reads, maxima, failures


def walked(broken, error):
    tasks = {10: (10, 13), 11: (11,), 12: (12,), 14: (14,), 15: (15,)}
    children = {(10, 10): '11 12\n', (10, 13): '', (11, 11): '14 ', (12, 12): '15\n', (14, 14): '', (15, 15): ''}
    original_dir, original_text, reads = Path.iterdir, Path.read_text, []

    def iterdir(path):
        parts = path.parts
        if parts[:2] != ('/', 'proc'):
            return original_dir(path)
        assert parts[3:] == ('task',), parts
        return iter([path / str(tid) for tid in tasks[int(parts[2])]])

    def read_text(path, *args, **kwargs):
        parts = path.parts
        if parts[:2] != ('/', 'proc'):
            return original_text(path, *args, **kwargs)
        assert parts[3] == 'task' and parts[5:] == ('children',), parts
        key = int(parts[2]), int(parts[4])
        reads.append(key)
        if key == broken:
            raise error
        return children[key]

    with mock.patch.object(Path, 'iterdir', autospec=True, side_effect=iterdir), \
            mock.patch.object(Path, 'read_text', autospec=True, side_effect=read_text):
        try:
            return LEASE['tree'](10), reads
        except Exception as escaped:
            return escaped, reads


def tree_unit(vanishing):
    for error in vanishing:
        found, reads = walked((12, 12), error)
        assert sorted(found) == [10, 11, 12, 14] and len(found) == 4, (error, found)
        assert reads.index((12, 12)) < reads.index((11, 11)) < reads.index((14, 14)), (error, reads)
    found, reads = walked(None, None)
    assert sorted(found) == [10, 11, 12, 14, 15], found
    for error in (OSError(errno.EIO, os.strerror(errno.EIO)), ValueError('torn children')):
        found, reads = walked((12, 12), error)
        assert found is error and reads[-1] == (12, 12), (error, found, reads)


def unit():
    vanishing = [OSError(code, os.strerror(code))
                 for code in (errno.EINVAL, errno.ENOENT, errno.ESRCH, errno.EACCES, errno.EPERM)]
    vanishing += [FileNotFoundError(), ProcessLookupError(), PermissionError()]
    tree_unit(vanishing)
    for error in vanishing:
        reads, maxima, failures = monitored(3, 11, error)
        assert failures == [], (error, failures)
        assert sum(1 for pid, name in reads if (pid, name) == (11, 'mountinfo')) == 3
        assert {pid for pid, name in reads if name == 'mountinfo'} == {10, 11, 12}
        assert maxima == dict(vault_used_bytes=200 * 4096, tree_rss_bytes=(10 + 12) * 1024), (error, maxima)
    survived([])
    for error in (OSError(errno.EIO, os.strerror(errno.EIO)), ValueError('torn status')):
        reads, maxima, failures = monitored(3, 11, error)
        assert failures == [error], (error, failures)
        assert sum(1 for pid, name in reads if (pid, name) == (11, 'mountinfo')) == 1
        try:
            survived(failures)
        except RuntimeError as died:
            assert died.__cause__ is error
        else:
            raise AssertionError(f'sampler death from {error!r} did not fail the run')
    print('MC-6 sampler unit: vanishing-process read errors skipped per process in the tree walk and per sample; '
          'any other error fails the run')


def execute(scratch, phase):
    home = scratch / 'home'
    assert scratch.is_dir() and home.resolve().parent == scratch and home != Path.home()
    candidate = scratch / 'candidate'
    booking = candidate / 'booking.json'
    plan = json.loads(booking.read_bytes())
    generation, = plan['generations']
    private = home / '.local/state/ttest-mc'
    assert private.resolve(strict=True) == private and generation.startswith('mc6-' + phase + '-')
    assert LEASE['armed'](private, generation) == (True, False)
    before = (private / 'arm' / generation).stat()
    config = TEST['validate'](json.loads((private / 'chaos-route.json').read_bytes()), 'synthetic')
    assert config['local_if'] == 'lo' and config['local_ip'] == LEASE['SYNTHETIC']['local_ip']
    scanner = TEST['Scan'](json.loads((scratch / 'markers.json').read_bytes()).values())
    cgroup = Path('/sys/fs/cgroup') / Path(Path('/proc/self/cgroup').read_text().strip().removeprefix('0::')).relative_to('/')
    limit = int((cgroup / 'memory.max').read_text())
    HOST['enter_wrapper'](scratch)
    assert Path(pwd.getpwuid(os.getuid()).pw_dir) == home
    bridge = LEASE['Bridge'](config)
    maxima = dict(vault_used_bytes=0, tree_rss_bytes=0)
    failures = []
    cmd = [sys.executable, '-IB', HOST['DISPATCH'], '--runners', '1', '--', sys.executable, '-IB',
           candidate / 'scripts/e2e-cadr-driver.py', booking, LEASE['sha'](booking), generation, 'canary']
    if phase in PHASES:
        interrupt = runpy.run_path(str(HERE / 'cadr-canary-interrupt.py'))['interrupt']
        interrupt(phase, cmd, config, scratch, SIZES['disk-sys-303-0.img'], bridge)
        assert LEASE['armed'](private, generation) == (False, True)
        assert os.path.samestat(before, (private / 'spent' / generation).stat())
        TEST['VAULT']['INPUTS']['verify'](Path(plan['inputs']['directory']), plan['inputs']['manifest'])
        print('MC-6 ' + phase + ' SIGKILL: C12 and spent inode verified')
        return
    bridge.start()
    try:
        with subprocess.Popen(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE) as job:
            worker = threading.Thread(target=monitor, args=(job, maxima, failures))
            worker.start()
            try:
                out, err = job.communicate(timeout=600)
            finally:
                if job.poll() is None:
                    job.kill()
                    job.wait()
                worker.join()
    finally:
        bridge.stop.set()
        bridge.join(2)
        bridge.sock.close()
    survived(failures)
    scanner.data(out)
    assert not any(p in err for p in scanner.forms) and all(line.startswith(b'dispatch: ') for line in err.splitlines())
    assert job.returncode == 0 and out == TEST['DRIVER']['CODEC']['export'](out) + b'\n'
    record = json.loads(out)
    assert record['role'] == 'canary' and record['status'] == 'failed' and record['reason'] == 'subject'
    assert record['teardown'] == LEASE['TEARDOWN'] and b'SUPDUP' in bridge.rfcs
    assert all(record['relay'][flow]['forwarded'] > 0 for flow in LEASE['FLOWS'])
    assert LEASE['armed'](private, generation) == (False, True)
    assert os.path.samestat(before, (private / 'spent' / generation).stat())
    assert sum(SIZES.values()) <= maxima['vault_used_bytes'] < 512 << 20 and maxima['tree_rss_bytes'] > 0
    maxima.update(job_peak_bytes=int((cgroup / 'memory.peak').read_text()), job_limit_bytes=limit)
    print(out.decode().strip())
    print(json.dumps(maxima, sort_keys=True))
    print('MC-6 synthetic failure, SUPDUP contact, teardown and spent inode verified')


if __name__ == '__main__':
    if sys.argv[1:] == ['unit']:
        unit()
    elif len(sys.argv) == 3 and sys.argv[1] == 'title':
        title(sys.argv[2])
    elif len(sys.argv) == 5 and sys.argv[1] == 'prepare':
        prepare(Path(sys.argv[2]).resolve(), sys.argv[3], sys.argv[4], 'measure')
    elif len(sys.argv) == 3 and sys.argv[1] == 'run':
        execute(Path(sys.argv[2]).resolve(), 'measure')
    elif len(sys.argv) == 6 and sys.argv[1] == 'prepare-interrupt' and sys.argv[2] in PHASES:
        prepare(Path(sys.argv[3]).resolve(), sys.argv[4], sys.argv[5], sys.argv[2])
    elif len(sys.argv) == 4 and sys.argv[1] == 'interrupt' and sys.argv[2] in PHASES:
        execute(Path(sys.argv[3]).resolve(), sys.argv[2])
    else:
        sys.exit(64)
