import os
from pathlib import Path
import re
import stat


NODES = {'/dev/null': (1, 3), '/dev/zero': (1, 5), '/dev/full': (1, 7),
         '/dev/random': (1, 8), '/dev/urandom': (1, 9)}


def insist(ok, label):
    if not ok:
        raise ValueError(label)


def absent_targets():
    names = {'/dev/uinput', '/dev/kvm', '/dev/hidraw0', '/dev/snd'}
    names.update(str(p) for p in Path('/dev').glob('hidraw*'))
    names.update(str(p) for p in Path('/dev/pts').iterdir() if p.name.isdecimal())
    return sorted(names)


def check_absent(names):
    for path in names:
        insist(re.fullmatch(r'/dev/(?:uinput|kvm|hidraw[0-9]+|snd|pts/[0-9]+)', path), 'invalid negative target')
        try:
            fd = os.open(path, os.O_PATH | os.O_NOFOLLOW | os.O_CLOEXEC)
        except FileNotFoundError:
            continue
        os.close(fd)
        raise ValueError('host device path present')


def mount_id(path):
    fd = os.open(path, os.O_PATH | os.O_NOFOLLOW | os.O_CLOEXEC)
    try:
        fields = dict(line.split(':', 1) for line in Path(f'/proc/self/fdinfo/{fd}').read_text().splitlines())
        return fields['mnt_id'].strip()
    finally:
        os.close(fd)


def device_view(mode, outer_pts=None):
    insist(mode in ('genera-tap', 'cadr-udp'), 'unknown device profile')
    nodes = NODES | ({'/dev/tty': (5, 0), '/dev/net/tun': (10, 200)} if mode == 'genera-tap' else {})
    rows = [row.split() for row in Path('/proc/self/mountinfo').read_text().splitlines()]
    mounts = {row[0]: row for row in rows}

    def mounted(path, kind, label, options):
        row = mounts[mount_id(path)]
        split = row.index('-')
        insist(row[3:5] == ['/', path] and row[split + 1:split + 3] == [kind, label]
               and options <= set(row[5].split(',')), f'not private: {path}')

    mounted('/dev', 'tmpfs', 'ttest-dev', {'ro', 'nosuid', 'noexec'})
    mounted('/dev/pts', 'devpts', 'ttest-pts', {'nosuid', 'noexec'})
    mounted('/dev/shm', 'tmpfs', 'ttest-vault', {'nosuid', 'nodev'})
    pts = os.stat('/dev/pts').st_dev
    insist(outer_pts != pts, 'outer devpts')
    insist(os.path.islink('/dev/ptmx') and os.readlink('/dev/ptmx') == 'pts/ptmx', 'foreign ptmx')
    master = os.lstat('/dev/pts/ptmx')
    insist(stat.S_ISCHR(master.st_mode) and master.st_rdev == os.makedev(5, 2) and master.st_dev == pts
           and stat.S_IMODE(master.st_mode) == 0o666, 'foreign ptmx')
    entries = {path.split('/')[2] for path in nodes} | {'shm', 'pts', 'ptmx'}
    insist(set(os.listdir('/dev')) == entries, 'unexpected /dev entry')
    if mode == 'genera-tap':
        insist(set(os.listdir('/dev/net')) == {'tun'}, 'unexpected /dev/net entry')
    safe = set()
    for path, number in nodes.items():
        st = os.lstat(path)
        insist(stat.S_ISCHR(st.st_mode) and st.st_rdev == os.makedev(*number), 'incorrect device')
        safe.add((st.st_dev, st.st_ino))
    external = {'autofs', 'nfs', 'nfs4', 'cifs', 'fuse.sshfs'}
    reachable = {}
    for row in rows:
        path = re.sub(r'\\([0-7]{3})', lambda m: chr(int(m[1], 8)), row[4])
        if row[row.index('-') + 1] in external:
            insist(not os.path.lexists(path), 'external filesystem')
            continue
        try:
            active = mount_id(path)
        except (FileNotFoundError, NotADirectoryError):
            continue
        if active == row[0]:
            reachable[path] = row
    insist({'/', '/dev', '/dev/pts', '/dev/shm', '/proc'} <= set(reachable), 'missing mount')

    def device(st):
        return stat.S_ISCHR(st.st_mode) or stat.S_ISBLK(st.st_mode)

    def check_node(path, st):
        if device(st):
            insist(path in nodes or (path.startswith('/dev/pts/') and st.st_dev == pts and stat.S_ISCHR(st.st_mode)
                   and (path == '/dev/pts/ptmx' or path[9:].isdecimal())), 'unexpected device node')

    def walk(root):
        pending = [root]
        while pending:
            path = pending.pop()
            st = os.lstat(path)
            check_node(path, st)
            if not stat.S_ISDIR(st.st_mode):
                continue
            try:
                with os.scandir(path) as entries:
                    for entry in entries:
                        if entry.path in reachable:
                            continue
                        if entry.is_dir(follow_symlinks=False):
                            pending.append(entry.path)
                        elif not entry.is_file(follow_symlinks=False) and not entry.is_symlink():
                            check_node(entry.path, entry.stat(follow_symlinks=False))
            except PermissionError:
                insist(not os.access(path, os.X_OK), 'uninspectable searchable directory')

    for path, row in sorted(reachable.items()):
        kind, source = row[row.index('-') + 1:row.index('-') + 3]
        insist(kind != 'devtmpfs' or (path in nodes and row[3] == path[4:]), 'host device filesystem')
        insist(kind != 'devpts' or (path, source) == ('/dev/pts', 'ttest-pts'), 'foreign devpts mount')
        if 'nodev' not in row[5].split(','):
            insist(path == '/dev' or path.startswith('/dev/'), 'mount without nodev')
            walk(path)
    insist(os.statvfs('/proc').f_flag & os.ST_NODEV, 'unsafe system mount')

    def view(path):
        try:
            return os.stat(path)
        except (FileNotFoundError, ProcessLookupError, PermissionError):
            return None

    namespace, root = os.stat('/proc/self/ns/mnt'), os.stat('/')
    for pid in filter(str.isdecimal, os.listdir('/proc')):
        try:
            tasks = os.listdir(f'/proc/{pid}/task')
        except (FileNotFoundError, ProcessLookupError, PermissionError):
            continue
        for task in (f'/proc/{pid}/task/{tid}' for tid in tasks):
            for link, expected in (('ns/mnt', namespace), ('root', root)):
                found = view(f'{task}/{link}')
                insist(found is None or os.path.samestat(found, expected), 'foreign process view')
            cwd = view(f'{task}/cwd')
            if cwd is not None:
                try:
                    where = os.readlink(f'{task}/cwd')
                except (FileNotFoundError, ProcessLookupError, PermissionError):
                    where = None
                insist(where is not None and os.path.samestat(cwd, os.stat(where)), 'unreachable working directory')
            try:
                descriptors = os.listdir(f'{task}/fd')
            except (FileNotFoundError, ProcessLookupError, PermissionError):
                continue
            for name in descriptors:
                st = view(f'{task}/fd/{name}')
                if st is not None and device(st):
                    insist((st.st_dev, st.st_ino) in safe or st.st_dev == pts, 'foreign device descriptor')
