import hashlib
import os
from pathlib import Path
import re
import runpy
import stat
import subprocess


INPUTS = runpy.run_path(str(Path(__file__).with_name('cadr-inputs.py')))
DISK = 'disk-sys-303-0.img'
BUDGET = 512 << 20
LOG_LIMIT = 16 << 20


def require(ok):
    if not ok:
        raise ValueError('vault verification refused')


def source_file(directory, name):
    fd = os.open(name, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK, dir_fd=directory)
    info = os.fstat(fd)
    if not (stat.S_ISREG(info.st_mode) and info.st_uid == os.getuid() and
            stat.S_IMODE(info.st_mode) == (0o500 if name == 'usim' else 0o400)):
        os.close(fd)
        raise ValueError('invalid input')
    return os.fdopen(fd, 'rb')


def copy_one(source, target, name, size, digest):
    src = os.fstat(source.fileno())
    require(src.st_size == size)
    fd = os.open(name, os.O_RDWR | os.O_CREAT | os.O_EXCL | os.O_NOFOLLOW, 0o600, dir_fd=target)
    with os.fdopen(fd, 'r+b', buffering=0) as dest:
        info = os.fstat(fd)
        require(stat.S_ISREG(info.st_mode) and info.st_nlink == 1 and
                not os.path.samestat(src, info) and info.st_dev == os.fstat(target).st_dev)
        left = size
        while left:
            block = source.read(min(left, 1 << 20))
            require(block and os.write(fd, block) == len(block))
            left -= len(block)
        require(not source.read(1))
        os.fsync(fd)
        dest.seek(0)
        require(hashlib.file_digest(dest, 'sha256').hexdigest() == digest)
        os.fchmod(fd, 0o700 if name == 'usim' else 0o600 if name == DISK else 0o400)


class BootCopy:
    def __init__(self, directory, work, manifest):
        self.directory, self.work, self.manifest = directory, work, manifest

    def __enter__(self):
        self.rows = INPUTS['verify'](self.directory, self.manifest)
        unit = os.statvfs(self.work.parent).f_frsize
        need = sum((size + unit - 1) // unit * unit for size, _ in self.rows.values())
        free = os.statvfs(self.work.parent).f_bavail * unit
        require(need + LOG_LIMIT <= min(BUDGET, free))
        self.work.mkdir(mode=0o700)
        flags = os.O_RDONLY | os.O_DIRECTORY | os.O_NOFOLLOW
        src = os.open(self.directory, flags)
        try:
            dst = os.open(self.work, flags)
            try:
                for name, (size, digest) in self.rows.items():
                    with source_file(src, name) as stream:
                        copy_one(stream, dst, name, size, digest)
            finally:
                os.close(dst)
        finally:
            os.close(src)
        return need

    def __exit__(self, *_):
        require(INPUTS['verify'](self.directory, self.manifest) == self.rows)


def inventory(binary, keys, readelf):
    raw = binary.read_bytes()
    def elf(option):
        try:
            return subprocess.check_output([readelf, '-W', option, binary], stderr=subprocess.DEVNULL,
                                           timeout=5, env={'LC_ALL': 'C'}, text=True)
        except subprocess.CalledProcessError:
            return ''
    interpreters = re.findall(r'Requesting program interpreter: ([^\]]+)\]', elf('-l'))
    dynamic = elf('-d')
    search = re.findall(r'\((?:RUNPATH|RPATH)\).*?\[([^\]]+)\]', dynamic)
    if len(interpreters) != 1 or len(search) != 1:
        return False, all(key.encode('ascii') + b'\0' in raw for key in keys)
    interpreter, search = interpreters[0], search[0]
    def stored(path):
        try:
            return path.is_absolute() and path.resolve(strict=True).is_relative_to('/nix/store') and path.is_file()
        except OSError:
            return False
    needed = re.findall(r'\(NEEDED\).*?\[([^\]]+)\]', dynamic)
    dirs = [Path(d) for d in search.split(':')]
    runtime = stored(Path(interpreter)) and bool(needed) and all('/' not in lib and any(
        (d/lib).is_file() and stored(d/lib) for d in dirs) for lib in needed)
    return runtime, all(key.encode('ascii') + b'\0' in raw for key in keys)
