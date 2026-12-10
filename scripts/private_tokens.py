from functools import lru_cache
from ipaddress import IPv4Address, IPv6Address
import re
import socket

from cadr_route import ADDRESSES, IPS, PORTS, octal


CONTEXT = re.compile(rb'chaos|chudp|cadr|usim|lispm|subnet|bridge|(?:ttest|local|reserved)[-_ ]?(?:addresses|address|port|ip|host)', re.I)
CONTEXT_KEYS = (b'chaos', b'chudp', b'cadr', b'usim', b'lispm', b'subnet', b'bridge', b'ttest', b'local', b'reserved')


def has_context(lower):
    return any(key in lower for key in CONTEXT_KEYS) and CONTEXT.search(lower)
TOKEN = re.compile(rb'(?<![A-Za-z0-9_])(?:#(?:[0-9]+[rR]|[oOxXbB])[+-]?)?[A-Za-z0-9_]+')
DOTTED = re.compile(rb'(?<![.\w])(?:(?:[0-9]+\.){4}in-addr\.arpa|(?:[0-9A-Za-z]+\.)+[0-9A-Za-z]+)(?!\w|\.\w)', re.I | re.ASCII)
FILE_QUAD = re.compile(rb'(?<![a-z0-9])(?<![0-9]\.)([0-9]+(?:\.[0-9]+){3})(?![a-z0-9]|\.[0-9]+(?:\W|_|$))', re.ASCII)
MAPPED = re.compile(rb'(?<![\w:])(?:[0-9a-f]*:){2,}[0-9a-f.]+(?![\w:.])', re.I | re.ASCII)
BOUNDARY = re.compile(rb'\\(?:[ntr]|x[0-9a-f]{2}|u[0-9a-f]{4})|%[0-9a-f]{2}|(?<![\w-])-[a-z](?=[0-9])')
DECORATED = re.compile(rb'((?:0x[\da-f](?:_?[\da-f])*|0[ob]\d(?:_?\d)*|\d(?:_?\d)*))(?:[ul]+|[ui](?:8|16|32|64|size))?')
RADIX = re.compile(rb'#([0-9]+)r[+-]?([a-z0-9]+)$')
SIGNED = re.compile(rb'#(?:[0-9]+[rR]|[oOxXbB])[+-]')
PREFIX = {b'#o': 8, b'0o': 8, b'#x': 16, b'0x': 16, b'#b': 2, b'0b': 2}
BARE_RADICES = (2, 8, 10, 16)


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
        return {number(token[2:].lstrip(b'+-'), PREFIX[token[:2]])}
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


def decimal_quad(fields):
    if len(fields) == 4 and all(v.isdigit() for v in fields):
        octets = [number(v, 10) for v in fields]
        if all(v is not None and v <= 255 for v in octets):
            return bytes(octets)
    return None


def ipv4_quad(fields):
    if len(fields) != 4:
        return False
    if decimal_quad(fields) is not None:
        return True
    try:
        socket.inet_aton(b'.'.join(fields).decode())
    except (OSError, ValueError):
        return False
    return True


def standalone(line, start, end):
    return not re.fullmatch(rb'\w\.', line[max(0, start - 2):start]) and not re.fullmatch(rb'\.\w', line[end:end + 2])


def encodings(n):
    return [format(n, base).encode() for base in ('d', 'o', 'b', 'x')]


