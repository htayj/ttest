import hashlib
import importlib.util
import json
from pathlib import Path
import re
import sys

TELNET_H = ('T1', 'T2', 'T3a', 'T3b')
TELNET_D = ('T6', 'T7', 'T8', 'T4', 'T5', 'T9')
SUPDUP_H = ('S1', 'S2')
SUPDUP_D = ('S3', 'S4', 'S5', 'S6')
IAC, SB, SE, WILL, WONT, DO, DONT = 255, 250, 240, 251, 252, 253, 254
REMOTE_ACCEPTED = {0, 3, 24, 31}
LOCAL_ACCEPTED = {0, 1, 3}
SEND = bytes([IAC, SB, 24, 1, IAC, SE])
GREETING_END = bytes([0o210])
LISTEN = ['127.0.0.1', 10023]
MEASURE_ROLES = {'measure-r1', 'measure-r2'}
TIMING_REQUEST = bytes([IAC, DO, 6])
MV0, ORS = 0o217, 0o214
TD_OPERANDS = {0o200: 4, 0o201: 2, 0o202: 0, 0o203: 0, 0o204: 0, 0o207: 0, 0o210: 0, 0o214: 0, 0o215: 1, 0o216: 0,
               0o217: 2, 0o220: 0, 0o221: 0, 0o223: 1, 0o224: 1, 0o225: 1, 0o226: 1, 0o227: 0, 0o230: 0}
RETURN_PROVES_DELIVERY = {'cr-lf', 'cr-nul', 'cr', 'lf'}
LISP_TOKEN = re.compile(r'#\(|\(|\)|[^\s()]+')
FULL_SET = {'record.json', 'handshake.json', 'wire.rx.bin', 'wire.tx.bin', 'wire.journal', 'pty.out.bin',
            'pty.in.bin', 'client.stderr', 'server.stderr'}


class Refused(Exception):
    def __init__(self, kind, detail=''):
        super().__init__(f'{kind}: {detail}')
        self.kind, self.detail = kind, detail


def sha256_bytes(data):
    return hashlib.sha256(data).hexdigest()


def canonical_sha256(entry):
    return sha256_bytes(json.dumps(entry, sort_keys=True, separators=(',', ':')).encode())


def table_for(protocol):
    return (TELNET_H, TELNET_D) if protocol == 'telnet' else (SUPDUP_H, SUPDUP_D)


def telnet_frames(data):
    frames, i = [], 0
    while i < len(data):
        b = data[i]
        if b == IAC:
            if i + 1 >= len(data):
                return frames, 'lone IAC'
            verb = data[i + 1]
            if verb == IAC:
                frames.append(('data', IAC, i))
                i += 2
            elif verb in (WILL, WONT, DO, DONT):
                if i + 2 >= len(data):
                    return frames, 'option byte pending'
                frames.append(('neg', verb, data[i + 2], i))
                i += 3
            elif verb == SB:
                j, payload = i + 2, bytearray()
                while True:
                    if j >= len(data):
                        return frames, 'inside subnegotiation'
                    if data[j] == IAC:
                        if j + 1 >= len(data):
                            return frames, 'inside subnegotiation'
                        if data[j + 1] == SE:
                            break
                        if data[j + 1] == IAC:
                            payload.append(IAC)
                            j += 2
                            continue
                        return frames, 'invalid IAC inside subnegotiation'
                    payload.append(data[j])
                    j += 1
                if not payload:
                    return frames, 'empty subnegotiation'
                frames.append(('sb', payload[0], bytes(payload[1:]), i))
                i = j + 2
            else:
                frames.append(('cmd', verb, i))
                i += 2
        else:
            frames.append(('data', b, i))
            i += 1
    return frames, None


def supdup_word(data, start):
    word = 0
    for b in data[start:start + 6]:
        word = (word << 6) | b
    return word


def supdup_block(data):
    if len(data) < 6:
        return None, 'variable block incomplete'
    if any(b > 63 for b in data[:6]):
        return None, 'non six-bit count word'
    count = (1 << 18) - ((supdup_word(data, 0) >> 18) & 0o777777)
    size = 6 * (count + 1)
    if count < 5 or len(data) < size:
        return None, 'variable block incomplete'
    if any(b > 63 for b in data[:size]):
        return None, 'non six-bit parameter'
    words = [supdup_word(data, k) for k in range(6, size, 6)]
    return {'count': count, 'words': words, 'size': size}, None


def supdup_tail(data):
    i = 0
    while i < len(data):
        b = data[i]
        if b == 0o300:
            if i + 1 >= len(data):
                return 'lone 0300'
            if data[i + 1] == 0o302:
                end = data.find(0, i + 2)
                if end < 0:
                    return 'location string open'
                i = end + 1
            else:
                i += 2
        elif b == 0o34:
            if i + 1 >= len(data):
                return 'input escape open'
            selector = data[i + 1]
            need = 4 if selector == 0o20 else (2 if selector in (0o34, 0o32, 0o11, 0o23, 0o22) else 3)
            if i + need > len(data):
                return 'input escape open'
            i += need
        else:
            i += 1
    return None


def parse_journal(text, rx_length, tx_length):
    lines, last, ends = [], 0, {'rx': 0, 'tx': 0}
    for raw in text.splitlines():
        fields = raw.split()
        try:
            seq = int(fields[0])
            kind = fields[1]
            if seq <= last or kind not in ('open', 'rx', 'tx'):
                raise ValueError
            last = seq
            if kind == 'open':
                if len(fields) != 3:
                    raise ValueError
                lines.append((seq, 'open', fields[2]))
            else:
                offset, length = int(fields[2]), int(fields[3])
                if len(fields) != 4 or offset != ends[kind] or length <= 0:
                    raise ValueError
                ends[kind] = offset + length
                lines.append((seq, kind, offset, length))
        except (ValueError, IndexError):
            raise Refused('journal-invalid', f'bad journal line {raw!r}')
    if ends['rx'] != rx_length or ends['tx'] != tx_length:
        raise Refused('journal-invalid', 'journal spans do not cover the raw captures')
    return lines


