import contextlib
import fcntl
import io
import json
import os
from pathlib import Path
import runpy
import select
import shutil
import signal
import socket
import struct
import subprocess
import sys
import tarfile
import tempfile
import time


HERE = Path(__file__).resolve()
ROOT = HERE.parents[1]
SCRIPTS = ROOT / 'scripts'
CLOSED = HERE.with_name('genera-vault-canary.py')
PY = [sys.executable, '-IB']
DISPATCH = [*PY, 'scripts/e2e-dispatch.py', '--runners', '1', '--']
FAILED = b'(:status :failed)\n'


def module(path):
    return runpy.run_path(str(path))


def envelope(result):
    if (result.returncode, result.stdout, result.stderr) != (1, FAILED, b''):
        raise ValueError('unexpected genera-tap failure result')
    return result.stdout


def pure():
    assert envelope(subprocess.CompletedProcess([], 1, FAILED, b'')) == FAILED
    for args in [(1, b'', b''), (0, FAILED, b''), (70, FAILED, b''), (1, b'marked', b''), (1, FAILED, b'marked')]:
        try:
            envelope(subprocess.CompletedProcess([], *args))
        except ValueError:
            continue
        raise AssertionError('invalid result produced an envelope')


def attest():
    subprocess.run([*PY, SCRIPTS / 'e2e-dispatch.py', '--check-netns'], check=True)
    api = module(SCRIPTS / 'e2e-genera-private.py')
    vault = api['VAULT']
    assert os.environ['TTEST_VAULT'] == str(vault)
    fd = os.open(vault, os.O_PATH | os.O_DIRECTORY | os.O_NOFOLLOW)
    try:
        mount = dict(line.split(':', 1) for line in Path(f'/proc/self/fdinfo/{fd}').read_text().splitlines())
        assert api['active_vault'](Path('/proc/self/mountinfo').read_text().splitlines(), mount['mnt_id'].strip())
    finally:
        os.close(fd)
    gate = module(SCRIPTS / 'e2e-genera-gate.py')['verify']
    gate()
    with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as local:
        local.bind(('10.0.0.1', 0))
    return vault, gate


def ready(private, children=(), listener=None):
    print(json.dumps({'dispatcher': int(os.environ['TTEST_DISPATCH_PID']), 'pid': os.getpid(),
                      'children': list(children), 'net': os.readlink('/proc/self/ns/net'),
                      'mnt': os.readlink('/proc/self/ns/mnt'), 'lease': os.environ['NAMESPACE'],
                      'private': str(private), 'listener': listener}), flush=True)
    time.sleep(120)
    raise RuntimeError('dispatcher not killed at checkpoint')


def extraction(seed):
    api = module(SCRIPTS / 'e2e-genera-private.py')
    vault = api['VAULT']
    command = [*PY, CLOSED, 'fail', seed]
    with contextlib.redirect_stdout(io.StringIO()) as out, contextlib.redirect_stderr(io.StringIO()) as err:
        rc = api['main'](['--mode', 'genera-tap', '--synthetic-shim', 'canary'], lambda _: command)
    record = envelope(subprocess.CompletedProcess(command, rc, out.getvalue().encode(), err.getvalue().encode()))
    [private] = vault.glob('mg.*')
    closed = module(CLOSED)
    markers = closed['markers'](seed)
    for name, marker in zip(closed['KINDS'], markers, strict=True):
        assert (private / name).read_text() == marker
    archive_path = private / 'input.tar'
    data = (markers[2] * 4096).encode()
    with tarfile.open(archive_path, 'w') as archive:
        member = tarfile.TarInfo('synthetic-world')
        member.size = len(data)
        archive.addfile(member, io.BytesIO(data))
    with tarfile.open(archive_path) as archive, (private / 'partial-world').open('xb') as output:
        stream = archive.extractfile('synthetic-world')
        assert output.write(stream.read(4096)) == 4096 < member.size
        output.flush()
        sys.stdout.buffer.write(record)
        ready(private)


def surrogate():
    assert 'e2e-arp-verify.so' in Path('/proc/self/maps').read_text() and not os.environ.get('LD_PRELOAD')
    queue = os.open('/dev/net/tun', os.O_RDWR | os.O_CLOEXEC)
    fcntl.ioctl(queue, 0x400454ca, struct.pack('16sH22x', b'tun0', 0x1002))
    print('ready', flush=True)
    time.sleep(120)


