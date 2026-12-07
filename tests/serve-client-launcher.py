import fcntl
import importlib.util
import json
import os
from pathlib import Path
import socket
import stat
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


def accepted(label, function):
    try:
        return function()
    except (L.Refusal, L.PILOT.Refusal) as refusal:
        failures.append(f'{label}: {refusal}')


def refused_with(label, text, function):
    try:
        function()
    except L.Refusal as refusal:
        if text not in str(refusal):
            failures.append(f'{label}: {refusal}')
        return
    failures.append(label)


def bind_in(directory, name):
    sock = socket.socket(socket.AF_UNIX)
    here = os.getcwd()
    os.chdir(directory)
    try:
        sock.bind(name)
    finally:
        os.chdir(here)
    os.chmod(Path(directory) / name, 0o600)
    return sock


WORK = '/lease/w'
PIN = 'a' * 64
PLINK = L.REVIEWED['plink']
CLIENT = PLINK['client']
RUNNER = ['bash', str(ROOT / 'scripts/e2e-child.sh'), WORK + '/exit', WORK + '/child.stderr', '--',
          str(ROOT / 'bin/ttest'), 'run', '--control', 'unix:/lease/c-0123456789abcdef/control']
GOOD = ['plink', WORK, PIN, CLIENT, PLINK['sha256'], 'LC_ALL=C TERM=dumb', '4242:17', '2049:77', '--', *PLINK['args'], '--',
        *RUNNER]
SEPARATOR = GOOD.index('--', 9)

parsed = L.parse(GOOD)
check('parse: client arguments split at the second --', parsed['client_args'] == PLINK['args'])
check('parse: environment pairs', parsed['environment'] == {'LC_ALL': 'C', 'TERM': 'dumb'})
check('parse: harness identity', parsed['harness'] == (4242, 17))
check('parse: control entry identity', parsed['entry'] == (2049, 77))
for label, harness in (('missing start time', '4242'), ('pid zero', '0:17'), ('signed pid', '-1:17'),
                       ('extra field', '4242:17:3'), ('empty', '')):
    refused(f'parse: harness identity {label}', lambda h=harness: L.parse([*GOOD[:6], h, *GOOD[7:]]))
refused('parse: harness identity omitted', lambda: L.parse([*GOOD[:6], *GOOD[7:]]))
for label, entry in (('missing inode', '2049'), ('inode zero', '2049:0'), ('signed device', '-1:77'),
                     ('extra field', '2049:77:1'), ('empty', ''), ('separator', '--')):
    refused(f'parse: control entry identity {label}', lambda e=entry: L.parse([*GOOD[:7], e, *GOOD[8:]]))
refused('parse: control entry identity omitted', lambda: L.parse([*GOOD[:7], *GOOD[8:]]))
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
        lambda: L.parse([*GOOD[:3], INET['client'], INET['sha256'], *GOOD[5:9], *INET['args'], *GOOD[SEPARATOR:]]))
refused('parse: reviewed program with a different invocation',
        lambda: L.parse([*GOOD[:9], '-batch', '-raw', '-P', '10023', '127.0.0.1', *GOOD[SEPARATOR:]]))
refused('parse: reviewed program with a scripted command',
        lambda: L.parse([*GOOD[:9], *PLINK['args'], '-m', '/tmp/script', *GOOD[SEPARATOR:]]))
refused('parse: reviewed program without its environment', lambda: L.parse([*GOOD[:5], 'LC_ALL=C', *GOOD[6:]]))
refused('parse: missing separator', lambda: L.parse(GOOD[:8]))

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

TCP_HEADER = '  sl  local_address rem_address   st tx_queue rx_queue tr tm->when retrnsmt   uid  timeout inode\n'
UNIX_HEADER = 'Num       RefCount Protocol Flags    Type St Inode Path\n'


def tcp_row(local, remote, state, inode):
    return f'   0: {local} {remote} {state} 00000000:00000000 00:00000000 00000000 {os.getuid():5d}        0 {inode} 1 0000000000000000\n'


