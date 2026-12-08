import ctypes
import fcntl
import hashlib
import json
import os
from pathlib import Path
import select
import shutil
import signal
import socket
import stat
import struct
import subprocess
import sys
import tempfile
import termios
import time
import tty

ROOT = Path(__file__).resolve().parents[1]
VAULT_ROOT = Path('/dev/shm')
VAULT_PREFIX = 'ttest-firmware-'
VAULT_DIRECTORIES = ('home', 'cfg', 'nvram', 'input', 'state', 'snap', 'diff', 'comment', 'display', 'logs')
ROWS, COLS = 24, 80


class Refusal(Exception):
    pass


def parse(argv):
    if len(argv) < 5 or argv[3] != '--':
        raise Refusal('usage: e2e-mame-route.py WORK MANIFEST SHA256 -- RUNNER...')
    work, manifest, digest = Path(argv[0]), Path(argv[1]), argv[2]
    if not (work.is_absolute() and manifest.is_absolute() and manifest.parent == work):
        raise Refusal('expected an absolute work directory holding the manifest')
    if len(digest) != 64 or any(c not in '0123456789abcdef' for c in digest):
        raise Refusal('expected a SHA-256 manifest digest')
    return {'work': work, 'manifest': manifest, 'digest': digest, 'runner': argv[4:]}


def load_manifest(path, digest):
    data = path.read_bytes()
    if hashlib.sha256(data).hexdigest() != digest:
        raise Refusal('firmware manifest changed after planning')
    manifest = json.loads(data)
    if set(manifest) != {'schema', 'argv', 'rompath', 'entries', 'excluded', 'config'} or manifest['schema'] != 2:
        raise Refusal('malformed firmware manifest')
    excluded = manifest['excluded']
    if not (isinstance(excluded, list) and '/nix/store' in excluded
            and all(isinstance(path, str) and path.startswith('/') for path in excluded)):
        raise Refusal('malformed firmware exclusions')
    if not all(isinstance(word, str) and word for word in manifest['argv']):
        raise Refusal('malformed emulator argv')
    for name, text in manifest['config']:
        if not (isinstance(name, str) and name.endswith('.cfg') and '/' not in name and isinstance(text, str)):
            raise Refusal('malformed emulator configuration')
    return manifest


def check_netns():
    result = subprocess.run([sys.executable, '-I', str(ROOT / 'scripts/e2e-dispatch.py'), '--check-netns'],
                            stdin=subprocess.DEVNULL, capture_output=True, timeout=35)
    if result.returncode != 0:
        raise Refusal('the firmware route runs only inside the lease network namespace')


def check_vault(mountinfo='/proc/self/mountinfo'):
    if os.environ.get('TTEST_VAULT') != str(VAULT_ROOT):
        raise Refusal('the lease vault is not /dev/shm')
    for line in Path(mountinfo).read_text().splitlines():
        left, _, right = line.partition(' - ')
        if left.split()[4] == str(VAULT_ROOT) and right.split()[0] == 'tmpfs':
            return
    raise Refusal('the lease vault is not a private tmpfs')


