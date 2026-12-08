import fcntl
import hashlib
import json
import os
import stat
import struct
import subprocess
import sys
import termios

MANIFEST_KEYS = {'schema', 'mode', 'maiko', 'medley', 'shell', 'shell_realpath', 'startup', 'startup_sha256',
                 'logindir', 'vmem', 'netns', 'vault', 'child_env', 'child_record', 'route_record', 'control_link',
                 'control_directory', 'title', 'screen', 'runner', 'bootstrap', 'launcher', 'dispatcher'}
VAULT = '/dev/shm'
NETNS_HELPER = 'ttest-e2e-netns'
MEDLEY_SECRETS = ('TTEST_CONTROL_NONCE', 'TTEST_E2E_PLAN_SHA256')
MAIKO_CLEARED = MEDLEY_SECRETS + ('LDESHELL', 'TERM', 'LINES', 'COLUMNS')
STARTUP_SEALS = fcntl.F_SEAL_SEAL | fcntl.F_SEAL_SHRINK | fcntl.F_SEAL_GROW | fcntl.F_SEAL_WRITE


def fail(message, status=70):
    sys.stderr.write(f'e2e-medley-route: {message}\n')
    sys.exit(status)


def sha256_file(path):
    digest = hashlib.sha256()
    with open(path, 'rb') as stream:
        for block in iter(lambda: stream.read(1 << 20), b''):
            digest.update(block)
    return digest.hexdigest()


def write_exclusive(path, data, mode=0o600):
    descriptor = os.open(path, os.O_WRONLY | os.O_CREAT | os.O_EXCL | os.O_CLOEXEC | os.O_NOFOLLOW, mode)
    with os.fdopen(descriptor, 'wb') as stream:
        stream.write(data)


def bootstrap_record():
    argv = sys.orig_argv
    if len(argv) < 7 or argv[1:4] != ['-I', '-B', '-c'] or argv[5] != sys.argv[0]:
        fail('this stage was not started through the verifying bootstrap')
    return {'path': argv[5], 'sha256': argv[6], 'bootstrap': hashlib.sha256(argv[4].encode()).hexdigest()}


def expected_launcher(manifest):
    path, digest = manifest['launcher']
    return {'path': path, 'sha256': digest, 'bootstrap': hashlib.sha256(manifest['bootstrap'].encode()).hexdigest()}


def verified_stage(manifest):
    record = bootstrap_record()
    if record != expected_launcher(manifest):
        fail('this stage is not running the launcher copy the manifest authorized')
    return record


def store_file(entry):
    path, digest = entry
    if not (isinstance(path, str) and path.startswith('/nix/store/') and '/../' not in path):
        fail(f'{path!r} is not a store path')
    if sha256_file(path) != digest:
        fail(f'{path} does not match its pinned digest')
    return path


def listed_shells():
    with open('/etc/shells') as stream:
        return [line.strip() for line in stream if line.strip() and not line.startswith('#')]


def interfaces():
    with open('/proc/self/net/dev') as stream:
        return [line.split(':', 1)[0].strip() for line in stream.read().splitlines()[2:]]


def load_manifest(path, digest):
    with open(path, 'rb') as stream:
        data = stream.read()
    if hashlib.sha256(data).hexdigest() != digest:
        fail('manifest digest mismatch')
    manifest = json.loads(data)
    if set(manifest) != MANIFEST_KEYS or manifest['schema'] != 1 or manifest['mode'] not in ('vtchat', 'dmchat'):
        fail('malformed manifest')
    if (manifest['vault'] != VAULT or
            any(os.path.dirname(manifest[key]) != VAULT for key in ('child_env', 'control_link'))):
        fail('the per-run handoff files are not in the lease vault')
    return manifest


def control_index(runner):
    positions = [index for index, value in enumerate(runner) if value == '--control']
    if len(positions) != 1 or positions[0] + 1 >= len(runner) or not runner[positions[0] + 1].startswith('unix:/proc/'):
        fail('runner argv has no single /proc control address')
    return positions[0] + 1


def resolve_control(runner, directory):
    alias = runner[control_index(runner)][len('unix:'):]
    parts = alias.split('/')
    if (len(parts) != 6 or parts[:2] != ['', 'proc'] or parts[3] != 'fd' or not parts[2].isdecimal()
            or not parts[4].isdecimal() or not parts[5].startswith('control-') or not parts[5].endswith('.sock')):
        fail('unexpected control address')
    if os.readlink(f'/proc/{parts[2]}/fd/{parts[4]}') != directory:
        fail('the control socket is not in this instance directory')
    path = os.path.join(directory, parts[5])
    bound, named = os.stat(alias), os.lstat(path)
    if (not stat.S_ISSOCK(named.st_mode) or named.st_uid != os.getuid()
            or (bound.st_dev, bound.st_ino) != (named.st_dev, named.st_ino)):
        fail('the control path is not the bound control socket')
    return path, named.st_dev, named.st_ino


