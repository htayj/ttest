import json
import os
from pathlib import Path
import runpy
import signal
import subprocess
import sys
import tempfile
import time


HERE = Path(__file__).resolve().parent
mg = runpy.run_path(str(HERE/'e2e-genera-gateway.py'))
keys = runpy.run_path(str(HERE/'e2e-genera-typing.py'))
watch = runpy.run_path(str(HERE/'e2e-genera-live-watch.py'))
OPTIONS = {'TERMINAL-TYPE','BINARY','SGA','NAWS','ECHO','OTHER','PARAMETERS'}


class LeaseExpired(TimeoutError):
    pass


class HarnessFailure(Exception):
    pass


def ladder():
    return {'finished': False, 'changed': [], 'accepted': False, 'options': [], 'complete': False, 'echo': False,
            'reader': {'window':False, 'registered':False, 'match':False, 'cells':0}}


def negotiation(text):
    fields = text.splitlines()
    if not fields or fields[-1] not in ('COMPLETE','INCOMPLETE') or len(fields) != len(set(fields)) or not set(fields[:-1]) <= OPTIONS:
        raise ValueError('negotiation fields')
    return fields[:-1], fields[-1] == 'COMPLETE'


def declared(child, active, protocol, clones, now):
    path = Path('/proc')/str(child)
    try:
        parent = int(watch['status_fields'](path)['PPid'])
        argv, exe = watch['settled'](path, lambda: (path/'exe').resolve(strict=True))
    except (FileNotFoundError, ProcessLookupError):
        return watch['vanished'](path)
    except PermissionError:
        return watch['outer_verifier'](child, os.getppid(), os.getpid())
    if argv is None:
        return False
    argv = argv.split(b'\0')[:-1]
    allowed = {'typing': [keys['XDO'],keys['XMODMAP'],keys['XRES'],mg['reader']['CAPTURE']],
               'reader': [keys['XRES'],mg['reader']['CAPTURE']], 'gateway': [mg['SBCL']], 'dial': [mg['SBCL']]}
    for role,(proc,_) in active.items():
        if proc.returncode is not None:
            continue
        if child == proc.pid:
            return parent == os.getpid() and exe == Path(sys.executable).resolve() and argv == list(map(os.fsencode,proc.args))
        if parent != proc.pid:
            continue
        python = Path(sys.executable).resolve()
        if not argv and (exe == python or exe in {Path(p).resolve() for p in allowed[role]}):
            return now - clones.setdefault(child, now) < 2
        if exe == python:
            if argv == list(map(os.fsencode,proc.args)):
                return now - clones.setdefault(child, now) < 2
            return argv[1:] == [b'-IB',os.fsencode(HERE/'e2e-dispatch.py'),b'--check-netns']
        if exe not in {Path(p).resolve() for p in allowed[role]}:
            return False
        if exe == Path(mg['SBCL']).resolve():
            return argv[1:] == [b'--noinform',b'--disable-debugger',b'--script',os.fsencode(HERE/'e2e-genera-peer.lisp'),
                                b'client' if role == 'dial' else protocol.encode()]
        return True
    return False


class Session:
    def __init__(self, work, env, pids, responder, attest, deadline, protocol):
        self.work, self.env, self.pids = work, env, pids
        self.responder, self.attest, self.deadline, self.protocol = responder, attest, deadline, protocol
        self.active, self.clones = {}, {}

    def spawn(self, role, *args):
        if time.monotonic() >= self.deadline:
            raise LeaseExpired()
        names = {'typing':'e2e-genera-typing.py', 'reader':'e2e-genera-typing.py',
                 'gateway':'e2e-genera-gateway.py', 'dial':'e2e-genera-dial.py'}
        out = tempfile.TemporaryFile(dir=self.work)
        try:
            proc = subprocess.Popen([sys.executable,'-IB',HERE/names[role],*map(str,args)], cwd=self.work,
                    stdin=subprocess.DEVNULL, stdout=out, stderr=subprocess.DEVNULL, env=self.env, start_new_session=True)
        except BaseException:
            out.close()
            raise
        self.active[role] = proc,out
        return proc

    def sample(self):
        if time.monotonic() >= self.deadline:
            raise LeaseExpired()
        pids = self.pids.copy()
        gateway = port = None
        for role,(proc,_) in self.active.items():
            if proc.poll() is not None:
                continue
            if role == 'gateway':
                gateway,port = proc.pid,mg['PORTS'][self.protocol]
        now = time.monotonic()
        allowed = lambda child: declared(child,self.active,self.protocol,self.clones,now)
        watch['r2'](os.getppid(),pids,self.responder,gateway,port,optional_gateway=True,children=allowed)
        self.attest(allowed)

    def finish(self, role):
        proc,out = self.active[role]
        while proc.poll() is None:
            self.sample()
            time.sleep(.03)
        del self.active[role]
        with out:
            if os.fstat(out.fileno()).st_size > 4096:
                raise ValueError('ladder report length')
            out.seek(0)
            return proc.returncode,out.read()

    def call(self, role, *args):
        self.spawn(role,*args)
        status,data = self.finish(role)
        if status == 70:
            raise ValueError('worker guard refused')
        if status:
            raise HarnessFailure('harness-' + role)
        return json.loads(data)

    def close(self):
        for proc,out in self.active.values():
            try:
                os.killpg(proc.pid,signal.SIGKILL)
            except ProcessLookupError:
                pass
            proc.wait()
            out.close()


def acquire(session, result, window, vlm, setup=True):
    proto = session.protocol
    if proto == 'mg3':
        obs = session.call('dial')
        result.update(accepted=obs['connected'], options=obs['options'], complete=obs['complete'], echo=obs['echo'])
        return
    def type_program(name):
        changes = session.call('typing',window,vlm,proto,name)
        if type(changes) is not list or len(changes) != len(keys['program'](name,proto)) or any(type(v) is not bool for v in changes):
            raise ValueError('typing evidence')
        result['changed'].extend(changes)
    if setup:
        type_program('inspect')
        type_program('create')
    type_program('service')
    for name in ('second','address'):
        gateway = session.spawn('gateway',proto)
        address = f"0100000A:{mg['PORTS'][proto]:04X}"
        while gateway.poll() is None:
            session.sample()
            if any(r[1] == address and r[3] == '0A' and int(r[9]) in watch['sock_inodes'](Path('/proc')/str(gateway.pid))
                   for r in watch['rows'](Path('/proc/net'),'tcp')):
                break
            time.sleep(.02)
        else:
            if gateway.returncode == 70:
                raise ValueError('gateway guard refused')
            raise HarnessFailure('harness-gateway')
        type_program(name)
        status,data = session.finish('gateway')
        if status == 70:
            raise ValueError('gateway guard refused')
        if data:
            raise ValueError('unexpected gateway output')
        accepted = session.work/'accepted'
        if not accepted.exists():
            continue
        if accepted.read_bytes() != proto.encode()+b'\n':
            raise ValueError('accept evidence')
        result['accepted'] = True
        result['options'],result['complete'] = negotiation((session.work/'negotiated').read_text())
        if not status and result['complete']:
            result['reader'] = session.call('reader','read',window,vlm)
        return
