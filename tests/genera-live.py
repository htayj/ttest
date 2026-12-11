from concurrent.futures import ThreadPoolExecutor
import contextlib
import ctypes
import gzip
import hashlib
import io
import json
import os
from pathlib import Path
import runpy
import shutil
import signal
import socket
import stat
import subprocess
import sys
import tarfile
import tempfile
import time
from unittest import TestCase
from unittest.mock import patch


HERE = Path(__file__).resolve()
S = HERE.parents[1]/'scripts'
live = runpy.run_path(str(S/'e2e-genera-live.py'))
outer = runpy.run_path(str(S/'e2e-genera-live-outer.py'))
inputs, watch, evidence, launch = (live[k] for k in ('inputs','watch','evidence','launch'))
INCLUDES = ['-I/nix/store/116jyy1j92hh36f1qpggp13f9cbhq0l9-libx11-1.8.14-dev/include',
            '-I/nix/store/vmk9saz7p9k5g94k6387qyfy4w1gl45c-xorgproto-2025.1/include']
SURROGATE = r'''#include <unistd.h>
#include <stdio.h>
#include <X11/Xlib.h>
#include <sys/ioctl.h>
#include <sys/socket.h>
#include <linux/sockios.h>
#include <sys/wait.h>
int main(void) {
#ifdef ORPHAN
  pid_t first = fork();
  if (first < 0) return 1;
  if (!first) {
    if (setsid() < 0 || fork()) _exit(0);
    int held = socket(AF_INET, SOCK_DGRAM, 0);
    sleep(30);
    _exit(held < 0);
  }
  if (waitpid(first, NULL, 0) != first) return 1;
#endif
  if (socket(AF_INET, SOCK_DGRAM, 0) < 0 || socket(AF_INET, SOCK_DGRAM, 0) < 0) return 1;
  if (!access("plant-unix-dgram", F_OK) && socket(AF_UNIX, SOCK_DGRAM, 0) < 0) return 1;
  if (!access("plant-inet-stream", F_OK) && socket(AF_INET, SOCK_STREAM, 0) < 0) return 1;
  if (!access("plant-vault-stdin", F_OK) && dup2(STDOUT_FILENO, STDIN_FILENO) < 0) return 1;
  Display *d = XOpenDisplay(NULL); if (!d) return 1;
  Window w = XCreateSimpleWindow(d, DefaultRootWindow(d), 2, 3, 320, 200, 0, 0, 0);
  XStoreName(d, w, "private marker VLM Debugger"); XMapWindow(d,w); XSync(d,False);
  fputs("private marker\n",stderr); sleep(2); ioctl(-1,SIOCSARP,NULL); sleep(60); return 2;
}
'''


def rejects(fn, *args):
    try:
        fn(*args)
    except (ValueError, KeyError, TypeError):
        return
    raise AssertionError('plant accepted')


def tar(mode, entries):
    raw = io.BytesIO()
    with tarfile.open(mode=mode, fileobj=raw) as archive:
        for name,data in entries.items():
            member = tarfile.TarInfo(name)
            member.size = len(data)
            archive.addfile(member, io.BytesIO(data))
    return raw.getvalue()


def staging(root, m, vlm):
    keep = root/'keep'
    keep.mkdir()
    digest = lambda b: hashlib.sha256(b).hexdigest()
    contents = {k:k.encode() for k in inputs['BASE']} | {'vlm': vlm}
    inner = tar('w', {'usr/opt/VLM200/lib/symbolics/'+inputs['BASE'][k]:contents[k] for k in ('world','debugger')})
    media = tar('w:bz2', {'og2/AXP/OSF/VLMBASE200':gzip.compress(inner)})
    (keep/'opengenera2.tar.bz2').write_bytes(media)
    (keep/'genera').write_bytes(contents['vlm'])
    objects = {'scripts/genera-computer-use.py': 'EXPECTED_BASE_SHA256 = '+repr({k:digest(v) for k,v in contents.items()}),
               'docs/genera/genera-computer-use-harness.md': f'| `opengenera2.tar.bz2` | fixture | 10 | `{digest(media)}` |'}
    for i,name in enumerate(inputs['HOOKS']):
        src = f'int fixture_{i}(void) {{ return 0; }}\n'
        objects['scripts/'+name] = src
        (keep/name).write_text(src)
    git = inputs['GIT']
    repo = keep/'museum.git'
    subprocess.run([git,'init','-q',repo],check=True)
    for name,text in objects.items():
        p = repo/name
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_text(text)
    def commit():
        subprocess.run([git,'-C',repo,'add','.'],check=True)
        subprocess.run([git,'-C',repo,'-c','user.name=fixture','-c','user.email=fixture@localhost','-c','maintenance.auto=false',
                        'commit','-qm','fixture'],check=True)
        return subprocess.check_output([git,'-C',repo,'rev-parse','HEAD'],text=True).strip()
    pin = commit()
    (repo/'scripts'/inputs['HOOKS'][0]).write_text('wrong revision')
    commit()
    repo.rename(root/'fixture')
    shutil.copytree(root/'fixture'/'.git',repo)
    def check(expected):
        with tempfile.TemporaryDirectory(dir=root) as work, patch.dict(inputs['object_bytes'].__globals__,Q4=pin):
            report = {}
            assert inputs['rung_zero'](keep,Path(work),report) == expected
            return report
    assert len(check(True)) == 6
    with tempfile.TemporaryDirectory(dir=root) as work:
        folder = Path(work)
        budget = inputs['VaultBudget'](folder)
        budget.used = (inputs['VAULT_MIB'] << 20) - 2 * os.statvfs(folder).f_frsize
        with TestCase().assertRaises(inputs['VaultSizeError']):
            inputs['extract'](keep/'opengenera2.tar.bz2', folder, budget)
        assert (folder/inputs['BASE']['world']).read_bytes() == contents['world']
        assert not (folder/inputs['BASE']['debugger']).exists()
    for name,key in [('opengenera2.tar.bz2','archive'),('genera','vlm'),*zip(inputs['HOOKS'],('ifconfig','xcompat'))]:
        path = keep/name
        data = path.read_bytes()
        path.write_bytes(data+b'x')
        assert not check(False)[key][0]
        path.write_bytes(data)
    build = root/'build'
    build.mkdir()
    src = m['live_shim_build_source']
    for name in ('e2e-arp-verify.c',src):
        shutil.copyfile(S/name,build/name)
    argv = m['shim_build']['argv'].copy()
    argv[-3] = src
    subprocess.run(argv,cwd=build,env=m['shim_build']['env'],check=True)
    shutil.copyfile(build/argv[-1],keep/argv[-1])
    launch['pinned'](keep/argv[-1],m['live_shim_sha256'])
    return keep, pin


def surrogate(root, m, variant=None, orphan=False):
    source = root/'fixture.c'
    if variant is None:
        source.write_text(SURROGATE)
    else:
        shutil.copyfile(HERE.with_name('genera-live-guest.c'), source)
    flags = [] if variant is None else [f'-DVARIANT={variant}', '-std=gnu11', '-O2', '-Wall', '-Wextra', '-Werror']
    flags += ['-DORPHAN'] if orphan else []
    subprocess.run([m['shim_build']['argv'][0], *flags, source, *INCLUDES, '-L'+live['X11'], '-lX11', '-o', root/'genera'],
                   check=True, env=dict(m['shim_build']['env'], TMPDIR=str(root)))
    return (root/'genera').read_bytes()


