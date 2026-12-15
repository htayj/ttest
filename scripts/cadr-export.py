import json
import subprocess


MAX_RECORD = 16384
COUNT = range(1 << 31)
MILLIS = range(2 * 60 * 60 * 1000 + 1)
BOOL = lambda x: type(x) is bool


def bounded(r):
    return lambda x: type(x) is int and x in r


def enum(*choices):
    return lambda x: type(x) is str and x in choices


def optional(test):
    return lambda x: x is None or test(x)


def fields(**schema):
    return lambda x: type(x) is dict and x.keys() == schema.keys() and all(test(x[k]) for k, test in schema.items())


def vector(test, limit):
    return lambda x: type(x) is list and len(x) <= limit and all(test(v) for v in x)


def counters(names):
    return lambda x: type(x) is dict and x.keys() <= names and all(bounded(COUNT)(v) for v in x.values())


DEST = {'ttest', 'bridge', 'broadcast', 'on-subnet', 'off-subnet'}
OPS = 'rfc opn cls fwd ans sns sts rut los lsn mnt eof unc brd data other'.split()
GATE = {'wrong-inner-peer', 'wrong-relay-peer', 'out-rate-cap', 'out-rfc-ttest', 'out-src-own', 'out-src-other'} | {
    d + '-' + k for d in ('in', 'out') for k in ('held', 'forwarded', 'dropped', 'unparsable', *('op-' + v for v in OPS))
} | {d + '-held-' + k for d in ('in', 'out') for k in
     ('unparsable', *('op-' + op for op in OPS if op != 'rfc'),
      *('rfc-' + name for name in 'STATUS TIME UPTIME TELNET SUPDUP NAME FILE HOSTAB DOMAIN other'.split()))
} | {'out-dst-' + k for k in DEST} | {'in-src-' + k for k in DEST | {'own'}} | {
    'in-third-contact-' + k for k in 'STATUS TIME UPTIME TELNET SUPDUP NAME FILE HOSTAB DOMAIN other'.split()}
REASONS = ('admission', 'state', 'input', 'display', 'disk', 'deadline', 'peer', 'schema', 'teardown', 'subject', 'containment',
           'wrong-source-port', 'not witnessed (readiness)', 'permission-before-window', 'display-before-window',
           'no-bind-at-ready')
STOPS = ('complete', 'not-reached', 'no-accept', 'negotiation', 'reader', 'deadline', 'peer', 'not witnessed (keyboard)')
PREDICATES = ('none', 'children', 'verifier', 'sockets', 'udp-owner', 'unix-owner', 'netlink', 'stand-in', 'fresh-socket',
              'fresh-forwarded', 'attest', 'final-attest', 'ladder-sockets', 'view-negatives', 'teardown',
              'lease-children', 'lease-pumps',
              'inet-descriptor', 'pump-filter-count', 'pump-filter-pending', 'pump-privilege',
              'pump-descriptors', 'relay-descriptors', 'relay-sockets', 'route',
              'driver-check', 'unattested', 'probe')

READER = fields(window=BOOL, registered=BOOL, match=BOOL, cells=lambda x: type(x) is int and x in (0, 64))
ACCEPT = fields(source_matched=BOOL, argument_length=bounded(range(489)), elapsed_ms=bounded(MILLIS), rfcs=bounded(COUNT))
SUPDUP = fields(variables=bounded(range(33)), width=bounded(range(513)), height=bounded(range(257)))
TELNET = fields(local_echo=BOOL, remote_sga=BOOL)


def ladder(negotiated):
    shape = fields(accept=optional(ACCEPT), negotiated=optional(negotiated), reader=optional(READER),
                   path=vector(BOOL, 360), steps=vector(BOOL, 64), form=bounded(range(4)), returned=bounded(range(8)),
                   not_tried=vector(bounded(range(1, 4)), 3), refused=bounded(COUNT), stopped=enum(*STOPS), elapsed_ms=bounded(MILLIS))
    def test(x):
        if not shape(x):
            return False
        reached = [x['accept'] is not None, x['negotiated'] is not None, x['reader'] is not None]
        return (reached == sorted(reached, reverse=True) and (x['form'] > 0 or not reached[0]) and
                x['not_tried'] == list(range(x['form'] + 1, 4)) and
                x['returned'] <= x['form'] and (x['stopped'] == 'complete') == (reached[2] and x['reader']['match']))
    return test


def subject_reason(boot, messages):
    if not boot['window']:
        for kind in ('permission', 'display'):
            if messages.get(kind, 0) > 0:
                return f'{kind}-before-window'
    return 'subject'


EXCEPTIONS = (subprocess.CalledProcessError, subprocess.TimeoutExpired, subprocess.SubprocessError,
              FileNotFoundError, ProcessLookupError, PermissionError, TimeoutError, BrokenPipeError,
              ConnectionResetError, OSError, json.JSONDecodeError, UnicodeError, ValueError, KeyError, IndexError, TypeError)


