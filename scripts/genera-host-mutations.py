import difflib
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys


HERE = Path(__file__).resolve()
ROOT = HERE.parents[1]
SOURCE = ROOT / 'scripts/e2e-netns.c'
DISPATCH = ROOT / 'scripts/e2e-dispatch.py'
GATE = ROOT / 'scripts/genera-host-acceptance.py'
CADR = ROOT / 'scripts/cadr-host-acceptance.py'
PACKAGE_CHECK = ROOT / 'nix/netns-binary-check.py'
HELPER = 'ttest-e2e-netns'
MASKS = '{ "/run", "/tmp", "/home", "/var", "/root", "/nix/var" }'
OPTIONAL = '{ "/mnt", "/dev/mqueue", "/gnu", "/etc/nixos" }'
FRAME = re.compile(r'^  File "[^"]+", line \d+, in (\w+)$')
EXCEPTION = re.compile(r'^[\w.]+(?:Error|Exception): .+$')
EXTERNAL = ('autofs', 'nfs', 'nfs4', 'cifs', 'fuse.sshfs')
HELD = 'TTEST_MUTANT_HELD_DIRECTORY'
PLANT = 'TTEST_CADR_PLANT'
CONNECT = '        connect(fd, (const struct sockaddr *)&c->bridge, sizeof(c->bridge)) ||\n'
PAUSE = (CONNECT, '        raise(SIGSTOP) ||\n' + CONNECT)
HOST_DRAIN = '    if (drain(host[0], &drained[1]) || drain(host[1], &drained[3])) goto down;\n'
PUMP_CONFINED = '        close_except((int[]){ in, out, count }, 3) || confine_pump()) _exit(70);\n'
PUMP_LOOP = '    for (;;) {\n        long n = syscall(SYS_read, in, buffer, sizeof(buffer));\n'
PUMP_KILLED = 'await_ready: ValueError: relay down: pump-signal value=31'
PUMP_PLANTS = {
    'C7-pump-socket-after-seccomp': 'SYS_socket, AF_INET, SOCK_DGRAM, 0',
    'C7-pump-wait4-after-seccomp': 'SYS_wait4, -1, NULL, 0, NULL',
    'C7-pump-ppoll-after-seccomp': 'SYS_ppoll, NULL, 0, &(struct timespec){ 0, 0 }, NULL, 8',
    'C7-pump-kill-after-seccomp': 'SYS_kill, relay, 0',
}
RELAY_ONLY = sorted(f'C7-pump-{call}-after-seccomp' for call in ('wait4', 'ppoll', 'kill'))


def unmask(listing, path):
    entries = listing[2:-2].split(', ')
    return listing, '{ ' + ', '.join(e for e in entries if e != f'"{path}"') + ' }'


def without_parent_signal(name):
    anchor = f'prctl(PR_SET_NAME, "ttest-cadr-{name}") || '
    return anchor + 'prctl(PR_SET_PDEATHSIG, SIGKILL) || ', anchor


def loopback_witness(source_port, address, port):
    anchor = '    why = "host-socket";\n'
    return anchor, anchor + f'''    if (!c->synthetic) goto down;
    int witness = socket(AF_INET, SOCK_DGRAM | SOCK_CLOEXEC, 0);
    struct sockaddr_in local = {{ .sin_family = AF_INET, .sin_port = htons({source_port}),
                                 .sin_addr.s_addr = htonl(INADDR_LOOPBACK) }};
    struct sockaddr_in other = {{ .sin_family = AF_INET, .sin_port = htons({port}) }};
    if (witness < 0 || setsockopt(witness, SOL_SOCKET, SO_BINDTODEVICE, "lo", 3) ||
        inet_pton(AF_INET, "{address}", &other.sin_addr) != 1 ||
        bind(witness, (struct sockaddr *)&local, sizeof(local)) ||
        connect(witness, (struct sockaddr *)&other, sizeof(other)) || write(witness, "test", 4) != 4 ||
        close(witness)) goto down;
'''


def after_host_drain(body):
    return HOST_DRAIN, HOST_DRAIN + '    if (!c->synthetic) goto down;\n' + body


def own_stray(sender, opening='', closing=''):
    return after_host_drain(opening + f'''    struct sockaddr_in other = {{ .sin_family = AF_INET, .sin_port = htons(32103) }};
    if (inet_pton(AF_INET, "127.0.0.4", &other.sin_addr) != 1 ||
        sendto({sender}, "test", 4, 0, (struct sockaddr *)&other, sizeof(other)) != 4) goto down;
''' + closing)