GUESTS = {'main': 16, 'fail': 8, 'early': 1, 'noreply': 2, 'flash': 4}
ACCEPTED = [0, 0, 1, 1, 0, 0, 0, 1, 1, 1, 1, 1, 1]


def guests(root, m, names):
    staged = []
    for name in names:
        folder = root/('guest-'+name)
        folder.mkdir()
        staged.extend(map(str, staging(folder, m, surrogate(folder, m, GUESTS[name]))))
    return staged


def drain_cases(root):
    net = root/'net'
    net.mkdir()
    head = 'sl local rem st tx_rx tr retr uid timeout inode\n'
    row = lambda inode: f'0: 0100000A:0017 0200000A:0401 06 0:0 0:0 0 1000 0 {inode} 1\n'
    for tcp, expected in [('', True), (row(0), False), (row(4242), False)]:
        (net/'tcp').write_text(head+tcp)
        (net/'tcp6').write_text(head)
        begin = time.monotonic()
        assert live['drained'](.6, net) is expected, tcp
        assert (time.monotonic()-begin >= .5) == (tcp == row(0)), tcp


class Exited:
    def __init__(self, pid, code, later=None):
        self.pid, self.returncode, self.later = pid, code, later

    def poll(self):
        return self.returncode

    def wait(self, timeout=None):
        if self.returncode is None:
            if self.later is None:
                raise subprocess.TimeoutExpired('subject', timeout)
            self.returncode = self.later
        return self.returncode


class Xdo:
    CalledProcessError, DEVNULL = subprocess.CalledProcessError, subprocess.DEVNULL

    def __init__(self, lists, gone):
        self.lists, self.gone = list(lists), gone

    def run(self, argv, **kwargs):
        return subprocess.CompletedProcess(argv, 0, b'\n'.join(self.lists.pop(0)), b'')

    def check_output(self, argv, **kwargs):
        wid = argv[-1]
        if wid == self.gone:
            raise subprocess.CalledProcessError(1, argv)
        if argv[0] == evidence['XRES']:
            return b'77'
        return b'Genera on marker' if argv[1] == 'getwindowname' else b'X=1\nY=2\nWIDTH=3\nHEIGHT=4\n'


def observer_races():
    gone = lambda pid: FileNotFoundError(2, 'gone', Path(f'/proc/{pid}/exe'))
    exited = live['exited']
    assert exited(gone(7), Exited(7, 0)) and exited(FileNotFoundError(2, 'gone', '/proc/7/fd/4'), Exited(7, 1))
    assert exited(gone(7), Exited(7, None, 0))
    assert not any(exited(e, p) for e, p in [(gone(7), Exited(7, None)), (gone(7), Exited(7, -9)), (gone(8), Exited(7, 0)),
                                             (gone(7), Exited(7, None, -9)), (gone(8), Exited(7, None, 0)),
                                             (ProcessLookupError(3, 'gone'), Exited(7, 0)), (ValueError('x'), Exited(7, 0)),
                                             (FileNotFoundError(2, 'gone', '/proc/77/exe'), Exited(7, 0))])
    windows = evidence['windows']
    with patch.dict(windows.__globals__, subprocess=Xdo([[b'1', b'2'], [b'1']], b'2')):
        assert windows({}, 77) == {1: ['main', 1, 2, 3, 4]}
    with patch.dict(windows.__globals__, subprocess=Xdo([[b'1', b'2'], [b'1', b'2']], b'2')):
        try:
            windows({}, 77)
        except subprocess.CalledProcessError:
            pass
        else:
            raise AssertionError('listed window failure accepted')
    listener_races()


def listener_races():
    listening = '0: 0100000A:005F 00000000:0000 0A 0:0 0:0 0 1000 0 4242 1'.split()
    responder = '0: 00000000:0025 00000000:0000 07 0:0 0:0 0 1000 0 37 1'.split()
    def sample(tcp, owned, optional=False):
        reads = iter(tcp)
        def rows(net, family):
            if family == 'tcp':
                return next(reads)
            return [responder] if family == 'udp' else []
        inodes = lambda path: {37} if path.name == '5' else owned
        with patch.dict(watch['r2'].__globals__, rows=rows, sock_inodes=inodes, process_set=lambda *_: None):
            watch['r2'](0, {1, 5, 9}, 5, 9, 95, optional_gateway=optional)
    sample([[listening]]*2, {4242})
    sample([[listening], [], [], []], set(), True)
    sample([[], [listening], [listening], [listening]], {4242})
    for tcp, owned in (([[listening]]*2, set()), ([[listening], [], [listening], [], [listening], []], {4242})):
        rejects(sample, tcp, owned, True)
    rejects(sample, [[], [], []], set())


def schemas():
    observer_races()
    r = evidence['blank']()
    ev = evidence['validate']
    def release(report):
        return outer['release']({'refusal': None, 'out': json.dumps(report).encode()+b'\n'})
    def invalid(report, reason='invalid live report'):
        with TestCase().assertRaisesRegex(ValueError, '^'+reason+'$'):
            ev(report)
        assert release(report) is None

    ladder = live['ladder']['ladder']()
    reader = ladder['reader']
    clean = dict(children_gone=True, r1=True)
    main = dict(r, outcome='main-window', teardown=clean, ladders={'telnet': dict(ladder, finished=True)},
                rung0={key: [True, 1] for key in ('archive','world','debugger','vlm','ifconfig','xcompat')},
                imports=dict(ioctl=True, system=False, lookup=False), windows=[['main',0,0,1,1]],
                wire=dict(r['wire'], shapes=[ACCEPTED], time=[[1,0,1024,0,1,0]]))
    for good in (r, main):
        assert ev(good) == release(good) == good
    for outcome in ('lease-expired', 'harness-typing', 'harness-vault-size'):
        invalid(dict(r, outcome=outcome))
        ev(dict(r, outcome=outcome, teardown=clean))
    invalid(dict(r, marker='private'))
    for field,plant in [('outcome','marker'),('messages',{'unknown':'marker'}),('rung0',{'world':[True,'marker']}),
                        ('rung0',{'marker':[True,0]}),('windows',[['title',0,0,1,1]]),('windows',main['windows']*129),
                        ('timings_ms',{'start':'marker'}),('teardown',{'r1':True,'children_gone':'marker'}),
                        ('imports',{'ioctl':True,'system':'marker','lookup':False}),('ladders',{'marker':ladder})]:
        invalid(dict(r,**{field:plant}))
    for change in [dict(transcript='marker'), dict(finished=0), dict(options=['marker']), dict(options=['ECHO']*2),
                   dict(changed=[0]), dict(reader=dict(reader, marker='private')), dict(reader=dict(reader, cells=65)),
                   dict(reader=dict(reader, window=1)), dict(complete=True), dict(echo=True),
                   dict(reader=dict(reader, registered=True, cells=64)), dict(reader=dict(reader, registered=True, window=True)),
                   dict(reader=dict(reader, match=True), complete=True, accepted=True),
                   dict(reader=dict(reader, match=True, registered=True, window=True, cells=64))]:
        invalid(dict(r, ladders={'telnet': ladder | change}))
    for change in [dict(permission_denials=[False]*4), dict(shapes=[[False]*13]), dict(time=[[True,0,0,0,0,0]]),
                   dict(time=[[1,0,0,0,0,0]]*(evidence['codec']['LIMIT']+1))]:
        invalid(dict(r, wire=r['wire'] | change))
    invalid(dict(r, wire=dict(r['wire'], shapes=[[0]*12+[1]])), 'unsupported ARP success')
    invalid(dict(main, ladders={'telnet': ladder}))
    invalid(dict(main, windows=[]))
    invalid(dict(r, outcome='arp-refusal', teardown=clean))
    assert [evidence['classify'](s) for s in (b'Unable to establish ARP mappings', b'Operation not permitted',
            b'Cannot open display',b'loading world',b'marker')] == list(evidence['MESSAGES'])
    plan = evidence['plan']
    assert [plan(p) for p in ('boot', 'telnet', 'telnet+supdup', 'supdup+mg3')] == [(), ('telnet',), ('telnet', 'supdup'), ('supdup', 'mg3')]
    assert not any(plan(p) is not None for p in ('', 'boot+telnet', 'telnet+telnet', 'telnet+', 'kermit', 'TELNET'))
    assert evidence['window_class'](b'Genera on marker VLM debugger') == 'debugger'
    assert evidence['window_class'](b'Genera on marker') == 'main'
    f = watch['fd_class']
    not_datagram = lambda number, inode: False
    for target in ('/proc/999/root/etc/passwd','/dev/uinput','/etc/passwd'):
        rejects(f,4,target,'mnt_id:\t12',stat.S_IFREG,Path('/dev/shm/mg'),12,set(),not_datagram)
    rejects(f,4,'/dev/shm/mg/file','mnt_id:\t13',stat.S_IFREG,Path('/dev/shm/mg'),12,set(),not_datagram)
    rejects(f,4,'socket:[123]','',stat.S_IFSOCK,Path('/dev/shm/mg'),12,{124},not_datagram)