def exception_type(error):
    return next((kind.__name__ for kind in EXCEPTIONS if isinstance(error, kind)), 'Refusal')


def failing(**schema):
    common = dict(status=enum('failed'), predicate=enum(*PREDICATES), **schema)
    shape = fields(reason=enum(*REASONS), **common)
    state = fields(reason=enum('state'), exception=enum('none', 'Refusal', *(kind.__name__ for kind in EXCEPTIONS)), **common)
    def test(x):
        if type(x) is not dict or not (state(x) if x.get('reason') == 'state' else shape(x)):
            return False
        if (x['predicate'] != 'none') != (x['reason'] == 'containment'):
            return False
        if x['reason'] in ('display-before-window', 'permission-before-window'):
            return 'boot' in x and x['reason'] == subject_reason(x['boot'], x['messages'])
        return True
    return test


LADDERS = fields(supdup=ladder(SUPDUP), telnet=ladder(TELNET))
BOOT = fields(window=BOOL, ready=BOOL, released=BOOL, attested=BOOL, elapsed_ms=bounded(MILLIS))
INVENTORY = fields(copied_bytes=bounded(range((512 << 20) + 1)), runtime=BOOL, keys=BOOL)
PROBE = fields(route=BOOL, tcp=BOOL, raw=BOOL, ipv6=BOOL, rebind=BOOL)
RELAY = fields(**{k: fields(forwarded=bounded(COUNT), drained=bounded(COUNT), empty=bounded(COUNT), error=bounded(COUNT))
                  for k in ('u-out', 'u-in', 't-out', 't-in')})
TEARDOWN = dict(processes=BOOL, namespace=BOOL, ports=BOOL, vault=BOOL, disk=BOOL)
LEASE_LEFTOVER = enum('none', 'helper-verifier-socket', 'other')
MESSAGES = counters({'permission', 'display', 'disk', 'unknown'})
BOOT_FAILURE = dict(inventory=INVENTORY, boot=BOOT, gate=counters(GATE), messages=MESSAGES,
                    socket_class=enum('none', 'expected', 'wrong-source', 'other'))
RELAY_DOWN = ('relay-setup', 'host-socket', 'host-drain', 'inner-socket', 'inner-drain', 'pump-start', 'other')
ENVELOPE = dict(role=enum('probe', 'canary', 'acceptance', 'ladder'), relay=optional(RELAY),
                relay_down=optional(enum(*RELAY_DOWN)))
INNER = {
    'failed': dict(failed=failing),
    'failed_boot': dict(failed=failing, **BOOT_FAILURE),
    'probe': dict(status=enum('probe'), negatives=PROBE),
    'acceptance': dict(status=enum('acceptance'), answers=BOOL, name_matched=BOOL, skew_ok=BOOL),
    'ladder': dict(status=enum('ladder'), inventory=INVENTORY, boot=BOOT, ladders=LADDERS, gate=counters(GATE),
                   messages=MESSAGES),
}
OUTER = {k: dict(v, **ENVELOPE, teardown=fields(**TEARDOWN, lease=lambda x: x is True)) for k, v in INNER.items()}
OUTER.update({k + '_leftover': dict(v, **ENVELOPE, teardown=fields(**TEARDOWN, lease=lambda x: x is False),
                                  lease_leftover=LEASE_LEFTOVER) for k, v in INNER.items()})


def record_test(schema):
    schema = dict(schema)
    maker = schema.pop('failed', None)
    return fields(**schema) if maker is None else maker(**schema)


def unique(pairs):
    result = dict(pairs)
    if len(result) != len(pairs):
        raise ValueError('invalid record')
    return result


def parse(data, schemas):
    if type(data) is not bytes or not 0 < len(data) <= MAX_RECORD:
        raise ValueError('invalid record')
    record = json.loads(data, object_pairs_hook=unique)
    if type(record) is not dict or not any(record_test(schema)(record) for schema in schemas.values()):
        raise ValueError('invalid record')
    return record


def encode(record):
    return json.dumps(record, sort_keys=True, separators=(',', ':'), allow_nan=False).encode('ascii')


def inner(data):
    return parse(data, INNER)


def export(data):
    return encode(parse(data, OUTER))


def boot_evidence():
    return {'inventory': {'copied_bytes': 0, 'runtime': False, 'keys': False},
            'boot': {'window': False, 'ready': False, 'released': False, 'attested': False, 'elapsed_ms': 0},
            'gate': {}, 'messages': {}, 'socket_class': 'none'}


def failed(reason, predicate='none'):
    return encode({'status': 'failed', 'reason': reason, 'predicate': predicate})