def services(shim):
    vault, _ = attest()
    private = Path(tempfile.mkdtemp(dir=vault, prefix='mg.'))
    read, write = os.pipe()
    launch = module(SCRIPTS / 'e2e-genera-launch.py')
    with (tempfile.TemporaryFile(dir=private) as log, tempfile.TemporaryFile(dir=private) as arp,
          os.fdopen(read, 'rb') as ack):
        clock = subprocess.Popen([*PY, SCRIPTS / 'e2e-rfc868.py', str(write), str(log.fileno())],
                                 pass_fds=(write, log.fileno()), cwd=private, stdout=subprocess.DEVNULL)
        os.close(write)
        try:
            assert select.select([ack], [], [], 10)[0] and ack.readline() == b'ready\n'
            argv = launch['synthetic_argv'](shim, [*PY, HERE, 'surrogate'])
            guest = subprocess.Popen(argv, cwd=private, stdout=subprocess.PIPE, pass_fds=(arp.fileno(),),
                                     env=dict(os.environ, TTEST_ARP_RECORD_FD=str(arp.fileno())))
            try:
                assert select.select([guest.stdout], [], [], 10)[0] and guest.stdout.readline() == b'ready\n'
                [row] = Path('/proc/net/udp').read_text().splitlines()[1:]
                fields = row.split()
                assert fields[1] == '00000000:0025'
                inode = fields[9]
                assert f'socket:[{inode}]' in {fd.readlink().as_posix() for fd in Path(f'/proc/{clock.pid}/fd').iterdir()}
                capabilities = module(SCRIPTS / 'genera-host-acceptance.py')['capabilities']
                for child in (clock, guest):
                    capabilities(Path(f'/proc/{child.pid}/status').read_text())
                assert clock.poll() is None and guest.poll() is None
                ready(private, (clock.pid, guest.pid), inode)
            finally:
                guest.kill()
                guest.wait()
        finally:
            clock.kill()
            clock.wait()


def services_negative(shim):
    from unittest.mock import patch

    read_text = Path.read_text
    planted = []

    def status(path, *args, **kwargs):
        text = read_text(path, *args, **kwargs)
        if (path.parent.parent == Path('/proc') and path.parent.name.isdecimal() and path.name == 'status'
                and (path.parent / 'cmdline').read_bytes().split(b'\0')[-3:] == [os.fsencode(HERE), b'surrogate', b'']):
            fields = text.splitlines(keepends=True)
            [idx] = [i for i, line in enumerate(fields) if line.startswith('CapEff:')]
            assert int(fields[idx].split(':')[1], 16) == 0
            fields[idx] = 'CapEff:\t0000000000000001\n'
            planted.append(path)
            return ''.join(fields)
        return text

    with (patch.object(Path, 'read_text', status),
          patch(__name__ + '.ready', side_effect=AssertionError('surrogate plant reached checkpoint'))):
        try:
            services(shim)
        except ValueError as exc:
            if str(exc) != 'CapEff' or len(planted) != 1:
                raise
        else:
            raise AssertionError('surrogate plant was not rejected')
    print('services negative: surrogate-only CapEff rejected before checkpoint', flush=True)


def dispatch(args, **kwargs):
    return subprocess.run([*DISPATCH, *args], cwd=ROOT, check=True, **kwargs)


def observe(phase, work, command):
    controller = module(HERE.with_name('e2e-dispatch-kill.py'))
    guard = module(SCRIPTS / 'e2e-dispatch.py')
    with (work / f'{phase}.stdout').open('xb') as out, (work / f'{phase}.stderr').open('xb') as err:
        job = subprocess.Popen([*DISPATCH, *command], cwd=ROOT, stdout=out, stderr=err)
        try:
            def reported():
                if job.poll() is not None:
                    raise RuntimeError(f'{phase} exited before checkpoint: {job.returncode}')
                lines = Path(out.name).read_bytes().splitlines(keepends=True)
                return lines and lines[-1].startswith(b'{') and lines[-1].endswith(b'\n')
            controller['until'](reported, 3600)
            *prefix, metadata = Path(out.name).read_bytes().splitlines(keepends=True)
            assert prefix == ([FAILED] if phase == 'extraction' else [])
            receipt = json.loads(metadata)
            private = Path(receipt['private'])
            lease = Path(receipt['lease'])
            assert lease.parent == guard['ROOT'] and lease.name.startswith('job-') and lease.is_dir()
            assert private.parent == Path('/dev/shm') and private.name.startswith('mg.') and not private.exists()
            lock = guard['identity']()
            assert job.pid == receipt['dispatcher'] and job.pid in guard['holders'](lock)
            assert 'tun0' not in dict(socket.if_nameindex()).values()
            net, mnt = receipt['net'], receipt['mnt']
            assert net != os.readlink('/proc/self/ns/net') and mnt != os.readlink('/proc/self/ns/mnt')
            pids = [receipt['pid'], *receipt['children']]
            for pid in pids:
                assert os.readlink(f'/proc/{pid}/ns/net') == net and os.readlink(f'/proc/{pid}/ns/mnt') == mnt
            assert len(pids) == (3 if phase == 'services' else 1)
            job.kill()
            assert job.wait(timeout=5) == -signal.SIGKILL
            def gone():
                if any(Path(f'/proc/{pid}').exists() for pid in pids):
                    return False
                for ns in Path('/proc').glob('[0-9]*/ns'):
                    try:
                        if os.readlink(ns / 'net') == net or os.readlink(ns / 'mnt') == mnt:
                            return False
                    except (ProcessLookupError, FileNotFoundError, PermissionError):
                        pass
                return not guard['holders'](lock) and not (lease.exists() and list(lease.iterdir()))
            controller['until'](gone, 15)
            if lease.exists():
                lease.rmdir()
            assert not private.exists() and 'tun0' not in dict(socket.if_nameindex()).values()
            if phase == 'services':
                assert receipt['listener'] not in {row.split()[9] for row in Path('/proc/net/udp').read_text().splitlines()[1:]}
            if prefix:
                bundle = work / 'failure'
                bundle.mkdir()
                (bundle / 'failure.lisp').write_bytes(prefix[0])
        finally:
            if job.poll() is None:
                job.terminate()
                job.wait(timeout=10)
    print(f'{phase}: dispatcher killed; namespaces, processes, TAP, vault, listener, lock and lease checked', flush=True)


