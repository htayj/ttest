from compare import validate_pair

import datetime
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys


def digest(path):
    with path.open('rb') as data:
        return hashlib.file_digest(data, 'sha256').hexdigest()


def cpu_info():
    models, flags = set(), set()
    for line in Path('/proc/cpuinfo').read_text().splitlines():
        name, _, value = line.partition(':')
        if name.strip() == 'model name':
            models.add(value.strip())
        if name.strip() == 'flags':
            flags.add(' '.join(sorted(value.split())))
    if not models or not flags:
        raise RuntimeError('Missing x86 CPU model or flags')
    return {'models': sorted(models), 'flags': sorted(flags)}


WORKLOAD_LIMITS = {'memory.high': 'max', 'memory.max': str(4 * 1024**3), 'memory.swap.max': '0'}


def check_cgroup(membership, root, read_only):
    member = membership.splitlines()
    if len(member) != 1 or not member[0].startswith('0::/'):
        raise RuntimeError('Expected unified cgroup v2 membership')
    if not read_only:
        raise RuntimeError('Expected a read-only cgroup v2 view')
    leaf = root / member[0][4:]
    actual = {name: (leaf / name).read_text().strip() for name in WORKLOAD_LIMITS}
    if actual != WORKLOAD_LIMITS:
        raise RuntimeError(f'Expected workload memory limits {WORKLOAD_LIMITS}; observed {actual}')
    return {'mode': 'oci-workload-cgroup', 'read-only': True, **WORKLOAD_LIMITS}


def cgroup_limits():
    root = Path('/sys/fs/cgroup')
    return check_cgroup(Path('/proc/self/cgroup').read_text(), root,
                        bool(os.statvfs(root).f_flag & os.ST_RDONLY))


def main():
    source, payload, commit, label, started = sys.argv[1:]
    source, payload = Path(source), Path(payload)
    bundle = Path(__file__).resolve().parent
    spec = importlib.util.spec_from_file_location('matrix', source / 'scripts/e2e-matrix.py')
    matrix = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(matrix)
    fixture = bundle / 'fixture.json'
    resolved = matrix.load_manifest(fixture)
    requested = {entry['id']: entry for entry in json.loads(fixture.read_text())}
    containment = cgroup_limits()
    pairs = {}
    for job, argv in resolved:
        work = payload.parent / job
        work.mkdir()
        primary = work / 'run.lisp'
        subprocess.run(['python3', '-I', str(source / 'scripts/e2e-dispatch.py'), '--runners', '1', '--',
                        'bash', str(source / 'bin/ttest'), 'e2e', '--out', str(primary), *argv], check=True)
        pair = validate_pair(work, requested[job])
        for path in [*pair['files'], 'run.lisp.complete.lisp']:
            source_file = work / path
            destination = payload / 'pairs' / job / path
            destination.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(source_file, destination)
        pairs[job] = pair
    manifest = {
        'schema': 2, 'commit': commit, 'image_source': str(source), 'run_label': label,
        'started': started, 'finished': datetime.datetime.now(datetime.timezone.utc).isoformat(),
        'cpu': cpu_info(), 'kernel': os.uname().release, 'pairs': pairs,
        'containment': containment,
        'environment_fingerprint': hashlib.sha256(json.dumps(
            {job: pair['environments'] for job, pair in pairs.items()}, sort_keys=True
        ).encode()).hexdigest(),
    }
    files = sorted(path for path in payload.rglob('*') if path.is_file())
    manifest['files'] = {str(path.relative_to(payload)): digest(path) for path in files}
    manifest_file = payload / 'manifest.json'
    manifest_file.write_text(json.dumps(manifest, sort_keys=True, indent=2) + '\n')
    files.append(manifest_file)
    (payload / 'SHA256SUMS').write_text(''.join(f'{digest(path)}  {path.relative_to(payload)}\n'
                                               for path in sorted(files)))


if __name__ == '__main__':
    main()
