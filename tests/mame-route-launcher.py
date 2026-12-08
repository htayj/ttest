import hashlib
import importlib.util
import json
import os
from pathlib import Path
import signal
import socket
import struct
import subprocess
import sys
import tempfile
import termios
import threading
import fcntl

ROOT = Path(__file__).resolve().parents[1]
spec = importlib.util.spec_from_file_location('mame_route', ROOT / 'scripts/e2e-mame-route.py')
L = importlib.util.module_from_spec(spec)
spec.loader.exec_module(L)

failures = []
ip_sockets = []


def no_ip_sockets(event, args):
    if (event == 'socket.__new__' and args[1] in (socket.AF_INET, socket.AF_INET6)
            or event in ('socket.bind', 'socket.connect') and isinstance(args[1], tuple)):
        ip_sockets.append(event)
        raise PermissionError(f'the offline launcher test refuses {event} on an IP socket')


sys.addaudithook(no_ip_sockets)


def check(label, condition):
    if not condition:
        failures.append(label)


def refused(label, function, text=''):
    try:
        function()
    except L.Refusal as refusal:
        if text not in str(refusal):
            failures.append(f'{label}: {refusal}')
        return
    failures.append(label)


def manifest_file(directory, data):
    path = Path(directory) / 'firmware-manifest.json'
    text = json.dumps(data).encode()
    path.write_bytes(text)
    return path, hashlib.sha256(text).hexdigest()


def launch_template(rompath):
    return ['/nix/store/x-mame-ttest/bin/mame-ttest', 'vt52', '-noreadconfig', '-rompath', rompath,
            '-homepath', '@VAULT@/home', '-cfg_directory', '@VAULT@/cfg', '-eia', 'null_modem',
            '-bitb', 'socket.127.0.0.1:@PORT@', '-video', 'none']

