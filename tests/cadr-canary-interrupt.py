import fcntl
import os
from pathlib import Path
import runpy
import signal
import subprocess
import tempfile
import threading
import time


HERE = Path(__file__).resolve().parent
LEASE = runpy.run_path(str(HERE / 'cadr-mc5-lease.py'))
DRIVER = runpy.run_path(str(HERE.parent / 'scripts/e2e-cadr-driver.py'))
DISPATCH = runpy.run_path(str(HERE.parent / 'scripts/e2e-dispatch.py'))


class NegotiationBarrier:
    def __init__(self, bridge, config):
        self.socket = bridge.sock
        self.target = config['local_ip'], config['ttest_port']
        self.waiting, self.resume = threading.Event(), threading.Event()

    def __getattr__(self, name):
        return getattr(self.socket, name)

    def sendto(self, data, peer):
        if peer == self.target and data[4] == 128:
            self.waiting.set()
            if not self.resume.wait(60):
                return 0
        return self.socket.sendto(data, peer)


def namespace(pid, name):
    st = Path('/proc', str(pid), 'ns', name).stat()
    return st.st_dev, st.st_ino


def interrupt(phase, cmd, config, scratch, size, bridge):
    read, write = os.pipe()
    if phase == 'export':
        n = fcntl.fcntl(write, fcntl.F_GETPIPE_SZ)
        assert os.write(write, bytes(n)) == n
    barrier = None
    if phase == 'negotiation':
        barrier = NegotiationBarrier(bridge, config)
        bridge.sock = barrier
    bridge.start()
    seen, network, mounts, directory = set(), None, None, None
    lock = DISPATCH['identity']()
    try:
        with tempfile.TemporaryFile(dir=scratch) as errors, subprocess.Popen(cmd, stdout=write, stderr=errors) as job:
            end = time.monotonic() + 540
            try:
                while time.monotonic() < end and job.poll() is None:
                    try:
                        children = set(LEASE['tree'](job.pid))
                        seen.update(children)
                        drivers = [pid for pid in children if LEASE['cmdline'](pid)[1:3] == [b'-IB', os.fsencode(cmd[-5])]]
                        if len(drivers) != 1:
                            time.sleep(.01)
                            continue
                        driver, = drivers
                        if directory is None:
                            env = Path(f'/proc/{driver}/environ').read_bytes().split(b'\0')
                            name, = [s[10:] for s in env if s.startswith(b'NAMESPACE=')]
                            directory = Path(os.fsdecode(name))
                            assert directory.parent == DISPATCH['ROOT'] and directory.name.startswith('job-')
                        if phase == 'export' and network and not DRIVER['children'](driver):
                            if 'pipe_write' in Path(f'/proc/{driver}/wchan').read_text() and os.path.samestat(
                                    Path(f'/proc/{driver}/fd/1').stat(), os.fstat(write)):
                                break
                        for helper in DRIVER['children'](driver):
                            if DRIVER['comm'](helper) != 'ttest-e2e-netns':
                                continue
                            inner, relay, pumps, _ = DRIVER['lease_tree'](helper)
                            network, mounts = namespace(inner, 'net'), namespace(inner, 'mnt')
                            assert network != namespace('self', 'net') and mounts != namespace('self', 'mnt')
                            seen.update((inner, relay, *pumps))
                            if phase == 'copy':
                                disk = Path(f'/proc/{inner}/root/dev/shm/cadr/inputs/disk-sys-303-0.img')
                                if disk.exists() and 0 < disk.stat().st_size < size:
                                    break
                            if phase == 'negotiation' and barrier.waiting.is_set() and b'SUPDUP' in bridge.rfcs:
                                break
                        else:
                            time.sleep(.005 if phase == 'copy' and network else .05)
                            continue
                        break
                    except (ProcessLookupError, FileNotFoundError, ValueError):
                        time.sleep(.01)
                else:
                    raise AssertionError('phase not observed')
                assert job.pid in DISPATCH['holders'](lock) and network and directory
                job.kill()
                assert job.wait(timeout=10) == -signal.SIGKILL
                deadline = time.monotonic() + 20
                while time.monotonic() < deadline:
                    endpoints = {row[0] for row in DRIVER['table']('udp').values()}
                    if (not any(Path(f'/proc/{pid}').exists() for pid in seen) and not DRIVER['members'](network, mounts)
                            and not DISPATCH['holders'](lock) and not (directory.exists() and any(directory.iterdir()))
                            and not endpoints & {DRIVER['hex_endpoint'](config['local_ip'], config[k])
                                                 for k in ('usim_port', 'ttest_port')}):
                        break
                    time.sleep(.05)
                else:
                    raise AssertionError('C12 teardown failed')
                if directory.exists():
                    directory.rmdir()
            finally:
                if job.poll() is None:
                    job.kill()
                    job.wait()
    finally:
        os.close(read)
        os.close(write)
        bridge.stop.set()
        if barrier:
            barrier.resume.set()
        bridge.join(2)
        bridge.sock.close()