def launch(arguments):
    if len(arguments) < 4 or arguments[2] != '--':
        fail('usage: e2e-medley-route.py MANIFEST SHA256 -- RUNNER...', 64)
    manifest_path, digest, runner = arguments[0], arguments[1], arguments[3:]
    manifest = load_manifest(manifest_path, digest)
    if manifest['runner'] != runner:
        fail('runner argv differs from the manifest')
    verified_stage(manifest)
    lde, ldex = (store_file(entry) for entry in manifest['maiko'])
    sysout = store_file(manifest['medley'][0])
    if not sysout.endswith('/share/medley/loadups/full.sysout') or os.path.dirname(lde) != os.path.dirname(ldex):
        fail('unexpected Medley or maiko layout')
    for entry in manifest['medley'][1:]:
        store_file(entry)
    netns = store_file(manifest['netns'])
    if os.path.basename(netns) != NETNS_HELPER:
        fail('the namespace helper is not ttest-e2e-netns')
    if sha256_file(manifest['startup']) != manifest['startup_sha256']:
        fail('start-up file does not match its digest')
    shell = manifest['shell']
    if shell not in listed_shells() or os.path.realpath(shell) != manifest['shell_realpath']:
        fail('the CHAT shell is not the listed shell recorded in the policy')
    path, device, inode = resolve_control(runner, manifest['control_directory'])
    launcher_path, launcher_digest = manifest['launcher']
    os.execv(netns, [netns, '--parent', str(os.getppid()), '--', sys.executable, '-I', '-B', '-c', manifest['bootstrap'],
                     launcher_path, launcher_digest, '--inner', manifest_path, digest, path, str(device), str(inode)])


def vault_record():
    mounts = []
    with open('/proc/self/mountinfo') as stream:
        for line in stream:
            left, _, right = line.partition(' - ')
            if left.split()[4] == VAULT:
                mounts.append(right.split()[:2])
    info = os.lstat(VAULT)
    if (os.environ.get('TTEST_VAULT') != VAULT or not mounts or mounts[-1][0] != 'tmpfs'
            or not stat.S_ISDIR(info.st_mode) or info.st_uid != os.getuid() or stat.S_IMODE(info.st_mode) != 0o700):
        fail('the lease vault is not a private tmpfs')
    return {'root': VAULT, 'fstype': mounts[-1][0], 'source': mounts[-1][1], 'mode': stat.S_IMODE(info.st_mode)}


def startup_snapshot(manifest):
    with open(manifest['startup'], 'rb') as stream:
        data = stream.read()
    if hashlib.sha256(data).hexdigest() != manifest['startup_sha256']:
        fail('start-up file does not match its digest')
    descriptor = os.memfd_create('ttest-init', os.MFD_ALLOW_SEALING)
    written = 0
    while written < len(data):
        written += os.write(descriptor, data[written:])
    fcntl.fcntl(descriptor, fcntl.F_ADD_SEALS, STARTUP_SEALS)
    os.set_inheritable(descriptor, True)
    seals = fcntl.fcntl(descriptor, fcntl.F_GET_SEALS)
    held = os.pread(descriptor, len(data) + 1, 0)
    if seals != STARTUP_SEALS or hashlib.sha256(held).hexdigest() != manifest['startup_sha256']:
        fail('the sealed start-up snapshot does not hold the verified bytes')
    return descriptor, {'fd': descriptor, 'path': f'/proc/self/fd/{descriptor}', 'sha256': manifest['startup_sha256'],
                        'size': len(held), 'seals': seals}


def maiko_environment(manifest, startup):
    sysout = manifest['medley'][0][0]
    environment = {key: value for key, value in os.environ.items() if key not in MAIKO_CLEARED}
    environment.update({'MEDLEYDIR': sysout[:-len('/loadups/full.sysout')], 'LOGINDIR': manifest['logindir'],
                        'LDEINIT': startup['path'], 'LDESOURCESYSOUT': sysout,
                        'LDEDESTSYSOUT': os.path.join(manifest['vmem'], 'lisp.virtualmem'), 'LDEKBDTYPE': 'X',
                        'SHELL': manifest['shell']})
    return environment