def phase_view(lines, rx, tx, table):
    order = [line[2] for line in lines if line[1] == 'open']
    if order != list(table[:len(order)]) or len(set(order)) != len(order):
        raise Refused('journal-invalid', f'phase opens {order} are not the table order')
    if lines and lines[0][1] != 'open':
        raise Refused('journal-invalid', 'socket I/O before the first phase')
    phases, current = {}, None
    for line in lines:
        if line[1] == 'open':
            current = line[2]
            phases[current] = {'rx': b'', 'tx': b'', 'events': [], 'open': line[0]}
        else:
            data = (rx if line[1] == 'rx' else tx)[line[2]:line[2] + line[3]]
            phases[current][line[1]] += data
            phases[current]['events'].append((line[0], line[1], line[2], line[3]))
    return order, phases


def check_identity(record):
    identity = record.get('tcp_identity')
    if not identity:
        raise Refused('peer-identity-mismatch', 'tcp_identity absent')
    try:
        accepted, connected = identity['accepted'], identity['connected']
        server_pid = record['server']['pid']
        client_pid = record['processes']['client']['pid']
        inodes = {accepted['inode'], connected['inode'], identity['listener_inode']}
        connected_sample = [s for s in record['inventory'] if s.get('label') == 'connected']
        ok = (accepted['local'] == LISTEN and accepted['local'] == connected['remote']
              and accepted['remote'] == connected['local'] and accepted['owner_pid'] == server_pid
              and accepted['holders'] == [server_pid] and connected['owner_pid'] == client_pid
              and connected['holders'] == [client_pid] and server_pid != client_pid
              and 0 not in inodes and len(inodes) == 3 and accepted['fds'] and connected['fds']
              and len(connected_sample) == 1
              and sorted(row['inode'] for row in connected_sample[0]['tcp']) == sorted(inodes))
    except (KeyError, TypeError):
        ok = False
    if not ok:
        raise Refused('peer-identity-mismatch', 'the recorded connection ends are not the server and the pinned client')


def check_reproduces(record, phases):
    recorded = {p['name']: p for p in record['server']['result']['phases']}
    if set(recorded) != set(phases):
        raise Refused('journal-invalid', 'record phases differ from the journal')
    for name, phase in phases.items():
        if recorded[name]['rx_hex'] != phase['rx'].hex() or recorded[name]['tx_hex'] != phase['tx'].hex():
            raise Refused('journal-invalid', f'{name} octets in record.json differ from the raw slices')


def check_boundary(protocol, phases, handshake):
    raw_ok, problem = True, None
    for index, name in enumerate(table_for(protocol)[0]):
        data = phases[name]['rx']
        if protocol == 'telnet':
            _, pending = telnet_frames(data)
        elif name == 'S1':
            block, pending = supdup_block(data)
            pending = pending or supdup_tail(data[block['size']:])
        else:
            pending = supdup_tail(data)
        if pending:
            raw_ok, problem = False, f'{name}: {pending}'
            break
    if not raw_ok:
        raise Refused('handshake-mid-frame', problem)
    claims = {p['name']: p.get('boundary') for p in (handshake or {}).get('phases', [])}
    for name in table_for(protocol)[0]:
        claim = claims.get(name)
        if not isinstance(claim, dict):
            raise Refused('handshake-mid-frame', f'{name}: no boundary claim in the seal')
        clean = claim.get('pending') == 0 and claim.get('state') == 'open' and claim.get('cr') in (None, False) \
            and claim.get('sb_iac') in (None, False) and claim.get('timing') != 'pending' and claim.get('request') in (None, False)
        if not clean:
            raise Refused('boundary-disagreement', f'{name}: raw bytes are at a boundary but the seal is not')


def telnet_model(phases):
    remote, local, expected, answers = {}, {}, {}, {}
    for name in TELNET_H:
        tx = bytearray()
        request = None
        if name == 'T2' and remote.get(31) != 'on':
            request = bytes([IAC, DO, 31])
            remote[31] = 'enabling'
        elif name == 'T3a' and remote.get(24) != 'on':
            request = bytes([IAC, DO, 24])
            remote[24] = 'enabling'
        elif name == 'T3b' and remote.get(24) == 'on':
            request = SEND
        if request:
            tx += request
        frames, _ = telnet_frames(phases[name]['rx'])
        answers[name] = frames
        for frame in frames:
            if frame[0] != 'neg':
                continue
            _, verb, code, _ = frame
            if code == 6:
                continue
            if verb in (WILL, WONT):
                state = remote.get(code, 'off')
                if verb == WILL and state == 'off':
                    if code in REMOTE_ACCEPTED:
                        tx += bytes([IAC, DO, code])
                        remote[code] = 'on'
                    else:
                        tx += bytes([IAC, DONT, code])
                elif verb == WILL and state == 'enabling':
                    remote[code] = 'on'
                elif verb == WONT and state == 'on':
                    tx += bytes([IAC, DONT, code])
                    remote[code] = 'off'
                elif verb == WONT and state == 'enabling':
                    remote[code] = 'off'
            else:
                state = local.get(code, 'off')
                if verb == DO and state == 'off':
                    if code in LOCAL_ACCEPTED:
                        tx += bytes([IAC, WILL, code])
                        local[code] = 'on'
                    else:
                        tx += bytes([IAC, WONT, code])
                elif verb == DONT and state == 'on':
                    tx += bytes([IAC, WONT, code])
                    local[code] = 'off'
        expected[name] = (bytes(tx), request)
    return expected, answers, remote


def check_server_actions(protocol, phases):
    if protocol == 'supdup':
        if phases['S1']['tx']:
            raise Refused('server-action-mismatch', 'S1 must write nothing')
        if phases['S2']['tx'] != GREETING_END:
            raise Refused('server-action-mismatch', 'S2 must write exactly octal 210')
        return None
    expected, _, _ = telnet_model(phases)
    for name in TELNET_H:
        if phases[name]['tx'] != expected[name][0]:
            raise Refused('server-action-mismatch',
                          f'{name} wrote {phases[name]["tx"].hex()} but negotiated state requires {expected[name][0].hex()}')
    return expected


def first_rx_seq_after(phase, offset_in_phase):
    seen = 0
    for seq, kind, _, length in phase['events']:
        if kind != 'rx':
            continue
        if seen + length > offset_in_phase:
            return seq
        seen += length
    return None