class Scanner:
    def __init__(self, config):
        self.addresses = {octal(v, 65535) for v in [*(config[k] for k in ADDRESSES), *config['reserved_addresses']]}
        self.ports = {config[k] for k in PORTS}
        self.words = self.ports | self.addresses
        self.all = self.words | {octal(config['subnet'], 255)}
        self.ips = {IPv4Address(config[k]) for k in IPS}
        self.ip_prefixes = {tuple(ip.packed[:3]) for ip in self.ips}
        vectors = []
        for ip in self.ips:
            fields = [rb'(?:0*%d|(?:0x|#x)0*%s)' % (byte, format(byte, 'x').encode()) for byte in ip.packed]
            for opening, closing, separator in [(rb"(?:#|')\(", rb'\)', rb'\s+'), (rb'\[', rb'\]', rb'\s*,\s*'),
                                                (rb'\{', rb'\}', rb'\s*,\s*'), (rb'\(', rb'\)', rb'\s*,\s*'),
                                                (rb'''\bstruct\.pack\(\s*(?:'[@=<>!]?4b'|"[@=<>!]?4b")\s*,''', rb'\)', rb'\s*,\s*')]:
                trailing = rb'(?:\s*,)?' if separator != rb'\s+' else b''
                vectors.append(opening + rb'\s*' + separator.join(fields) + trailing + rb'\s*' + closing)
            escaped = b''.join(rb'\\x' + format(byte, '02x').encode() for byte in ip.packed)
            for quote in (b"'", b'"'):
                vectors.append(rb'\bb' + quote + escaped + quote)
        self.vector = re.compile(b'|'.join(vectors))
        self.ip_numbers = {int.from_bytes(ip.packed, order) for ip in self.ips for order in ('big', 'little')}
        self.names = {name.lower().encode() for name in [*config['names'], config['local_if']]}
        self.name = re.compile(rb'(?<![\w])(?:' + b'|'.join(map(re.escape, sorted(self.names, key=len, reverse=True))) + rb')(?![\w])', re.ASCII)
        self.hints = self.names | {v for n in self.words | self.ip_numbers for v in encodings(n)} | {v for ip in self.ips for v in encodings(ip.packed[0])} | {b'ffff', b'in-addr.arpa'}
        self.pairs = {(v >> 8, v & 255) for v in self.words} | {(v & 255, v >> 8) for v in self.words}
        self.bare = {}
        for n in self.all | self.ip_numbers | {byte for pair in self.pairs for byte in pair}:
            for radix in BARE_RADICES:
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
        quads = []
        if b'.' in line:
            spans = dict.fromkeys(m.span() for pattern in (DOTTED, FILE_QUAD) for m in pattern.finditer(line))
            for start, end in spans:
                raw = line[start:end]
                if raw.endswith(b'.in-addr.arpa'):
                    raw = b'.'.join(reversed(raw[:-13].split(b'.')))
                fields = raw.split(b'.')
                try:
                    candidates = {socket.inet_aton(raw.decode())}
                except (OSError, ValueError):
                    candidates = set()
                prefixed = False
                if len(fields) in (3, 4) and all(v.isdigit() for v in fields[:3]):
                    prefix = tuple(number(v, 10) for v in fields[:3])
                    if context and prefix in self.ip_prefixes:
                        prefixed = True
                        yield start, end, 2, 'prefix'
                    candidates.add(decimal_quad(fields))
                if ipv4_quad(fields) and standalone(line, start, end):
                    quads.append((start, end))
                    if context and not prefixed and any(c and tuple(c[:3]) in self.ip_prefixes for c in candidates):
                        yield start, end, 2, 'prefix'
                if any(ip.packed in candidates for ip in self.ips):
                    yield start, end, 1, 'ip'
        quads.sort(reverse=True)
        previous = set()
        last = start = 0
        for m in TOKEN.finditer(line):
            while quads and quads[-1][1] <= m.start():
                quads.pop()
            if quads and quads[-1][0] <= m.start() and m.end() <= quads[-1][1]:
                previous = set()
                continue
            token = m[0]
            sign = SIGNED.match(token)
            bare = token[sign.end():] if sign else token
            forms = [token, bare] if sign else [token]
            if bare[:1].isdigit() and not bare.isdigit():
                decorated = DECORATED.fullmatch(bare)
                if decorated:
                    literal = decorated[1].replace(b'_', b'')
                    if literal != bare:
                        forms.append(literal)
            values = set()
            found = []
            for literal in forms:
                prefixed = literal.startswith(b'#') or literal[:2] in PREFIX
                decoded = decode(literal) if prefixed else self.bare.get(literal.lstrip(b'0') or b'0', set())
                values.update(decoded)
                if decoded & self.ip_numbers:
                    found.append((1, 'ip'))
                elif (prefixed and decoded & self.words or
                      not prefixed and (number(literal, 10) in self.words or number(literal, 8) in self.addresses or
                                        literal.startswith(b'0') and number(literal, 8) in self.words)):
                    found.append((1, 'number'))
                elif context and decoded & self.all:
                    absolute = prefixed or decoded & self.words or literal.startswith(b'0') and number(literal, 8) in self.all
                    found.append((2, 'number' if absolute else 'subnet'))
            if found:
                yield *m.span(), *min(found, key=lambda hit: (hit[0], hit[1] == 'subnet'))
            if context:
                if previous and re.fullmatch(rb'[ ,]+', line[last:m.start()]) and any((a, b) in self.pairs for a in previous for b in values):
                    yield start, m.end(), 2, 'pair'
                previous = {n for n in values if n is not None and n <= 255}
                start, last = m.span()

    def hinted(self, data):
        compact = data.replace(b'_', b'')
        return (any(key in data or compact is not data and key in compact for key in self.hints)
                or b'#' in data and re.search(rb'#[0-9]+r', data))

    def hits(self, data, path=b'', message=False):
        lower = data.lower()
        global_context = has_context(path.lower()) or message and has_context(lower)
        local_context = not global_context and has_context(lower)
        if not (global_context or local_context or self.hinted(lower)):
            return
        previous = 0
        line_number = 1
        for m in self.vector.finditer(lower):
            line_number += lower.count(b'\n', previous, m.start())
            previous = m.start()
            yield *m.span(), line_number, 1, 'ip'
        lines = lower.split(b'\n')
        nearby = set()
        if local_context:
            for i, line in enumerate(lines):
                if has_context(line):
                    nearby.update(range(i - 3, i + 4))
        offset = 0
        for i, line in enumerate(lines):
            context = global_context or i in nearby
            if context or self.hinted(line):
                hits = self.line_hits(line, context)
                if b'\\' in line or b'%' in line or b'-' in line:
                    delimited = BOUNDARY.sub(lambda m: b'!' * len(m[0]), line)
                    if delimited != line:
                        hits = dict.fromkeys((*hits, *self.line_hits(delimited, context)))
                for start, end, tier, kind in hits:
                    yield offset + start, offset + end, i + 1, tier, kind
            offset += len(line) + 1