def status(name, parent, state='S (sleeping)', tracer=0, eff='0000000000000000', inh='0000000800000000'):
    return (f'Name:\t{name}\nState:\t{state}\nPPid:\t{parent}\nTracerPid:\t{tracer}\nUid:\t1000\t1000\t1000\t1000\n'
            f'Gid:\t100\t100\t100\t100\nGroups:\t100 \nCapInh:\t{inh}\nCapPrm:\t0000000000000000\n'
            f'CapEff:\t{eff}\nCapBnd:\t000001ffffffffff\nCapAmb:\t0000000000000000\nNoNewPrivs:\t0\n')


def process(proc, pid, name, parent, argv, exe=None, kids=(), **fields):
    path = proc/str(pid)
    shutil.rmtree(path, ignore_errors=True)
    (path/'task'/str(pid)).mkdir(parents=True)
    (path/'status').write_text(status(name, parent, **fields))
    (path/'cmdline').write_bytes(b''.join(os.fsencode(a)+b'\0' for a in argv))
    (path/'task'/str(pid)/'children').write_text(' '.join(map(str, kids)))
    if exe:
        (path/'exe').symlink_to(exe)
    return path


def attribution(root):
    py = root/'dispatch-python'
    py.write_bytes(b'dispatch python')
    with patch.dict(watch['outer_verifier'].__globals__, DISPATCH_PYTHON=str(py)), \
         patch.dict(outer['watch'], DISPATCH_PYTHON=str(py)):
        attributed(root, str(py))