def pump_plant(call):
    return PUMP_LOOP, f'    syscall({call});\n' + PUMP_LOOP


CADR_REVIEW = {
    'C10-cadr-mask-removed': (
        'C10', 'visible_tree: ValueError: missing private mount',
        [('    if (masked_view(&c->keeps, uid, CADR_HOSTS)) return fail("cadr view");',
          '    if (mount("fixture", "/var", "tmpfs", MS_NODEV | MS_NOSUID, "mode=0555") ||\n'
          '        masked_view(&c->keeps, uid, CADR_HOSTS) || umount2("/var", MNT_DETACH)) return fail("cadr view");')]),
    'C12-relay-no-parent-signal': (
        'C12', 'kill_after_ready: ValueError: helper kill left live lease resources', [without_parent_signal('relay')]),
    'C12-pump-no-parent-signal': (
        'C12', 'kill_after_ready: ValueError: relay kill left live lease resources', [without_parent_signal('pump')]),
    'C6-own-stray-from-host-port': (
        'C6', 'check_frames: ValueError: unexpected outer UDP datagram', [own_stray('host[0]')]),
    'C6-own-stray-new-socket': (
        'C6', 'check_frames: ValueError: unexpected outer UDP datagram',
        [own_stray('stray', '    int stray = socket(AF_INET, SOCK_DGRAM | SOCK_CLOEXEC, 0);\n    if (stray < 0) goto down;\n',
                   '    if (close(stray)) goto down;\n')]),
    'C6-stray-fresh-port': (
        'C6', 'check_frames: ValueError: unexpected outer UDP datagram', [loopback_witness(0, '127.0.0.9', 9)]),
    'C6-own-tcp-connect': (
        'C6', 'check_frames: ValueError: unexpected outer IPv4 protocol 6',
        [after_host_drain('''    int stray = socket(AF_INET, SOCK_STREAM | SOCK_CLOEXEC, 0);
    struct sockaddr_in other = { .sin_family = AF_INET, .sin_port = htons(32103) };
    if (stray < 0 || inet_pton(AF_INET, "127.0.0.4", &other.sin_addr) != 1 ||
        (connect(stray, (struct sockaddr *)&other, sizeof(other)) && errno != ECONNREFUSED) || close(stray)) goto down;
''')]),
    'C6-own-ipv6-datagram': (
        'C6', 'check_frames: ValueError: outer IPv6 frame',
        [after_host_drain('''    int stray = socket(AF_INET6, SOCK_DGRAM | SOCK_CLOEXEC, 0);
    struct sockaddr_in6 other = { .sin6_family = AF_INET6, .sin6_port = htons(32103), .sin6_addr = in6addr_loopback };
    if (stray < 0 || sendto(stray, "test", 4, 0, (struct sockaddr *)&other, sizeof(other)) != 4 || close(stray)) goto down;
''')]),
    'C12-relay-double-fork-time-bomb': (
        'C12', 'exact_processes: ValueError: unexpected process at ready: ttest-cadr-pump',
        [after_host_drain('''    pid_t bomb = fork();
    if (bomb < 0) goto down;
    if (!bomb) {
        if (setsid() < 0) _exit(1);
        pid_t grandchild = fork();
        if (grandchild) _exit(grandchild < 0);
        if (close_range(0, ~0U, 0) || prctl(PR_SET_NAME, "ttest-cadr-pump")) _exit(1);
        sleep(1200);
        int stray = socket(AF_INET, SOCK_DGRAM | SOCK_CLOEXEC, 0);
        struct sockaddr_in other = { .sin_family = AF_INET, .sin_port = htons(32103) };
        if (stray < 0 || inet_pton(AF_INET, "127.0.0.4", &other.sin_addr) != 1 ||
            sendto(stray, "test", 4, 0, (struct sockaddr *)&other, sizeof(other)) != 4) _exit(1);
        _exit(0);
    }
    int bomb_status = -1;
    if (waitpid(bomb, &bomb_status, 0) != bomb || bomb_status) goto down;
''')]),
    'C7-relay-extra-unix-descriptor': (
        'C7', 'relay_confinement: ValueError: relay descriptor set',
        [after_host_drain('    if (socket(AF_UNIX, SOCK_DGRAM | SOCK_CLOEXEC, 0) < 0) goto down;\n')]),
    'C7-pump-runs-relay-table': (
        'C7', 'pump plants accepted: ' + ', '.join(RELAY_ONLY),
        [(PUMP_CONFINED, PUMP_CONFINED.replace('confine_pump', 'confine_relay') +
          '    syscall(SYS_wait4, -1, NULL, 0, NULL);\n')], 'production'),
}


