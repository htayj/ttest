import argparse
import hashlib
import os
import re
import stat
from pathlib import Path


NAMES = {'disk-sys-303-0.img', 'promh.mcr', 'promh.sym', 'ucadr.sym', 'ucadr.mcr.323', 'extra.hosts', 'usim'}
MANIFEST = 'MANIFEST.txt'


def check(condition):
    if not condition:
        raise ValueError('CADR input identity or permissions differ')


def open_input(directory, name):
    fd = os.open(name, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK, dir_fd=directory)
    with os.fdopen(fd, 'rb') as stream:
        info = os.fstat(fd)
        check(stat.S_ISREG(info.st_mode) and info.st_uid == os.getuid() and
              stat.S_IMODE(info.st_mode) == (0o500 if name == 'usim' else 0o400))
        if name == MANIFEST:
            check(info.st_size <= 65536)
            return stream.read()
        return info.st_size, hashlib.file_digest(stream, 'sha256').hexdigest()


def verify(directory, expected):
    check(re.fullmatch('[0-9a-f]{64}', expected))
    fd = os.open(directory, os.O_RDONLY | os.O_DIRECTORY | os.O_NOFOLLOW)
    try:
        info = os.fstat(fd)
        check(info.st_uid == os.getuid() and stat.S_IMODE(info.st_mode) == 0o700)
        check(set(os.listdir(fd)) == NAMES | {MANIFEST})
        manifest = open_input(fd, MANIFEST)
        check(hashlib.sha256(manifest).hexdigest() == expected)
        header = 'Staged path (relative to this manifest) | bytes | SHA-256 | museum source path (relative to inspection checkout)'
        text = manifest.decode().splitlines()
        check(text.count(header) == 1)
        rows = {}
        for line in text[text.index(header) + 1:]:
            name, size, digest, _ = line.split(' | ')
            check(name in NAMES and name not in rows and size.isdecimal() and re.fullmatch('[0-9a-f]{64}', digest))
            rows[name] = open_input(fd, name)
            check(rows[name] == (int(size), digest))
        check(set(rows) == NAMES)
        return rows
    finally:
        os.close(fd)


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('directory', type=Path)
    parser.add_argument('manifest_sha256')
    args = parser.parse_args()
    try:
        identities = verify(args.directory, args.manifest_sha256)
    except (OSError, ValueError):
        parser.exit(1, 'CADR input verification refused\n')
    for name, (size, digest) in identities.items():
        print(name, size, digest)
    print('single-copy bytes:', sum(size for size, _ in identities.values()))
