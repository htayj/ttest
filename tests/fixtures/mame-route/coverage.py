import hashlib
import sys
import zipfile
import zlib
from pathlib import Path


MACHINE = 'vt240'
DEVICES = ('lk201', 'upd7220')
MEMBERS = {s: {f'{s}-{n}.bin': f'synthetic {s} {n}'.encode() for n in range(2)} for s in (MACHINE, *DEVICES)}
PARENT = {name: data for members in MEMBERS.values() for name, data in members.items()}


def write_zip(path, members):
    with zipfile.ZipFile(path, 'w') as archive:
        for name, data in members.items():
            archive.writestr(name, data)


def fixture(root, variant):
    parent = dict(PARENT)
    if variant == 'missing':
        del parent['lk201-1.bin']
    if variant == 'extra-member':
        parent['unlisted.bin'] = b'extra'
    write_zip(root / 'vt240.zip', parent)
    if variant in ('standalone', 'wrong'):
        members = dict(MEMBERS['lk201'])
        if variant == 'wrong':
            members['lk201-0.bin'] = b'x' * len(members['lk201-0.bin'])
        write_zip(root / 'lk201.zip', members)
    elif variant == 'symlink':
        (root / 'lk201.zip').symlink_to('vt240.zip')
    elif variant == 'extra-file':
        (root / 'unlisted').write_bytes(b'extra')


def listing(name):
    if name == MACHINE:
        print('ROMs required for driver "vt240" (including devices "lk201", "upd7220").')
    else:
        print(f'ROMs required for device "{name}".')
    print('Name                                   Size Checksum')
    for member, data in (PARENT if name == MACHINE else MEMBERS[name]).items():
        print(f'{member:<36} {len(data):6} CRC({zlib.crc32(data):08x}) SHA1({hashlib.sha1(data).hexdigest()})')


if sys.argv[1] == '--fixture':
    fixture(Path(sys.argv[2]), sys.argv[3])
elif sys.argv[2] == '-listroms':
    listing(sys.argv[3])
else:
    name = sys.argv[-1]
    if not (Path(sys.argv[3]) / (name + '.zip')).is_file():
        print(f'romset "{name}" not found!', file=sys.stderr)
        sys.exit(2)
    print(f'romset {name} is good\n1 romsets found, 1 were OK.')
