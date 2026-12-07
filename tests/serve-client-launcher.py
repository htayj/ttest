import fcntl
import importlib.util
import json
import os
from pathlib import Path
import struct
import sys
import tempfile
import termios

ROOT = Path(__file__).resolve().parents[1]
spec = importlib.util.spec_from_file_location('serve_client', ROOT / 'scripts/e2e-serve-client.py')
L = importlib.util.module_from_spec(spec)
spec.loader.exec_module(L)

failures = []


def check(label, condition):
    if not condition:
        failures.append(label)


def refused(label, function):
    try:
        function()
    except L.Refusal:
        return
    failures.append(label)


WORK = '/lease/w'
PIN = 'a' * 64
PLINK = L.REVIEWED['plink']
CLIENT = PLINK['client']
RUNNER = ['bash', str(ROOT / 'scripts/e2e-child.sh'), WORK + '/exit', WORK + '/child.stderr', '--',
          str(ROOT / 'bin/ttest'), 'run', '--control', 'unix:/lease/c-0123456789abcdef/control']
GOOD = ['plink', WORK, PIN, CLIENT, PLINK['sha256'], 'LC_ALL=C TERM=dumb', '--', *PLINK['args'], '--', *RUNNER]
SEPARATOR = GOOD.index('--', 7)

parsed = L.parse(GOOD)
check('parse: client arguments split at the second --', parsed['client_args'] == PLINK['args'])
check('parse: environment pairs', parsed['environment'] == {'LC_ALL': 'C', 'TERM': 'dumb'})
refused('parse: unknown adapter', lambda: L.parse(['plink-supdup', *GOOD[1:]]))
refused('parse: relative work directory', lambda: L.parse([GOOD[0], 'w', *GOOD[2:]]))
refused('parse: client outside the store', lambda: L.parse([*GOOD[:3], '/usr/bin/plink', *GOOD[4:]]))
refused('parse: extra client environment', lambda: L.parse([*GOOD[:5], 'LC_ALL=C PATH=/x', *GOOD[6:]]))
refused('parse: foreign runner', lambda: L.parse([*GOOD[:SEPARATOR + 1], 'bash', '-c', 'x']))
SCRIPTED = '/nix/store/' + 'd' * 32 + '-python3-3.13.0/bin/python3'
refused('parse: substituted peer program with its own digest',
        lambda: L.parse([*GOOD[:3], SCRIPTED, 'e' * 64, *GOOD[5:]]))
refused('parse: reviewed program with a different digest', lambda: L.parse([*GOOD[:4], 'b' * 64, *GOOD[5:]]))
INET = L.REVIEWED['inetutils-telnet']
refused('parse: another reviewed client under the plink adapter',
        lambda: L.parse([*GOOD[:3], INET['client'], INET['sha256'], *GOOD[5:7], *INET['args'], *GOOD[SEPARATOR:]]))
refused('parse: reviewed program with a different invocation',
        lambda: L.parse([*GOOD[:7], '-batch', '-raw', '-P', '10023', '127.0.0.1', *GOOD[SEPARATOR:]]))
refused('parse: reviewed program with a scripted command',
        lambda: L.parse([*GOOD[:7], *PLINK['args'], '-m', '/tmp/script', *GOOD[SEPARATOR:]]))
refused('parse: reviewed program without its environment', lambda: L.parse([*GOOD[:5], 'LC_ALL=C', *GOOD[6:]]))
refused('parse: missing separator', lambda: L.parse(GOOD[:6]))

read_end, write_end = os.pipe()
check('answer: type writes the exact bytes', L.answer({'op': 'type', 'hex': '41ff0d'}, write_end) == {'ok': True}
      and os.read(read_end, 16) == b'A\xff\r')
refused('answer: odd hex', lambda: L.answer({'op': 'type', 'hex': '4'}, write_end))
refused('answer: extra key', lambda: L.answer({'op': 'type', 'hex': '41', 'x': 1}, write_end))
refused('answer: unknown op', lambda: L.answer({'op': 'resize'}, write_end))
master, slave = os.openpty()
fcntl.ioctl(slave, termios.TIOCSWINSZ, struct.pack('HHHH', 24, 80, 0, 0))
reply = L.answer({'op': 'termios'}, master)
check('answer: termios reports flags and size', reply['ok'] and set(reply) == {'ok', 'iflag', 'cflag', 'lflag', 'rows', 'cols'})

FIXTURES = ROOT / 'tests/fixtures/serve-client'
with tempfile.TemporaryDirectory() as scratch:
    scratch = Path(scratch)
    for name, live in (('termios.done', reply), ('type.done', L.answer({'op': 'type', 'hex': '0d'}, write_end))):
        recorded = (FIXTURES / name).read_bytes()
        values = json.loads(recorded)
        L.publish(scratch, name, values)
        check(f'fixture {name}: bytes are what the launcher publishes for its values', (scratch / name).read_bytes() == recorded)
        check(f'fixture {name}: same fields in the same order as a live answer', list(values) == list(live))
        check(f'fixture {name}: same value types as a live answer',
              [type(v) for v in values.values()] == [type(v) for v in live.values()])
    check('fixture termios.done: the launcher geometry', json.loads((FIXTURES / 'termios.done').read_bytes())['rows'] == reply['rows'] == 24
          and json.loads((FIXTURES / 'termios.done').read_bytes())['cols'] == reply['cols'] == 80)
for fd in (read_end, write_end, master, slave):
    os.close(fd)

if failures:
    print('serve-client launcher failures:', *failures, sep='\n  ')
    sys.exit(1)
print('serve-client launcher: parse and request checks passed; no process launched')