def attributed(root, py):
    proc = root/'proc'
    script = watch['DISPATCH_SCRIPT']
    helper_exe, inner_exe, other = root/'helper-exe', Path(sys.executable).resolve(), root/'other-exe'
    helper_exe.write_bytes(b'helper')
    other.write_bytes(b'other')
    process(proc, 10, 'ttest-e2e-netns', 5, ['ttest-e2e-netns', '--net-mode', 'genera-tap'], helper_exe, (11, 12))
    verifier = [py, '-I', script, '--verify-netns', '11']
    ok = lambda: watch['outer_verifier'](12, 10, 11, proc)
    process(proc, 12, 'python3', 10, verifier)
    assert ok()
    for plant in [dict(argv=[py, '-I', script, '--verify-netns', '13']), dict(name='python3.14'), dict(parent=9),
                  dict(eff='0000000000001000'), dict(inh='0000000000000000'), dict(tracer=7), dict(argv=verifier, state='Z (zombie)')]:
        process(proc, 12, plant.pop('name', 'python3'), plant.pop('parent', 10), plant.pop('argv', verifier), **plant)
        assert not ok(), plant
    process(proc, 10, 'ttest-e2e-netns', 5, ['ttest-e2e-netns', '--net-mode', 'genera-tap'], helper_exe, (11, 12),
            eff='0000000000001000')
    process(proc, 12, 'python3', 10, verifier, eff='0000000000001000')
    assert not ok()
    process(proc, 10, 'ttest-e2e-netns', 5, ['ttest-e2e-netns', '--net-mode', 'genera-tap'], helper_exe, (11, 12))
    process(proc, 12, 'ttest-e2e-netns', 10, ['ttest-e2e-netns', '--net-mode', 'genera-tap'])
    assert ok()
    process(proc, 12, 'python3', 10, [], state='Z (zombie)')
    assert ok()
    process(proc, 12, 'python3', 10, [])
    assert ok()
    process(proc, 12, 'sh', 10, [])
    assert not ok()
    process(proc, 11, 'python3', 10, verifier)
    assert not watch['outer_verifier'](11, 10, 11, proc)

    tool, interp = root/'tool', root/'interp'
    tool.write_bytes(b'tool')
    interp.write_bytes(b'interp')
    process(proc, 20, 'driver', 10, ['driver'], inner_exe)
    clones, scripts = {}, [(os.stat(interp), lambda w: w[1:2] == [b'wrapper'])]
    check = lambda pid, now=0: watch['staged'](pid, [os.stat(tool)], scripts, clones, now, proc)
    for exe, argv, expected in [(tool, ['tool', 'x'], True), (other, ['tool'], False), (interp, ['sh', 'wrapper', 'a'], True),
                                (interp, ['sh', 'other'], False), (inner_exe, ['driver'], True), (inner_exe, ['driver', 'x'], False)]:
        process(proc, 21, 'child', 20, argv, exe)
        clones.clear()
        assert check(21) is expected, (exe, argv)
    process(proc, 21, 'child', 20, ['driver'], inner_exe)
    assert check(21, 0) and not check(21, 5)
    process(proc, 21, 'child', 20, ['tool'], None, state='Z (zombie)')
    assert check(21)
    for exe, expected in [(tool, True), (interp, True), (other, False)]:
        process(proc, 21, 'child', 20, [], exe)
        clones.clear()
        assert check(21, 0) is expected and not check(21, 5), exe
    process(proc, 21, 'child', 20, ['tool'], None)
    assert not check(21)

    own = root/'own'
    (own/'ns').mkdir(parents=True)
    for kind in ('net', 'user', 'mnt'):
        (root/f'outer-{kind}').write_bytes(kind.encode())
        (root/f'inner-{kind}').write_bytes(b'inner '+kind.encode())
        (own/'ns'/kind).symlink_to(root/f'outer-{kind}')
    (own/'net').mkdir()
    (own/'net/dev').symlink_to(root/'outer-net')
    def namespaces(pid, inside):
        (proc/str(pid)/'net').mkdir()
        (proc/str(pid)/'net/dev').symlink_to(root/('inner-net' if inside else 'outer-net'))
        for kind in ('net', 'user', 'mnt'):
            (proc/str(pid)/'ns').mkdir(exist_ok=True)
            (proc/str(pid)/'ns'/kind).symlink_to(root/(f'inner-{kind}' if inside else f'outer-{kind}'))
    command = [sys.executable, '-IB', 'driver']
    process(proc, 10, 'ttest-e2e-netns', 5, [], helper_exe)
    process(proc, 11, 'python3', 10, [py, '-I', script, '--check'], py)
    namespaces(11, False)
    seen = outer['Observer'](10, command, proc, own)
    seen.sample()
    assert not seen.seen and seen.helper_argv is None
    process(proc, 10, 'ttest-e2e-netns', 5, [], helper_exe, (11,))
    rejects(seen.sample)
    process(proc, 10, 'ttest-e2e-netns', 5, ['ttest-e2e-netns', '--net-mode', 'genera-tap'], helper_exe, (11,))
    seen.sample()
    assert seen.seen == {'check': {11}} and seen.classify(11, 0) == 'check'
    process(proc, 11, 'ttest-e2e-netns', 10, ['ttest-e2e-netns', '--net-mode', 'genera-tap'], helper_exe)
    assert seen.classify(11, 0) == 'clone'
    rejects(seen.classify, 11, 11)
    for exe in (helper_exe, py):
        process(proc, 15, 'python3', 10, [], exe)
        assert seen.classify(15, 0) == 'clone'
        rejects(seen.classify, 15, 11)
    process(proc, 15, 'python3', 10, [], other)
    rejects(seen.classify, 15, 0)
    shutil.rmtree(proc/'15')
    process(proc, 11, 'python3', 10, command, sys.executable)
    namespaces(11, True)
    assert seen.classify(11, 0) == 'inner' and seen.inner == 11
    (proc/'10'/'task'/'10'/'children').write_text('11')
    with patch.dict(outer['watch']['accept'], under=lambda helper: {11}):
        seen.sample()
        for name in ('ns/net', 'ns/mnt', 'net/dev'):
            holder = process(proc, 25, 'worker', 5, ['worker'], other)
            (holder/name).parent.mkdir()
            (holder/name).symlink_to(proc/'11'/name)
            rejects(seen.sample)
            with (patch.dict(watch['r2'].__globals__, rows=lambda *_: []),
                  patch.dict(watch['accept'], under=lambda helper: {11})):
                (proc/'self').symlink_to(proc/'11')
                with TestCase().assertRaisesRegex(ValueError, '^outside lease tree$'):
                    watch['r2'](10, {11}, proc=proc)
                (proc/'self').unlink()
            shutil.rmtree(holder)
    group = b'0::/user.slice/agentjobs.slice/run-fixture.scope\n'
    for pid in (10, 11):
        (proc/str(pid)/'cgroup').write_bytes(group)
    holder = process(proc, 25, 'worker', 1, ['worker'], other)
    (holder/'cgroup').write_bytes(group)
    with (patch.dict(watch['accept'], under=lambda helper: {11}),
          TestCase().assertRaisesRegex(ValueError, '^unaccounted lease job member$')):
        (proc/'self').symlink_to(proc/'11')
        watch['r2'](10, {11}, proc=proc)
    (proc/'self').unlink()
    namespaces(25, True)
    (holder/'ns/mnt').unlink()
    (holder/'ns/mnt').write_bytes(b'sealed')
    (holder/'fd').mkdir()
    (holder/'fd/4').symlink_to('socket:[8123]')
    (proc/'11/stat').write_text('11 (driver) S 10 5 5')
    (holder/'stat').write_text('25 (subject) S 11 5 5')
    seen.check_subjects({11,25})
    (holder/'stat').write_text('25 (subject) S 11 25 25')
    with TestCase().assertRaisesRegex(ValueError, '^undeclared subject process$'):
        seen.check_subjects({11,25})
    shutil.rmtree(holder)
    good = lambda: (process(proc, 12, 'python3', 10, verifier, py), namespaces(12, False))
    good()
    assert seen.classify(12, 0) == 'verifier'
    for plant in ('exe', 'net', 'child', 'argv', 'inner', 'parent'):
        good()
        if plant == 'exe':
            (proc/'12'/'exe').unlink()
            (proc/'12'/'exe').symlink_to(other)
        elif plant == 'net':
            (proc/'12'/'ns'/'net').unlink()
            (proc/'12'/'ns'/'net').symlink_to(root/'inner-net')
        elif plant == 'child':
            (proc/'12'/'task'/'12'/'children').write_text('13')
        elif plant == 'argv':
            (proc/'12'/'cmdline').write_bytes(b'\0'.join(os.fsencode(a) for a in [py, '-I', script, '--check'])+b'\0')
        elif plant == 'inner':
            (proc/'12'/'cmdline').write_bytes(b'\0'.join(os.fsencode(a) for a in verifier[:-1]+['14'])+b'\0')
        else:
            (proc/'12'/'status').write_text(status('python3', 9))
        rejects(seen.classify, 12, 0)
    process(proc, 12, 'python3', 10, command, sys.executable)
    namespaces(12, True)
    rejects(seen.classify, 12, 0)
    assert outer['release']({'refusal': 'x', 'out': b''}) is None
    blank = json.dumps(evidence['blank']()).encode()
    assert outer['release']({'refusal': None, 'out': blank+b'\n'}) == evidence['blank']()
    marked = blank.replace(b'"windows": []', b'"windows": [["marker", 0, 0, 1, 1]]')
    assert marked != blank and outer['release']({'refusal': None, 'out': marked+b'\n'}) is None
    assert outer['release']({'refusal': None, 'out': blank+b'\n'+blank+b'\n'}) is None
    diagnosed = lambda refusal, out, status=0: outer['diagnosis']({'refusal': refusal, 'out': out, 'status': status})
    assert diagnosed(None, blank+b'\n') is None
    assert diagnosed('helper clone persisted', blank+b'\n') == 'observer refusal: helper clone persisted'
    assert diagnosed(None, b'', 1) == diagnosed(None, b'\n', 1) == 'no report: wrapper exit 1'
    assert diagnosed(None, marked+b'\n', 1) == 'invalid report: wrapper exit 1'
    assert diagnosed(None, blank+b'\n'+blank+b'\n') == 'invalid report: wrapper exit 0'


def dial_cases(work):
    i4 = runpy.run_path(str(HERE.with_name('genera-i4.py')))
    ladder = live['load']('live-ladder')
    def acquire(mode):
        session = ladder['Session'](work,os.environ.copy(),{os.getpid()},None,lambda _: None,time.monotonic()+30,'mg3')
        result = ladder['ladder']()
        try:
            if mode is None:
                ladder['acquire'](session,result,0,0)
                return result
            with i4['Guest'](23, None) as guest, ThreadPoolExecutor(1) as pool:
                future = pool.submit(ladder['acquire'], session, result, 0, 0)
                guest.accept()
                i4['server_transcript'](guest, mode)
                guest.close_peer()
                future.result()
                return result
        finally:
            session.close()
    report = evidence['blank']()
    for mode, accepted, complete, echo in [(None, False, False, False), ('echo', True, True, True),
                                           ('login', True, True, False), ('incomplete', True, False, False)]:
        result = acquire(mode)
        assert (result['accepted'], result['complete'], result['echo']) == (accepted, complete, echo), (mode, result)
        assert result['options'] == (['TERMINAL-TYPE', 'SGA', 'OTHER', 'ECHO'] if accepted else [])
        report['ladders']['mg3'] = result
        evidence['validate'](report)
    rejects(ladder['negotiation'],'marker\nCOMPLETE\n')
    assert ladder['negotiation']('TERMINAL-TYPE\nINCOMPLETE\n') == (['TERMINAL-TYPE'],False)