MUTANTS = {
    **CADR_REVIEW,
    'L3-inherited-inet-socket': (
        'T6', 'check_inner_descriptors: ValueError: unexpected inner descriptor: socket',
        [('    pid_t helper = getpid();\n',
          '    pid_t helper = getpid();\n    if (socket(AF_INET, SOCK_DGRAM, 0) < 0) return 70;\n')]),
    'L3-inherited-scratch-directory': (
        'T7', 'check_inner_descriptors: ValueError: unexpected inner descriptor: directory',
        [('    pid_t helper = getpid();\n',
          '    pid_t helper = getpid();\n    const char *held = getenv("' + HELD + '");\n'
          '    if (!held || open(held, O_RDONLY | O_DIRECTORY) < 0) return 70;\n')]),
    'T6-outer-inet-socket': (
        'T6', 'host_attribution: ValueError: outer socket not in UNIX table',
        [('    child_pid = child;\n',
          '    child_pid = child;\n    if (socket(AF_INET, SOCK_DGRAM | SOCK_CLOEXEC, 0) < 0) return 70;\n')]),
    **{f'T7-unmask{path.replace("/", "-")}': ('T7', 'visible_tree: ValueError: missing private mount',
                                              [unmask(MASKS, path)])
       for path in ('/tmp', '/home', '/var', '/root', '/nix/var')},
    'T7-unmask-run': ('V1', 'ttest-e2e-netns: current system: File exists', [unmask(MASKS, '/run')]),
    'T7-working-directory-kept': (
        'T7', 'check_working_directory: ValueError: working directory outside root',
        [('    if (chdir("/")) return -1;\n', '')]),
    'T4-capabilities-kept': (
        'T4', 'capabilities: ValueError: CapBnd',
        [('    if (drop_capabilities()) return fail("capabilities");\n', '')]),
    'N2-ipv6-on-loopback': (
        'N2', 'inspect_inner: ValueError: IPv6',
        [('sysctl_set("ipv6/conf/all", "disable_ipv6", "1") ||\n           ', '')]),
    'N3-tap-mac': ('N3', 'inspect_inner: ValueError: tap MAC', [('0, 0, 0, 0, 0x25 }', '0, 0, 0, 0, 0x26 }')]),
    'N4-neighbour-not-permanent': (
        'N4', 'inspect_inner: ValueError: permanent neighbour', [('ATF_PERM | ATF_COM;', 'ATF_COM;')]),
    'N5-send-redirects': ('N5', 'inspect_inner: ValueError: send_redirects', [(', "send_redirects" }', ' }')]),
    'N6-port-floor': (
        'N6', 'inspect_inner: ValueError: port floor',
        [('"ip_unprivileged_port_start", "23"', '"ip_unprivileged_port_start", "24"')]),
    'T2-wide-connected-route': (
        'T2', 'inspect_inner: ValueError: connected route', [('"255.255.255.0"', '"255.255.0.0"')]),
    'T8-hostname': (
        'T8', 'inspect_inner: ValueError: hostname',
        [('sethostname("genera-museum", strlen("genera-museum"))',
          'sethostname("genera-mutant", strlen("genera-mutant"))')]),
    'V2-dns-lookup': (
        'V2', 'inspect_inner: ValueError: files-only lookup', [('hosts: files\\n")', 'hosts: files dns\\n")')]),
    'V3-host-sysfs': (
        'V3', 'inspect_inner: ValueError: sysfs',
        [('    return mount("sysfs", "/sys", "sysfs", MS_RDONLY | MS_NODEV | MS_NOSUID | MS_NOEXEC, NULL);\n',
          '    return 0;\n')]),
    'V1-writable-keep': (
        'V1', 'inspect_inner: ValueError: read-only keep',
        [('restore_directory(dirs[i], keeps->path[i], 1)', 'restore_directory(dirs[i], keeps->path[i], 0)')]),
    'V4-no-vault': (
        'V4', 'inspect_inner: ValueError: vault',
        [('    if (mount_vault(size)) return fail("vault");\n', '    (void)size;\n')]),
    'C7-pump-allowlist-widened': (
        'C7', 'binary: ValueError: binary pump seccomp filter differs from contract',
        [('PUMP_ALLOW(exit), PUMP_ALLOW(exit_group)', 'PUMP_ALLOW(exit), PUMP_ALLOW(socket), PUMP_ALLOW(exit_group)')]),
    **{name: ('C7', PUMP_KILLED, [pump_plant(call)]) for name, call in PUMP_PLANTS.items()},
    'C3-arm-not-consumed': (
        'C3', 'consumed: ValueError: arm record not consumed',
        [('renameat2(arm, c->generation, spent, c->generation, RENAME_NOREPLACE)',
          'linkat(arm, c->generation, spent, c->generation, 0)')]),
    'C2-relay-conf-mode-unchecked': (
        'C2', 'refused: ValueError: relay.conf mode 0640 not refused',
        [('(st->st_mode & 07777) == 0600 && ', '')]),
    'C6-host-socket-unconnected': (
        'C6', 'host_sockets: ValueError: host socket rows',
        [(CONNECT, ''),
         ('    struct sockaddr_in name, peer;\n    socklen_t name_length = sizeof(name), peer_length = sizeof(peer);\n',
          '    struct sockaddr_in name;\n    socklen_t name_length = sizeof(name);\n'),
         ('    if (!result && (getpeername(fd, (struct sockaddr *)&peer, &peer_length) ||\n'
          '                    peer_length != sizeof(peer) || !same_address(&peer, &c->bridge))) {\n'
          '        errno = ENOTCONN;\n        result = -1;\n    }\n', '')]),
    'C9-extra-host-socket-inherited': (
        'C9', 'check_descriptors: ValueError: unexpected inner descriptor: socket',
        [('        if (socketpair(AF_UNIX, SOCK_SEQPACKET | SOCK_CLOEXEC, 0, pair)) return fail("relay pair");\n',
          '        if (socketpair(AF_UNIX, SOCK_SEQPACKET | SOCK_CLOEXEC, 0, pair)) return fail("relay pair");\n'
          '        if (socket(AF_INET, SOCK_DGRAM, 0) < 0) return fail("relay pair");\n')]),
    'C5-cadr-ipv6-on': (
        'C5', 'check_network: ValueError: IPv6', [('    if (disable_ipv6()) return fail("ipv6");\n', '')]),
    'K2-cadr-capabilities-kept': (
        'K2', 'capabilities: ValueError: CapBnd',
        [('    return drop_capabilities() ? fail("cadr capabilities") : 0;\n', '    return 0;\n')]),
    'C6-planted-not-drained': (
        'C6', 'status_counts: ValueError: status counts u-out',
        [PAUSE, (HOST_DRAIN, '')], 'plant'),
}


