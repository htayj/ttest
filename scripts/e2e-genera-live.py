import contextlib
import json
import os
from pathlib import Path
import re
import runpy
import select
import shutil
import signal
import socket
import stat
import subprocess
import sys
import tempfile
import threading
import time


HERE = Path(__file__).resolve().parent
load = lambda name: runpy.run_path(str(HERE / ('e2e-genera-' + name + '.py')))
inputs, watch, evidence, launch = map(load, ('live-inputs', 'live-watch', 'live-evidence', 'launch'))
XVFB = '/nix/store/b4lv8vs5l5afldc51d9wiqqf7w68jqm2-xorg-server-21.1.24/bin/Xvfb'
ladder = load('live-ladder')
HarnessFailure, LeaseExpired = ladder['HarnessFailure'], ladder['LeaseExpired']
XMODMAP = '/nix/store/pd7dkyhhl5bv4wsk0zjbrqp5sf2yrsmk-xmodmap-1.0.12/bin/xmodmap'
NETWORK = 'tun0:10.0.0.2;mask=255.255.255.0;gateway=10.0.0.1'
ORDER = ('ifconfig-bypass.so', 'x-compat.so', 'e2e-arp-verify.so')
X11 = '/nix/store/nz6yl26svfj0qap9qnpvd26yp2gxn3xl-libx11-1.8.14/lib'
GCC = '/nix/store/rp1zq1p0rjfdg99rb2cfs14871y6cqaj-gcc-16.2.0'
BINUTILS = '/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/'
XKBCOMP = '/nix/store/111j6s7p1w39iqv1xzbn6c8qidiyfg05-xkbcomp-1.5.0/bin/xkbcomp'
TOOLS = (inputs['GIT'], inputs['GZIP'], inputs['READELF'], GCC + '/bin/gcc', BINUTILS + 'as', BINUTILS + 'ld.bfd',
         *(GCC + '/libexec/gcc/x86_64-unknown-linux-gnu/16.2.0/' + n for n in ('cc1', 'collect2')), XMODMAP, XKBCOMP)
SCRIPTS = (('/nix/store/hasnvc0j36gg6qrdsfcx7yivx3c2bpqr-bash-5.3p20/bin/bash',
            lambda w: w[1:2] in ([b'/nix/store/ii6p6kc1brz3vycqg88q4zb4xd2dmqwp-gcc-wrapper-16.2.0/bin/gcc'],
                                 [b'/nix/store/vpk4jmp902lmp1jgv9k9265hvybh8b1p-binutils-wrapper-2.46/bin/ld'])),
           ('/bin/sh', lambda w: w[1:2] == [b'-c'] and len(w) == 3 and w[2].startswith(b'"' + XKBCOMP.encode() + b'" ')),
           (sys.executable, lambda w: w[1:] == [b'-I', os.fsencode(HERE / 'e2e-dispatch.py'), b'--check-netns']))


def prepare(work, keep, m):
    compiler = m['shim_build']['argv'][0]
    flags = ['-std=c11', '-Wall', '-Wextra', '-Werror', '-shared', '-fPIC', '-O2', '-pthread', '-ldl',
             '-I/nix/store/116jyy1j92hh36f1qpggp13f9cbhq0l9-libx11-1.8.14-dev/include',
             '-I/nix/store/vmk9saz7p9k5g94k6387qyfy4w1gl45c-xorgproto-2025.1/include']
    for src, so in zip(inputs['HOOKS'], ORDER[:2], strict=True):
        subprocess.run([compiler, *flags, '-o', so, src], cwd=work, env=dict(m['shim_build']['env'], TMPDIR=str(work)),
                       stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=45, check=True)
    shim = work / ORDER[-1]
    shutil.copyfile(keep / ORDER[-1], shim)
    launch['pinned'](shim, m['live_shim_sha256'])
    for name in ('genera', 'VLM_debugger'):
        (work / name).chmod(0o500)
    (work / '.VLM').write_text(f'genera.network: {NETWORK}\ngenera.virtualMemory: 2048\ngenera.enableIDS: yes\n'
                               f'genera.world: {work}/Genera-8-5.vlod\ngenera.debugger: {work}/VLM_debugger\n'
                               f'genera.worldSearchPath: {work}\ngenera.coldLoad.geometry: 1024x768\n')


