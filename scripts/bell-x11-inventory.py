import ctypes as C
import json
import sys


class ClientSpec(C.Structure):
    _fields_ = [('client', C.c_ulong), ('mask', C.c_uint)]


class ClientValue(C.Structure):
    _fields_ = [('spec', ClientSpec), ('length', C.c_long), ('value', C.c_void_p)]


class Attributes(C.Structure):
    _fields_ = [('x', C.c_int), ('y', C.c_int), ('width', C.c_int), ('height', C.c_int),
                ('border_width', C.c_int), ('depth', C.c_int), ('visual', C.c_void_p), ('root', C.c_ulong),
                ('klass', C.c_int), ('bit_gravity', C.c_int), ('win_gravity', C.c_int), ('backing_store', C.c_int),
                ('backing_planes', C.c_ulong), ('backing_pixel', C.c_ulong), ('save_under', C.c_int),
                ('colormap', C.c_ulong), ('map_installed', C.c_int), ('map_state', C.c_int),
                ('all_event_masks', C.c_long), ('your_event_mask', C.c_long),
                ('do_not_propagate_mask', C.c_long), ('override_redirect', C.c_int), ('screen', C.c_void_p)]


ERRORS = []
HANDLER = C.CFUNCTYPE(C.c_int, C.c_void_p, C.c_void_p)(lambda display, event: ERRORS.append(1) or 0)
VIEWABLE = 2
PID_MASK = 2


def api(library, name, result, *args):
    call = getattr(library, name)
    call.argtypes = args
    call.restype = result
    return call


def bind(path):
    xres = C.CDLL(path)
    return dict(
        open=api(xres, 'XOpenDisplay', C.c_void_p, C.c_char_p),
        handler=api(xres, 'XSetErrorHandler', C.c_void_p, C.c_void_p),
        root=api(xres, 'XDefaultRootWindow', C.c_ulong, C.c_void_p),
        tree=api(xres, 'XQueryTree', C.c_int, C.c_void_p, C.c_ulong, C.POINTER(C.c_ulong), C.POINTER(C.c_ulong),
                 C.POINTER(C.POINTER(C.c_ulong)), C.POINTER(C.c_uint)),
        attributes=api(xres, 'XGetWindowAttributes', C.c_int, C.c_void_p, C.c_ulong, C.POINTER(Attributes)),
        query=api(xres, 'XResQueryClientIds', C.c_int, C.c_void_p, C.c_long, C.POINTER(ClientSpec),
                  C.POINTER(C.c_long), C.POINTER(C.POINTER(ClientValue))),
        pid=api(xres, 'XResGetClientPid', C.c_int, C.POINTER(ClientValue)),
        destroy=api(xres, 'XResClientIdsDestroy', None, C.c_long, C.POINTER(ClientValue)),
        free=api(xres, 'XFree', C.c_int, C.c_void_p),
        sync=api(xres, 'XSync', C.c_int, C.c_void_p, C.c_int))


def client_pid(x, display, window):
    count, values = C.c_long(), C.POINTER(ClientValue)()
    status = x['query'](display, 1, C.byref(ClientSpec(window, PID_MASK)), C.byref(count), C.byref(values))
    try:
        if status != 0 or count.value != 1:
            return None
        pid = x['pid'](values)
        return pid if pid > 0 else None
    finally:
        if values:
            x['destroy'](count, values)


def inventory(x, display):
    del ERRORS[:]
    root, parent = C.c_ulong(), C.c_ulong()
    children, count = C.POINTER(C.c_ulong)(), C.c_uint()
    if not x['tree'](display, x['root'](display), C.byref(root), C.byref(parent), C.byref(children), C.byref(count)):
        return dict(complete=False, windows=[])
    try:
        ids = [children[i] for i in range(count.value)]
    finally:
        if children:
            x['free'](children)
    windows = []
    for window in ids:
        attributes = Attributes()
        if not x['attributes'](display, window, C.byref(attributes)):
            return dict(complete=False, windows=[])
        viewable = attributes.map_state == VIEWABLE
        windows.append(dict(id=window, viewable=viewable, x=attributes.x, y=attributes.y,
                            width=attributes.width, height=attributes.height,
                            override=bool(attributes.override_redirect),
                            pid=client_pid(x, display, window) if viewable else None))
    x['sync'](display, 0)
    return dict(complete=not ERRORS and len(set(ids)) == len(ids), windows=windows)


class BellEvent(C.Structure):
    _fields_ = [('type', C.c_int), ('serial', C.c_ulong), ('synthetic', C.c_int), ('display', C.c_void_p),
                ('time', C.c_ulong), ('kind', C.c_int), ('device', C.c_int), ('percent', C.c_int),
                ('pitch', C.c_int), ('duration', C.c_int), ('klass', C.c_int), ('id', C.c_int),
                ('name', C.c_ulong), ('window', C.c_ulong), ('only', C.c_int)]


class Bells:
    def __init__(self, path, display):
        lib = C.CDLL(path)
        self.display = display
        ptr, word, integer = C.c_void_p, C.c_ulong, C.c_int
        ip = C.POINTER(integer)
        query = api(lib, 'XkbQueryExtension', integer, ptr, ip, ip, ip, ip, ip)
        select = api(lib, 'XkbSelectEvents', integer, ptr, C.c_uint, C.c_uint, C.c_uint)
        self.ring = api(lib, 'XkbBell', integer, ptr, word, integer, word)
        self.atom = api(lib, 'XInternAtom', word, ptr, C.c_char_p, integer)
        self.sync = api(lib, 'XSync', integer, ptr, integer)
        self.pending = api(lib, 'XPending', integer, ptr)
        self.next = api(lib, 'XNextEvent', integer, ptr, ptr)
        op, self.base, error, major, minor = [integer(v) for v in (0, 0, 0, 1, 0)]
        self.active = bool(query(display, *map(C.byref, (op, self.base, error, major, minor)))
                           and select(display, 0x100, 1 << 8, 1 << 8))

    def sample(self, window, positive):
        if not self.active:
            return dict(active=False, events=[], atom=0)
        atom = self.atom(self.display, b'TTEST_B5_ROUTE_CONTROL', 0) if positive else 0
        if positive and not self.ring(self.display, window, 0, atom):
            return dict(active=False, events=[], atom=atom)
        self.sync(self.display, 0)
        events = []
        while self.pending(self.display):
            buf = (C.c_long * 24)()
            self.next(self.display, C.byref(buf))
            ev = BellEvent.from_buffer(buf)
            if ev.type == self.base.value and ev.kind == 8:
                events.append([ev.window, ev.name, ev.synthetic, ev.only, ev.time])
        return dict(active=True, events=events, atom=atom)


def main():
    x = bind(sys.argv[1])
    x['handler'](C.cast(HANDLER, C.c_void_p))
    display = x['open'](None)
    if not display:
        sys.exit('cannot open the owned X display')
    bells = None
    for line in sys.stdin:
        words = line.split()
        if len(words) == 2 and words[0] == 'inventory' and words[1].isdecimal():
            reply = inventory(x, display)
        elif len(words) == 3 and words[0] in ('bell-control', 'bell-sample') and all(w.isdecimal() for w in words[1:]):
            if bells is None:
                bells = Bells(sys.argv[1], display)
            reply = bells.sample(int(words[2]), words[0] == 'bell-control')
        else:
            sys.exit('unknown inventory request')
        sys.stdout.write(json.dumps(dict(reply, sequence=int(words[1]))) + '\n')
        sys.stdout.flush()


if __name__ == '__main__':
    main()