def attempt(keep, pin, m, plan='boot', seconds=60, observe=None, **plants):
    verify = runpy.run_path(str(S/'e2e-genera-gate.py'))['verify']
    text = io.StringIO()
    with (patch.dict(launch, verified_manifest=lambda: dict(m, live_launch=True)),
          patch.dict(inputs['object_bytes'].__globals__, Q4=pin), patch.dict(inputs, **plants),
          patch.dict(watch, observe or {}), contextlib.redirect_stdout(text)):
        status = live['run'](Path('/dev/shm'), Path(keep), verify, plan, seconds)
    report = json.loads(text.getvalue())
    assert evidence['validate'](report) == report and 'marker' not in text.getvalue()
    return status, report


def rung_one(staged, m):
    keeps = dict(zip(('main', 'early', 'noreply', 'flash'), zip(staged[::2], staged[1::2])))
    status, r = attempt(*keeps['main'], m, 'boot', 120)
    assert status == 0 and r['outcome'] == 'main-window' and r['ladders'] == {}, r
    assert r['wire']['shapes'] == [ACCEPTED] and r['wire']['permission_denials'] == [0]*4
    assert len(r['wire']['time']) == 1 and r['wire']['time'][0][:5] == [1, 0, 1024, 0, 1], r['wire']
    t = r['timings_ms']
    assert t['spawn'] <= t['first_reply'] and t['first_reply'] + 1000 <= t['main'] <= t['stop'] <= t['end'], t
    assert r['windows'] == [['main', 0, 0, 1200, 900]] and r['messages']['unknown'] == 1
    assert r['teardown'] == {'children_gone': True, 'r1': True}
    original, first = watch['r3'], []
    def late(pid, *args):
        first.append(time.monotonic())
        if first[-1] - first[0] > 6.5:
            assert watch['vanished'](Path('/proc')/str(pid), 6)
        return original(pid, *args)
    session = live['ladder']['Session']
    original_call = session.call
    for outcome in ('lease-expired', 'harness-typing'):
        def interrupt(self, role, *args):
            if role != 'typing':
                return original_call(self, role, *args)
            if outcome == 'lease-expired':
                self.deadline = 0
                self.sample()
            return original_call(self, role, *args[:-1], 'invalid-program')
        with patch.object(session, 'call', interrupt):
            status, partial = attempt(*keeps['main'], m, 'mg3+telnet+supdup')
        assert status == 1 and partial['outcome'] == outcome and 'main' in partial['timings_ms'], partial
        assert list(partial['ladders']) == ['mg3', 'telnet'] and partial['ladders']['mg3']['finished']
        assert not partial['ladders']['telnet']['finished'] and all(partial['teardown'].values())
    for name, reply, seen in (('early', True, True), ('noreply', False, True), ('flash', True, True)):
        status, r = attempt(*keeps[name], m, 'boot', 120, {'r3': late} if name == 'noreply' else None)
        assert status == 1 and r['outcome'] == 'subject-exit' and 'main' not in r['timings_ms'], (name, r)
        assert ('first_reply' in r['timings_ms']) == reply and r['wire']['time'][-1][4] == int(reply), (name, r)
        assert (['main', 0, 0, 1200, 900] in r['windows']) == seen and all(r['teardown'].values()), (name, r)
    print('rung 1: main window after reply held; early, no-reply and flash windows refused')