def check_order(protocol, phases):
    if protocol != 'telnet':
        return
    expected, answers, _ = telnet_model(phases)
    for name in ('T1', 'T2', 'T3a'):
        for frame in answers[name]:
            if frame[0] == 'sb' and frame[1] == 24 and frame[2][:1] == b'\0':
                raise Refused('reply-before-request', f'terminal type IS in {name}, before SEND was written')
    for name in ('T2', 'T3a', 'T3b'):
        request = expected[name][1]
        if not request:
            continue
        phase = phases[name]
        tx_seq, written = None, 0
        for seq, kind, _, length in phase['events']:
            if kind == 'tx':
                written += length
                if written >= len(request):
                    tx_seq = seq
                    break
        if tx_seq is None:
            raise Refused('reply-before-request', f'{name} request not written')
        for seq, kind, _, _ in phase['events']:
            if kind == 'rx' and seq < tx_seq:
                raise Refused('reply-before-request', f'{name}: client octets read before the request write returned')


def answer_in(frames, code, verbs):
    return [f for f in frames if f[0] == 'neg' and f[2] == code and f[1] in verbs]


def telnet_evidence(phases):
    expected, answers, remote = telnet_model(phases)
    for name in ('T2', 'T3a'):
        code = 31 if name == 'T2' else 24
        if expected[name][1] and not answer_in(answers[name], code, (WILL, WONT)):
            raise Refused('no-client-evidence', f'{name} request has no answer in its phase')
    if expected['T3b'][1] and not [f for f in answers['T3b'] if f[0] == 'sb' and f[1] == 24 and f[2][:1] == b'\0']:
        raise Refused('no-client-evidence', 'SEND has no IS reply in T3b')
    h_frames = [f for name in TELNET_H for f in answers[name]]
    sub = lambda name, code: [bytes(e[2][1:]) for e in phases[name]['derived'] if e[:2] == (':SUBNEGOTIATION', code)]
    naws_values = [v for name in TELNET_H for v in sub(name, 31) if len(v) == 4]
    naws_enabled = any(f[0] == 'neg' and f[1] == WILL and f[2] == 31 for f in h_frames)
    ttype = [v[1:] for v in sub('T3b', 24) if v[:1] == b'\0']
    paths = []
    if naws_enabled and naws_values:
        paths.append('negotiated-naws')
    if expected['T3b'][1] and ttype:
        paths.append('terminal-type-send-is')
    if not paths:
        raise Refused('no-client-evidence', 'neither negotiated NAWS with a value nor SEND/IS')
    naws = None
    if naws_values:
        cols = (naws_values[-1][0] << 8) | naws_values[-1][1]
        rows = (naws_values[-1][2] << 8) | naws_values[-1][3]
        naws = [rows, cols]
    return {'paths': paths, 'geometry': naws, 'terminal_type': ttype[-1].decode('ascii', 'replace') if ttype else None,
            'remote_options': {str(k): v for k, v in sorted(remote.items())}}


def supdup_evidence(record, phases):
    block, problem = supdup_block(phases['S1']['rx'])
    if problem or len(block['words']) < 5:
        raise Refused('no-client-evidence', problem or 'fewer than five parameter words')
    events = next(p['events'] for p in record['server']['result']['phases'] if p['name'] == 'S1')
    if not any(e.startswith('(:PARAMETERS') for e in events):
        raise Refused('no-client-evidence', 'the framer did not report parameters')
    words = block['words']
    names = ('tctyp', 'ttyopt', 'tcmxv', 'tcmxh', 'ttyrol', 'ttysmt', 'ispeed', 'ospeed')
    fields = dict(zip(names, words))
    return {'paths': ['variable-block'], 'words': fields, 'extra_words': words[len(names):],
            'geometry': [fields['tcmxv'], fields['tcmxh'] + 1], 'location': location_of(phases['S1']['rx'][block['size']:])}


def location_of(tail):
    start = tail.find(bytes([0o300, 0o302]))
    if start < 0:
        return None
    end = tail.find(0, start + 2)
    return tail[start + 2:end].decode('ascii', 'replace') if end >= 0 else None


def lisp_form(text):
    tokens, position = LISP_TOKEN.findall(text), 0

    def read():
        nonlocal position
        if position >= len(tokens) or tokens[position] == ')':
            raise ValueError(text)
        token = tokens[position]
        position += 1
        if token not in ('(', '#('):
            return int(token) if re.fullmatch(r'-?\d+', token) else token.upper()
        items = []
        while position < len(tokens) and tokens[position] != ')':
            items.append(read())
        if position >= len(tokens):
            raise ValueError(text)
        position += 1
        if token == '#(':
            return ('#',) + tuple(items)
        return tuple(items) if items else 'NIL'
    form = read()
    if position != len(tokens):
        raise ValueError(text)
    return form


def lisp_text(form):
    if isinstance(form, tuple):
        if form[:1] == ('#',):
            return '#(' + ' '.join(lisp_text(item) for item in form[1:]) + ')'
        return '(' + ' '.join(lisp_text(item) for item in form) + ')'
    return str(form)


class Codec:
    def __init__(self, name):
        self.name = name

    def fail(self, why):
        raise Refused('events-contradict-capture', f'{self.name}: the raw octets do not decode: {why}')