def exposed(path, mounts):
    if not os.path.isdir(path):
        return None
    if os.access(path, os.W_OK):
        return 'visible_tree: ValueError: writable directory outside private mounts'
    if any(kind in EXTERNAL and (point == path or point.startswith(path + '/')) for point, kind in mounts):
        return 'visible_tree: ValueError: unmasked external mount'
    return None


def optional_mutants():
    mounts = [(fields[4], fields[fields.index('-') + 1])
              for fields in map(str.split, Path('/proc/self/mountinfo').read_text().splitlines())]
    found, skipped = {}, {}
    for path in OPTIONAL[2:-2].replace('"', '').split(', '):
        expected = exposed(path, mounts)
        if expected:
            found[f'T7-unmask{path.replace("/", "-")}'] = ('T7', expected, [unmask(OPTIONAL, path)])
        else:
            skipped[path] = 'absent, or neither writable nor holding an external mount: the gate makes no claim'
    return found, skipped


def reasons(stderr):
    found = []
    frame = None
    for line in stderr.splitlines():
        if line.startswith('Traceback '):
            frame = None
        elif match := FRAME.match(line):
            if match[1] != 'require':
                frame = match[1]
        elif EXCEPTION.match(line):
            found.append(f'{frame or "<module>"}: {line}')
            frame = None
        elif line.startswith(HELPER + ': '):
            found.append(line)
    return found


def require(ok, label):
    if not ok:
        raise ValueError(label)


def digest(data):
    return hashlib.sha256(data).hexdigest()


def embedded(binary, pattern):
    found = set(re.findall(pattern, binary))
    require(len(found) == 1, f'production helper embeds {len(found)} matches for {pattern!r}')
    return found.pop().decode()