def closed_regression(work):
    work.mkdir(mode=0o700)
    seed = os.urandom(16).hex()
    with (work / 'dispatch.log').open('xb') as log:
        job = subprocess.Popen([*DISPATCH, 'ttest-e2e-netns', '--tap', 'tun0', '--', *PY, CLOSED, 'inside', work, seed],
                               cwd=ROOT, stdout=log, stderr=log)
        try:
            module(HERE.with_name('e2e-dispatch-kill.py'))['await_json'](work / 'ready.json', 3600, job)
            module(CLOSED)['watch'](work)
            assert job.wait(timeout=5) == -signal.SIGKILL
        finally:
            if job.poll() is None:
                job.terminate()
                job.wait(timeout=10)
    dispatch([*PY, CLOSED, 'scan', work, seed])


def controller(work):
    work.mkdir(mode=0o700)
    seed = os.urandom(16).hex()
    (work / 'seed').write_text(seed)
    build = work / 'shim'
    build.mkdir()
    manifest = module(SCRIPTS / 'e2e-genera-launch.py')['verified_manifest']()
    shutil.copyfile(SCRIPTS / 'e2e-arp-verify.c', build / 'e2e-arp-verify.c')
    spec = manifest['shim_build']
    dispatch(['env', '-i', '--chdir=' + str(build), *[f'{k}={v}' for k, v in spec['env'].items()], *spec['argv']])
    shim = build / 'e2e-arp-verify.so'
    module(SCRIPTS / 'e2e-genera-launch.py')['pinned'](shim, manifest['shim_sha256'])
    keep = [arg for path in (SCRIPTS, HERE.parent, build) for arg in ('--keep-ro', path)]
    helper = module(SCRIPTS / 'e2e-genera-launch.py')['pinned'](Path(manifest['helper']), manifest['helper_sha256'])
    argv = [helper, '--net-mode', 'genera-tap', '--tap', 'tun0', *keep, '--', *PY, HERE]
    observe('extraction', work, [*argv, 'extraction', seed])
    dispatch([*argv, 'services-negative', shim])
    observe('services', work, [*argv, 'services', shim])
    dispatch([*PY, CLOSED, 'scan', work, seed])
    publication(work)


def publication(work):
    with tempfile.TemporaryDirectory(prefix='mg-pages-home-') as home:
        config = Path(home) / '.local/state/ttest-mc/chaos-route.json'
        config.parent.mkdir(parents=True)
        with os.fdopen(os.open(config, os.O_WRONLY | os.O_CREAT | os.O_EXCL, 0o600), 'w') as stream:
            json.dump(module(HERE.with_name('private-values-guard.py'))['configuration'](), stream)
        dispatch(['bash', ROOT / 'tests/publish-pages-offline.sh', '--mg-bundle', work / 'failure', work / 'seed'],
                 env=dict(os.environ, HOME=home, TTEST_PAGES_TEST_TREE='index'))


if __name__ == '__main__':
    match sys.argv[1:]:
        case ['pure']:
            pure()
        case ['surrogate']:
            surrogate()
        case ['services-negative', shim]:
            services_negative(Path(shim))
        case ['services', shim]:
            services(Path(shim))
        case ['extraction', seed]:
            extraction(seed)
        case ['publication', directory]:
            publication(Path(directory).resolve())
        case ['closed', directory]:
            closed_regression(Path(directory).resolve())
        case ['controller', directory]:
            controller(Path(directory).resolve())
        case _:
            sys.exit(64)