def inner(arguments):
    if len(arguments) != 5:
        fail('usage: e2e-medley-route.py --inner MANIFEST SHA256 CONTROL DEVICE INODE', 64)
    manifest_path, digest, control_path, device, inode = arguments
    manifest = load_manifest(manifest_path, digest)
    launcher = verified_stage(manifest)
    helper = os.getppid()
    with open(f'/proc/{helper}/comm') as stream:
        if stream.read() != NETNS_HELPER + '\n':
            fail('the parent is not the lease namespace helper')
    vault = vault_record()
    dispatcher_path, dispatcher_digest = manifest['dispatcher']
    check = subprocess.run([sys.executable, '-I', '-B', '-c', manifest['bootstrap'], dispatcher_path, dispatcher_digest,
                            '--check-netns'], stdin=subprocess.DEVNULL, capture_output=True, timeout=35)
    if check.returncode != 0:
        fail('the dispatcher refused this network namespace: ' + check.stderr.decode(errors='replace').strip())
    links = interfaces()
    if links != ['lo']:
        fail('the lease network namespace has interfaces other than lo')
    named = os.lstat(control_path)
    if not stat.S_ISSOCK(named.st_mode) or (named.st_dev, named.st_ino) != (int(device), int(inode)):
        fail('the control socket changed before it was linked into the vault')
    os.symlink(control_path, manifest['control_link'])
    linked = os.stat(manifest['control_link'])
    if (linked.st_dev, linked.st_ino) != (named.st_dev, named.st_ino):
        fail('the vault control link does not reach the bound control socket')
    runner = list(manifest['runner'])
    runner[control_index(runner)] = 'unix:' + manifest['control_link']
    write_exclusive(manifest['child_env'],
                    json.dumps({'argv': runner, 'cwd': os.getcwd(), 'environ': dict(os.environ)}).encode())
    _, startup = startup_snapshot(manifest)
    namespaces = {kind: os.readlink(f'/proc/self/ns/{kind}') for kind in ('net', 'mnt', 'user')}
    write_exclusive(manifest['route_record'], json.dumps(
        {'pid': os.getpid(), 'helper': helper, 'check_netns': {'status': check.returncode},
         'namespaces': namespaces, 'interfaces': links, 'vault': vault, 'launcher': launcher, 'startup': startup,
         'control': {'path': control_path, 'link': manifest['control_link'], 'device': named.st_dev,
                     'inode': named.st_ino}}).encode())
    lde = manifest['maiko'][0][0]
    sysout = manifest['medley'][0][0]
    environment = maiko_environment(manifest, startup)
    os.chdir(manifest['logindir'])
    screen = manifest['screen']
    os.execve(lde, [lde, sysout, '-g', screen, '-sc', screen, '-title', manifest['title']], environment)


def child(arguments):
    if len(arguments) != 3:
        fail('usage: e2e-medley-route.py --child ENVIRONMENT RECORD SHELL-PID 3</proc/SHELL-PID/exe', 64)
    environment_path, record_path, shell_pid = arguments
    launcher = bootstrap_record()
    try:
        shell_exe = os.readlink('/proc/self/fd/3')
        os.close(3)
    except OSError:
        shell_exe = None
    with open(environment_path, 'rb') as stream:
        saved = json.loads(stream.read())
    os.unlink(environment_path)
    rows, cols, xpixel, ypixel = struct.unpack('HHHH', fcntl.ioctl(0, termios.TIOCGWINSZ, b'\0' * 8))
    parent = os.getppid()
    try:
        parent_exe = os.readlink(f'/proc/{parent}/exe')
    except OSError:
        parent_exe = None
    record = {'pid': os.getpid(), 'ppid': parent, 'parent_exe': parent_exe, 'term': os.environ.get('TERM'),
              'shell_exe': shell_exe, 'shell_pid': int(shell_pid) if shell_pid.isdigit() else None,
              'shell': os.environ.get('SHELL'), 'tty': os.ttyname(0), 'isatty': os.isatty(0),
              'winsize': [rows, cols, xpixel, ypixel], 'termios': [int(value) for value in termios.tcgetattr(0)[:4]],
              'network': os.readlink('/proc/self/ns/net'), 'interfaces': interfaces(), 'launcher': launcher}
    write_exclusive(record_path, json.dumps(record).encode())
    environment = dict(saved['environ'])
    if record['term'] is not None:
        environment['TERM'] = record['term']
    os.chdir(saved['cwd'])
    os.execvpe(saved['argv'][0], saved['argv'], environment)


def main():
    if len(sys.argv) > 1 and sys.argv[1] == '--child':
        child(sys.argv[2:])
    elif len(sys.argv) > 1 and sys.argv[1] == '--inner':
        inner(sys.argv[2:])
    else:
        launch(sys.argv[1:])


if __name__ == '__main__':
    main()