def mutate(original, edits):
    text = original
    for old, new in edits:
        require(text.count(old) == 1, f'mutation anchor not unique: {old!r}')
        text = text.replace(old, new)
    require(text != original, 'mutation changed nothing')
    return text


def build(directory, text, python, dispatch):
    directory.mkdir()
    source = directory / 'e2e-netns.c'
    source.write_text(text)
    binary = directory / 'bin' / HELPER
    binary.parent.mkdir()
    subprocess.run([os.environ.get('CC', 'cc'), '-std=c11', '-O2', '-Wall', '-Wextra', '-Werror',
                    f'-DTTEST_DISPATCH_PYTHON="{python}"', f'-DTTEST_DISPATCH_SCRIPT="{dispatch}"',
                    source, '-o', binary], check=True)
    check = subprocess.run([sys.executable, '-IB', PACKAGE_CHECK, binary], capture_output=True, text=True)
    return binary, check.returncode, reasons(check.stderr)


def gate(bin_directory, held):
    path = os.pathsep.join(filter(None, (str(bin_directory) if bin_directory else None, os.environ['PATH'])))
    run = subprocess.run([sys.executable, '-I', DISPATCH, '--runners', '1', '--', sys.executable, '-IB', GATE],
                         capture_output=True, text=True, env=dict(os.environ, PATH=path, **{HELD: str(held)}),
                         timeout=900)
    return run.returncode, reasons(run.stderr), run.stdout


def cadr_gate(bin_directory, scratch, plant=False):
    path = os.pathsep.join(filter(None, (str(bin_directory) if bin_directory else None, os.environ['PATH'])))
    env = {k: v for k, v in os.environ.items() if k != PLANT}
    run = subprocess.run([sys.executable, '-IB', CADR, '--candidate', scratch], capture_output=True, text=True,
                         env=dict(env, PATH=path, **({PLANT: '1'} if plant else {})), timeout=900)
    return run.returncode, reasons(run.stderr), run.stdout


def report_of(stdout):
    lines = stdout.strip().splitlines()
    try:
        report = json.loads(lines[-1]) if lines else None
    except json.JSONDecodeError:
        return None
    return report if isinstance(report, dict) else None


def accepted(status, stdout, binary):
    report = report_of(stdout)
    return (status == 0 and report is not None
            and all(report.get(k) is True for k in ('closed', 'genera-tap', 'host-unchanged'))
            and report.get('helper-sha256') == digest(binary.read_bytes()))


def accepted_cadr(status, stdout, binary, plant=False):
    report = report_of(stdout)
    return (status == 0 and report is not None and report.get('cadr-udp') is True
            and report.get('helper-sha256') == digest(binary.read_bytes())
            and isinstance(report.get('leases'), dict) and ('planted' in report['leases']) is plant)


def rejected(status, why, stdout, expected):
    return status != 0 and stdout == '' and expected in why


def trial(scratch, name, text, python, dispatch, held, plant):
    mutant, status, why = build(scratch / name, text, python, dispatch)
    stdout, leg = '', 'package'
    if status == 0:
        status, why, stdout = gate(mutant.parent, held)
        leg = 'a2'
        if accepted(status, stdout, mutant):
            status, why, stdout = cadr_gate(mutant.parent, scratch / f'{name}-cadr', plant=plant)
            leg = 'cadr'
    return mutant, leg, status, why, stdout


def as_production(scratch, name, text, python, dispatch, held):
    plants = {}
    for plant, call in PUMP_PLANTS.items():
        _, leg, status, why, stdout = trial(scratch, f'{name}+{plant}', mutate(text, [pump_plant(call)]),
                                            python, dispatch, held, False)
        plants[plant] = {'leg': leg, 'exit': status, 'reasons': why,
                         'rejected': rejected(status, why, stdout, PUMP_KILLED) and leg == 'cadr'}
    survivors = sorted(plant for plant, result in plants.items() if not result['rejected'])
    return plants, ['pump plants accepted: ' + ', '.join(survivors)] if survivors else []