def snapshot(rompath):
    entries = []

    def walk(path, relative):
        info = os.lstat(path)
        kind = 'directory' if stat.S_ISDIR(info.st_mode) else 'file' if stat.S_ISREG(info.st_mode) else None
        if kind is None or (kind == 'file' and info.st_nlink != 1):
            raise Refusal('firmware input changed kind or gained a link')
        entries.append([relative, kind, info.st_dev, info.st_ino, info.st_size,
                         info.st_mtime_ns // 1_000_000_000, info.st_ctime_ns // 1_000_000_000])
        if kind == 'directory':
            for name in sorted(os.listdir(path)):
                walk(os.path.join(path, name), name if relative == '' else relative + '/' + name)

    walk(rompath, '')
    return entries


def path_trim(path):
    return path.rstrip('/') or '/'


def within(path, base):
    return path == base or base == '/' or path.startswith(base + '/')


def unescape(text):
    out, index = [], 0
    while index < len(text):
        code = text[index + 1:index + 4]
        if text[index] == '\\' and len(code) == 3 and all(c in '01234567' for c in code):
            out.append(chr(int(code, 8)))
            index += 4
        else:
            out.append(text[index])
            index += 1
    return ''.join(out)


def mounts(mountinfo):
    table = []
    for line in Path(mountinfo).read_text().splitlines():
        fields = line.split(' ')
        if not (len(fields) >= 7 and '-' in fields[6:] and fields[3].startswith('/') and fields[4].startswith('/')):
            raise Refusal('unreadable mount table')
        table.append((fields[2], unescape(fields[3]), path_trim(unescape(fields[4]))))
    if not table:
        raise Refusal('unreadable mount table')
    return table


def identities(path, table):
    candidates = [mount for mount in table if within(path, mount[2])]
    if not candidates:
        raise Refusal('no mount holds a firmware path')
    deepest = max(len(point) for _, _, point in candidates)
    found = []
    for device, root, point in candidates:
        if len(point) == deepest:
            rest = path if point == '/' else path[len(point):]
            found.append((device, path_trim(rest if root == '/' else root + rest)))
    return found


def overlap(a, b):
    return a[0] == b[0] and (within(a[1], b[1]) or within(b[1], a[1]))


def check_mounts(rompath, excluded, mountinfo):
    table = mounts(mountinfo)
    rompath = path_trim(rompath)
    views = identities(rompath, table)
    for path in excluded:
        path = path_trim(path)
        others = identities(path, table)
        if any(overlap(view, other) for view in views for other in others):
            raise Refusal('the firmware input is a mounted view of an excluded location')
        beneath = [(device, path_trim(root)) for device, root, point in table if within(point, path)]
        if any(overlap(view, source) for view in views for source in beneath):
            raise Refusal('the firmware input is mounted beneath an excluded location')
    if any(point != rompath and within(point, rompath) for _, _, point in table):
        raise Refusal('the firmware input contains a mount point')


def recheck(manifest, mountinfo='/proc/self/mountinfo', rompath=None):
    rompath = manifest['rompath'] if rompath is None else rompath
    if rompath != manifest['rompath']:
        raise Refusal('the emulator rompath is not the audited firmware input')
    if os.path.realpath(rompath) != rompath:
        raise Refusal('audited firmware inputs changed before the emulator started')
    check_mounts(rompath, manifest['excluded'], mountinfo)
    if snapshot(rompath) != manifest['entries']:
        raise Refusal('audited firmware inputs changed before the emulator started')


VAULT_OPTIONS = {'-homepath': 'home', '-cfg_directory': 'cfg', '-nvram_directory': 'nvram',
                 '-input_directory': 'input', '-state_directory': 'state', '-snapshot_directory': 'snap',
                 '-diff_directory': 'diff', '-comment_directory': 'comment'}
SOCKET_TEMPLATE = 'socket.127.0.0.1:@PORT@'


def launch_rompath(argv):
    if argv.count('-rompath') != 1 or argv.index('-rompath') + 1 >= len(argv):
        raise Refusal('malformed emulator argv')
    return argv[argv.index('-rompath') + 1]


def emulator_argv(template, rompath, vault, port):
    if launch_rompath(template) != rompath:
        raise Refusal('the emulator rompath is not the audited firmware input')
    if template.count('-bitb') != 1 or any(template.count(option) > 1 for option in VAULT_OPTIONS):
        raise Refusal('malformed emulator argv')
    argv = list(template)
    designated = {template.index('-rompath') + 1}
    for index, word in enumerate(template[:-1]):
        value = template[index + 1]
        if word in VAULT_OPTIONS:
            if value != '@VAULT@/' + VAULT_OPTIONS[word]:
                raise Refusal('malformed emulator vault argument')
            argv[index + 1] = f'{vault}/{VAULT_OPTIONS[word]}'
            designated.add(index + 1)
        elif word == '-bitb':
            if value != SOCKET_TEMPLATE:
                raise Refusal('malformed emulator serial argument')
            argv[index + 1] = f'socket.127.0.0.1:{port}'
            designated.add(index + 1)
    if '-bitb' not in template[:-1]:
        raise Refusal('malformed emulator serial argument')
    if any('@VAULT@' in word or '@PORT@' in word for index, word in enumerate(template) if index not in designated):
        raise Refusal('unresolved emulator argv placeholder')
    return argv


def emulator_environment(vault):
    return {'HOME': str(vault / 'home'), 'LC_ALL': 'C', 'LANG': 'C', 'SDL_VIDEODRIVER': 'dummy',
            'TTEST_FIRMWARE_SCREEN': str(vault / 'display')}


def start_emulator(argv, vault, out, err):
    return subprocess.Popen(
        argv, cwd=vault, stdin=subprocess.DEVNULL, stdout=out, stderr=err, close_fds=True,
        env=emulator_environment(vault), preexec_fn=parent_death_signal)


def make_vault():
    return Path(tempfile.mkdtemp(prefix=VAULT_PREFIX, dir=VAULT_ROOT))


def populate_vault(vault):
    os.chmod(vault, 0o700)
    for name in VAULT_DIRECTORIES:
        (vault / name).mkdir(mode=0o700)


def bridge_pty():
    master, slave = os.openpty()
    tty.setraw(slave)
    attributes = termios.tcgetattr(slave)
    attributes[3] &= ~(termios.ECHO | termios.ICANON)
    termios.tcsetattr(slave, termios.TCSANOW, attributes)
    fcntl.ioctl(slave, termios.TIOCSWINSZ, struct.pack('HHHH', ROWS, COLS, 0, 0))
    return master, slave


def listen():
    listener = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    listener.bind(('127.0.0.1', 0))
    listener.listen(1)
    return listener


def parent_death_signal():
    ctypes.CDLL(None, use_errno=True).prctl(1, signal.SIGKILL)


def socket_inodes(pid):
    inodes = set()
    try:
        for entry in os.scandir(f'/proc/{pid}/fd'):
            target = os.readlink(entry.path)
            if target.startswith('socket:['):
                inodes.add(int(target[8:-1]))
    except OSError:
        pass
    return inodes


def tcp_inode(local, remote, table='/proc/net/tcp'):
    def encode(address):
        host, port = address
        return '%08X:%04X' % (struct.unpack('<I', socket.inet_aton(host))[0], port)

    for line in Path(table).read_text().splitlines()[1:]:
        fields = line.split()
        if fields[1] == encode(local) and fields[2] == encode(remote):
            return int(fields[9])
    return None


def owned_peer(connection, emulator):
    inode = tcp_inode(connection.getpeername(), connection.getsockname())
    if inode is None or inode not in socket_inodes(emulator.pid):
        raise Refusal('the bridge peer is not the launched emulator')


def accept(listener, emulator, timeout=20):
    deadline = time.monotonic() + timeout
    while time.monotonic() < deadline:
        if emulator.poll() is not None:
            raise Refusal('the emulator exited before it opened the serial line')
        ready, _, _ = select.select([listener], [], [], 0.05)
        if ready:
            connection, _ = listener.accept()
            owned_peer(connection, emulator)
            return connection
    raise Refusal('the emulator did not open the serial line')


def start_child(runner, slave):
    def controlling():
        fcntl.ioctl(0, termios.TIOCSCTTY, 0)

    return subprocess.Popen(runner, stdin=slave, stdout=slave, stderr=slave, close_fds=True,
                            start_new_session=True, preexec_fn=controlling)


def write_all(fd, data):
    view = memoryview(data)
    while view:
        try:
            view = view[os.write(fd, view):]
        except BlockingIOError:
            select.select([], [fd], [], 1)


def relay(master, connection, child, emulator):
    connection.setblocking(False)
    os.set_blocking(master, False)
    while child.poll() is None:
        if emulator.poll() is not None:
            return 'emulator-exited'
        ready, _, _ = select.select([master, connection], [], [], 0.05)
        if master in ready:
            try:
                data = os.read(master, 65536)
            except BlockingIOError:
                data = None
            except OSError:
                data = b''
            if data == b'':
                return 'pty-closed'
            if data:
                write_all(connection.fileno(), data)
        if connection in ready:
            try:
                data = connection.recv(65536)
            except BlockingIOError:
                data = None
            if data == b'':
                return 'line-closed'
            if data:
                write_all(master, data)
    return 'child-exited'


def stop(process, grace=2):
    if process is None:
        return True
    if process.poll() is None:
        process.terminate()
        try:
            process.wait(grace)
        except subprocess.TimeoutExpired:
            process.kill()
            process.wait(grace)
    return process.poll() is not None


def publish(work, name, record):
    temporary = work / (name + '.tmp')
    temporary.write_text(json.dumps(record))
    os.replace(temporary, work / name)


def run(arguments):
    work = arguments['work']
    state = {'vault': None, 'emulator': None, 'child': None, 'listener': None, 'connection': None, 'pty': (),
             'closing': False}

    def interrupted(number, frame):
        if not state['closing']:
            state['closing'] = True
            raise SystemExit(128 + number)

    for number in (signal.SIGTERM, signal.SIGINT, signal.SIGHUP):
        signal.signal(number, interrupted)
    status = 70
    try:
        manifest = load_manifest(arguments['manifest'], arguments['digest'])
        check_netns()
        check_vault()
        recheck(manifest)
        vault = state['vault'] = make_vault()
        populate_vault(vault)
        for name, text in manifest['config']:
            (vault / 'cfg' / name).write_text(text)
        master, slave = state['pty'] = bridge_pty()
        listener = state['listener'] = listen()
        port = listener.getsockname()[1]
        argv = emulator_argv(manifest['argv'], manifest['rompath'], vault, port)
        recheck(manifest, rompath=launch_rompath(argv))
        with open(vault / 'logs/emulator.stdout', 'wb') as out, open(vault / 'logs/emulator.stderr', 'wb') as err:
            emulator = state['emulator'] = start_emulator(argv, vault, out, err)
        publish(work, 'firmware-route.json',
                {'vault': str(vault), 'display': str(vault / 'display'), 'emulator': emulator.pid, 'port': port})
        connection = state['connection'] = accept(listener, emulator)
        listener.close()
        state['listener'] = None
        child = state['child'] = start_child(arguments['runner'], slave)
        ending = relay(master, connection, child, emulator)
        if ending != 'child-exited':
            print(f'e2e-mame-route: {ending}', file=sys.stderr)
            stop(child)
        status = child.wait()
        if status < 0:
            status = 128 - status
        state['closing'] = True
    finally:
        state['closing'] = True
        teardown(work, state)
    return status


def teardown(work, state):
    reaped = [stop(state['child']), stop(state['emulator'])]
    for item in (state['connection'], state['listener']):
        if item is not None:
            item.close()
    for fd in state['pty']:
        os.close(fd)
    vault = state['vault']
    if vault is not None:
        shutil.rmtree(vault, ignore_errors=True)
    publish(work, 'firmware-teardown.json',
            {'vault': str(vault) if vault else None, 'vault_created': vault is not None,
             'vault_removed': vault is None or not vault.exists(), 'emulator_reaped': all(reaped),
             'bridge_closed': True, 'child_status': state['child'].returncode if state['child'] else None})


def main():
    try:
        return run(parse(sys.argv[1:]))
    except Refusal as refusal:
        print(f'e2e-mame-route: {refusal}', file=sys.stderr)
        return 78


if __name__ == '__main__':
    sys.exit(main())
