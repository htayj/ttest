import os
from pathlib import Path
import resource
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


def subject(vault, command):
    work = Path(tempfile.mkdtemp(prefix='mg.', dir=vault))
    tmp, cache = work / 'tmp', work / 'cache'
    tmp.mkdir(mode=0o700)
    cache.mkdir(mode=0o700)
    with (work / 'subject.stdout').open('xb') as out, (work / 'subject.stderr').open('xb') as err:
        try:
            status = subprocess.run(command, cwd=work, stdin=subprocess.DEVNULL, stdout=out, stderr=err,
                                    env=dict(os.environ, HOME=str(work), TMPDIR=str(tmp), XDG_CACHE_HOME=str(cache))).returncode
        except OSError:
            status = 1
    print('(:status :failed)' if status else '(:status :completed)')
    return int(bool(status))


def main(args):
    if len(args) < 2 or args[0] != '--' or os.environ.get('TTEST_VAULT') != str(VAULT):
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
    return subject(VAULT, args[1:])


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