def final_argv(work, m, display):
    if tuple(m['final_exec_preloads']) != ORDER or not re.fullmatch(r'/[a-zA-Z0-9_./-]+', str(work)):
        raise ValueError('final loader contract')
    loader = launch['pinned'](Path(m['loader']), m['loader_sha256'])
    return [loader, '--library-path', X11 + ':' + str(Path(loader).parent), '--preload',
            ':'.join(str(work/n) for n in m['final_exec_preloads']), str(work/'genera'), '-network', NETWORK,
            '-world', str(work/'Genera-8-5.vlod'), '-debugger', str(work/'VLM_debugger'), '-display', display,
            '-coldloaddisplay', display, '-geometry', '1200x900', '-coldloadgeometry', '1024x768']


def stop(proc):
    if proc.poll() is None:
        proc.kill()
    proc.wait(timeout=2)


def guard_refusal(proc, arp, done, state):
    offset = 0
    try:
        while not done.is_set():
            data = os.pread(arp.fileno(), 16*4097, offset)
            if data:
                offset += len(data)
                if offset > 4096*16 or len(data)%16:
                    raise ValueError('arp record limit')
                result = evidence['codec']['decode'](evidence['codec']['HEADER'].pack(len(data)//16,0)+data)
                if any(not shape[-1] for shape in result['shapes']):
                    state.append('arp-refusal')
                    proc.kill()
                    return
            done.wait(.01)
    except Exception:
        proc.kill()
        state.append('containment')


def release_display():
    for path, kind in ((Path('/tmp/.X11-unix/X77'), stat.S_ISSOCK), (Path('/tmp/.X77-lock'), stat.S_ISREG)):
        with contextlib.suppress(FileNotFoundError):
            info = path.lstat()
            if not kind(info.st_mode) or info.st_uid != os.getuid():
                raise ValueError('display residue')
            path.unlink()


def ready(stream, expected):
    if not select.select([stream], [], [], 4)[0] or os.read(stream, 64) != expected:
        raise HarnessFailure('harness-responder')


def exited(error, proc, patience=1):
    if not (isinstance(error, FileNotFoundError) and isinstance(error.filename, (str, os.PathLike)) and
            Path(error.filename).is_relative_to(f'/proc/{proc.pid}')):
        return False
    try:
        proc.wait(timeout=patience)
    except subprocess.TimeoutExpired:
        return False
    return proc.returncode != -signal.SIGKILL


def boot(work, manifest, report, since, deadline, ladders=(), lease_end=None, monitor=None):
    display = ':77'
    declared = monitor.lock if monitor else contextlib.nullcontext()
    env = {'HOME': str(work), 'TMPDIR': str(work), 'DISPLAY': display, 'LC_ALL': 'C', 'LD_BIND_NOW': '1',
           'PATH': '/run/current-system/sw/bin', 'USER': 'genera', 'LOGNAME': 'genera'}
    env['XAUTHORITY'] = str(work/'Xauthority')
    cookie = os.urandom(16)
    field = lambda b: len(b).to_bytes(2, 'big')+b
    (work/'Xauthority').write_bytes(b'\xff\xff'+field(b'')+field(b'77')+field(b'MIT-MAGIC-COOKIE-1')+field(cookie))
    with contextlib.ExitStack() as stack:
        tmp = lambda: stack.enter_context(tempfile.TemporaryFile(dir=work))
        arp, clock, out, err = (tmp() for _ in range(4))
        stack.callback(release_display)
        def spawn(argv, responds=False, **kwargs):
            with declared:
                proc = subprocess.Popen(argv, cwd=work, **kwargs)
                stack.callback(stop, proc)
                if monitor:
                    monitor.pids.add(proc.pid)
                    monitor.responder = proc.pid if responds else monitor.responder
            return proc
        x = spawn([XVFB, display, '-screen', '0', '1440x1100x24', '-noreset', '-nolisten', 'tcp', '-extension',
                   'MIT-SHM', '-auth', env['XAUTHORITY']], stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL,
                  stderr=subprocess.DEVNULL, env=env)
        for _ in range(250):
            if x.poll() is not None:
                raise HarnessFailure('harness-display')
            with socket.socket(socket.AF_UNIX) as probe:
                if not probe.connect_ex('/tmp/.X11-unix/X77'):
                    break
            time.sleep(.02)
        else:
            raise HarnessFailure('harness-display')
        try:
            subprocess.run([XMODMAP, '-e', 'clear mod2', '-e', 'add mod2 = Left'], env=env, timeout=3,
                           stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, check=True)
            mapping = subprocess.check_output([XMODMAP, '-pm'], env=env, timeout=3, stderr=subprocess.DEVNULL)
            if not re.search(rb'^mod2\s+Left \(0x71\)\s*$', mapping, re.M):
                raise HarnessFailure('harness-modifier')
        except (OSError, subprocess.SubprocessError) as error:
            raise HarnessFailure('harness-modifier') from error
        rd, wr = os.pipe()
        try:
            responder = spawn([sys.executable, '-IB', HERE/'e2e-rfc868.py', str(wr), str(clock.fileno())], True,
                              env=os.environ, stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL,
                              stderr=subprocess.DEVNULL, pass_fds=(wr, clock.fileno()))
        finally:
            os.close(wr)
        try:
            ready(rd, b'ready\n')
        except HarnessFailure:
            if select.select([rd], [], [], 0)[0] and responder.wait(timeout=1) == 70:
                raise ValueError('responder guard refused')
            raise
        finally:
            os.close(rd)
        if monitor:
            with monitor.lock:
                monitor.ready = True
            monitor.close()
        pids = {os.getpid(), x.pid, responder.pid}
        helper = os.getppid()
        verifier = lambda child: watch['outer_verifier'](child, helper, os.getpid())
        sample = lambda: watch['r2'](helper, pids, responder.pid, children=verifier)
        sample()
        argv = final_argv(work, manifest, display)
        rd, wr = os.pipe()
        try:
            try:
                proc = spawn([sys.executable, '-IB', HERE/'e2e-genera-live-root.py', str(wr), *argv],
                             stdin=arp, stdout=out, stderr=err, env=env, pass_fds=(wr,))
            finally:
                os.close(wr)
            if (not select.select([rd], [], [], 4)[0] or os.read(rd, 64) != b'sealed\n' or
                    not select.select([rd], [], [], 4)[0] or os.read(rd, 1)):
                raise ValueError('subject filesystem setup')
        finally:
            os.close(rd)
        since('spawn')
        pids.add(proc.pid)
        done, state = threading.Event(), []
        guard = threading.Thread(target=guard_refusal, args=(proc, arp, done, state))
        guard.start()
        seen_main = None
        early_main = set()
        try:
            images = [Path(argv[0]), work/'genera', *(work/n for n in ORDER)]
            def attest(children=verifier):
                watch['r3'](proc.pid, x.pid, work, images, lambda: watch['process_set'](helper, pids, children, Path('/proc')))
            attested = False
            while proc.poll() is None and time.monotonic() < deadline:
                sample()
                try:
                    attest()
                except ValueError as exc:
                    if attested or str(exc) != 'subject image' or since() - report['timings_ms']['spawn'] > 1000:
                        raise
                    time.sleep(.01)
                    continue
                attested = True
                wire = evidence['records'](arp, clock)
                if any(wire['permission_denials']) or evidence['counts'](out, err)['permission']:
                    report['outcome'] = 'permission'
                    break
                current = evidence['windows'](env, proc.pid)
                for w in current.values():
                    if w not in report['windows']:
                        if len(report['windows']) == 128:
                            raise ValueError('window limit')
                        report['windows'].append(w)
                if 'first_reply' not in report['timings_ms']:
                    early_main.update(wid for wid,row in current.items() if row[0] == 'main')
                if wire['time'] and wire['time'][-1][4] and wire['shapes'] and all(s[-1] for s in wire['shapes']):
                    if 'first_reply' not in report['timings_ms']:
                        since('first_reply')
                    main = next((wid for wid,row in current.items() if row[0] == 'main' and wid not in early_main), None)
                    if main and seen_main and seen_main[0] == main and time.monotonic()-seen_main[1] >= 1:
                        since('main')
                        report['outcome'] = 'main-window'
                        setup = True
                        for protocol in ladders:
                            folder = work/protocol
                            folder.mkdir()
                            session = ladder['Session'](folder, dict(os.environ, **env), pids, responder.pid,
                                attest, lease_end, protocol)
                            report['ladders'][protocol] = ladder['ladder']()
                            try:
                                result = report['ladders'][protocol]
                                ladder['acquire'](session, result, main, proc.pid, setup)
                                result['finished'] = True
                                if protocol != 'mg3':
                                    setup = False
                            finally:
                                session.close()
                        break
                    if not seen_main or main != seen_main[0]:
                        seen_main = (main,time.monotonic()) if main else None
                time.sleep(.05)
            else:
                report['outcome'] = ('subject-exit' if proc.poll() is not None else
                                     'lease-expired' if deadline == lease_end else 'boot-timeout')
            if proc.poll() is None:
                sample()
                attest()
        except (HarnessFailure, LeaseExpired) as error:
            report['outcome'] = 'lease-expired' if isinstance(error, LeaseExpired) else error.args[0]
        except watch['LeaseProcessError']:
            raise
        except (ProcessLookupError, FileNotFoundError, ValueError, subprocess.SubprocessError) as error:
            if exited(error, proc):
                report['outcome'] = 'subject-exit'
            elif state != ['arp-refusal'] or proc.wait(timeout=2) != -signal.SIGKILL:
                raise
        finally:
            stop(proc)
            done.set()
            guard.join()
            since('stop')
            stop(responder)
            report['wire'] = evidence['records'](arp, clock)
            report['messages'] = evidence['counts'](out, err)
            if state:
                report['outcome'] = state[0]
            elif any(not shape[-1] for shape in report['wire']['shapes']):
                report['outcome'] = 'arp-refusal'


def run(vault, keep, verify, protocol, seconds):
    manifest = launch['verified_manifest']()
    ladders = evidence['plan'](protocol)
    if manifest['live_launch'] is not True or ladders is None or not 0 < seconds <= 24*60:
        return 64
    watch['subreaper']()
    verify()
    mounts = [line.split() for line in Path('/proc/self/mountinfo').read_text().splitlines()]
    if not private_dev(mounts):
        return 70
    if keep != keep.resolve() or not any(r[4] == str(keep) and 'ro' in r[5].split(',') for r in mounts):
        return 70
    report = evidence['blank']()
    start = time.monotonic()
    def since(key=None):
        ms = int((time.monotonic()-start)*1000)
        if key:
            report['timings_ms'][key] = ms
        return ms
    monitor = watch['Monitor'](TOOLS, SCRIPTS)
    with tempfile.TemporaryDirectory(dir=vault, prefix='mg.') as directory:
        work = Path(directory)
        try:
            if not inputs['rung_zero'](keep, work, report['rung0']):
                monitor.check()
                report['outcome'] = 'input'
            else:
                monitor.check()
                report['imports'] = inputs['inventory'](work/'genera')
                monitor.check()
                if not report['imports']['ioctl']:
                    report['outcome'] = 'no-ioctl'
                else:
                    prepare(work, keep, manifest)
                    monitor.check()
                    since('stage')
                    end = start + seconds
                    if end <= time.monotonic():
                        raise LeaseExpired()
                    boot(work, manifest, report, since, min(time.monotonic()+300,end), ladders, end, monitor)
            monitor.close()
        except inputs['VaultSizeError']:
            report['outcome'] = 'harness-vault-size'
        except inputs['ReferenceTableError']:
            report['outcome'] = 'harness-reference'
        except LeaseExpired:
            report['outcome'] = 'lease-expired'
        except HarnessFailure as error:
            report['outcome'] = error.args[0]
        except Exception:
            report['outcome'] = 'containment'
        finally:
            monitor.done.set()
            monitor.thread.join()
            clean = watch['reap_children']()
            gone = quiescent(os.getppid())
            gone = not watch['evict']({os.getpid()}) and gone
            if not clean or not gone or monitor.failure:
                report['outcome'] = 'containment'
            drained()
            verify()
            watch['JobScope'](Path('/proc'), os.getppid()).check(lambda: {os.getpid()})
            watch['check_holders'](Path('/proc'), watch['namespaces'](Path('/proc/self')), lambda: {os.getpid()})
            report['teardown'] = {'children_gone': gone, 'r1': True}
            since('end')
    print(json.dumps(evidence['validate'](report), separators=(',', ':')))
    return int(report['outcome'] != 'main-window')


def drained(limit=130, net=Path('/proc/net')):
    deadline = time.monotonic() + limit
    while time.monotonic() < deadline:
        rows = [r for f in ('tcp', 'tcp6') for r in watch['rows'](net, f)]
        if not rows or any(int(r[9]) for r in rows):
            return not rows
        time.sleep(.5)
    return False


def private_dev(mounts):
    return any(r[4] == '/dev' and r[r.index('-')+1] == 'tmpfs' for r in mounts)


def quiescent(helper, limit=2):
    deadline = time.monotonic() + limit
    dead = lambda pid: watch['vanished'](Path('/proc')/str(pid))
    while True:
        try:
            watch['r2'](helper, {os.getpid()},
                        children=lambda child: dead(child) or watch['outer_verifier'](child, helper, os.getpid()))
            if all(map(dead, watch['accept']['under'](os.getpid()))):
                return True
        except ValueError:
            pass
        if time.monotonic() >= deadline:
            return False
        time.sleep(.05)
