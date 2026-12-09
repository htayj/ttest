from pathlib import Path
import platform
import struct
import subprocess
import sys


def binary(helper):
    variants = [('--net-mode', 'unknown'), ('--net-mode', 'cadr-udp'), ('--net-mode', 'genera-tap'),
                ('--net-mode', 'closed', '--net-mode', 'closed'), ('--net-mode', 'genera-tap', '--tap', 'other'),
                ('--net-mode', 'genera-tap', '--tap', 'lo', '--tap', 'tun0'), ('--keep-ro', '/tmp'),
                ('--net-mode', 'closed', '--keep-ro', '/tmp'), ('--role', 'canary'), ('--tap-address', '127.0.0.1')]
    variants = [[*args, '--', 'true'] for args in variants]
    for mode in ('closed', 'genera-tap', 'cadr-udp'):
        for option in ('--probe', '--probe-sandbox'):
            variants.append(['--net-mode', mode, option])
    for args in variants:
        if subprocess.run([helper, *args], capture_output=True).returncode != 64:
            raise ValueError(f'not refused as usage: {args}')
    arch, numbers = {'x86_64': (0xc000003e, [0, 1, 60, 231, 15]),
                     'aarch64': (0xc00000b7, [63, 64, 93, 94, 139])}[platform.machine()]
    table = [(32, 0, 0, 4), (21, 1, 0, arch), (6, 0, 0, 0x80000000), (32, 0, 0, 0)]
    for number in numbers:
        table.extend([(21, 0, 1, number), (6, 0, 0, 0x7fff0000)])
    table.append((6, 0, 0, 0x80000000))
    if b''.join(struct.pack('=HBBI', *row) for row in table) not in Path(helper).read_bytes():
        raise ValueError('binary seccomp filter differs from contract')


binary(sys.argv[1])
