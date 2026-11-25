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


def main():
    x = bind(sys.argv[1])
    x['handler'](C.cast(HANDLER, C.c_void_p))
    display = x['open'](None)
    if not display:
        sys.exit('cannot open the owned X display')
    for line in sys.stdin:
        words = line.split()
        if len(words) != 2 or words[0] != 'inventory' or not words[1].isdecimal():
            sys.exit('unknown inventory request')
        sys.stdout.write(json.dumps(dict(inventory(x, display), sequence=int(words[1]))) + '\n')
        sys.stdout.flush()


if __name__ == '__main__':
    main()
