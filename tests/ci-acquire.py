import importlib.util
from pathlib import Path
import sys
import tempfile


ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'scripts/ci'))
SPEC = importlib.util.spec_from_file_location('ci_acquire', ROOT / 'scripts/ci/acquire.py')
acquire = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(acquire)
GOOD = {'memory.high': 'max', 'memory.max': '4294967296', 'memory.swap.max': '0'}


def cgroup(directory, values):
    for name, value in values.items():
        (directory / name).write_text(f'{value}\n')


def refused(membership, root, read_only, reason):
    try:
        acquire.check_cgroup(membership, root, read_only)
    except RuntimeError as error:
        assert reason in str(error), error
    else:
        raise AssertionError(f'accepted: {membership!r} {read_only}')


with tempfile.TemporaryDirectory() as temporary:
    root = Path(temporary)
    cgroup(root, GOOD)
    assert acquire.check_cgroup('0::/\n', root, True) == {
        'mode': 'oci-workload-cgroup', 'read-only': True, **GOOD}
    (root / 'job').mkdir()
    cgroup(root / 'job', GOOD)
    assert acquire.check_cgroup('0::/job\n', root, True)['memory.max'] == '4294967296'
    refused('0::/\n', root, False, 'read-only')
    refused('0::/\n1:name=systemd:/\n', root, True, 'unified')
    refused('1:memory:/\n', root, True, 'unified')
    for name, value in [('memory.high', '3221225472'), ('memory.max', '6442450944'),
                        ('memory.max', 'max'), ('memory.swap.max', '1073741824'), ('memory.swap.max', 'max')]:
        cgroup(root, {**GOOD, name: value})
        refused('0::/\n', root, True, 'Expected workload memory limits')
    cgroup(root, GOOD)
    (root / 'memory.swap.max').unlink()
    try:
        acquire.check_cgroup('0::/\n', root, True)
    except FileNotFoundError:
        pass
    else:
        raise AssertionError('missing memory.swap.max accepted')
print('CI cgroup preflight checks passed')
