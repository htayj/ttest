from functools import lru_cache
from ipaddress import IPv4Address, IPv6Address
import re
import socket

from cadr_route import ADDRESSES, IPS, PORTS, octal


CONTEXT = re.compile(rb'chaos|chudp|cadr|usim|lispm|subnet|bridge|(?:ttest|local|reserved)[-_ ]?(?:addresses|address|port|ip|host)', re.I)
CONTEXT_KEYS = (b'chaos', b'chudp', b'cadr', b'usim', b'lispm', b'subnet', b'bridge', b'ttest', b'local', b'reserved')


def has_context(lower):
    return any(key in lower for key in CONTEXT_KEYS) and CONTEXT.search(lower)
TOKEN = re.compile(rb'(?<![A-Za-z0-9_])(?:#(?:[0-9]+[rR]|[oOxXbB]))?[A-Za-z0-9_]+')
DOTTED = re.compile(rb'(?<![.\w])(?:(?:[0-9]+\.){4}in-addr\.arpa|(?:[0-9A-Za-z]+\.)+[0-9A-Za-z]+)(?!\w|\.\w)', re.I | re.ASCII)
MAPPED = re.compile(rb'(?<![\w:])(?:[0-9a-f]*:){2,}[0-9a-f.]+(?![\w:.])', re.I | re.ASCII)
RADIX = re.compile(rb'#([0-9]+)r([a-z0-9]+)$')
PREFIX = {b'#o': 8, b'0o': 8, b'#x': 16, b'0x': 16, b'#b': 2, b'0b': 2}


def number(digits, radix):
    digits = digits.lstrip(b'0') or b'0'
    if len(digits) <= 32 and b'_' not in digits:
        try:
            return int(digits, radix)
        except ValueError:
            pass
    return None


@lru_cache(maxsize=4096)
def decode(token):
    if token[:2] in PREFIX:
        return {number(token[2:], PREFIX[token[:2]])}
    match = RADIX.fullmatch(token)
    if match:
        radix = number(match[1], 10)
        if radix and 2 <= radix <= 36:
            return {number(match[2], radix)}
    return set()


def radix_digits(n, radix):
    alphabet = b'0123456789abcdefghijklmnopqrstuvwxyz'
    digits = bytearray()
    while True:
        n, digit = divmod(n, radix)
        digits.append(alphabet[digit])
        if not n:
            return bytes(reversed(digits))


def encodings(n):
    return [format(n, base).encode() for base in ('d', 'o', 'b', 'x')]


class Scanner:
    def __init__(self, config):
        self.addresses = {octal(v, 65535) for v in [*(config[k] for k in ADDRESSES), *config['reserved_addresses']]}
        self.ports = {config[k] for k in PORTS}
        self.words = self.ports | self.addresses
        self.all = self.words | {octal(config['subnet'], 255)}
        self.ips = {IPv4Address(config[k]) for k in IPS}
        self.ip_numbers = {int.from_bytes(ip.packed, order) for ip in self.ips for order in ('big', 'little')}
        self.names = {name.lower().encode() for name in [*config['names'], config['local_if']]}
        self.name = re.compile(rb'(?<![\w])(?:' + b'|'.join(map(re.escape, sorted(self.names, key=len, reverse=True))) + rb')(?![\w])', re.ASCII)
        self.hints = self.names | {v for n in self.words | self.ip_numbers for v in encodings(n)} | {v for ip in self.ips for v in encodings(ip.packed[0])} | {b'ffff', b'in-addr.arpa'}
        self.pairs = {(v >> 8, v & 255) for v in self.words} | {(v & 255, v >> 8) for v in self.words}
        self.bare = {}
        for n in self.all | self.ip_numbers | {byte for pair in self.pairs for byte in pair}:
            for radix in range(2, 37):
                digits = radix_digits(n, radix)
                self.bare.setdefault(digits, set()).add(n)
                if n in self.ip_numbers:
                    self.hints.add(digits)

    def line_hits(self, line, context):
        for m in self.name.finditer(line):
            yield *m.span(), 1, 'name'
        if b':' in line:
            for m in MAPPED.finditer(line):
                try:
                    ip = IPv6Address(m[0].decode()).ipv4_mapped
                except ValueError:
                    continue
                if ip in self.ips:
                    yield *m.span(), 1, 'ip'
        if b'.' in line:
            for m in DOTTED.finditer(line):
                raw = m[0].removesuffix(b'.')
                if raw.endswith(b'.in-addr.arpa'):
                    raw = b'.'.join(reversed(raw[:-13].split(b'.')))
                fields = raw.split(b'.')
                try:
                    candidates = {socket.inet_aton(raw.decode())}
                except (OSError, ValueError):
                    candidates = set()
                if len(fields) in (3, 4) and all(v.isdigit() for v in fields):
                    nums = [number(v, 10) for v in fields]
                    if all(v is not None and v <= 255 for v in nums):
                        packed = bytes(nums)
                        if context and len(fields) == 3 and any(ip.packed[:3] == packed for ip in self.ips):
                            yield *m.span(), 2, 'prefix'
                        candidates.add(packed)
                if any(ip.packed in candidates for ip in self.ips):
                    yield *m.span(), 1, 'ip'
        previous = set()
        last = start = 0
        for m in TOKEN.finditer(line):
            token = m[0]
            prefixed = token.startswith(b'#') or token[:2] in PREFIX
            values = decode(token) if prefixed else self.bare.get(token.lstrip(b'0') or b'0', set())
            if values & self.ip_numbers:
                yield *m.span(), 1, 'ip'
            elif (prefixed and values & self.words or
                  not prefixed and (number(token, 10) in self.words or number(token, 8) in self.addresses or
                                    token.startswith(b'0') and number(token, 8) in self.words)):
                yield *m.span(), 1, 'number'
            elif context and values & self.all:
                absolute = prefixed or values & self.words or token.startswith(b'0') and number(token, 8) in self.all
                yield *m.span(), 2, 'number' if absolute else 'subnet'
            if context:
                if previous and re.fullmatch(rb'[ ,]+', line[last:m.start()]) and any((a, b) in self.pairs for a in previous for b in values):
                    yield start, m.end(), 2, 'pair'
                previous = {n for n in values if n is not None and n <= 255}
                start, last = m.span()

    def hits(self, data, path=b'', message=False):
        lower = data.lower()
        global_context = has_context(path.lower()) or message and has_context(lower)
        local_context = not global_context and has_context(lower)
        if not (global_context or local_context or any(key in lower for key in self.hints) or
                b'#' in lower and re.search(rb'#[0-9]+r', lower)):
            return
        lines = lower.split(b'\n')
        nearby = set()
        if local_context:
            for i, line in enumerate(lines):
                if has_context(line):
                    nearby.update(range(i - 3, i + 4))
        offset = 0
        for i, line in enumerate(lines):
            context = global_context or i in nearby
            if context or any(hint in line for hint in self.hints) or b'#' in line and re.search(rb'#[0-9]+r', line):
                for start, end, tier, kind in self.line_hits(line, context):
                    yield offset + start, offset + end, i + 1, tier, kind
            offset += len(line) + 1
