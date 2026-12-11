import json
import os
from pathlib import Path
import runpy
import signal
import subprocess
import sys
import tempfile
import threading
import time


HERE = Path(__file__).resolve().parent
launch = runpy.run_path(str(HERE / 'e2e-genera-launch.py'))
watch = runpy.run_path(str(HERE / 'e2e-genera-live-watch.py'))
evidence = runpy.run_path(str(HERE / 'e2e-genera-live-evidence.py'))
inputs = runpy.run_path(str(HERE / 'e2e-genera-live-inputs.py'))
REPORT_LIMIT = 1 << 16


def children(pid, proc=Path('/proc')):
    try:
        return {int(c) for task in (proc / str(pid) / 'task').iterdir() for c in (task / 'children').read_text().split()}
    except (FileNotFoundError, ProcessLookupError):
        return set()


def stable(path):
    for _ in range(3):
        before = (path / 'cmdline').read_bytes()
        status = watch['status_fields'](path)
        if status['State'].split()[0] == 'Z':
            return status, None, None
        exe = (path / 'exe').stat()
        if (path / 'cmdline').read_bytes() == before:
            return status, before.split(b'\0')[:-1], exe
    raise ValueError('helper child changed while observed')


class Observer:
    def __init__(self, helper, command, proc=Path('/proc'), own=Path('/proc/self')):
        self.helper, self.command, self.proc = helper, [os.fsencode(a) for a in command], proc
        self.helper_argv = self.helper_exe = None
        self.python = os.stat(watch['DISPATCH_PYTHON'])
        self.command_exe = os.stat(command[0])
        self.net, self.user = ((own / 'ns' / kind).stat() for kind in ('net', 'user'))
        self.inner, self.seen, self.clones = None, {}, {}
        self.host = watch['namespaces'](own)
        self.identities = None

    def dispatcher(self, path, argv, exe, tail):
        if argv != [os.fsencode(a) for a in (watch['DISPATCH_PYTHON'], '-I', watch['DISPATCH_SCRIPT'], *tail)]:
            return False
        watch['require'](os.path.samestat(exe, self.python) and
                         all(os.path.samestat((path / 'ns' / k).stat(), s) for k, s in (('net', self.net), ('user', self.user)))
                         and not children(path.name, self.proc), 'outer verifier identity')
        return True

    def classify(self, child, now):
        path = self.proc / str(child)
        try:
            status, argv, exe = stable(path)
        except (FileNotFoundError, ProcessLookupError):
            if watch['vanished'](path):
                return 'gone'
            raise
        watch['require'](int(status['PPid']) == self.helper and not int(status['TracerPid']), 'helper child parent')
        if argv is None:
            return 'zombie'
        if (os.path.samestat(exe, self.helper_exe) and argv == self.helper_argv or
                not argv and any(os.path.samestat(exe, s) for s in (self.helper_exe, self.python, self.command_exe))):
            watch['require'](now - self.clones.setdefault(child, now) < 10, 'helper clone persisted')
            return 'clone'
        if argv == self.command and self.inner in (None, child):
            watch['require'](os.path.samestat(exe, self.command_exe) and
                             not any(os.path.samestat((path / 'ns' / k).stat(), s)
                                     for k, s in (('net', self.net), ('user', self.user))), 'inner identity')
            current = watch['namespaces'](path)
            watch['require'](all(not os.path.samestat(identity, self.host[name]) and
                                 (not self.identities or os.path.samestat(identity, self.identities[name]))
                                 for name, identity in current.items()), 'lease namespace identity')
            self.identities = current
            self.inner = child
            return 'inner'
        if self.inner is None and self.dispatcher(path, argv, exe, ['--check']):
            return 'check'
        if self.inner is not None and self.dispatcher(path, argv, exe, ['--verify-netns', str(self.inner)]):
            return 'verifier'
        raise ValueError('undeclared helper child')

    def check_subjects(self, members):
        if self.identities is None:
            return
        subjects = set()
        for pid in members:
            path = self.proc / str(pid)
            try:
                if (not os.path.samestat((path / 'net/dev').stat(), self.identities['net/dev']) or
                        os.path.samestat((path / 'ns/mnt').stat(), self.identities['ns/mnt'])):
                    continue
                fields = (path / 'stat').read_text().rsplit(')', 1)[1].split()
                leader = (self.proc / str(self.inner) / 'stat').read_text().rsplit(')', 1)[1].split()
                if fields[0] == 'Z':
                    continue
                watch['require'](int(fields[1]) == self.inner and fields[3] == leader[3], 'undeclared subject process')
                subjects.add(pid)
            except (FileNotFoundError, ProcessLookupError):
                if not watch['vanished'](path):
                    raise
        watch['require'](len(subjects) <= 1, 'undeclared subject process')

    def identify(self):
        path = self.proc / str(self.helper)
        argv = (path / 'cmdline').read_bytes()
        exe = (path / 'exe').stat()
        if not argv or (path / 'cmdline').read_bytes() != argv:
            watch['require'](not children(self.helper, self.proc), 'helper child before exec')
            return False
        self.helper_argv, self.helper_exe = argv.split(b'\0')[:-1], exe
        return True

    def sample(self):
        if self.helper_argv is None and not self.identify():
            return
        now = time.monotonic()
        for child in children(self.helper, self.proc):
            kind = self.classify(child, now)
            self.seen.setdefault(kind, set()).add(child)
        if self.identities:
            watch['check_holders'](self.proc, self.identities, lambda: watch['accept']['under'](self.helper))


