import os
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
    read, write = os.pipe()
    try:
        args = ['--net-mode', 'cadr-udp', '--role', 'canary', '--generation', 'unit', '--status-fd', str(write)]
        failures = [args[:i] + args[i+2:] for i in (2, 4, 6)]
        failures.extend([args + extra for extra in (['--'], ['--', 'true'], ['--keep-ro', '/tmp'], ['--tap', 'tun0'],
                                                     ['--vault-size', '1m'], ['--probe'], ['--role', 'canary'])])
        failures.extend([args[:3] + ['unknown'] + args[4:], args[:5] + ['../escape'] + args[6:],
                         args[:-1] + [str(read)], args[:-1] + ['1'], args[:-1] + ['-1'], args[:-1] + ['9999999999999999']])
        with open(os.devnull, 'wb') as file:
            failures.append(args[:-1] + [str(file.fileno())])
            for invalid in failures:
                if subprocess.run([helper, *invalid], pass_fds=(write, read, file.fileno()), capture_output=True).returncode != 64:
                    raise ValueError(f'not refused as usage: {invalid}')
    finally:
        os.close(read)
        os.close(write)
    arch, pump, relay = {'x86_64': (0xc000003e, [0, 1, 60, 231, 15], [0, 1, 271, 61, 62, 231, 15]),
                         'aarch64': (0xc00000b7, [63, 64, 93, 94, 139], [63, 64, 73, 260, 129, 94, 139])}[platform.machine()]
    data = Path(helper).read_bytes()
    for label, numbers in (('pump', pump), ('relay', relay)):
        table = [(32, 0, 0, 4), (21, 1, 0, arch), (6, 0, 0, 0x80000000), (32, 0, 0, 0)]
        for number in numbers:
            table.extend([(21, 0, 1, number), (6, 0, 0, 0x7fff0000)])
        table.append((6, 0, 0, 0x80000000))
        if data.count(b''.join(struct.pack('=HBBI', *row) for row in table)) != 1:
            raise ValueError(f'binary {label} seccomp filter differs from contract')


binary(sys.argv[1])