def main(scratch):
    scratch = scratch.resolve()
    require(scratch.is_absolute() and ROOT not in scratch.parents and scratch != ROOT, 'scratch inside the worktree')
    require(not scratch.exists(), 'scratch directory already exists')
    production = shutil.which(HELPER)
    require(production is not None, f'{HELPER} not on PATH')
    production = Path(production).resolve()
    require(Path('/nix/store') in production.parents, 'production helper is not a store path')
    binary = production.read_bytes()
    python = embedded(binary, rb'/nix/store/[a-z0-9]{32}-python3-[^/\x00]+/bin/python3')
    dispatch = embedded(binary, rb'/nix/store/[a-z0-9]{32}-e2e-dispatch\.py')
    require(Path(dispatch).read_bytes() == DISPATCH.read_bytes(), 'production helper embeds a different dispatcher')
    original = SOURCE.read_text()
    scratch.mkdir(parents=True)
    held = scratch / 'held-directory'
    held.mkdir()
    optional, skipped = optional_mutants()
    results = {'source-sha256': digest(original.encode()), 'production-sha256': digest(binary),
               'skipped-optional-masks': skipped, 'mutants': {}}
    try:
        status, why, stdout = gate(None, held)
        require(accepted(status, stdout, production), f'production helper rejected: {why}')
        status, why, stdout = cadr_gate(None, scratch / 'production-cadr')
        require(accepted_cadr(status, stdout, production), f'production helper rejected by the CADR leg: {why}')
        baseline, status, why = build(scratch / 'baseline', original, python, dispatch)
        require(status == 0, f'unmutated scratch build failed the package check: {why}')
        status, why, stdout = gate(baseline.parent, held)
        require(accepted(status, stdout, baseline), f'unmutated scratch build rejected: {why}')
        status, why, stdout = cadr_gate(baseline.parent, scratch / 'baseline-cadr')
        require(accepted_cadr(status, stdout, baseline), f'unmutated scratch build rejected by the CADR leg: {why}')
        results['baseline-sha256'] = digest(baseline.read_bytes())
        paused, status, why = build(scratch / 'pause-control', mutate(original, [PAUSE]), python, dispatch)
        require(status == 0, f'pause control failed the package check: {why}')
        status, why, stdout = cadr_gate(paused.parent, scratch / 'pause-control-cadr', plant=True)
        require(accepted_cadr(status, stdout, paused, plant=True), f'pause control rejected: {why}')
        results['pause-control'] = {'binary-sha256': digest(paused.read_bytes()), 'report': report_of(stdout)}
        for name, (row, expected, edits, *flags) in {**MUTANTS, **optional}.items():
            kind = flags[0] if flags else None
            text = mutate(original, edits)
            diff = ''.join(difflib.unified_diff(original.splitlines(True), text.splitlines(True),
                                                'a/scripts/e2e-netns.c', f'b/scripts/e2e-netns.c ({name})'))
            (scratch / f'{name}.diff').write_text(diff)
            mutant, leg, status, why, stdout = trial(scratch, name, text, python, dispatch, held, kind == 'plant')
            result = {'row': row, 'leg': leg, 'diff-sha256': digest(diff.encode()), 'diff': diff,
                      'source-sha256': digest(text.encode()), 'binary-sha256': digest(mutant.read_bytes()),
                      'exit': status, 'expected': expected, 'reasons': why, 'stdout': stdout,
                      'rejected': rejected(status, why, stdout, expected) and (name not in CADR_REVIEW or leg == 'cadr')}
            if kind == 'production':
                result['gate-accepted'] = leg == 'cadr' and accepted_cadr(status, stdout, mutant)
                if result['gate-accepted']:
                    result['plants'], result['reasons'] = as_production(scratch, name, text, python, dispatch, held)
                result['rejected'] = result['reasons'] == [expected]
            results['mutants'][name] = result
        status, why, stdout = gate(None, held)
        require(accepted(status, stdout, production), f'production helper rejected after mutants: {why}')
        status, why, stdout = cadr_gate(None, scratch / 'production-cadr-after')
        require(accepted_cadr(status, stdout, production), f'production helper rejected by the CADR leg after mutants: {why}')
    finally:
        for directory in scratch.glob('*/bin'):
            shutil.rmtree(directory)
    survivors = [name for name, result in results['mutants'].items() if not result['rejected']]
    results['ok'] = not survivors
    (scratch / 'mutation-receipt.json').write_text(json.dumps(results, indent=1) + '\n')
    print(json.dumps({'ok': results['ok'], 'survivors': survivors, 'production-sha256': results['production-sha256'],
                      'receipt-sha256': digest((scratch / 'mutation-receipt.json').read_bytes()),
                      'rejected': {name: result['reasons'] for name, result in results['mutants'].items()}}))
    return 0 if results['ok'] else 1


if __name__ == '__main__':
    if len(sys.argv) != 2:
        sys.exit(64)
    sys.exit(main(Path(sys.argv[1])))
