import fcntl
import os
import select
import socket
import struct
import time


HOST = socket.inet_aton('10.0.0.1')
GUEST = socket.inet_aton('10.0.0.2')
HOST_MAC = bytes.fromhex('020000000025')
GUEST_MAC = bytes.fromhex('400000000000')


def checksum(data):
    data += bytes(len(data) % 2)
    total = sum(n for n, in struct.iter_unpack('!H', data))
    while total > 65535:
        total = (total & 65535) + (total >> 16)
    return total ^ 65535


class Guest:
    def __init__(self, local, remote):
        self.local, self.remote = local, remote
        self.seq, self.ack = 100, 0
        self.buf = bytearray()
        self.fin = False

    def __enter__(self):
        self.fd = os.open('/dev/net/tun', os.O_RDWR | os.O_CLOEXEC)
        try:
            fcntl.ioctl(self.fd, 0x400454ca, struct.pack('16sH22x', b'tun0', 0x1002))
        except BaseException:
            os.close(self.fd)
            raise
        return self

    def __exit__(self, *args):
        os.close(self.fd)

    def send(self, flags, data=b''):
        header = struct.pack('!HHIIHHHH', self.local, self.remote, self.seq, self.ack,
                             0x5000 | flags, 16384, 0, 0)
        pseudo = GUEST + HOST + struct.pack('!HH', 6, len(header)+len(data))
        segment = header[:16] + struct.pack('!H', checksum(pseudo+header+data)) + header[18:] + data
        ip = struct.pack('!BBHHHBBH', 0x45, 0, 20+len(segment), 1, 0, 64, 6, 0) + GUEST + HOST
        packet = HOST_MAC + GUEST_MAC + b'\x08\x00' + ip[:10] + struct.pack('!H', checksum(ip)) + ip[12:] + segment
        assert os.write(self.fd, packet) == len(packet)
        self.seq += len(data) + int(bool(flags & 3))

    def segment(self):
        deadline = time.monotonic()+8
        while select.select([self.fd], [], [], max(0, deadline-time.monotonic()))[0]:
            frame = os.read(self.fd, 65536)
            if not (frame[:14] == GUEST_MAC + HOST_MAC + b'\x08\x00' and frame[23] == 6
                    and frame[26:34] == HOST + GUEST):
                continue
            i = 14+(frame[14] & 15)*4
            src, dst, seq, ack = struct.unpack_from('!HHII', frame, i)
            if dst != self.local or self.remote not in (None, src):
                continue
            self.remote = src
            flags = frame[i+13]
            data = frame[i+(frame[i+12] >> 4)*4:14+int.from_bytes(frame[16:18], 'big')]
            assert not flags & 4 and (not flags & 16 or ack <= self.seq)
            if flags & 2:
                self.ack = seq+1
            else:
                assert self.ack == seq
            self.buf.extend(data)
            self.fin |= bool(flags & 1)
            self.ack += len(data) + int(bool(flags & 1))
            if data or flags & 1:
                self.send(16)
            return flags
        raise TimeoutError('synthetic segment missing')

    def take(self, n):
        while len(self.buf) < n and not self.fin:
            self.segment()
        assert len(self.buf) >= n
        part = bytes(self.buf[:n])
        del self.buf[:n]
        return part

    def connect(self):
        self.send(2)
        assert self.segment() & 0x12 == 0x12
        self.send(16)

    def accept(self):
        assert self.segment() & 0x12 == 2
        self.send(18)
        assert self.segment() & 16

    def close_peer(self):
        while not self.fin:
            self.segment()
        self.send(17)
        assert self.segment() & 16
