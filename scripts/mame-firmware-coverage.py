import hashlib
import re
import stat
import sys
import zipfile
import zlib
from pathlib import Path


class Refused(ValueError):
    pass


def require(condition):
    if not condition:
        raise Refused()


def manifest(text, name, devices):
    lines = text.splitlines()
    header = (f'ROMs required for device "{name}".' if devices is None else
              f'ROMs required for driver "{name}" (including devices ' + ', '.join(f'"{d}"' for d in devices) + ').')
    require(len(lines) > 2 and lines[0] == header and lines[1].split() == ['Name', 'Size', 'Checksum'])
    rows = {}
    for line in lines[2:]:
        match = re.fullmatch(r'([\w.-]+)\s+([0-9]+)\s+(?:CRC\(([0-9a-f]{8})\) SHA1\(([0-9a-f]{40})\)|NO GOOD DUMP KNOWN)', line, re.ASCII)
        require(match)
        member, size, crc, sha = match.groups()
        require(member not in rows and member not in ('.', '..'))
        rows[member] = (int(size), crc, sha)
    return rows


def check_member(stream, size, spec):
    expected, crc, sha = spec
    require(crc and size == expected)
    digest = hashlib.sha1()
    checksum = length = 0
    while block := stream.read(min(65536, expected - length + 1)):
        length += len(block)
        require(length <= expected)
        digest.update(block)
        checksum = zlib.crc32(block, checksum)
    require(length == expected and digest.hexdigest() == sha and f'{checksum:08x}' == crc)


def inventoried(path, rows):
    members = set()
    st = path.lstat()
    if stat.S_ISDIR(st.st_mode):
        for member in path.iterdir():
            st = member.lstat()
            require(stat.S_ISREG(st.st_mode) and st.st_nlink == 1 and member.name in rows)
            with member.open('rb') as stream:
                check_member(stream, st.st_size, rows[member.name])
            members.add(member.name)
    else:
        require(stat.S_ISREG(st.st_mode) and st.st_nlink == 1)
        with zipfile.ZipFile(path) as archive:
            for item in archive.infolist():
                name = item.orig_filename
                require(name in rows and name not in members and stat.S_IFMT(item.external_attr >> 16) in (0, stat.S_IFREG))
                with archive.open(item) as stream:
                    check_member(stream, item.file_size, rows[name])
                members.add(name)
    return members


def covered_devices(root, machine, devices, listings):
    names = [machine, *devices]
    manifests = {name: manifest(text, name, devices if name == machine else None)
                 for name, text in zip(names, listings, strict=True)}
    inputs = {}
    for path in root.iterdir():
        name = path.name if stat.S_ISDIR(path.lstat().st_mode) else path.name.removesuffix('.zip')
        require(name in manifests and name not in inputs and
                (path.name == name + '.zip' or stat.S_ISDIR(path.lstat().st_mode)))
        inputs[name] = inventoried(path, manifests[name])
    require(machine in inputs)
    covered = []
    for device in devices:
        rows = manifests[device]
        if device in inputs:
            require(inputs[device] == rows.keys())
        else:
            require(all(name in inputs[machine] and manifests[machine][name] == spec for name, spec in rows.items()))
            covered.append(device)
    return covered


if __name__ == '__main__':
    try:
        path, machine, *devices = sys.argv[1:]
        result = covered_devices(Path(path), machine, devices, sys.stdin.read().split('\0'))
    except (ValueError, OSError, RuntimeError, zipfile.BadZipFile, EOFError, zlib.error):
        sys.exit(1)
    sys.stdout.writelines(name + '\n' for name in result)