def supervise(command, keeps, stderr=subprocess.DEVNULL, interval=.02):
    manifest = launch['verified_manifest']()
    helper = launch['pinned'](Path(manifest['helper']), manifest['helper_sha256'])
    argv = [helper, '--net-mode', 'genera-tap', '--tap', 'tun0', '--vault-size', f"{inputs['VAULT_MIB']}m",
            *(arg for path in keeps for arg in ('--keep-ro', str(path))), '--', *map(str, command)]
    result = {'refusal': None}
    watch['subreaper']()
    scope = watch['JobScope'](Path('/proc'), os.getpid())
    scope.check(set)
    with tempfile.TemporaryFile() as out:
        proc = subprocess.Popen(argv, stdin=subprocess.DEVNULL, stdout=out, stderr=stderr)
        try:
            while True:
                try:
                    if 'observer' not in result:
                        result['observer'] = Observer(proc.pid, command)
                    result['observer'].sample()
                    members = scope.check(lambda: {proc.pid} | watch['accept']['under'](proc.pid))
                    result['observer'].check_subjects(members)
                    watch['require'](children(os.getpid()) <= {proc.pid}, 'adopted lease process')
                except (ValueError, OSError, KeyError) as exc:
                    if proc.poll() is not None and isinstance(exc, (FileNotFoundError, ProcessLookupError)):
                        break
                    result['refusal'] = str(exc) if isinstance(exc, ValueError) else type(exc).__name__
                    proc.send_signal(signal.SIGKILL)
                    break
                if proc.poll() is not None:
                    break
                time.sleep(interval)
        except BaseException:
            proc.kill()
            raise
        finally:
            proc.wait()
            if not watch['reap_children']():
                result['refusal'] = 'adopted lease process'
        try:
            scope.check(set)
        except watch['LeaseProcessError']:
            result['refusal'] = 'lease job teardown unverified'
        identities = getattr(result.get('observer'), 'identities', None)
        if not identities or watch['holders'](Path('/proc'), identities):
            result['refusal'] = result['refusal'] or 'namespace teardown unverified'
        result['status'] = proc.returncode
        size = os.fstat(out.fileno()).st_size
        result['out'] = os.pread(out.fileno(), min(size, REPORT_LIMIT + 1), 0)
    if result['refusal'] is None and size > REPORT_LIMIT:
        result['refusal'] = 'report length'
    return result


def release(result):
    if result['refusal'] is not None:
        return None
    try:
        line, = result['out'].splitlines()
        return evidence['validate'](json.loads(line))
    except (ValueError, TypeError):
        return None


CONTAINMENT = ('unaccounted lease job member', 'adopted lease process', 'outside lease tree', 'undeclared subject process',
               'lease job teardown unverified')


def published(result):
    report = release(result)
    if report is None and result['refusal'] in CONTAINMENT:
        return evidence['blank']()
    return report


def diagnosis(result):
    if result['refusal'] is not None:
        return 'observer refusal: ' + result['refusal']
    if not result['out'].strip():
        return f'no report: wrapper exit {result["status"]}'
    if release(result) is None:
        return f'invalid report: wrapper exit {result["status"]}'
    return None


def main(args):
    if (len(args) != 3 or not args[1].isascii() or evidence['plan'](args[1]) is None or not args[2].isascii() or
            not args[2].isdecimal() or len(args[2]) > 4 or not 0 < int(args[2]) <= 1440):
        return 64
    if launch['verified_manifest']()['live_launch'] is not True:
        return 64
    keep = Path(args[0])
    if keep != keep.resolve() or not keep.is_dir():
        return 64
    command = [sys.executable, '-IB', HERE / 'e2e-genera-private.py', '--mode', 'genera-tap', '--live', keep, *args[1:]]
    result = supervise(command, (HERE, HERE.parent / 'src', keep))
    report = release(result)
    if report is None:
        print('outer:', diagnosis(result), file=sys.stderr)
        contained = published(result)
        print(json.dumps(contained, separators=(',', ':')) if contained else '(:status :failed)')
        return 70
    print(json.dumps(report, separators=(',', ':')))
    return int(result['status'] != 0)


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
