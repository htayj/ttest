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


def cgroup_limits():
    member = Path('/proc/self/cgroup').read_text().splitlines()
    if len(member) != 1 or not member[0].startswith('0::/'):
        raise RuntimeError('Expected unified cgroup v2 membership')
    root = Path('/sys/fs/cgroup')
    leaf = root / member[0][4:]
    expected = {'memory.high': 3 * 1024**3, 'memory.max': 4 * 1024**3, 'memory.swap.max': 0}
    actual = {name: (leaf / name).read_text().strip() for name in expected}
    if actual != {name: str(value) for name, value in expected.items()}:
        raise RuntimeError(f'Expected workload memory limits {expected}; observed {actual}')
    return {'mode': 'oci-workload-cgroup', **expected}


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
    for job, argv, _ in resolved:
        work = payload.parent / job
        work.mkdir()
        primary = work / 'run.lisp'
        subprocess.run(['bash', str(source / 'bin/ttest'), 'e2e', '--display-base',
                        os.environ['TTEST_E2E_DISPLAY_MIN'], '--out', str(primary), *argv], check=True)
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
