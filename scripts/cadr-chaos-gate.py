import select
import socket
import struct
import time
from collections import Counter
from contextlib import ExitStack


LOCAL = '127.0.0.1'
R_U, C_U, G_U, L_U = 21100, 21102, 21104, 21105
CONTACTS = {b'STATUS', b'TIME', b'UPTIME', b'TELNET', b'SUPDUP', b'NAME', b'FILE', b'HOSTAB', b'DOMAIN'}
OPCODES = {1: 'rfc', 2: 'opn', 3: 'cls', 4: 'fwd', 5: 'ans', 6: 'sns', 7: 'sts', 8: 'rut',
           9: 'los', 10: 'lsn', 11: 'mnt', 12: 'eof', 13: 'unc', 14: 'brd'}


def opcode_class(opcode):
    return OPCODES.get(opcode, 'data' if 128 <= opcode < 192 else 'other')


def header(data):
    if not 26 <= len(data) <= 514 or len(data) % 2 or data[:4] != b'\x01\x01\x00\x00':
        return None
    opcode, size, dest, _, src = struct.unpack_from('!Bx4H', data, 4)
    size &= 0xfff
    if size > 488 or len(data) != 26 + size + (size & 1):
        return None
    checksum = sum(word for word, in struct.iter_unpack('!H', data[4:]))
    while checksum >> 16:
        checksum = (checksum & 65535) + (checksum >> 16)
    if checksum != 65535:
        return None
    name = None
    if opcode == 1:
        word = bytes(data[20 + (i ^ 1)] for i in range(size)).partition(b' ')[0]
        name = word.decode('ascii') if word in CONTACTS else 'other'
    return opcode, dest, src, name


class Gate:
    def __init__(self, *, own, peer, bridge, broadcast=False, mode='observe', rate=256, clock=time.monotonic):
        if mode not in ('observe', 'enforce') or type(rate) is not int or rate < 1 or type(broadcast) is not bool:
            raise ValueError('invalid gate policy')
        self.own, self.peer, self.bridge = own, peer, bridge
        self.broadcast, self.mode, self.rate, self.clock = broadcast, mode, rate, clock
        self.hold = True
        self.counts = Counter()
        self.window = None
        self.window_count = 0
        self.previous = None
        self.longest_gap = 0

    def release(self):
        self.hold = False

    def address_class(self, address):
        if address == self.peer:
            return 'ttest'
        if address == self.bridge:
            return 'bridge'
        if address == 0:
            return 'broadcast'
        return 'on-subnet' if address >> 8 == self.own >> 8 else 'off-subnet'

    def forward(self, direction, data, endpoint):
        counts = self.counts
        if direction not in ('in', 'out'):
            raise ValueError('invalid direction')
        if endpoint != (LOCAL, L_U if direction == 'out' else R_U):
            counts['wrong-inner-peer' if direction == 'out' else 'wrong-relay-peer'] += 1
            return False
        fields = header(data)
        if self.hold:
            kind = 'unparsable'
            if fields is not None:
                opcode, _, _, contact = fields
                kind = 'rfc-' + contact if contact is not None else 'op-' + opcode_class(opcode)
            counts[direction + '-held'] += 1
            counts[f'{direction}-held-{kind}'] += 1
            return False
        allowed = True
        if direction == 'out':
            now = self.clock()
            if self.previous is not None:
                self.longest_gap = max(self.longest_gap, now - self.previous)
            self.previous = now
            if self.window is None or now - self.window >= 1:
                self.window, self.window_count = now, 0
            self.window_count += 1
            if self.window_count > self.rate:
                counts['out-rate-cap'] += 1
                allowed = False
        if fields is None:
            counts[direction + '-unparsable'] += 1
            allowed = direction == 'in'
        else:
            opcode, dest, src, contact = fields
            opclass = opcode_class(opcode)
            counts[f'{direction}-op-{opclass}'] += 1
            source = 'own' if src == self.own else self.address_class(src)
            if direction == 'out':
                counts['out-src-' + ('own' if source == 'own' else 'other')] += 1
                dest = self.address_class(dest)
                counts['out-dst-' + dest] += 1
                if opcode == 1 and dest == 'ttest':
                    counts['out-rfc-ttest'] += 1
                allowed &= dest in ('ttest', 'bridge') or (dest == 'broadcast' and self.broadcast)
            else:
                counts['in-src-' + source] += 1
                if contact is not None and source not in ('own', 'bridge', 'ttest'):
                    counts['in-third-contact-' + contact] += 1
        passed = allowed or self.mode == 'observe'
        counts[direction + ('-forwarded' if passed else '-dropped')] += 1
        return passed

    def serve(self, control, ready):
        with ExitStack() as stack:
            guest, relay = [stack.enter_context(socket.socket(socket.AF_INET, socket.SOCK_DGRAM)) for _ in range(2)]
            guest.bind((LOCAL, G_U))
            relay.bind((LOCAL, C_U))
            relay.connect((LOCAL, R_U))
            ready()
            while True:
                for sock in select.select([guest, relay, control], [], [])[0]:
                    if sock is control:
                        command = control.recv(1)
                        if not command:
                            return
                        if command != b'R' or not self.hold:
                            raise ValueError('invalid gate control')
                        self.release()
                        control.sendall(b'R')
                    else:
                        data, endpoint = sock.recvfrom(65535)
                        if sock is guest and self.forward('out', data, endpoint):
                            relay.send(data)
                        elif sock is relay and self.forward('in', data, endpoint):
                            guest.sendto(data, (LOCAL, L_U))
