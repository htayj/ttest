import os
from pathlib import Path
import socket
import struct
import subprocess
import sys
import time


PKTINFO = 8
HOST = '10.0.0.1'
GUEST = '10.0.0.2'
DESTINATIONS = ('255.255.255.255', HOST, '10.0.0.255')


def timestamp(unix):
    return struct.pack('!I', (int(unix) + 2208988800) % (1 << 32))


def datagram(sock, index, replies, count, start, log):
    data, controls, flags, source = sock.recvmsg(65535, socket.CMSG_SPACE(12))
    dest = len(DESTINATIONS)
    for level, kind, info in controls:
        if level == socket.IPPROTO_IP and kind == PKTINFO and len(info) == 12:
            arrival, _, address = struct.unpack('=i4s4s', info)
            ip = socket.inet_ntoa(address)
            dest = DESTINATIONS.index(ip) if ip in DESTINATIONS else len(DESTINATIONS)
            if not flags and arrival == index and source[0] == GUEST and replies < 8:
                route = struct.pack('=i4s4s', index, socket.inet_aton(HOST), bytes(4))
                sock.sendmsg([timestamp(time.time())], [(level, kind, route)], 0, source)
                replies += 1
            break
    log.write(struct.pack('!IBHHBI', count, dest, source[1], len(data), replies,
                          int((time.monotonic() - start) * 1000)))
    log.flush()
    return replies


def respond(ready, record_fd):
    start = time.monotonic()
    index = socket.if_nametoindex('tun0')
    replies = 0
    with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sock, os.fdopen(record_fd, 'wb') as log:
        sock.setsockopt(socket.IPPROTO_IP, PKTINFO, 1)
        sock.setsockopt(socket.SOL_SOCKET, 11, 1)  # Linux SO_NO_CHECK
        sock.setsockopt(socket.IPPROTO_IP, 10, 0)  # IP_MTU_DISCOVER = IP_PMTUDISC_DONT
        sock.bind(('0.0.0.0', 37))
        with os.fdopen(ready, 'wb') as pipe:
            pipe.write(b'ready\n')
        for count in range(1, 1 << 32):
            replies = datagram(sock, index, replies, count, start, log)


if __name__ == '__main__':
    if len(sys.argv) != 3 or not all(arg.isdecimal() for arg in sys.argv[1:]):
        sys.exit(64)
    if subprocess.run([sys.executable, '-I', Path(__file__).with_name('e2e-dispatch.py'), '--check-netns']).returncode:
        sys.exit(70)
    if socket.gethostname() != 'genera-museum' or set(dict(socket.if_nameindex()).values()) != {'lo', 'tun0'}:
        sys.exit(70)
    respond(int(sys.argv[1]), int(sys.argv[2]))