def fake_proc(root, name, rows, processes, tcp=()):
    proc = root / name
    (proc / 'net').mkdir(parents=True)
    for table in ('tcp6', 'udp', 'udp6'):
        (proc / 'net' / table).write_text(TCP_HEADER)
    (proc / 'net' / 'tcp').write_text(TCP_HEADER + ''.join(tcp_row(*row) for row in tcp))
    (proc / 'sys/net/ipv4').mkdir(parents=True)
    (proc / 'sys/net/ipv4/ip_local_port_range').write_text('32768\t60999\n')
    (proc / 'net' / 'unix').write_text(UNIX_HEADER + ''.join(
        f'0000000000000000: 00000002 00000000 00010000 0001 01 {inode} {path}\n' for inode, path in rows))
    for pid, (parent, start, inodes) in processes.items():
        (proc / str(pid) / 'fd').mkdir(parents=True)
        fields = ['S', str(parent), *['0'] * 17, str(start), '0', '0', '0']
        (proc / str(pid) / 'stat').write_text(f'{pid} (fake) ' + ' '.join(fields) + '\n')
        for fd, inode in enumerate(inodes, 3):
            os.symlink(f'socket:[{inode}]', proc / str(pid) / 'fd' / str(fd))
    return str(proc)


with tempfile.TemporaryDirectory() as scratch:
    scratch = Path(scratch)
    lease = scratch / 'lease'
    lease.mkdir(mode=0o700)
    (lease / 'c-0123456789abcdef').mkdir(mode=0o700)
    nonce_directory = lease / 'c-0123456789abcdef'
    control = str(nonce_directory / 'control')
    listener = bind_in(nonce_directory, 'control')
    listener.listen(1)
    inode = os.fstat(listener.fileno()).st_ino
    bound = os.lstat(control)
    entry = (bound.st_dev, bound.st_ino)
    harness, grand, foreign, start = os.getppid(), 999998, 999999, 4242
    declared = (harness, start)
    row = (inode, control)
    alone = {harness: (grand, start, [inode]), grand: (0, 1, [])}

    check('control path: lease-relative c-<nonce>/control',
          L.control_path(['--control', 'unix:' + control], lease) == control)
    for label, address in (('proc-fd spelling', 'unix:/proc/1/fd/5/control-000000000000.sock'),
                           ('outside the lease', 'unix:' + str(scratch / 'c-0123456789abcdef/control')),
                           ('traversal', 'unix:' + str(lease / 'c-0123456789abcdef/../c-0123456789abcdef/control')),
                           ('short nonce', 'unix:' + str(lease / 'c-0123/control')),
                           ('not a Unix address', 'tcp:127.0.0.1:1')):
        refused(f'control path: {label}', lambda a=address: L.control_path(['--control', a], lease))
    refused('control path: missing --control', lambda: L.control_path(['--out', 'x'], lease))
    refused('control path: --control without a value', lambda: L.control_path(['--control'], lease))

    proc = fake_proc(scratch, 'good', [row], alone)
    check('inventory: the verified control listener is the only one', L.verify_control(control, declared, entry, [
        {'inode': inode, 'path': control}], proc) == inode)
    check('inventory: unfiltered, the control listener is an anomaly',
          not L.PILOT.inventory_empty(L.PILOT.read_inventory(proc)))
    check('inventory: the harness control listener alone leaves an empty namespace',
          L.PILOT.inventory_empty(L.read_inventory(control, declared, entry, proc)))
    for label, rows, processes, identity in (
            ('foreign named listener beside control', [row, (inode + 1, str(lease / 'foreign'))], alone, declared),
            ('foreign abstract listener beside control', [row, (inode + 1, '@foreign')], alone, declared),
            ('second listener at the control path', [row, (inode + 1, control)], alone, declared),
            ('control listener missing', [], alone, declared),
            ('control row under the proc-fd spelling', [(inode, '/proc/1/fd/5/control-000000000000.sock')], alone, declared),
            ('control held by a non-ancestor', [row],
             {harness: (grand, start, []), grand: (0, 1, []), foreign: (1, 1, [inode])}, declared),
            ('control held by a different ancestor', [row],
             {harness: (grand, start, []), grand: (0, 1, [inode])}, declared),
            ('declared harness is not an ancestor', [row],
             {harness: (grand, start, []), grand: (0, 1, []), foreign: (1, 1, [inode])}, (foreign, 1)),
            ('declared harness start time differs', [row], alone, (harness, start + 1)),
            ('declared harness is not running', [row], alone, (foreign, 1)),
            ('control held by the harness and another process', [row],
             {harness: (grand, start, [inode]), grand: (0, 1, []), foreign: (1, 1, [inode])}, declared),
            ('control held by the harness and its own ancestor', [row],
             {harness: (grand, start, [inode]), grand: (0, 1, [inode])}, declared),
            ('control held by nobody', [row], {harness: (grand, start, []), grand: (0, 1, [])}, declared)):
        refused(f'inventory: {label}', lambda p=fake_proc(scratch, label.replace(' ', '-'), rows, processes), i=identity:
                L.read_inventory(control, i, entry, p))
    check('inventory: the declared ancestor is accepted when it alone holds the control listener',
          L.verify_control(control, (grand, 1), entry, [{'inode': inode, 'path': control}],
                           fake_proc(scratch, 'grand-declared', [row], {harness: (grand, start, []), grand: (0, 1, [inode])}))
          == inode)
    for path, mode in ((control, 0o644), (str(lease / 'c-0123456789abcdef'), 0o750), (str(lease), 0o755)):
        good = stat.S_IMODE(os.lstat(path).st_mode)
        os.chmod(path, mode)
        refused(f'inventory: {path} mode {mode:o}', lambda: L.read_inventory(control, declared, entry, proc))
        os.chmod(path, good)
    check('inventory: accepted again after the modes are restored',
          L.PILOT.inventory_empty(L.read_inventory(control, declared, entry, proc)))
    replaced = 'the control path is not the entry the harness bound'
    for label, declared_entry in (('another inode', (entry[0], entry[1] + 1)), ('another device', (entry[0] + 1, entry[1]))):
        refused_with(f'entry: declared {label}', replaced, lambda e=declared_entry: L.read_inventory(control, declared, e, proc))
    os.rename(control, nonce_directory / 'control.bound')
    refused_with('entry: control path removed', 'missing control entry',
                 lambda: L.read_inventory(control, declared, entry, proc))
    replacement = bind_in(nonce_directory, 'control')
    substitute = os.lstat(control)
    check('entry: the replacement passes the type, owner and mode checks',
          stat.S_ISSOCK(substitute.st_mode) and substitute.st_uid == os.getuid()
          and stat.S_IMODE(substitute.st_mode) == 0o600 and (substitute.st_dev, substitute.st_ino) != entry)
    refused_with('entry: control path replaced while the harness still holds its listener', replaced,
                 lambda: L.read_inventory(control, declared, entry, proc))
    check('entry: only the bound-entry identity refuses the replacement',
          L.PILOT.inventory_empty(L.read_inventory(control, declared, (substitute.st_dev, substitute.st_ino), proc)))
    replacement.close()
    os.unlink(control)
    os.link(nonce_directory / 'control.bound', control)
    check('entry: a second name for the bound entry has the same identity',
          L.PILOT.inventory_empty(L.read_inventory(control, declared, entry, proc)))
    os.unlink(control)
    os.rename(nonce_directory / 'control.bound', control)
    check('entry: accepted again after the bound entry is restored',
          L.PILOT.inventory_empty(L.read_inventory(control, declared, entry, proc)))

    server_pid, client_pid = 777001, 777002
    port, other = 40001, 40002
    served = '0100007F:2727'
    ephemeral, elsewhere = f'0100007F:{port:04X}', f'0100007F:{other:04X}'
    recorded = frozenset({(('127.0.0.1', 10023), ('127.0.0.1', port))})
    lingering = (served, ephemeral, '06', 0)

    def tcp_inventory(label, tcp, earlier=recorded, processes=alone):
        return L.read_inventory(control, declared, entry, fake_proc(scratch, 'tcp-' + label.replace(' ', '-'), [row], processes, tcp),
                                earlier=earlier)

    check('time-wait: the recorded tuple in TIME_WAIT without an owner leaves an empty namespace',
          L.PILOT.inventory_empty(tcp_inventory('recorded', [lingering])))
    check('time-wait: two recorded tuples of earlier instances are both tolerated',
          L.PILOT.inventory_empty(tcp_inventory('two recorded', [lingering, (served, elsewhere, '06', 0)],
                                                recorded | {(('127.0.0.1', 10023), ('127.0.0.1', other))})))
    check('time-wait: without a record the same row still refuses',
          not L.PILOT.inventory_empty(tcp_inventory('unrecorded', [lingering], frozenset())))
    for label, tcp in (('another tuple', [(served, elsewhere, '06', 0)]),
                       ('the reversed tuple', [(ephemeral, served, '06', 0)]),
                       ('another local address', [('0200007F:2727', ephemeral, '06', 0)]),
                       ('another local port', [(f'0100007F:{10024:04X}', ephemeral, '06', 0)]),
                       ('a nonzero inode', [(served, ephemeral, '06', 4711)]),
                       ('LISTEN on the recorded tuple', [(served, ephemeral, '0A', 0)]),
                       ('LISTEN on the serve port', [(served, '00000000:0000', '0A', 4711)]),
                       ('ESTABLISHED on the recorded tuple', [(served, ephemeral, '01', 0)]),
                       ('ESTABLISHED with an owner', [(served, ephemeral, '01', 4711)]),
                       ('CLOSE_WAIT on the recorded tuple', [(served, ephemeral, '08', 0)]),
                       ('FIN_WAIT2 on the recorded tuple', [(served, ephemeral, '05', 0)]),
                       ('LAST_ACK on the recorded tuple', [(served, ephemeral, '09', 0)])):
        sample = tcp_inventory(label, tcp)
        check(f'time-wait: {label} still refuses', not L.PILOT.inventory_empty(sample) and len(sample['tcp']) == 1)
    sample = tcp_inventory('mixed', [lingering, (served, elsewhere, '06', 0)])
    check('time-wait: a tolerated row does not hide another tuple beside it',
          not L.PILOT.inventory_empty(sample) and [r['remote'] for r in sample['tcp']] == [elsewhere])

    listening_inode, accepted_inode, connected_inode = 5001, 5002, 5003
    session = {**alone, server_pid: (os.getpid(), 1, [listening_inode, accepted_inode]), client_pid: (os.getpid(), 1, [connected_inode])}
    listening_row = (served, '00000000:0000', '0A', listening_inode)
    fresh = 40003
    connected = [listening_row, (served, f'0100007F:{fresh:04X}', '01', accepted_inode),
                 (f'0100007F:{fresh:04X}', served, '01', connected_inode)]
    pids = {server_pid, client_pid}
    label = 'time-wait: the runner listener verifies beside the recorded TIME_WAIT row'
    check(label, accepted(label, lambda: L.PILOT.verify_listener(
        tcp_inventory('listener', [listening_row, lingering], processes=session),
        server_pid, 3, pids, str(scratch / 'tcp-listener'))) == listening_inode)
    try:
        L.PILOT.verify_listener(tcp_inventory('listener unrecorded', [listening_row, lingering], frozenset(), session),
                                server_pid, 3, pids, str(scratch / 'tcp-listener-unrecorded'))
        failures.append('time-wait: an unrecorded TIME_WAIT row beside the listener refuses')
    except L.PILOT.Refusal:
        pass
    reported = {'sockname': ['127.0.0.1', 10023], 'peername': ['127.0.0.1', fresh], 'fd': 4}
    label = 'time-wait: the new connection verifies beside the recorded TIME_WAIT row'
    identity = accepted(label, lambda: L.PILOT.verify_identity(
        reported, server_pid, client_pid, listening_inode,
        tcp_inventory('identity', [*connected, lingering], processes=session), pids, str(scratch / 'tcp-identity')))
    check(label, identity is not None and identity['accepted']['remote'] == ['127.0.0.1', fresh])
    identity = identity or {'accepted': {'local': ['127.0.0.1', 10023], 'remote': ['127.0.0.1', fresh]}}
    try:
        L.PILOT.verify_identity(reported, server_pid, client_pid, listening_inode,
                                tcp_inventory('identity unrecorded', [*connected, lingering], frozenset(), session),
                                pids, str(scratch / 'tcp-identity-unrecorded'))
        failures.append('time-wait: an unrecorded TIME_WAIT row beside the connection refuses')
    except L.PILOT.Refusal:
        pass

    def plan_instance(instances, run, replay, ordinal):
        directory = instances / f'{replay}/{ordinal}'
        directory.mkdir(parents=True)
        (directory / 'plan.lisp').write_text(f'(:adapter :plink :schema 1 :run "{run}" :instance "{run}/{replay}/{ordinal}"'
                                             f' :prerequisites ((:case "x" :instance "{run}/1/1")))\n')
        return directory

    def place(directory, run):
        return run, int(directory.parent.name), int(directory.name)

    def earlier(work):
        return L.earlier_connections(work, L.generation_instance(work))

    def bound_record(directory, run, remote):
        return {'run': run, 'instance': L.instance_name(*place(directory, run)),
                'local': ['127.0.0.1', 10023], 'remote': ['127.0.0.1', remote]}

    def complete(directory, run):
        replay, ordinal = directory.parent.name, directory.name
        (directory / 'cleanup.lisp').write_text(
            f'(:instance "{run}/{replay}/{ordinal}" :cleanup :verified'
            ' :cleanup-scope (:processes :windows :mounts :devices :selections))\n')

    run = '2026-12-07T084333Z-7932'
    generation = scratch / 'generation' / 'instances'
    first, second, third = (plan_instance(generation, run, *place) for place in ((1, 1), (1, 2), (2, 1)))
    from_fresh, from_port = (('127.0.0.1', 10023), ('127.0.0.1', fresh)), (('127.0.0.1', 10023), ('127.0.0.1', port))
    check('record: no earlier instance, no tolerated tuple', earlier(first) == frozenset())
    check('record: the instance is identified by its plan', L.generation_instance(first) == (run, 1, 1))
    L.record_connection(first, L.generation_instance(first), identity)
    check('record: the verified accepted tuple is recorded bound to this run and instance',
          json.loads((first / L.CONNECTION_RECORD).read_text())
          == {'run': run, 'instance': f'{run}/1/1', 'local': ['127.0.0.1', 10023], 'remote': ['127.0.0.1', fresh]})
    check('record: an earlier instance that has not completed cleanup is not collected',
          earlier(second) == frozenset())
    complete(first, run)
    check('record: a later instance of the generation sees the completed earlier tuple',
          earlier(second) == {from_fresh})
    refused_with('record: an instance that already recorded is not earlier than itself', 'already recorded',
                 lambda: earlier(first))
    L.publish(second, L.CONNECTION_RECORD, bound_record(second, run, port))
    complete(second, run)
    check('record: every completed earlier instance of the generation is collected',
          earlier(third) == {from_fresh, from_port})
    check('record: the recorded tuples tolerate exactly their TIME_WAIT rows',
          L.PILOT.inventory_empty(tcp_inventory('generation', [lingering, (served, f'0100007F:{fresh:04X}', '06', 0)],
                                                earlier(third))))
    later = plan_instance(generation, run, 2, 2)
    L.publish(later, L.CONNECTION_RECORD, bound_record(later, run, other))
    complete(later, run)
    check('record: a completed later instance is not collected', earlier(third) == {from_fresh, from_port})
    (later / L.CONNECTION_RECORD).unlink()
    (later / 'cleanup.lisp').unlink()
    (second / 'cleanup.lisp').write_text((second / 'cleanup.lisp').read_text().replace(':verified', ':failed'))
    check('record: an earlier instance without verified cleanup is not collected',
          earlier(third) == {from_fresh})
    complete(second, run)

    foreign_run = '2026-12-06T000000Z-0001'
    foreign_instances = scratch / 'foreign' / 'instances'
    foreign = plan_instance(foreign_instances, foreign_run, 1, 1)
    L.publish(foreign, L.CONNECTION_RECORD, bound_record(foreign, foreign_run, other))
    complete(foreign, foreign_run)
    from_other = (('127.0.0.1', 10023), ('127.0.0.1', other))
    cross = scratch / 'cross' / 'instances'
    linked_record, linked_instance, copied, current = (plan_instance(cross, run, *place) for place in ((1, 1), (1, 3), (1, 4), (1, 5)))
    complete(linked_record, run)
    os.symlink(foreign / L.CONNECTION_RECORD, linked_record / L.CONNECTION_RECORD)
    refused_with('cross-generation: a symlinked record of another generation refuses', 'not a private regular file',
                 lambda: earlier(current))
    (linked_record / L.CONNECTION_RECORD).unlink()
    os.link(foreign / L.CONNECTION_RECORD, linked_record / L.CONNECTION_RECORD)
    refused_with('cross-generation: a hard-linked record of another generation refuses', 'not a private regular file',
                 lambda: earlier(current))
    (linked_record / L.CONNECTION_RECORD).unlink()
    os.symlink(foreign, cross / '1/2')
    refused_with('cross-generation: a symlinked instance directory of another generation refuses', 'not a private directory',
                 lambda: earlier(current))
    (cross / '1/2').unlink()
    (linked_instance / 'cleanup.lisp').symlink_to(foreign / 'cleanup.lisp')
    L.publish(linked_instance, L.CONNECTION_RECORD, bound_record(linked_instance, run, other))
    refused_with('cross-generation: a symlinked cleanup receipt refuses', 'not a private regular file',
                 lambda: earlier(current))
    (linked_instance / 'cleanup.lisp').unlink()
    (linked_instance / L.CONNECTION_RECORD).unlink()
    (copied / L.CONNECTION_RECORD).write_bytes((foreign / L.CONNECTION_RECORD).read_bytes())
    (copied / 'cleanup.lisp').write_bytes((foreign / 'cleanup.lisp').read_bytes())
    check('cross-generation: a copied record whose cleanup names another run is not collected',
          earlier(current) == frozenset())
    sample = tcp_inventory('cross-generation', [(served, elsewhere, '06', 0)], earlier(current))
    check('cross-generation: the other generation\'s TIME_WAIT row still refuses',
          not L.PILOT.inventory_empty(sample) and [r['remote'] for r in sample['tcp']] == [elsewhere])
    check('cross-generation: the other generation\'s own later instance would have tolerated it',
          from_other in earlier(plan_instance(foreign_instances, foreign_run, 1, 2)))
    complete(copied, run)
    unchanged = (foreign / L.CONNECTION_RECORD).read_bytes()
    refused_with('cross-generation: a copied record of another generation refuses under this generation\'s cleanup',
                 'not bound to this generation and instance', lambda: earlier(current))
    check('cross-generation: the refused record is the other generation\'s record, unchanged',
          (copied / L.CONNECTION_RECORD).read_bytes() == unchanged
          and json.loads(unchanged) == bound_record(foreign, foreign_run, other))
    for label, record in (('this run, another instance', {**bound_record(copied, run, other), 'instance': f'{run}/1/1'}),
                          ('this instance name, another run', {**bound_record(copied, run, other), 'run': foreign_run}),
                          ('another run, this instance name',
                           {**bound_record(copied, run, other), 'instance': f'{foreign_run}/1/4'})):
        (copied / L.CONNECTION_RECORD).write_text(json.dumps(record))
        refused_with(f'cross-generation: a record bound to {label} refuses', 'not bound to this generation and instance',
                     lambda: earlier(current))
    (copied / L.CONNECTION_RECORD).write_text(json.dumps(bound_record(copied, run, other)))
    check('cross-generation: the same tuple recorded by this generation\'s instance is collected',
          earlier(current) == {from_other})
    (copied / L.CONNECTION_RECORD).unlink()
    (current / 'plan.lisp').write_text((foreign / 'plan.lisp').read_text())
    refused_with('cross-generation: a plan of another instance does not identify this generation', 'cannot identify',
                 lambda: earlier(current))
    (current / 'plan.lisp').unlink()
    refused_with('cross-generation: a missing plan does not identify this generation', 'cannot identify',
                 lambda: earlier(current))
    linked_work = scratch / 'linked' / 'instances'
    linked_work.parent.mkdir()
    os.symlink(foreign_instances, linked_work)
    refused_with('cross-generation: a work directory reached through a symlinked instances directory refuses',
                 'not a private directory', lambda: earlier(linked_work / '1/2'))
    base = bound_record(third, run, port)
    check('record: a well-formed record bound to its instance parses', L.connection_tuple(base, *place(third, run)) == from_port)
    for label, record in (('extra key', {**base, 'x': 1}),
                          ('missing run', {k: v for k, v in base.items() if k != 'run'}),
                          ('missing instance', {k: v for k, v in base.items() if k != 'instance'}),
                          ('endpoints only', {'local': base['local'], 'remote': base['remote']}),
                          ('another local port', {**base, 'local': ['127.0.0.1', 10024]}),
                          ('another host', {**base, 'remote': ['127.0.0.2', port]}),
                          ('remote on the serve port', {**base, 'remote': ['127.0.0.1', 10023]}),
                          ('port zero', {**base, 'remote': ['127.0.0.1', 0]}),
                          ('port out of range', {**base, 'remote': ['127.0.0.1', 65536]}),
                          ('fractional port', {**base, 'local': ['127.0.0.1', 10023.0]}),
                          ('boolean port', {**base, 'remote': ['127.0.0.1', True]}),
                          ('not an object', [['127.0.0.1', 10023], ['127.0.0.1', port]])):
        refused_with(f'record: {label}', 'malformed connection record',
                     lambda r=record: L.connection_tuple(r, *place(third, run)))
    for label, record in (('another run', {**base, 'run': foreign_run}),
                          ('another replay', {**base, 'instance': f'{run}/1/1'}),
                          ('another ordinal', {**base, 'instance': f'{run}/2/2'}),
                          ('a run that is not a string', {**base, 'run': [run]}),
                          ('an instance that is not a string', {**base, 'instance': [run, 2, 1]})):
        refused_with(f'record: bound to {label}', 'not bound to this generation and instance',
                     lambda r=record: L.connection_tuple(r, *place(third, run)))
    (third / L.CONNECTION_RECORD).write_text('{')
    complete(third, run)
    refused_with('record: unreadable completed earlier record', 'malformed connection record',
                 lambda: earlier(generation / '2/2'))
    (third / L.CONNECTION_RECORD).unlink()
    for label, work in (('outside instances', scratch / 'generation' / 'x/1/1'), ('non-numeric ordinal', generation / '1/a')):
        refused_with(f'record: work directory {label}', 'not a generation instance directory',
                     lambda w=work: L.generation_instance(w))
    listener.close()

if failures:
    print('serve-client launcher failures:', *failures, sep='\n  ')
    sys.exit(1)
print('serve-client launcher: parse and request checks passed; no process launched')