def released(keep, pin, m, plan, seconds):
    root = Path(keep).parent/'observer-fixture'
    scripts, src = root/'scripts', root/'src'
    scripts.mkdir(parents=True)
    src.mkdir()
    for name in (*m['sources'], 'e2e-dispatch.py'):
        shutil.copyfile(S/name, scripts/name)
    for name in m['peer_sources']:
        shutil.copyfile(S.parent/'src'/name, src/name)
    source = scripts/'e2e-genera-live-inputs.py'
    text = source.read_text()
    assert text.count(inputs['Q4']) == 1
    source.write_text(text.replace(inputs['Q4'], pin))
    pins = m['sources'] | {source.name: hashlib.sha256(source.read_bytes()).hexdigest()}
    (scripts/'e2e-genera-launch.json').write_text(json.dumps(dict(m, sources=pins, live_launch=True)))
    proc = subprocess.run([sys.executable, '-IB', scripts/'e2e-genera-live-outer.py', keep, plan, str(seconds)],
                          stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    assert proc.returncode in (0, 1) and not proc.stderr, (proc.returncode, proc.stderr[-200:])
    line, = proc.stdout.splitlines()
    report = evidence['validate'](json.loads(line))
    assert outer['release']({'out': proc.stdout + b'marker\n', 'refusal': None}) is None
    assert outer['release']({'out': proc.stdout, 'refusal': 'planted'}) is None
    assert b'marker' not in line and report['wire']['shapes'] == [ACCEPTED]
    assert report['wire']['time'][0][:5] == [1, 0, 1024, 0, 1]
    times = report['timings_ms']
    assert times['spawn'] <= times['first_reply'] <= times['main'] - 1000 and times['main'] <= times['stop'] <= times['end']
    return proc.returncode, report


def ladder_runs(staged, m, run=attempt):
    keeps = dict(zip(('main', 'fail'), zip(staged[::2], staged[1::2])))
    typing = runpy.run_path(str(S/'e2e-genera-typing.py'))
    steps = lambda proto, names: sum(len(typing['program'](n, proto)) for n in names)
    early, late = ('inspect', 'create', 'service', 'second'), ('inspect', 'create', 'service', 'second', 'address')
    blank = live['load']('live-ladder')['ladder']()['reader']
    status, r = run(*keeps['main'], m, 'telnet+supdup', 600)
    assert status == 0 and r['outcome'] == 'main-window' and list(r['ladders']) == ['telnet', 'supdup'], r
    for proto, options in (('telnet', ['TERMINAL-TYPE']), ('supdup', ['PARAMETERS'])):
        ladder = r['ladders'][proto]
        assert ladder['accepted'] and ladder['complete'] and ladder['options'] == options and not ladder['echo'], ladder
        assert ladder['reader'] == {'window': True, 'registered': True, 'match': True, 'cells': 64}, ladder
        assert len(ladder['changed']) == steps(proto, early if proto == 'telnet' else early[2:]) and all(ladder['changed']), ladder
    assert all(r['teardown'].values())
    status, r = run(*keeps['fail'], m, 'telnet+supdup', 600)
    assert status == 0 and r['outcome'] == 'main-window', r
    telnet, supdup = r['ladders']['telnet'], r['ladders']['supdup']
    assert telnet['accepted'] and not telnet['complete'] and telnet['options'] == ['TERMINAL-TYPE'], telnet
    assert telnet['reader'] == blank and len(telnet['changed']) == steps('telnet', late), telnet
    assert supdup['accepted'] and supdup['complete'] and supdup['options'] == ['PARAMETERS'], supdup
    assert supdup['reader'] == {'window': True, 'registered': True, 'match': False, 'cells': 64}, supdup
    assert len(supdup['changed']) == steps('supdup', late[2:]) and all(r['teardown'].values())
    print('forward ladders: TELNET and SUPDUP complete and read; incomplete TELNET and misread SUPDUP refused')


def assert_subreaper():
    enabled = ctypes.c_int()
    PR_GET_CHILD_SUBREAPER = 37
    assert ctypes.CDLL(None).prctl(PR_GET_CHILD_SUBREAPER, ctypes.byref(enabled), 0, 0, 0) == 0 and enabled.value == 1


class TreeOnly:
    def __init__(self, proc, anchor):
        self.control = set()

    def member(self, pid):
        return True

    def check(self, allowed):
        return set(allowed())


@contextlib.contextmanager
def tree_only(module):
    PR_SET_CHILD_SUBREAPER, PR_GET_CHILD_SUBREAPER = 36, 37
    libc, enabled = ctypes.CDLL(None), ctypes.c_int()
    plant = dict(subreaper=lambda: None, check_holders=lambda *args: None, holders=lambda *args: set(), JobScope=TreeOnly)
    assert libc.prctl(PR_GET_CHILD_SUBREAPER, ctypes.byref(enabled), 0, 0, 0) == 0
    assert libc.prctl(PR_SET_CHILD_SUBREAPER, 0, 0, 0, 0) == 0
    try:
        with patch.dict(module, plant), patch.dict(module['r2'].__globals__, plant):
            yield
    finally:
        assert libc.prctl(PR_SET_CHILD_SUBREAPER, enabled.value, 0, 0, 0) == 0


@contextlib.contextmanager
def observer_tree_only():
    with tree_only(outer['watch']), patch.object(outer['Observer'], 'check_subjects', lambda self, members: None):
        yield


def caught(check):
    try:
        check()
    except watch['LeaseProcessError']:
        return True
    except ValueError:
        return False
    return False


def escaped(identities, tree=lambda: set(), holders=watch['holders']):
    return holders(Path('/proc'), identities) - tree() - {os.getpid()}


def orphaned(keep, m):
    binary = Path(os.environ['TMPDIR'])/'orphan'
    binary.unlink(missing_ok=True)
    shutil.copyfile(keep/'genera', binary)
    binary.chmod(0o500)
    identities, helper = watch['namespaces'](Path('/proc/self')), os.getppid()
    tree = lambda: watch['accept']['under'](helper)
    assert not escaped(identities, tree)
    rd, wr = os.pipe()
    try:
        subject = subprocess.Popen([sys.executable, '-IB', S/'e2e-genera-live-root.py', str(wr), m['loader'], '--library-path',
                                    live['X11'], binary], pass_fds=(wr,), stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL,
                                   stderr=subprocess.DEVNULL, env={'PATH': '/run/current-system/sw/bin'})
    finally:
        os.close(wr)
    try:
        assert os.read(rd, 7) == b'sealed\n'
    finally:
        os.close(rd)
    assert subject.wait(timeout=10) == 1
    deadline = time.monotonic() + 5
    while not (found := escaped(identities, tree)):
        assert time.monotonic() < deadline, 'orphan not observed'
        time.sleep(.02)
    orphan, = found
    fields = (Path('/proc')/str(orphan)/'stat').read_text().rsplit(')', 1)[1].split()
    assert int(fields[1]) not in tree() | {os.getpid()} and fields[2] == fields[3] != str(os.getsid(0)), fields
    assert any(os.readlink(fd).startswith('socket:[') for fd in (Path('/proc')/str(orphan)/'fd').iterdir())
    return orphan


def layers(helper):
    pids = {os.getpid()}
    member = lambda: watch['process_set'](helper, pids, None, Path('/proc'))
    found = {'r2': caught(lambda: watch['r2'](helper, pids)),
             'r3': caught(lambda: watch['r3'](os.getpid(), 0, Path('/dev/shm'), [Path(sys.executable)], member)),
             'quiescent': not live['quiescent'](helper, .3),
             'teardown': caught(lambda: watch['JobScope'](Path('/proc'), helper).check(lambda: pids))}
    try:
        runpy.run_path(str(S/'e2e-genera-gate.py'))['verify']()
    except ValueError as error:
        found['verify'] = str(error) == 'foreign process view'
    else:
        found['verify'] = False
    found['evicted'] = watch['evict'](pids)
    assert all(found.values()), found
    return found


def inside_orphan(keep, pin, stage):
    m = launch['verified_manifest']()
    assert not m['live_launch'] and os.environ['TTEST_VAULT'] == '/dev/shm'
    identities, helper = watch['namespaces'](Path('/proc/self')), os.getppid()
    with tempfile.TemporaryDirectory(dir='/dev/shm') as tmp:
        os.environ.update(HOME=tmp, TMPDIR=tmp, GIT_CONFIG_NOSYSTEM='1')
        if stage == 'layers':
            real = watch['evict']
            with tree_only(watch):
                orphan = orphaned(keep, m)
                try:
                    layers(helper)
                except AssertionError:
                    pass
                else:
                    raise AssertionError('tree-only accounting caught the orphan')
            assert real({os.getpid()}) and not escaped(identities)
            orphan = orphaned(keep, m)
            layers(helper)
            assert watch['vanished'](Path('/proc')/str(orphan), 0) and not escaped(identities)
            with patch.dict(watch, subreaper=lambda: None):
                status, report = attempt(keep, pin, m)
            assert status == 1 and report['outcome'] == 'containment' and not report['teardown']['children_gone'], report
            assert not escaped(identities)
        plant = tree_only(watch) if stage in ('outer', 'tree') else contextlib.nullcontext()
        with plant:
            status, report = attempt(keep, pin, m)
        if stage not in ('outer', 'tree'):
            assert status == 1 and report['outcome'] == 'containment', report
            assert not escaped(identities)
        print(json.dumps(report, separators=(',', ':')))
    return status


def orphan_regression(root, m):
    folder = root/'orphan'
    folder.mkdir()
    keep, pin = staging(folder, m, surrogate(folder, m, orphan=True))
    def lease(stage, plant):
        command = [sys.executable, '-IB', HERE, 'inside', 'orphan', keep, pin, stage]
        with plant:
            result = outer['supervise'](command, (S, S.parent/'src', HERE.parent, keep),
                                        stderr=subprocess.DEVNULL if stage == 'tree' else None)
        assert_subreaper()
        return result
    def contained(result, refused=None):
        report = outer['published'](result)
        assert report is not None and report['outcome'] == 'containment' and result['status'] != 0, (result, report)
        assert refused is None or (result['refusal'] in outer['CONTAINMENT']) is refused, result['refusal']
        watch['JobScope'](Path('/proc'), os.getpid()).check(set)
        return report
    result = lease('run', contextlib.nullcontext())
    contained(result)
    print('orphan, production lease: report says containment; outer refusal:', result['refusal'])
    result = lease('outer', contextlib.nullcontext())
    contained(result, True)
    print('orphan, tree-only driver: outer observer refused with', result['refusal'])
    result = lease('layers', observer_tree_only())
    contained(result, False)
    print('orphan, tree-only observer: R2, R3, quiescence, teardown census, eviction and driver report caught it')
    result = lease('tree', observer_tree_only())
    identities = result['observer'].identities
    try:
        contained(result, False)
    except AssertionError:
        pass
    else:
        raise AssertionError('tree-only accounting reported containment')
    report = outer['published'](result)
    stray = watch['holders'](Path('/proc'), identities)
    assert result['refusal'] is None and (report is None or report['outcome'] != 'containment') and len(stray) == 1
    pid, = stray
    os.kill(pid, signal.SIGKILL)
    assert watch['vanished'](Path('/proc')/str(pid), 2)
    print('orphan, tree-only plant: no containment report (released', report and report['outcome'], '), inner status',
          result['status'], 'with the orphan outside the lease tree; plant killed')


def lease_run(keep, pin, m):
    verify = runpy.run_path(str(S/'e2e-genera-gate.py'))['verify']
    vault = Path('/dev/shm')
    assert live['run'](vault, keep, verify, 'boot', 60) == 64
    with patch.dict(launch, verified_manifest=lambda: dict(m, live_launch=True)):
        with (socket.socket() as extra, contextlib.redirect_stdout(io.StringIO()) as out,
              patch.dict(inputs) as entry):
            started = []
            entry['rung_zero'] = lambda *args: started.append(True)
            extra.bind(('127.0.0.1', 0))
            extra.listen(1)
            try:
                live['run'](vault, keep, verify, 'boot', 60)
            except ValueError as error:
                assert str(error) == 'unexpected socket'
            else:
                raise AssertionError('entry listener accepted')
            assert not started and not out.getvalue()
        assert live['run'](vault, keep, verify, 'telnet+telnet', 60) == 64
    attempt = lambda **plants: globals()['attempt'](keep, pin, m, **plants)
    with patch.dict(inputs['rung_zero'].__globals__, expectations=lambda *args: int('invalid table')):
        status, report = attempt()
        assert status == 1 and report['outcome'] == 'harness-reference' and not report['rung0'], report
    with patch.dict(inputs['VaultBudget'].reserve.__globals__, VAULT_MIB=0):
        status, report = attempt()
    assert status == 1 and report['outcome'] == 'harness-vault-size' and list(report['rung0']) == ['archive']
    assert 'stage' not in report['timings_ms'] and all(report['teardown'].values())
    for outcome in ('arp-refusal', 'subject-exit'):
        children = []
        def stopped(work, manifest, report, *args):
            assert_subreaper()
            children.append(subprocess.Popen([sys.executable, '-Ic', 'import time; time.sleep(30)']))
            report['outcome'] = outcome
        with patch.dict(live['run'].__globals__, boot=stopped):
            status, report = attempt()
        assert status == 1 and report['outcome'] == 'containment' and all(report['teardown'].values())
        assert not (Path('/proc')/str(children[0].pid)).exists()
        children[0].wait()
    status, report = attempt(seconds=.001)
    assert status == 1 and report['outcome'] == 'lease-expired' and 'spawn' not in report['timings_ms'], report
    status, report = attempt()
    assert status == 1 and report['outcome'] == 'arp-refusal', report
    assert report['teardown'] == {'children_gone': True, 'r1': True}
    assert len(report['rung0']) == 6 and all(v[0] for v in report['rung0'].values())
    assert report['imports']['ioctl'] and {'stage', 'spawn', 'stop', 'end'} <= set(report['timings_ms'])
    assert ['debugger', 2, 3, 320, 200] in report['windows'] and report['messages']['unknown']
    planted = []
    def inventory(path):
        plant = subprocess.Popen([sys.executable, '-Ic', 'import time; time.sleep(20)'])
        planted.append(plant.wait(timeout=2))
        return original(path)
    original = inputs['inventory']
    status, report = attempt(inventory=inventory)
    assert status == 1 and report['outcome'] == 'containment' and 'spawn' not in report['timings_ms'], report
    assert planted == [-9] and report['teardown'] == {'children_gone': True, 'r1': True}
    def rung_zero(*args):
        planted.append(subprocess.Popen([inputs['GIT'], '--git-dir', keep/'museum.git', 'cat-file', '--batch'],
                                        stdin=subprocess.PIPE, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL))
        return True
    status, report = attempt(rung_zero=rung_zero, inventory=lambda path: {'ioctl': False, 'system': False, 'lookup': False})
    assert status == 1 and report['outcome'] == 'containment' and all(report['teardown'].values())
    assert not (Path('/proc')/str(planted[1].pid)).exists()
    planted[1].wait()
    planted[1].stdin.close()
    assert live['quiescent'](os.getppid())
    with subprocess.Popen([sys.executable, '-Ic', 'import time; time.sleep(5)']) as lingering:
        try:
            assert not live['quiescent'](os.getppid(), .3)
        finally:
            lingering.kill()


def entry_descriptors():
    command = [sys.executable, '-IB', HERE.with_name('genera-i3.py'), 'inside']
    with tempfile.TemporaryFile() as extra, socket.socket(socket.AF_UNIX) as sock:
        for kwargs in [dict(stdin=subprocess.DEVNULL, pass_fds=(extra.fileno(),)), dict(stdin=sock)]:
            result = subprocess.run(command, capture_output=True, **kwargs)
            assert result.returncode == 1 and result.stderr.endswith(b'AssertionError\n')
            assert b'assert set(held)' in result.stderr


def inside(keep, pin, mode, staged):
    m = launch['verified_manifest']()
    assert not m['live_launch'] and os.environ['TTEST_VAULT'] == '/dev/shm'
    wrapper = runpy.run_path(str(S/'e2e-genera-private.py'))
    assert wrapper['main'](['--mode','genera-tap','--live','/nonexistent','boot','300']) == 64
    fs = os.statvfs('/dev/shm')
    assert fs.f_blocks * fs.f_frsize == 512 << 20
    with tempfile.TemporaryDirectory(dir='/dev/shm') as tmp:
        root = Path(tmp)
        os.environ.update(HOME=tmp,TMPDIR=tmp,GIT_CONFIG_NOSYSTEM='1')
        with tempfile.NamedTemporaryFile(dir='/tmp') as control:
            probe = """import errno, os, sys
try:
    os.open(sys.argv[1], os.O_WRONLY)
except OSError as e:
    assert e.errno == errno.EROFS
else:
    raise AssertionError('writable lease path')
with open(sys.argv[2], 'xb') as f:
    f.write(b'vault')
from pathlib import Path
pid = os.getppid()
permitted = []
for role in ('driver', 'helper', 'observer', 'supervisor'):
    path = Path('/proc') / str(pid)
    if role == 'supervisor':
        assert (path/'comm').read_text().strip() == 'ttest-e2e-super'
    try:
        os.kill(pid, 0)
    except PermissionError as e:
        assert e.errno == errno.EPERM
    else:
        permitted.append(role)
    pid = int((path/'stat').read_text().rsplit(')', 1)[1].split()[1])
os.kill(os.getpid(), 0)
assert not permitted, permitted
"""
            rd, wr = os.pipe()
            try:
                subprocess.run([sys.executable, '-IB', S/'e2e-genera-live-root.py', str(wr), sys.executable,
                                '-Ic', probe, control.name, root/'write-control'], pass_fds=(wr,), check=True)
                assert os.read(rd, 7) == b'sealed\n'
                source = (S/'e2e-genera-live-root.py').read_text()
                assert source.count('    scope_signals(libc)\n') == 1
                unscoped = subprocess.run([sys.executable, '-IBc', source.replace('    scope_signals(libc)\n', ''),
                                           str(wr), sys.executable, '-Ic', probe, control.name,
                                           root/'write-control-unscoped'], pass_fds=(wr,), capture_output=True)
                assert os.read(rd, 7) == b'sealed\n'
                assert unscoped.returncode == 1 and unscoped.stderr.endswith(
                    b"AssertionError: ['driver', 'helper', 'observer', 'supervisor']\n"), unscoped.stderr
            finally:
                os.close(wr)
                os.close(rd)
        schemas()
        drain_cases(root)
        if mode == 'rung1':
            rung_one(staged, m)
            return
        if mode == 'ladders':
            ladder_runs(staged, m)
            return
        entry_descriptors()
        work = root/'runtime'
        work.mkdir()
        for name in inputs['HOOKS']:
            shutil.copyfile(keep/name,work/name)
        for name in inputs['BASE'].values():
            (work/name).touch()
        shutil.copyfile(keep/'genera', work/'genera')
        bad_keep = root/'bad-keep'
        bad_keep.mkdir()
        shim = live['ORDER'][-1]
        (bad_keep/shim).write_bytes((keep/shim).read_bytes()+b'x')
        with TestCase().assertRaisesRegex(ValueError, '^MG launch pin mismatch$'):
            live['prepare'](work,bad_keep,m)
        live['prepare'](work,keep,m)
        with TestCase().assertRaisesRegex(ValueError, '^MG launch pin mismatch$'):
            live['final_argv'](work,dict(m,loader_sha256='0'*64),':77')
        rejects(live['final_argv'],work,dict(m,final_exec_preloads=list(reversed(m['final_exec_preloads']))),':77')
        assert inputs['inventory'](work/'genera') == {'ioctl':True,'system':False,'lookup':False}
        assert not inputs['inventory'](work/live['ORDER'][0])['ioctl']
        begin = time.monotonic()
        report = evidence['blank']()
        def since(key=None):
            n = int((time.monotonic()-begin)*1000)
            if key: report['timings_ms'][key] = n
            return n
        original = watch['r3']
        calls = []
        def attest(pid,x,v,images,membership):
            original(pid,x,v,images,membership)
            if not calls:
                fixture = root/'proc'/str(pid)
                fixture.mkdir(parents=True)
                src = Path('/proc')/str(pid)
                status = (src/'status').read_text()
                (fixture/'status').write_text('\n'.join('CapEff:\t1' if line.startswith('CapEff:') else line for line in status.splitlines()))
                rejects(original,pid,x,v,images,membership,fixture.parent)
                for name in ('fd','fdinfo','maps','net','exe','mountinfo'):
                    (fixture/name).symlink_to(src/name)
                (fixture.parent/str(x)).symlink_to(Path('/proc')/str(x))
                (fixture/'status').write_text(status)
                original(pid,x,v,images,membership,fixture.parent)
                last = max((src/'fd').iterdir(), key=lambda item: int(item.name)).name
                class Os:
                    def __getattr__(self, name):
                        return getattr(os, name)
                    def readlink(self, path):
                        if Path(path) == fixture/'fd'/last:
                            raise FileNotFoundError(2, 'closed', str(path))
                        return os.readlink(path)
                with patch.dict(original.__globals__, os=Os()):
                    original(pid,x,v,images,membership,fixture.parent)
                    (fixture/'status').write_text(status.replace('State:\tS', 'State:\tZ').replace('State:\tR', 'State:\tZ'))
                    try:
                        original(pid,x,v,images,membership,fixture.parent)
                    except FileNotFoundError:
                        pass
                    else:
                        raise AssertionError('descriptor of an exited subject skipped')
                (fixture/'status').write_text(status)
                xfd = min((Path('/proc')/str(x)/'fd').iterdir(), key=lambda item: int(item.name))
                class XOs(Os):
                    def readlink(self, path):
                        if Path(path) == fixture.parent/str(x)/'fd'/xfd.name:
                            raise FileNotFoundError(2, 'closed', str(path))
                        return os.readlink(path)
                with patch.dict(original.__globals__, os=XOs()):
                    original(pid,x,v,images,membership,fixture.parent)
            calls.append(pid)
        with patch.dict(watch,r3=attest):
            live['boot'](work,m,report,since,begin+8)
        assert calls and report['outcome'] == 'arp-refusal' and report['wire']['shapes'][-1][-1] == 0
        assert report['messages']['unknown'] and ['debugger',2,3,320,200] in report['windows']
        assert since()-report['timings_ms']['spawn'] < 5000
        report['teardown'] = dict(r1=True,children_gone=True)
        assert 'marker' not in json.dumps(evidence['validate'](report))
        for marker, error in [('plant-vault-stdin', 'subject stdio'), ('plant-unix-dgram', 'unclassified subject descriptor'),
                              ('plant-inet-stream', 'unclassified subject descriptor')]:
            (work/marker).touch()
            with TestCase().assertRaisesRegex(ValueError, f'^{error}$'):
                live['boot'](work,m,evidence['blank'](),since,time.monotonic()+8)
            (work/marker).unlink()
        watch['r2'](os.getppid(),{os.getpid()})
        with socket.socket() as extra:
            extra.bind(('127.0.0.1',0)); extra.listen(1)
            rejects(watch['r2'],os.getppid(),{os.getpid()})
        with subprocess.Popen([sys.executable,'-Ic','import time; time.sleep(2)']) as extra:
            try: rejects(watch['r2'],os.getppid(),{os.getpid()})
            finally: extra.kill()
        lease_run(keep, pin, m)
        if mode == 'core':
            print('synthetic boot, staging sampler, teardown, R2/R3 and export controls passed')
            return
        rung_one(staged[:8], m)
        dial_cases(work)
        verify = runpy.run_path(str(S/'e2e-genera-gate.py'))['verify']
        rejects(verify)
        assert live['drained']()
        verify()
    print('synthetic live-driver controls passed')


MODES = {'candidate': ('full', ('main', 'early', 'noreply', 'flash', 'fail')), 'candidate-core': ('core', ()),
         'candidate-orphan': ('orphan', ()),
         'candidate-rung1': ('rung1', ('main', 'early', 'noreply', 'flash')),
         'candidate-ladders': ('ladders', ('main', 'fail'))}


def candidate(name):
    mode, names = MODES[name]
    m = launch['verified_manifest']()
    assert outer['main'](['/nonexistent', 'boot', '60']) == 64
    with tempfile.TemporaryDirectory(dir=os.environ['TMPDIR'], prefix='mg-live-') as tmp:
        root = Path(tmp)
        if mode == 'orphan':
            orphan_regression(root, m)
            return
        (root/'attribution').mkdir()
        attribution(root/'attribution')
        keep, pin = staging(root, m, surrogate(root, m))
        staged = guests(root, m, names)
        assert outer['main']([str(keep), 'boot', '60']) == 64
        command = [sys.executable, '-IB', HERE, 'inside', mode, keep, pin, *staged]
        result = outer['supervise'](command, (S, S.parent/'src', HERE.parent, keep, *map(Path, staged[::2])), stderr=None)
        sys.stdout.buffer.write(result['out'])
        assert_subreaper()
        seen = result['observer'].seen
        assert result['refusal'] is None and result['status'] == 0, result['refusal']
        options = result['observer'].helper_argv
        options = options[:options.index(b'--')]
        assert options.count(b'--vault-size') == 1 and options[options.index(b'--vault-size') + 1] == b'512m'
        assert len(seen['inner']) == 1 and seen.get('verifier'), sorted(seen)
        print('outer observer attested', len(seen['verifier']), 'verifier process(es)')
        orphan_regression(root, m)
        if mode == 'full':
            ladder_runs(staged[:2]+staged[8:], m, released)


if __name__ == '__main__':
    if sys.argv[1:3] == ['inside', 'orphan'] and len(sys.argv) == 6 and sys.argv[5] in ('run', 'outer', 'layers', 'tree'):
        sys.exit(inside_orphan(Path(sys.argv[3]), sys.argv[4], sys.argv[5]))
    elif sys.argv[1:2] == ['inside'] and len(sys.argv) >= 5 and sys.argv[2] in ('full', 'core', 'rung1', 'ladders'):
        inside(Path(sys.argv[3]), sys.argv[4], sys.argv[2], sys.argv[5:])
    elif len(sys.argv) == 2 and sys.argv[1] in MODES:
        candidate(sys.argv[1])
    elif sys.argv[1:] == ['attribution']:
        with tempfile.TemporaryDirectory() as tmp:
            attribution(Path(tmp))
            observer_races()
            drain_cases(Path(tmp))
        print('attribution, observer race and drain controls passed')
    else:
        sys.exit(64)
