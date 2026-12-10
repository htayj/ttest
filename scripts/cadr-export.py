import json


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
} | {'out-dst-' + k for k in DEST} | {'in-src-' + k for k in DEST | {'own'}} | {
    'in-third-contact-' + k for k in 'STATUS TIME UPTIME TELNET SUPDUP NAME FILE HOSTAB DOMAIN other'.split()}
REASONS = ('admission', 'state', 'input', 'display', 'disk', 'deadline', 'peer', 'schema', 'teardown', 'subject', 'containment')
STOPS = ('complete', 'not-reached', 'no-accept', 'negotiation', 'reader', 'deadline', 'peer')

READER = fields(window=BOOL, registered=BOOL, match=BOOL, cells=lambda x: type(x) is int and x in (0, 64))
ACCEPT = fields(source_matched=BOOL, argument_length=bounded(range(489)), elapsed_ms=bounded(MILLIS), rfcs=bounded(COUNT))
SUPDUP = fields(variables=bounded(range(33)), width=bounded(range(513)), height=bounded(range(257)))
TELNET = fields(local_echo=BOOL, remote_sga=BOOL)


def ladder(negotiated):
    shape = fields(accept=optional(ACCEPT), negotiated=optional(negotiated), reader=optional(READER),
                   path=vector(BOOL, 360), steps=vector(BOOL, 64), form=bounded(range(4)), refused=bounded(COUNT),
                   stopped=enum(*STOPS), elapsed_ms=bounded(MILLIS))
    def test(x):
        if not shape(x):
            return False
        reached = [x['accept'] is not None, x['negotiated'] is not None, x['reader'] is not None]
        return (reached == sorted(reached, reverse=True) and (x['form'] > 0) == reached[0] and
                (x['stopped'] == 'complete') == (reached[2] and x['reader']['match']))
    return test


LADDERS = fields(supdup=ladder(SUPDUP), telnet=ladder(TELNET))
BOOT = fields(window=BOOL, ready=BOOL, released=BOOL, attested=BOOL, elapsed_ms=bounded(MILLIS))
INVENTORY = fields(copied_bytes=bounded(range((512 << 20) + 1)), runtime=BOOL, keys=BOOL)
PROBE = fields(route=BOOL, tcp=BOOL, raw=BOOL, ipv6=BOOL, rebind=BOOL)
RELAY = fields(**{k: fields(forwarded=bounded(COUNT), drained=bounded(COUNT), empty=bounded(COUNT), error=bounded(COUNT))
                  for k in ('u-out', 'u-in', 't-out', 't-in')})
TEARDOWN = fields(processes=BOOL, namespace=BOOL, ports=BOOL, vault=BOOL, disk=BOOL, lease=BOOL)
MESSAGES = counters({'permission', 'display', 'disk', 'unknown'})
INNER = {
    'failed': dict(status=enum('failed'), reason=enum(*REASONS)),
    'probe': dict(status=enum('probe'), negatives=PROBE),
    'acceptance': dict(status=enum('acceptance'), answers=BOOL, name_matched=BOOL, skew_ok=BOOL),
    'ladder': dict(status=enum('ladder'), inventory=INVENTORY, boot=BOOT, ladders=LADDERS, gate=counters(GATE),
                   messages=MESSAGES),
}
OUTER = {k: dict(v, role=enum('probe', 'canary', 'acceptance', 'ladder'), relay=optional(RELAY), teardown=TEARDOWN)
         for k, v in INNER.items()}


def unique(pairs):
    result = dict(pairs)
    if len(result) != len(pairs):
        raise ValueError('invalid record')
    return result


def parse(data, schemas):
    if type(data) is not bytes or not 0 < len(data) <= MAX_RECORD:
        raise ValueError('invalid record')
    record = json.loads(data, object_pairs_hook=unique)
    if type(record) is not dict or not any(fields(**schema)(record) for schema in schemas.values()):
        raise ValueError('invalid record')
    return record


def encode(record):
    return json.dumps(record, sort_keys=True, separators=(',', ':'), allow_nan=False).encode('ascii')


def inner(data):
    return parse(data, INNER)


def export(data):
    return encode(parse(data, OUTER))


def failed(reason):
    return encode({'status': 'failed', 'reason': reason})
