from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from contextlib import ExitStack
from pathlib import Path
import runpy
import socket
import struct
import threading
import time
import unittest

G = runpy.run_path(str(Path(__file__).resolve().parents[1] / 'scripts/cadr-chaos-gate.py'))
Gate = G['Gate']
OWN, PEER, BRIDGE, THIRD, FOREIGN = 0xa629, 0xa62a, 0xa620, 0xa630, 0xa701
GUEST = G['LOCAL'], G['L_U']
RELAY = G['LOCAL'], G['R_U']


def packet(source=OWN, dest=PEER, opcode=1, payload=b'SUPDUP', index=1):
    data = bytearray(struct.pack('!BB9H', 1, 1, 0, opcode << 8, len(payload), dest, 0, source, index, 1, 0))
    padded = payload + b'\x00' * (len(payload) % 2)
    for i in range(len(padded)):
        data.append(padded[i ^ 1])
    data.extend(struct.pack('!HH', dest, source))
    total = sum(w for w, in struct.iter_unpack('!H', data[4:]))
    while total > 65535:
        total = (total & 65535) + (total >> 16)
    return bytes(data + struct.pack('!H', total ^ 65535))


class L3(unittest.TestCase):
    def gate(self, **kwargs):
        return Gate(own=OWN, peer=PEER, bridge=BRIDGE, **kwargs)

    def test_observe(self):
        clock = iter([1, 1.25, 4, 4, 4, 4])
        gate = self.gate(clock=lambda: next(clock), rate=2)
        self.assertFalse(gate.forward('out', packet(), GUEST))
        self.assertFalse(gate.forward('in', packet(), RELAY))
        gate.release()
        self.assertFalse(gate.forward('out', packet(), RELAY))
        for dest in [PEER, BRIDGE, 0, THIRD, FOREIGN]:
            src = OWN if dest == PEER else THIRD
            self.assertTrue(gate.forward('out', packet(src, dest), GUEST))
        self.assertTrue(gate.forward('out', b'bad', GUEST))
        for source in [OWN, PEER, BRIDGE, THIRD, FOREIGN]:
            self.assertTrue(gate.forward('in', packet(source, OWN, payload=b'STATUS' if source == THIRD else b'UNKNOWN'), RELAY))
        self.assertEqual(gate.longest_gap, 2.75)
        expected = Counter({'in-held': 1, 'out-held': 1, 'in-held-rfc-SUPDUP': 1, 'out-held-rfc-SUPDUP': 1, 'wrong-inner-peer': 1, 'out-rfc-ttest': 1,
                            'out-op-rfc': 5, 'out-src-own': 1, 'out-src-other': 4, 'out-rate-cap': 2,
                            'out-unparsable': 1, 'out-forwarded': 6, 'in-forwarded': 5, 'in-op-rfc': 5,
                            'in-third-contact-STATUS': 1, 'in-third-contact-other': 1})
        expected.update('out-dst-' + dest for dest in ('ttest', 'bridge', 'broadcast', 'on-subnet', 'off-subnet'))
        expected.update('in-src-' + src for src in ('own', 'ttest', 'bridge', 'on-subnet', 'off-subnet'))
        self.assertEqual(expected, gate.counts)

    def test_hold_classes(self):
        gate = self.gate()
        for direction, endpoint in [('in', RELAY), ('out', GUEST)]:
            for data, kind in [(packet(payload=b'TIME'), 'rfc-TIME'), (packet(payload=b'UNLISTED'), 'rfc-other'),
                               (packet(opcode=5), 'op-ans'), (b'invalid', 'unparsable')]:
                self.assertFalse(gate.forward(direction, data, endpoint))
                self.assertEqual(gate.counts[f'{direction}-held-{kind}'], 1)
            self.assertEqual(gate.counts[direction + '-held'], 4)
            self.assertNotIn(direction + '-forwarded', gate.counts)

    def test_opcodes_and_relay_endpoint(self):
        gate = self.gate()
        gate.release()
        self.assertFalse(gate.forward('in', packet(), GUEST))
        self.assertEqual(1, gate.counts['wrong-relay-peer'])
        names = ('rfc', 'opn', 'cls', 'fwd', 'ans', 'sns', 'sts', 'rut', 'los', 'lsn', 'mnt', 'eof', 'unc', 'brd')
        for op, name in [*enumerate(names, 1), (128, 'data'), (0, 'other')]:
            self.assertTrue(gate.forward('out', packet(opcode=op), GUEST))
            self.assertEqual(1, gate.counts['out-op-' + name])
        for name in (b'TELNET', b'SUPDUP', b'UPTIME', b'FILE', b'HOSTAB', b'DOMAIN', b'NAME', b'TIME', b'STATUS'):
            self.assertTrue(gate.forward('in', packet(THIRD, OWN, payload=name + b' arg'), RELAY))
            self.assertEqual(1, gate.counts['in-third-contact-' + name.decode('ascii')])

    def test_socket_drops(self):
        gate = self.gate(mode='enforce')
        guest_side, relay_side = (G['LOCAL'], G['G_U']), (G['LOCAL'], G['C_U'])
        with ExitStack() as stack:
            guest, relay, stranger = [stack.enter_context(socket.socket(socket.AF_INET, socket.SOCK_DGRAM)) for _ in range(3)]
            for sock, endpoint in [(guest, GUEST), (relay, RELAY), (stranger, (G['LOCAL'], 0))]:
                sock.bind(endpoint)
                sock.settimeout(3)
            control, owned = map(stack.enter_context, socket.socketpair())
            control.settimeout(3)
            ready = threading.Event()
            worker = stack.enter_context(ThreadPoolExecutor(max_workers=1)).submit(gate.serve, owned, ready.set)
            try:
                self.assertTrue(ready.wait(3))
                guest.sendto(packet(index=1), guest_side)
                relay.sendto(packet(PEER, OWN, index=2), relay_side)
                deadline = time.monotonic() + 3
                while not (gate.counts['out-held'] and gate.counts['in-held']):
                    self.assertLess(time.monotonic(), deadline, 'gate did not consume both held packets')
                    time.sleep(.005)
                control.sendall(b'R')
                self.assertEqual(control.recv(1), b'R')
                stranger.sendto(packet(index=3), guest_side)
                for dest in (THIRD, FOREIGN, 0):
                    guest.sendto(packet(dest=dest), guest_side)
                guest.sendto(b'invalid', guest_side)
                outbound, inbound = packet(index=4), packet(PEER, OWN, index=5)
                guest.sendto(outbound, guest_side)
                relay.sendto(inbound, relay_side)
                self.assertEqual(relay.recvfrom(65535), (outbound, relay_side))
                self.assertEqual(guest.recvfrom(65535), (inbound, guest_side))
                self.assertEqual(gate.counts['wrong-inner-peer'], 1)
                self.assertEqual(gate.counts['out-dropped'], 4)
            finally:
                control.shutdown(socket.SHUT_WR)
                worker.result(timeout=3)

    def test_enforce(self):
        for broadcast in [True, False]:
            gate = self.gate(mode='enforce', broadcast=broadcast)
            gate.release()
            for dest in [PEER, BRIDGE, 0, THIRD, FOREIGN]:
                self.assertEqual(gate.forward('out', packet(dest=dest), GUEST), dest in (PEER, BRIDGE) or (dest == 0 and broadcast))
            self.assertFalse(gate.forward('out', b'x', GUEST))
            corrupt = bytearray(packet())
            corrupt[-1] ^= 1
            self.assertFalse(gate.forward('out', corrupt, GUEST))
            self.assertEqual(gate.counts['out-unparsable'], 2)
        gate = self.gate(mode='enforce', rate=1, clock=lambda: 0)
        gate.release()
        self.assertTrue(gate.forward('out', packet(), GUEST))
        self.assertFalse(gate.forward('out', packet(), GUEST))


if __name__ == '__main__':
    unittest.main()