def telnet_h_events(phases):
    remote, local, changes = {}, {}, {}
    state = {'cr': False, 'types': 0, 'marks': 0}

    def charge(codec, side, code):
        changes[(side, code)] = changes.get((side, code), 0) + 1
        if changes[(side, code)] > 32:
            codec.fail(f'option {code} exceeded the negotiation budget')

    def data(codec, byte):
        if remote.get(0) == 'on':
            return [(':DATA', byte)]
        if state['cr']:
            state['cr'] = False
            if byte not in (0, 10):
                codec.fail(f'octet {byte} after CR')
            return [(':DATA', 13)] if byte == 0 else [(':NEWLINE',)]
        if byte == 13:
            state['cr'] = True
            return []
        if byte >= 128:
            codec.fail(f'non-ASCII octet {byte} without BINARY')
        return [(':DATA', byte)]

    def option(codec, verb, code):
        side, table, accepted = ((':LOCAL', local, LOCAL_ACCEPTED) if verb in (DO, DONT)
                                 else (':REMOTE', remote, REMOTE_ACCEPTED))
        positive = verb in (DO, WILL)
        before = table.get(code, 'off')
        reply = None
        if before == 'off':
            if not positive:
                after, outcome = 'off', ':DUPLICATE'
            elif code in accepted:
                after, outcome, reply = 'on', ':ENABLED', True
            else:
                after, outcome, reply = 'off', ':REFUSED', False
        elif before == 'on':
            after, outcome, reply = ('on', ':DUPLICATE', None) if positive else ('off', ':DISABLED', False)
        else:
            after, outcome = ('on', ':ENABLED') if positive else ('off', ':REFUSED')
        if outcome != ':DUPLICATE':
            charge(codec, side, code)
        was = remote.get(0) == 'on'
        table[code] = after
        if outcome == ':DISABLED' and code == 24:
            state['types'] = 0
        if state['cr'] and code == 0 and side == ':REMOTE' and was != (remote.get(0) == 'on'):
            codec.fail('mode changed inside an NVT CR sequence')
        events = []
        if reply is not None:
            wire = (WILL if reply else WONT) if side == ':LOCAL' else (DO if reply else DONT)
            events.append((':SEND', ('#', IAC, wire, code)))
        return events + [(':OPTION', side, code, outcome)]

    def subnegotiation(codec, code, payload):
        if code == 31 and remote.get(31) == 'on' and len(payload) == 4:
            pass
        elif (code == 24 and remote.get(24) == 'on' and payload[:1] == b'\0' and 2 <= len(payload) <= 41
              and state['types'] > 0 and all(32 <= b <= 126 for b in payload[1:])):
            state['types'] -= 1
        else:
            codec.fail(f'subnegotiation for option {code} is not acceptable here')
        return [(':SUBNEGOTIATION', code, ('#',) + tuple(payload))]

    derived = {}
    for name in TELNET_H:
        codec = Codec(name)
        if name in ('T2', 'T3a'):
            code = 31 if name == 'T2' else 24
            if remote.get(code, 'off') == 'off':
                charge(codec, ':REMOTE', code)
                remote[code] = 'enabling'
        elif name == 'T3b' and remote.get(24) == 'on':
            if state['types'] >= 32:
                codec.fail('too many terminal-type requests')
            state['types'] += 1
        data_bytes, events, i = phases[name]['rx'], [], 0
        try:
            while i < len(data_bytes):
                byte = data_bytes[i]
                if byte != IAC:
                    events += data(codec, byte)
                    i += 1
                    continue
                verb = data_bytes[i + 1]
                if verb == IAC:
                    events += data(codec, IAC)
                    i += 2
                elif verb == SB:
                    j, payload = i + 3, bytearray()
                    code = data_bytes[i + 2]
                    while not (data_bytes[j] == IAC and data_bytes[j + 1] == SE):
                        if data_bytes[j] == IAC:
                            if data_bytes[j + 1] != IAC:
                                codec.fail('invalid IAC inside subnegotiation')
                            j += 1
                        payload.append(data_bytes[j])
                        j += 1
                    events += subnegotiation(codec, code, bytes(payload))
                    i = j + 2
                elif verb in (WILL, WONT, DO, DONT):
                    code = data_bytes[i + 2]
                    if code != 6:
                        events += option(codec, verb, code)
                    elif verb == DO:
                        if state['marks'] >= 32:
                            codec.fail('too many unanswered peer TIMING-MARKs')
                        state['marks'] += 1
                        events.append((':TIMING-REQUEST', state['marks']))
                    elif verb == DONT:
                        events.append((':TIMING-IGNORED',))
                    else:
                        codec.fail('unsolicited TIMING-MARK answer')
                    i += 3
                elif verb == SE:
                    codec.fail('unexpected SE')
                else:
                    if 236 <= verb <= 249:
                        events.append((':COMMAND', verb))
                    i += 2
        except IndexError:
            codec.fail('frame incomplete')
        if state['cr']:
            raise Refused('handshake-mid-frame', f'{name}: data CR pending')
        derived[name] = events
    return derived


def supdup_input_events(codec, data, ttyopt):
    events, i = [], 0
    try:
        while i < len(data):
            byte = data[i]
            if byte == 0o34:
                selector = data[i + 1]
                simple = {0o34: (':KEY', 0o34), 0o32: (':ALLOCATION', ':ZERO'), 0o11: (':ALLOCATION', ':UNLIMITED'),
                          0o23: (':OUTPUT', ':STOP'), 0o22: (':OUTPUT', ':RESTART')}
                if selector in simple:
                    events.append(simple[selector])
                    i += 2
                    continue
                if selector == 0o20:
                    codec.fail('cursor report without a request')
                value = data[i + 2]
                if value >= 128:
                    codec.fail('input escape operand above 127')
                if selector == 0o1:
                    events.append((':ALLOCATION', ':INCREMENT', value))
                else:
                    mask = selector ^ 0o100
                    if not (mask and mask == mask & 0o23 and ttyopt & (0o10 << 18)):
                        codec.fail('invalid bucky sequence')
                    events.append((':KEY', (mask << 7) | value))
                i += 3
            elif byte == 0o300:
                command = data[i + 1]
                if command == 0o301:
                    events.append((':LOGOUT',))
                    i += 2
                elif command == 0o302:
                    end = data.index(0, i + 2)
                    location = data[i + 2:end]
                    if any(b > 127 or b in (10, 13) for b in location):
                        codec.fail('invalid console location')
                    events.append((':LOCATION', ('#',) + tuple(location)))
                    i = end + 1
                else:
                    codec.fail('unknown console command')
            elif byte < 128:
                events.append((':KEY', byte))
                i += 1
            else:
                codec.fail(f'input octet {byte}')
    except (IndexError, ValueError):
        codec.fail('frame incomplete')
    return events


