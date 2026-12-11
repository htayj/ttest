import ctypes
import os
from pathlib import Path
import sys


def checked(rc):
    if rc != 0:
        raise OSError(ctypes.get_errno(), 'subject filesystem setup')


def scope_signals(libc):
    if os.uname().machine != 'x86_64' or ctypes.sizeof(ctypes.c_void_p) != 8:
        raise ValueError('unsupported subject syscall ABI')
    SYS_landlock_create_ruleset, SYS_landlock_restrict_self = 444, 446
    LANDLOCK_SCOPE_SIGNAL = 1 << 1
    attr = (ctypes.c_uint64 * 3)(0, 0, LANDLOCK_SCOPE_SIGNAL)
    fd = libc.syscall(SYS_landlock_create_ruleset, attr, ctypes.sizeof(attr), 0)
    if fd < 0:
        raise OSError(ctypes.get_errno(), 'create subject signal scope')
    try:
        if libc.syscall(SYS_landlock_restrict_self, fd, 0) != 0:
            raise OSError(ctypes.get_errno(), 'enforce subject signal scope')
    finally:
        os.close(fd)


def seal():
    libc = ctypes.CDLL(None, use_errno=True)
    uid, gid = os.getuid(), os.getgid()
    os.unshare(os.CLONE_NEWUSER | os.CLONE_NEWNS)
    Path('/proc/self/setgroups').write_text('deny')
    Path('/proc/self/uid_map').write_text(f'{uid} {uid} 1\n')
    Path('/proc/self/gid_map').write_text(f'{gid} {gid} 1\n')
    last = int(Path('/proc/sys/kernel/cap_last_cap').read_text())
    AT_FDCWD, AT_RECURSIVE, MOUNT_ATTR_RDONLY = -100, 0x8000, 1
    attr = (ctypes.c_uint64 * 4)(MOUNT_ATTR_RDONLY, 0, 0, 0)
    checked(libc.mount_setattr(AT_FDCWD, b'/', AT_RECURSIVE, attr, ctypes.sizeof(attr)))
    attr[0], attr[1] = 0, MOUNT_ATTR_RDONLY
    checked(libc.mount_setattr(AT_FDCWD, b'/dev/shm', 0, attr, ctypes.sizeof(attr)))
    for cap in range(last + 1):
        checked(libc.prctl(24, cap, 0, 0, 0))
    header = (ctypes.c_uint32 * 2)(0x20080522, 0)
    checked(libc.capset(header, (ctypes.c_uint32 * 6)()))
    scope_signals(libc)
    for line in Path('/proc/self/mountinfo').read_text().splitlines():
        fields = line.split()
        if 'ro' not in fields[5].split(',') and fields[4] != '/dev/shm':
            raise ValueError('writable subject mount')


if __name__ == '__main__':
    fd = int(sys.argv[1])
    os.set_inheritable(fd, False)
    seal()
    os.write(fd, b'sealed\n')
    os.execv(sys.argv[2], sys.argv[2:])
