import json
import os
from pathlib import Path
import resource
import runpy
import subprocess
import sys
import tempfile


VAULT = Path('/dev/shm')


def active_vault(rows, mount_id):
    for row in rows:
        fields = row.split()
        if fields[0] == mount_id:
            return (fields[3:5] == ['/', str(VAULT)] and
                    fields[fields.index('-') + 1:][:2] == ['tmpfs', 'ttest-vault'])
    return False


def tap_command(shim):
    launch = runpy.run_path(str(Path(__file__).with_name('e2e-genera-launch.py')))
    manifest = launch['verified_manifest']()
    driver = Path(__file__).resolve().parents[1] / 'tests/genera-i3.py'
    launch['pinned'](driver, manifest['synthetic_driver_sha256'])
    return [sys.executable, '-IB', driver, 'inside', shim, 'genera-tap']


def subject(vault, command, verify=None):
    work = Path(tempfile.mkdtemp(prefix='mg.', dir=vault))
    tmp, cache = work / 'tmp', work / 'cache'
    tmp.mkdir(mode=0o700)
    cache.mkdir(mode=0o700)

    def stream(name):
        return tempfile.TemporaryFile(dir=work) if verify else (work / name).open('xb')

    with stream('subject.stdout') as out, stream('subject.stderr') as err:
        try:
            status = subprocess.run(command, cwd=work, stdin=subprocess.DEVNULL, stdout=out, stderr=err,
                                    env=dict(os.environ, HOME=str(work), TMPDIR=str(tmp), XDG_CACHE_HOME=str(cache))).returncode
        except OSError:
            status = 1
        if verify:
            verify()
            if status:
                print('(:status :failed)')
                return 1
            if os.fstat(err.fileno()).st_size:
                return 1
            out.seek(0)
            codec = runpy.run_path(str(Path(__file__).with_name('e2e-genera-export.py')))
            report = codec['decode'](out.read(codec['MAX_BUNDLE'] + 1))
            print(json.dumps(report, separators=(',', ':')))
            return 0
    print('(:status :failed)' if status else '(:status :completed)')
    return int(bool(status))


def main(args, driver=tap_command):
    tap = args[:2] == ['--mode', 'genera-tap']
    if tap:
        args = args[2:]
        if not ((len(args) == 2 and args[0] == '--synthetic-shim') or
                (len(args) == 4 and args[0] == '--live' and args[2].isascii() and
                 runpy.run_path(str(Path(__file__).with_name('e2e-genera-live-evidence.py')))['plan'](args[2]) is not None and
                 args[3].isascii() and args[3].isdecimal() and len(args[3]) <= 4 and 0 < int(args[3]) <= 1440)):
            return 64
    elif len(args) < 2 or args[0] != '--':
        return 64
    if os.environ.get('TTEST_VAULT') != str(VAULT):
        return 64
    dispatcher = Path(__file__).with_name('e2e-dispatch.py')
    subprocess.run([sys.executable, '-I', dispatcher, '--check-netns'], stdout=subprocess.DEVNULL, check=True)
    fd = os.open(VAULT, os.O_PATH | os.O_DIRECTORY | os.O_NOFOLLOW)
    try:
        info = dict(line.split(':', 1) for line in Path(f'/proc/self/fdinfo/{fd}').read_text().splitlines())
        if not active_vault(Path('/proc/self/mountinfo').read_text().splitlines(), info['mnt_id'].strip()):
            return 70
    finally:
        os.close(fd)
    os.umask(0o077)
    resource.setrlimit(resource.RLIMIT_CORE, (0, 0))
    if tap:
        verify = runpy.run_path(str(Path(__file__).with_name('e2e-genera-gate.py')))['verify']
        try:
            if args[0] == '--live':
                launch = runpy.run_path(str(Path(__file__).with_name('e2e-genera-launch.py')))
                if launch['verified_manifest']()['live_launch'] is not True:
                    return 64
                try:
                    live = runpy.run_path(str(Path(__file__).with_name('e2e-genera-live.py')))
                    return live['run'](VAULT, Path(args[1]), verify, args[2], int(args[3]))
                except Exception:
                    return 70
            verify()
            return subject(VAULT, driver(args[1]), verify)
        except (ValueError, OSError, subprocess.SubprocessError):
            return 70
    return subject(VAULT, args[1:])


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