def supdup_h_events(phases):
    codec = Codec('S1')
    block, problem = supdup_block(phases['S1']['rx'])
    if problem:
        codec.fail(problem)
    words = block['words']
    if block['count'] > min(1 << 17, 1024 // 6 - 1) or words[0] != 7 or not words[1] & 0o40:
        codec.fail('parameter block not accepted')
    optional = [words[k] if k < len(words) else 'NIL' for k in (5, 6, 7)]
    parameters = (':PARAMETERS', ':COUNT', block['count'], ':TCTYP', words[0], ':TTYOPT', words[1], ':TCMXV', words[2],
                  ':TCMXH', words[3], ':TTYROL', words[4], ':SMARTS', optional[0], ':ISPEED', optional[1],
                  ':OSPEED', optional[2], ':EXTRA', tuple(words[8:]) or 'NIL')
    return {'S1': [parameters] + supdup_input_events(codec, phases['S1']['rx'][block['size']:], words[1]),
            'S2': supdup_input_events(Codec('S2'), phases['S2']['rx'], words[1])}


def check_events(protocol, record, handshake, phases):
    derived = telnet_h_events(phases) if protocol == 'telnet' else supdup_h_events(phases)
    names = table_for(protocol)[0]
    recorded = {p['name']: p for p in record['server']['result']['phases']}
    sealed = {p.get('name'): p for p in handshake['phases']}
    if set(sealed) != set(names):
        raise Refused('seal-disagreement', 'the seal does not hold exactly the handshake phases')
    for name in names:
        seal = sealed[name]
        if seal.get('rx_hex') != phases[name]['rx'].hex() or seal.get('tx_hex') != phases[name]['tx'].hex():
            raise Refused('seal-disagreement', f'{name}: sealed octets differ from the raw slices')
        for label, source in (('record', recorded[name]), ('seal', seal)):
            try:
                forms = [lisp_form(text) for text in source['events']]
            except (ValueError, TypeError, KeyError):
                raise Refused('events-contradict-capture', f'{name}: {label} events are unreadable')
            if forms != derived[name]:
                raise Refused('events-contradict-capture', f'{name}: {label} events differ from the raw exchange')
        phases[name]['derived'] = derived[name]


def load_run(directory):
    out = Path(directory)
    record = json.loads((out / 'record.json').read_text())
    raw = {name: (out / name).read_bytes() for name in ('wire.rx.bin', 'wire.tx.bin') if (out / name).exists()}
    journal = (out / 'wire.journal').read_text() if (out / 'wire.journal').exists() else None
    handshake_path = out / 'handshake.json'
    handshake = json.loads(handshake_path.read_text()) if handshake_path.exists() else None
    return record, raw, journal, handshake


def protocol_of(record):
    mode = record['mode']
    return 'supdup' if 'supdup' in mode else 'telnet'


def measured(directory):
    record, raw, journal, handshake = load_run(directory)
    protocol = protocol_of(record)
    if record.get('refusal'):
        raise Refused('refused-record', record['refusal']['class'])
    check_identity(record)
    seal_path = Path(directory) / 'handshake.json'
    if handshake is not None and record.get('h_seal') != sha256_bytes(seal_path.read_bytes()):
        raise Refused('seal-disagreement', 'record.h_seal is not the digest of handshake.json')
    if journal is None or 'wire.rx.bin' not in raw:
        raise Refused('journal-invalid', 'raw captures missing')
    lines = parse_journal(journal, len(raw['wire.rx.bin']), len(raw['wire.tx.bin']))
    order, phases = phase_view(lines, raw['wire.rx.bin'], raw['wire.tx.bin'], table_for(protocol)[0] + table_for(protocol)[1])
    if order != list(table_for(protocol)[0] + table_for(protocol)[1]):
        raise Refused('journal-invalid', 'not every phase ran')
    check_reproduces(record, phases)
    check_boundary(protocol, phases, handshake)
    check_server_actions(protocol, phases)
    check_order(protocol, phases)
    check_events(protocol, record, handshake, phases)
    return record, phases


def returned_input(rx_keys_slice, keys):
    position = rx_keys_slice.find(keys)
    if position < 0:
        return 'absent'
    tail = rx_keys_slice[position + len(keys):position + len(keys) + 2]
    return {b'\r\n': 'cr-lf', b'\r\0': 'cr-nul'}.get(tail) or ({13: 'cr', 10: 'lf'}.get(tail[0]) if tail else 'none')


def derive_witness(directory, record, phases):
    out = Path(directory)
    protocol = protocol_of(record)
    tokens = record.get('tokens') or {}
    token, keys, cut = tokens.get('display'), tokens.get('keys'), record.get('display_cut')
    captures = {name: (out / name).read_bytes() for name in ('pty.out.bin', 'pty.in.bin', 'client.stderr') if (out / name).exists()}
    if len(captures) != 3:
        raise Refused('witness-disagreement', 'pty or stderr capture missing')
    pty_out = captures['pty.out.bin']
    if not (isinstance(token, str) and isinstance(keys, str) and token and keys and token not in keys and keys not in token
            and type(cut) is int and 0 <= cut <= len(pty_out)):
        raise Refused('witness-disagreement', 'display token, keys token or display cut missing or invalid')
    token_b, keys_b = token.encode(), keys.encode()
    display_phase, keys_phase = ('T6', 'T7') if protocol == 'telnet' else ('S3', 'S4')
    if token_b not in phases[display_phase]['tx']:
        raise Refused('witness-disagreement', f'the display token is not in the {display_phase} server octets')
    if keys_b in (out / 'wire.tx.bin').read_bytes():
        raise Refused('witness-disagreement', 'the keys token occurs in the server octets')
    challenge, typed = keys_b + b'\r', captures['pty.in.bin']
    if not challenge.startswith(typed):
        raise Refused('witness-disagreement', 'pty input is not the typed keys or a prefix of them')
    written = (record.get('pty') or {}).get('keys_written')
    if written is not None and written != len(typed):
        raise Refused('witness-disagreement', f'record says {written} key bytes written, pty input holds {len(typed)}')
    returned = returned_input(phases[keys_phase]['rx'], keys_b)
    delivered = typed == challenge and (written == len(challenge) or returned in RETURN_PROVES_DELIVERY)
    derived = {'display': 'stdout' if token_b in pty_out[:cut] else 'neither',
               'returned_input': returned if delivered else None,
               'local_echo': (keys_b in pty_out[cut:]) if delivered else None}
    recorded = record.get('witness') or {}
    differing = sorted(key for key, value in derived.items() if value is not None and recorded.get(key) != value)
    if differing:
        raise Refused('witness-disagreement', f'record witness {differing} differs from the raw captures')
    return derived


def evidence(directory):
    record, phases = measured(directory)
    protocol = protocol_of(record)
    summary = telnet_evidence(phases) if protocol == 'telnet' else supdup_evidence(record, phases)
    summary['witness'] = derive_witness(directory, record, phases)
    return record, phases, summary


def exchanges(protocol, phases):
    return [(name, phases[name]['tx'], phases[name]['rx']) for name in table_for(protocol)[0]]


def h_events(phases, protocol):
    return [(name, phases[name]['derived']) for name in table_for(protocol)[0]]


def compare_measured(first, second, same_mode=True):
    (record_a, phases_a), (record_b, phases_b) = first[:2], second[:2]
    protocol = protocol_of(record_a)
    if protocol_of(record_b) != protocol or (same_mode and record_a['mode'] != record_b['mode']):
        raise Refused('mode-differs')
    ex_a, ex_b = exchanges(protocol, phases_a), exchanges(protocol, phases_b)
    if ex_a != ex_b:
        total = lambda ex: (b''.join(e[1] for e in ex), b''.join(e[2] for e in ex))
        raise Refused('phase-attribution-differs' if total(ex_a) == total(ex_b) else 'exchanges-differ')
    if h_events(phases_a, protocol) != h_events(phases_b, protocol):
        raise Refused('events-differ')
    return ex_a


def compare(first, second, same_mode=True):
    ex = compare_measured(first, second, same_mode)
    summary_a, summary_b = first[2], second[2]
    for key in ('geometry', 'terminal_type', 'words', 'location', 'paths'):
        if summary_a.get(key) != summary_b.get(key):
            raise Refused('summary-differs', key)
    return ex


def pair(directory_a, directory_b, same_mode=True):
    compare_measured(measured(directory_a), measured(directory_b), same_mode)
    first, second = evidence(directory_a), evidence(directory_b)
    compare(first, second, same_mode)
    return first, second


def cursor_keyword(record):
    note = None
    for phase in record['server']['result']['phases']:
        if phase['name'] == 'S5':
            for item in phase['notes']:
                if 'cursor_report' in item:
                    note = item
    if note is None:
        return None
    keyword = note['cursor_report']
    pairs = note.get('pairs')
    if keyword in ('reported', 'constant-zero', 'mismatch'):
        if not pairs or len(pairs) != 2:
            raise Refused('witness-disagreement', 'cursor outcome without its two pairs')
        (req1, rep1), (req2, rep2) = pairs
        matched = lambda req, rep: len(req) == 2 and req != [0, 0] and req == rep
        if matched(req1, rep1) and matched(req2, rep2) and req1 != req2:
            derived = 'reported'
        elif rep1 == [0, 0] and rep2 == [0, 0] and req1 and req2:
            derived = 'constant-zero'
        else:
            derived = 'mismatch'
        if derived != keyword:
            raise Refused('witness-disagreement', f'summary says {keyword}, pairs say {derived}')
    return keyword


def d_note(record, phase_name, key):
    for phase in record['server']['result']['phases']:
        if phase['name'] == phase_name:
            for item in phase['notes']:
                if key in item:
                    return item[key]
    return None


def seq_at(phase, kind, offset):
    return next((seq for seq, event_kind, start, length in phase['events'] if event_kind == kind and start <= offset < start + length), None)


def span(protocol, phases, name, kind='rx'):
    order = list(table_for(protocol)[0] + table_for(protocol)[1])
    start = sum(len(phases[n][kind]) for n in order[:order.index(name)])
    return b''.join(phases[n][kind] for n in order[:order.index(name) + 1]), start


def timing_from_wire(phases):
    phase = phases['T4']
    sent, sent_start = span('telnet', phases, 'T4', 'tx')
    sent_frames, _ = telnet_frames(sent)
    requests = [f for f in sent_frames if f[0] == 'neg' and f[1] == DO and f[2] == 6 and f[3] >= sent_start]
    if not requests:
        return 'not-asked'
    asked = seq_at(phase, 'tx', requests[0][3] + 2)
    stream, start = span('telnet', phases, 'T4')
    frames, _ = telnet_frames(stream)
    replies = [f for f in frames if f[0] == 'neg' and f[2] == 6 and f[1] in (WILL, WONT) and f[3] >= start
               and asked is not None and (seq_at(phase, 'rx', f[3]) or 0) > asked]
    if not replies:
        return 'silent'
    return 'will' if replies[0][1] == WILL else 'wont'


def supdup_reports(data, base):
    reports, i = [], 0
    while i < len(data):
        byte = data[i]
        if byte == 0o300 and data[i + 1:i + 2] == bytes([0o302]):
            end = data.find(0, i + 2)
            if end < 0:
                break
            i = end + 1
        elif byte == 0o300:
            i += 2
        elif byte == 0o34 and i + 1 < len(data):
            selector = data[i + 1]
            if selector == 0o20 and i + 4 <= len(data):
                reports.append((base + i, [data[i + 2], data[i + 3]]))
            i += 4 if selector == 0o20 else (2 if selector in (0o34, 0o32, 0o11, 0o23, 0o22) else 3)
        else:
            i += 1
    return reports


def supdup_display(data):
    units, i = [], 0
    while i < len(data):
        code = data[i]
        if code < 0o200:
            units.append((None, [code], i))
            i += 1
            continue
        count = TD_OPERANDS.get(code)
        if count is None or i + 1 + count > len(data):
            return None
        units.append((code, list(data[i + 1:i + 1 + count]), i))
        i += 1 + count
    return units


def cursor_from_wire(phases):
    phase = phases['S5']
    sent, sent_start = span('supdup', phases, 'S5', 'tx')
    units = supdup_display(sent)
    if units is None:
        return None, None
    s5 = [unit for unit in units if unit[2] >= sent_start]
    if not s5:
        return ('not-requestable', None) if len(sent) == sent_start else (None, None)
    if s5[0][2] != sent_start or len(s5) % 2 or len(s5) > 4:
        return None, None
    requests = []
    for motion, reset in zip(s5[0::2], s5[1::2]):
        if motion[0] != MV0 or reset[0] != ORS:
            return None, None
        requests.append((motion[1], seq_at(phase, 'tx', reset[2])))
    stream, start = span('supdup', phases, 'S5')
    block, _ = supdup_block(stream)
    reports = [(seq_at(phase, 'rx', offset), reported) for offset, reported in supdup_reports(stream[block['size']:], block['size'])
               if offset >= start]
    bounds = [seq for _, seq in requests] + [float('inf')]
    pairs = []
    for k, (target, asked) in enumerate(requests):
        answered = [reported for seq, reported in reports if seq is not None and asked < seq < bounds[k + 1]]
        if len(answered) > 1:
            return None, None
        if not answered:
            if k + 1 < len(requests):
                return None, None
            return ('silent' if k == 0 else 'second-silent'), None
        pairs.append([target, answered[0]])
    if len(pairs) != 2:
        return None, None
    (req1, rep1), (req2, rep2) = pairs
    matched = lambda req, rep: req != [0, 0] and req == rep
    if matched(req1, rep1) and matched(req2, rep2) and req1 != req2:
        return 'reported', pairs
    if rep1 == [0, 0] and rep2 == [0, 0]:
        return 'constant-zero', pairs
    return 'mismatch', pairs


def supported_timing(run):
    record, phases, _ = run
    note = d_note(record, 'T4', 'timing_mark')
    return note if note and timing_from_wire(phases) == note else None


def supported_cursor(run):
    record, phases, _ = run
    note = cursor_keyword(record)
    keyword, pairs = cursor_from_wire(phases)
    if note is None or keyword != note:
        return None
    if pairs is not None and d_note(record, 'S5', 'pairs') != pairs:
        return None
    return keyword


def witness_keys(run_a, run_b, protocol):
    keys = []
    (_, _, summary_a), (_, _, summary_b) = run_a, run_b
    wa, wb = summary_a['witness'], summary_b['witness']
    if wa['display'] == wb['display']:
        keys += [':display', ':' + wa['display'], ':display-limit', ':fd0-or-tty-indistinguishable']
    if wa['returned_input'] is not None and wa['returned_input'] == wb['returned_input']:
        keys += [':returned-input', ':' + wa['returned_input']]
    if wa['local_echo'] is not None and wa['local_echo'] == wb['local_echo']:
        keys += [':local-echo', 't' if wa['local_echo'] else 'nil']
    if protocol == 'telnet':
        ta, tb = supported_timing(run_a), supported_timing(run_b)
        if ta and ta == tb:
            keys += [':timing-mark', ':' + ta]
    else:
        ca, cb = supported_cursor(run_a), supported_cursor(run_b)
        if ca == cb and ca in ('reported', 'constant-zero'):
            keys += [':cursor-report', ':' + ca]
    return keys


def lisp_octets(data):
    return '#(' + ' '.join(str(b) for b in data) + ')'


def lisp_string(text):
    return '"' + text.replace('\\', '\\\\').replace('"', '\\"') + '"'


def verified_client(booking, generations):
    data = Path(booking['pins_path']).read_bytes()
    if sha256_bytes(data) != booking['pins_sha256']:
        raise Refused('pins-differ-from-booking', 'pins bytes differ from the booked digest')
    entries = json.loads(data)['entries']
    clients = []
    for generation in generations:
        booked = [p for p in booking['generations'][generation]['programs'] if p['name'] != 'sbcl']
        if len(booked) != 1:
            raise Refused('pins-differ-from-booking', f'{generation}: not exactly one booked client')
        clients.append(booked[0])
    if any(client != clients[0] for client in clients):
        raise Refused('pins-differ-from-booking', 'the generations book different clients')
    booked = clients[0]
    for generation in generations:
        if client_mode(booking['generations'][generation]['mode'])['client'] != booked['name']:
            raise Refused('pins-differ-from-booking', f'{generation}: the booked client is not the mode\'s client')
    entry = entries.get(booked['name'])
    if not isinstance(entry, dict) or canonical_sha256(entry) != booked['entry_sha256'] or entry.get('sha256') != booked['sha256']:
        raise Refused('pins-differ-from-booking', f'{booked["name"]}: pin entry differs from the booking')
    return entry


def client_mode(mode):
    spec = importlib.util.spec_from_file_location('serve_pilot_launcher_modes', Path(__file__).resolve().parent / 'e2e-serve-pilot.py')
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    table = module.MODES.get(mode)
    if not isinstance(table, dict) or 'args' not in table:
        raise Refused('client-differs', f'{mode}: not a real-client mode')
    return table


def check_client_processes(pin, booking, generations, records):
    for generation, record in zip(generations, records):
        expected = [pin['file'], *client_mode(booking['generations'][generation]['mode'])['args']]
        client = (record.get('processes') or {}).get('client')
        if not isinstance(client, dict) or client.get('exe') != pin['exe']:
            raise Refused('client-differs', f'{generation}: the observed client executable is not the verified pin')
        if client.get('cmdline') != expected or client.get('argv') != expected:
            raise Refused('client-differs', f'{generation}: the observed client arguments are not the booked mode')


def booked_stimulus(booking, generations, records):
    stimulus = booking.get('stimulus')
    if not (isinstance(stimulus, dict) and set(stimulus) == {'server', 'launcher'}
            and all(isinstance(v, str) and re.fullmatch(r'[0-9a-f]{64}', v) for v in stimulus.values())):
        raise Refused('stimulus-differs', 'the booking names no stimulus')
    for generation, record in zip(generations, records):
        if record.get('digests') != stimulus or record.get('tree') != booking.get('tree'):
            raise Refused('stimulus-differs', f'{generation}: the recorded server or tree is not the booked stimulus')
    return stimulus['server']


def proposal(pin, generations, runs, outers, compared, stimulus):
    record, phases, summary = runs[0]
    protocol = protocol_of(record)
    exchanges_text = ' '.join(f'(:{name.lower()} :server {lisp_octets(tx)} :client {lisp_octets(rx)})'
                              for name, tx, rx in compared)
    events = ' '.join(f'(:{name.lower()}' + ''.join(' ' + lisp_text(e) for e in evs) + ')'
                      for name, evs in h_events(phases, protocol))
    measured = ' '.join(f'({lisp_string(g)} {lisp_string(o["record_sha256"])} {lisp_string(o["outer_sha256"])})'
                        for g, o in zip(generations, outers))
    extra = ''
    if protocol == 'telnet':
        extra = f':terminal-type {lisp_string(summary["terminal_type"]) if summary["terminal_type"] else "nil"} '
    else:
        words = summary['words']
        extra = (':supdup-words (' + ' '.join(f':{k} {v}' for k, v in words.items()) + ') '
                 + (f':location {lisp_string(summary["location"])} ' if summary.get('location') else ''))
    geometry = summary['geometry']
    witness = ' '.join(witness_keys(runs[0], runs[1], protocol))
    return (f'(:client (:program {lisp_string(pin["program"])} :file {lisp_string(pin["file"])} '
            f':store {lisp_string(pin["store"])} :package {lisp_string(Path(pin["store"]).name[33:])} '
            f':sha256 {lisp_string(pin["sha256"])})\n'
            f' :handshake (:schema 1 :stimulus {lisp_string(stimulus)} '
            f':evidence ({" ".join(":" + p for p in summary["paths"])})\n'
            f'  :exchanges ({exchanges_text})\n  :events ({events})\n'
            f'  :geometry {"(" + " ".join(map(str, geometry)) + ")" if geometry else "nil"} {extra}\n'
            f'  :measured ({measured}))\n'
            f' :witness ({witness}))\n')


def bound_generation(booking, booking_sha, generation):
    entry = booking['generations'].get(generation)
    if entry is None:
        raise Refused('not-booked', generation)
    out = Path(entry['out'])
    outer_path = out.parent / 'outer.json'
    if not outer_path.exists():
        raise Refused('outer-missing', generation)
    outer_bytes = outer_path.read_bytes()
    outer = json.loads(outer_bytes)
    checks = outer.get('checks')
    if outer.get('ok') is not True or not isinstance(checks, dict) or not checks or not all(v is True for v in checks.values()):
        raise Refused('outer-not-ok', generation)
    for key in ('no_process', 'no_lease_dir', 'no_listener', 'cache_fresh', 'output_exclusive', 'host_no_listener',
                'pins_match_booking', 'pins_stable', 'files_match_role'):
        if checks.get(key) is not True:
            raise Refused('outer-not-ok', f'{generation}: check {key} absent or false')
    if (outer.get('booking_sha256') != booking_sha or outer.get('generation') != generation
            or outer.get('mode') != entry['mode'] or outer.get('role') != entry['role'] or outer.get('out') != entry['out']):
        raise Refused('outer-mismatch', generation)
    if outer.get('dispatcher_exit') != 0:
        raise Refused('outer-not-ok', f'{generation}: dispatcher exit {outer.get("dispatcher_exit")}')
    listing = outer.get('listing', {})
    if set(listing) != FULL_SET:
        raise Refused('outer-not-ok', f'{generation}: output is not the full measurement set')
    for name, item in listing.items():
        if sha256_bytes((out / name).read_bytes()) != item['sha256']:
            raise Refused('outer-mismatch', f'{generation}: {name} differs from its receipt')
    record = json.loads((out / 'record.json').read_text())
    if record.get('generation') != generation or record.get('mode') != entry['mode']:
        raise Refused('outer-mismatch', f'{generation}: record identity')
    pins_sha = booking['pins_sha256']
    if not (outer.get('pins_sha256_before') == outer.get('pins_sha256_after') == record.get('pins_sha256') == pins_sha):
        raise Refused('pins-differ-from-booking', generation)
    if record.get('booking_sha256') != booking_sha:
        raise Refused('pins-differ-from-booking', f'{generation}: record booking digest')
    booked = {p['name']: p for p in entry['programs']}
    programs = record.get('programs', {})
    if set(programs) != set(booked) or any(programs[n]['entry_sha256'] != booked[n]['entry_sha256']
                                            or programs[n]['file_sha256'] != booked[n]['sha256'] for n in booked):
        raise Refused('pins-differ-from-booking', f'{generation}: program entries')
    return {'record_sha256': listing['record.json']['sha256'], 'outer_sha256': sha256_bytes(outer_bytes)}


def load_booking(path, expected):
    data = Path(path).read_bytes()
    if sha256_bytes(data) != expected:
        raise Refused('booking-digest', 'booking bytes differ from the reviewed digest')
    return json.loads(data)


def verdict(booking_path, booking_sha, generation, other=None):
    booking = load_booking(booking_path, booking_sha)
    if other:
        return pair(booking['generations'][generation]['out'], booking['generations'][other]['out'], same_mode=False)[0]
    return evidence(booking['generations'][generation]['out'])


def reduce(booking_path, booking_sha, g1, g2):
    booking = load_booking(booking_path, booking_sha)
    roles = {booking['generations'][g]['role'] for g in (g1, g2) if g in booking['generations']}
    if g1 == g2 or roles != MEASURE_ROLES:
        raise Refused('roles', 'reduction takes measure-r1 and measure-r2 of one mode')
    if booking['generations'][g1]['mode'] != booking['generations'][g2]['mode']:
        raise Refused('mode-differs')
    outers = [bound_generation(booking, booking_sha, g) for g in (g1, g2)]
    pin = verified_client(booking, [g1, g2])
    runs = list(pair(booking['generations'][g1]['out'], booking['generations'][g2]['out']))
    stimulus = booked_stimulus(booking, [g1, g2], [run[0] for run in runs])
    check_client_processes(pin, booking, [g1, g2], [run[0] for run in runs])
    compared = compare_measured(runs[0], runs[1])
    return proposal(pin, [g1, g2], runs, outers, compared, stimulus)


def main(argv):
    try:
        if argv[:1] == ['verdict'] and len(argv) in (4, 5):
            verdict(*argv[1:])
            print('evidence-ok')
            return 0
        if argv[:1] == ['reduce'] and len(argv) == 5:
            sys.stdout.write(reduce(*argv[1:]))
            return 0
    except Refused as refused:
        print(f'{refused.kind}: {refused.detail}')
        return 1
    print('usage: serve-pilot-reduce.py verdict BOOKING SHA256 G [G2] | reduce BOOKING SHA256 G1 G2', file=sys.stderr)
    return 2


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