with tempfile.TemporaryDirectory() as scratch:
    work = Path(scratch)
    sets = work / 'sets'
    (sets / 'vt52').mkdir(parents=True)
    (sets / 'vt52' / 'a.bin').write_bytes(b'synthetic')
    entries = L.snapshot(str(sets))
    TEMPLATE = launch_template(str(sets))
    checkout = work / 'checkout'
    checkout.mkdir()
    good = {'schema': 2, 'argv': TEMPLATE, 'rompath': str(sets), 'entries': entries,
            'excluded': ['/nix/store', str(checkout)], 'config': [['vt52.cfg', '<x/>']]}
    path, digest = manifest_file(work, good)
    runner = ['bash', 'child.sh']
    parsed = L.parse([str(work), str(path), digest, '--', *runner])
    check('parse: runner after --', parsed['runner'] == runner)
    refused('parse: missing separator', lambda: L.parse([str(work), str(path), digest, *runner]))
    refused('parse: relative work', lambda: L.parse(['w', str(path), digest, '--', *runner]))
    refused('parse: manifest outside work', lambda: L.parse([str(work), '/tmp/m.json', digest, '--', *runner]))
    refused('parse: short digest', lambda: L.parse([str(work), str(path), digest[:-1], '--', *runner]))
    check('manifest: digest accepted', L.load_manifest(path, digest)['argv'] == TEMPLATE)
    refused('manifest: changed digest', lambda: L.load_manifest(path, '0' * 64), 'changed after planning')
    for label, change in (('extra key', dict(good, extra=1)), ('schema', dict(good, schema=1)),
                          ('no exclusions', {k: v for k, v in good.items() if k != 'excluded'}),
                          ('store not excluded', dict(good, excluded=[str(checkout)])),
                          ('relative exclusion', dict(good, excluded=['/nix/store', 'checkout'])),
                          ('empty argv word', dict(good, argv=TEMPLATE + [''])),
                          ('config path', dict(good, config=[['../x.cfg', '']]))):
        bad, bad_digest = manifest_file(work, change)
        refused(f'manifest: {label}', lambda b=bad, d=bad_digest: L.load_manifest(b, d))

    argv = L.emulator_argv(TEMPLATE, str(sets), '/dev/shm/ttest-firmware-abc', 4321)
    check('argv: vault substituted', argv[6] == '/dev/shm/ttest-firmware-abc/home')
    check('argv: port substituted', argv[12] == 'socket.127.0.0.1:4321')
    check('argv: other words unchanged', [w for i, w in enumerate(argv) if i not in (6, 8, 12)]
          == [w for i, w in enumerate(TEMPLATE) if i not in (6, 8, 12)])
    refused('argv: stray port placeholder', lambda: L.emulator_argv(TEMPLATE + ['@PORT@'], str(sets), '/v', 1),
            'placeholder')
    refused('argv: stray vault placeholder', lambda: L.emulator_argv(TEMPLATE + ['-x', '@VAULT@/y'], str(sets), '/v', 1),
            'placeholder')
    for label, rompath in (('placeholder', '/p/sets-@VAULT@'), ('port placeholder', '/p/sets-@PORT@'),
                           ('both placeholders', '/p/@VAULT@/@PORT@')):
        try:
            resolved = L.emulator_argv(launch_template(rompath), rompath, '/dev/shm/ttest-firmware-abc', 4321)
        except L.Refusal as refusal:
            resolved = [str(refusal)]
        check(f'argv: rompath with a {label} is unchanged', resolved[4:5] == [rompath] and resolved.count('-rompath') == 1)
    refused('argv: rompath differs from the audited input',
            lambda: L.emulator_argv(TEMPLATE, str(sets) + '-other', '/v', 1), 'not the audited firmware input')
    refused('argv: rompath twice', lambda: L.emulator_argv(TEMPLATE + ['-rompath', str(sets)], str(sets), '/v', 1),
            'malformed')
    refused('argv: no rompath', lambda: L.emulator_argv(TEMPLATE[:3] + TEMPLATE[5:], str(sets), '/v', 1), 'malformed')
    moved = list(TEMPLATE)
    moved[6] = '@VAULT@/cfg'
    refused('argv: vault argument names the wrong directory', lambda: L.emulator_argv(moved, str(sets), '/v', 1),
            'vault argument')
    embedded = list(TEMPLATE)
    embedded[6] = '/x@VAULT@/home'
    refused('argv: vault placeholder inside a vault argument', lambda: L.emulator_argv(embedded, str(sets), '/v', 1),
            'vault argument')
    serial = list(TEMPLATE)
    serial[12] = 'socket.127.0.0.2:@PORT@'
    refused('argv: serial argument', lambda: L.emulator_argv(serial, str(sets), '/v', 1), 'serial argument')
    refused('argv: no serial argument', lambda: L.emulator_argv(TEMPLATE[:11] + TEMPLATE[13:], str(sets), '/v', 1),
            'malformed')
    refused('argv: serial option last', lambda: L.emulator_argv(TEMPLATE[:11] + TEMPLATE[13:] + ['-bitb'], str(sets), '/v', 1),
            'serial argument')
    refused('argv: vault option twice', lambda: L.emulator_argv(TEMPLATE + ['-homepath', '@VAULT@/home'], str(sets), '/v', 1),
            'malformed')

    check('snapshot: stable', L.snapshot(str(sets)) == entries)
    L.recheck(good)
    os.utime(sets / 'vt52' / 'a.bin', (0, 0))
    refused('recheck: mtime change', lambda: L.recheck(good), 'changed')
    (sets / 'vt52' / 'a.bin').unlink()
    (sets / 'vt52' / 'a.bin').write_bytes(b'synthetic')
    refused('recheck: replaced file', lambda: L.recheck(L.load_manifest(path, digest)), 'changed')
    os.link(sets / 'vt52' / 'a.bin', work / 'hard')
    refused('snapshot: hard link', lambda: L.snapshot(str(sets)), 'link')
    (work / 'hard').unlink()
    os.symlink(sets / 'vt52' / 'a.bin', sets / 'vt52' / 'alias')
    refused('snapshot: symlink', lambda: L.snapshot(str(sets)), 'kind')
    (sets / 'vt52' / 'alias').unlink()
    os.symlink(sets, work / 'sets-alias')
    refused('recheck: launch rompath differs', lambda: L.recheck(good, rompath=str(sets) + '/'),
            'not the audited firmware input')
    refused('recheck: aliased rompath', lambda: L.recheck(dict(good, rompath=str(work / 'sets-alias'),
                                                               entries=L.snapshot(str(sets)))), 'changed')

    fixtures = ROOT / 'tests/fixtures/mame-route/mountinfo'

    def escape(path):
        return ''.join('\\%03o' % ord(c) if c in ' \t\n\\' else c for c in path)

    def table(name, excluded=str(checkout)):
        text = (fixtures / f'{name}.mountinfo').read_text()
        path = work / f'{name}.mountinfo'
        path.write_text(text.replace('@INPUT@', escape(str(sets))).replace('@EXCLUDED@', escape(excluded)))
        return path

    def admitted(label, function):
        try:
            function()
        except L.Refusal as refusal:
            failures.append(f'{label}: {refusal}')

    check('mounts: octal escapes', L.unescape('/a\\040b\\134c') == '/a b\\c')
    host = [('0:35', '/@nixos', '/'), ('0:35', '/@nixos/nix/store', '/nix/store'), ('0:54', '/@nixos-home', '/home'),
            ('0:54', '/@nixos-home/u/project', '/mnt/view'), ('0:60', '/', '/mnt/stack'), ('0:61', '/', '/mnt/stack')]
    check('mounts: subvolume identity', L.identities('/home/u/sets', host) == [('0:54', '/@nixos-home/u/sets')])
    check('mounts: mount root identity', L.identities('/home', host) == [('0:54', '/@nixos-home')])
    check('mounts: bind view identity', L.identities('/mnt/view/results', host) == [('0:54', '/@nixos-home/u/project/results')])
    check('mounts: stacked mounts', L.identities('/mnt/stack/a', host) == [('0:60', '/a'), ('0:61', '/a')])
    check('mounts: no prefix confusion', not L.overlap(('0:54', '/u/project-sets'), ('0:54', '/u/project')))
    check('mounts: device matters', not L.overlap(('0:55', '/u/project'), ('0:54', '/u/project')))
    mounted = dict(good, entries=L.snapshot(str(sets)))
    admitted('recheck: real mount table', lambda: L.recheck(mounted))
    for name in ('plain', 'unrelated-bind', 'other-device', 'unrelated-beneath-excluded'):
        admitted(f'recheck: {name}', lambda n=name: L.recheck(mounted, table(n)))
    for name in ('bind-of-excluded', 'bind-of-excluded-subtree', 'excluded-is-view-of-input'):
        refused(f'recheck: {name}', lambda n=name: L.recheck(mounted, table(n)), 'mounted view of an excluded location')
    for name in ('input-beneath-excluded', 'input-subtree-beneath-excluded', 'filesystem-beneath-excluded'):
        refused(f'recheck: {name}', lambda n=name: L.recheck(mounted, table(n)), 'mounted beneath an excluded location')
    refused('recheck: store view', lambda: L.recheck(mounted, table('bind-of-excluded', '/nix/store/abc-sets')),
            'mounted view of an excluded location')
    admitted('recheck: unrelated view', lambda: L.recheck(mounted, table('bind-of-excluded', '/srv/unrelated')))
    refused('recheck: bind-inside-input', lambda: L.recheck(mounted, table('bind-inside-input')), 'contains a mount point')
    refused('recheck: malformed', lambda: L.recheck(mounted, table('malformed')), 'unreadable mount table')

    mountinfo = work / 'mountinfo'
    mountinfo.write_text('1 2 0:3 / /dev/shm rw,nosuid - tmpfs tmpfs rw\n')
    os.environ['TTEST_VAULT'] = '/dev/shm'
    L.check_vault(mountinfo)
    mountinfo.write_text('1 2 0:3 / /dev/shm rw,nosuid - ext4 /dev/sda1 rw\n')
    refused('vault: not tmpfs', lambda: L.check_vault(mountinfo), 'tmpfs')
    os.environ['TTEST_VAULT'] = '/tmp'
    refused('vault: wrong path', lambda: L.check_vault(mountinfo), '/dev/shm')
    del os.environ['TTEST_VAULT']

    table = work / 'tcp'
    table.write_text('  sl  local_address rem_address   st tx_queue rx_queue tr tm->when retrnsmt   uid  timeout inode\n'
                     '   0: 0100007F:1F90 0100007F:0050 01 00000000:00000000 00:00000000 00000000  1000        0 4242 1\n')
    check('tcp: inode by address pair', L.tcp_inode(('127.0.0.1', 8080), ('127.0.0.1', 80), table) == 4242)
    check('tcp: no match', L.tcp_inode(('127.0.0.1', 8081), ('127.0.0.1', 80), table) is None)

    master, slave = L.bridge_pty()
    attributes = termios.tcgetattr(slave)
    check('pty: no echo', not attributes[3] & termios.ECHO)
    check('pty: no canonical mode', not attributes[3] & termios.ICANON)
    check('pty: no signals', not attributes[3] & termios.ISIG)
    check('pty: launcher-set 24x80',
          struct.unpack('HHHH', fcntl.ioctl(slave, termios.TIOCGWINSZ, b'\0' * 8))[:2] == (24, 80))
    machine, line = socket.socketpair()
    child_code = ('import os\n'
                  'data = b""\n'
                  'while len(data) < 256:\n'
                  '    data += os.read(0, 256 - len(data))\n'
                  'assert data == bytes(range(256)), data\n'
                  'os.write(1, bytes(reversed(range(256))))\n')
    child = L.start_child([sys.executable, '-I', '-c', child_code], slave)
    emulator = subprocess.Popen([sys.executable, '-I', '-c', 'import time; time.sleep(30)'])
    endings = []
    thread = threading.Thread(target=lambda: endings.append(L.relay(master, line, child, emulator)))
    thread.start()
    machine.sendall(bytes(range(256)))
    machine.settimeout(10)
    received = b''
    while len(received) < 256:
        chunk = machine.recv(4096)
        if not chunk:
            break
        received += chunk
    thread.join(15)
    check('bridge: all 256 byte values pass both ways unchanged', received == bytes(reversed(range(256))))
    check('bridge: relay ends when the child exits', endings == ['child-exited'] and child.wait(5) == 0)
    machine.settimeout(0.3)
    try:
        extra = machine.recv(16)
    except socket.timeout:
        extra = b''
    check('bridge: no echo or trailing bytes', extra == b'')
    check('teardown: emulator reaped', L.stop(emulator) and emulator.poll() is not None)
    stubborn = subprocess.Popen([sys.executable, '-I', '-c',
                                 'import signal, time\nsignal.signal(signal.SIGTERM, signal.SIG_IGN)\n'
                                 'print("ready", flush=True)\ntime.sleep(60)'], stdout=subprocess.PIPE)
    stubborn.stdout.readline()
    check('teardown: TERM then KILL', L.stop(stubborn, grace=0.5) and stubborn.returncode == -signal.SIGKILL)
    for fd in (master, slave):
        os.close(fd)
    machine.close()
    line.close()

    started_vault = work / 'started-vault'
    started_vault.mkdir(mode=0o700)
    expected_environment = {'HOME': f'{started_vault}/home', 'LC_ALL': 'C', 'LANG': 'C', 'SDL_VIDEODRIVER': 'dummy',
                            'TTEST_FIRMWARE_SCREEN': f'{started_vault}/display'}
    check('emulator: environment is exactly the vault, C locale and headless SDL video',
          L.emulator_environment(started_vault) == expected_environment)
    report_code = ('import json, os, sys\n'
                   'print(json.dumps({"argv": sys.argv[1:], "cwd": os.getcwd(), "env": dict(os.environ),'
                   ' "stdin": sys.stdin.read()}))\n')
    started_argv = [sys.executable, '-I', '-c', report_code, '-video', 'none', '-bitb', 'socket.127.0.0.1:4321']
    with open(work / 'started.stdout', 'wb') as out, open(work / 'started.stderr', 'wb') as err:
        started = L.start_emulator(started_argv, started_vault, out, err)
    check('emulator: stand-in exits', started.wait(10) == 0)
    started_report = json.loads((work / 'started.stdout').read_text())
    check('emulator: argv passed unchanged', started_report['argv'] == started_argv[4:])
    check('emulator: runs in the vault', started_report['cwd'] == str(started_vault))
    check('emulator: receives only the launcher environment', started_report['env'] == expected_environment)
    check('emulator: no display variable reaches the emulator',
          not {'DISPLAY', 'WAYLAND_DISPLAY', 'XAUTHORITY'} & set(started_report['env']))
    check('emulator: stdin is closed', started_report['stdin'] == '')

    vault_root = work / 'vault'
    vault_root.mkdir(mode=0o700)
    L.VAULT_ROOT = vault_root
    vault = L.make_vault()
    L.populate_vault(vault)
    check('vault: private mode', (vault.stat().st_mode & 0o777) == 0o700 and vault.name.startswith('ttest-firmware-'))
    check('vault: state directories', all((vault / name).is_dir() for name in L.VAULT_DIRECTORIES))

    def teardown_record(label, arguments):
        record_path = Path(arguments['work']) / 'firmware-teardown.json'
        if record_path.exists():
            record_path.unlink()
        refused(label, lambda: L.run(arguments))
        record = json.loads(record_path.read_text()) if record_path.exists() else None
        check(f'{label}: refusal records a teardown without a vault',
              record == {'vault': None, 'vault_created': False, 'vault_removed': True, 'emulator_reaped': True,
                         'bridge_closed': True, 'child_status': None})
        check(f'{label}: no route record', not (Path(arguments['work']) / 'firmware-route.json').exists())

    run_work = work / 'run-work'
    run_work.mkdir()
    run_manifest, run_digest = manifest_file(run_work, dict(good, entries=L.snapshot(str(sets))))
    teardown_record('run: changed manifest', L.parse([str(run_work), str(run_manifest), '0' * 64, '--', 'true']))
    saved_netns = L.check_netns

    def outside_lease():
        raise L.Refusal('the firmware route runs only inside the lease network namespace')

    L.check_netns = outside_lease
    teardown_record('run: outside the lease', L.parse([str(run_work), str(run_manifest), run_digest, '--', 'true']))
    L.check_netns = lambda: None
    os.environ['TTEST_VAULT'] = '/tmp'
    teardown_record('run: wrong vault', L.parse([str(run_work), str(run_manifest), run_digest, '--', 'true']))
    del os.environ['TTEST_VAULT']
    marked = work / 'private' / 'sets-@VAULT@'
    (marked / 'vt52').mkdir(parents=True)
    (marked / 'vt52' / 'a.bin').write_bytes(b'synthetic')
    marked_manifest = dict(good, argv=launch_template(str(marked)), rompath=str(marked), entries=L.snapshot(str(marked)))
    marked_work = work / 'marked-work'
    marked_work.mkdir()
    marked_path, marked_digest = manifest_file(marked_work, marked_manifest)
    launched = []

    def capture(argv, vault, out, err):
        launched.append((list(argv), vault))
        raise L.Refusal('stand-in emulator not started')

    class StandInListener:
        closed = False

        def getsockname(self):
            return ('127.0.0.1', 4321)

        def close(self):
            self.closed = True

    listeners = []

    def stand_in_listen():
        listeners.append(StandInListener())
        return listeners[-1]

    saved_vault, saved_start, saved_listen = L.check_vault, L.start_emulator, L.listen
    L.check_netns, L.check_vault, L.start_emulator, L.listen = (lambda: None), (lambda: None), capture, stand_in_listen
    refused('run: stand-in emulator',
            lambda: L.run(L.parse([str(marked_work), str(marked_path), marked_digest, '--', 'true'])), 'stand-in emulator')
    L.check_vault, L.start_emulator, L.listen = saved_vault, saved_start, saved_listen
    check('run: the emulator was reached once', len(launched) == 1)
    check('run: one stand-in listener, closed by teardown', len(listeners) == 1 and listeners[0].closed)
    if launched:
        launch_argv, launch_vault = launched[0]
        check('run: -rompath reaches launch byte-for-byte unchanged',
              os.fsencode(launch_argv[launch_argv.index('-rompath') + 1]) == os.fsencode(str(marked)))
        expected = list(marked_manifest['argv'])
        expected[6], expected[8] = f'{launch_vault}/home', f'{launch_vault}/cfg'
        port = launch_argv[12].removeprefix('socket.127.0.0.1:')
        expected[12] = f'socket.127.0.0.1:{port}'
        check('run: only the vault and serial arguments are substituted', launch_argv == expected and port.isdigit())
        marked_record = json.loads((marked_work / 'firmware-teardown.json').read_text())
        check('run: stand-in launch tears the vault down',
              marked_record['vault_created'] and marked_record['vault_removed'] and not Path(marked_record['vault']).exists())
    L.check_netns = saved_netns
    for handler in (signal.SIGTERM, signal.SIGINT, signal.SIGHUP):
        signal.signal(handler, signal.SIG_DFL)
    check('run: refusals leave no vault', [p.name for p in vault_root.iterdir()] == [vault.name])

check('offline: no IP socket was opened', ip_sockets == [])

if failures:
    print('\n'.join(failures), file=sys.stderr)
    sys.exit(1)
print('mame-route-launcher: all checks passed')
