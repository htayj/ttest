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
PACKAGE_CHECK = ROOT / 'nix/netns-binary-check.py'
HELPER = 'ttest-e2e-netns'
MASKS = '{ "/run", "/tmp", "/home", "/var", "/root", "/nix/var" }'
OPTIONAL = '{ "/mnt", "/dev/mqueue", "/gnu", "/etc/nixos" }'
FRAME = re.compile(r'^  File "[^"]+", line \d+, in (\w+)$')
EXCEPTION = re.compile(r'^[\w.]+(?:Error|Exception): .+$')
EXTERNAL = ('autofs', 'nfs', 'nfs4', 'cifs', 'fuse.sshfs')
HELD = 'TTEST_MUTANT_HELD_DIRECTORY'


def unmask(listing, path):
    entries = listing[2:-2].split(', ')
    return listing, '{ ' + ', '.join(e for e in entries if e != f'"{path}"') + ' }'


MUTANTS = {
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
    subprocess.run([sys.executable, '-IB', PACKAGE_CHECK, binary], check=True)
    return binary


def gate(bin_directory, held):
    path = os.pathsep.join(filter(None, (str(bin_directory) if bin_directory else None, os.environ['PATH'])))
    run = subprocess.run([sys.executable, '-I', DISPATCH, '--runners', '1', '--', sys.executable, '-IB', GATE],
                         capture_output=True, text=True, env=dict(os.environ, PATH=path, **{HELD: str(held)}),
                         timeout=900)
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


def rejected(status, why, stdout, expected):
    return status != 0 and stdout == '' and expected in why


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
        baseline = build(scratch / 'baseline', original, python, dispatch)
        status, why, stdout = gate(baseline.parent, held)
        require(accepted(status, stdout, baseline), f'unmutated scratch build rejected: {why}')
        results['baseline-sha256'] = digest(baseline.read_bytes())
        for name, (row, expected, edits) in {**MUTANTS, **optional}.items():
            text = mutate(original, edits)
            diff = ''.join(difflib.unified_diff(original.splitlines(True), text.splitlines(True),
                                                'a/scripts/e2e-netns.c', f'b/scripts/e2e-netns.c ({name})'))
            (scratch / f'{name}.diff').write_text(diff)
            mutant = build(scratch / name, text, python, dispatch)
            status, why, stdout = gate(mutant.parent, held)
            results['mutants'][name] = {'row': row, 'diff-sha256': digest(diff.encode()), 'diff': diff,
                                        'source-sha256': digest(text.encode()),
                                        'binary-sha256': digest(mutant.read_bytes()),
                                        'exit': status, 'expected': expected, 'reasons': why, 'stdout': stdout,
                                        'rejected': rejected(status, why, stdout, expected)}
        status, why, stdout = gate(None, held)
        require(accepted(status, stdout, production), f'production helper rejected after mutants: {why}')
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
