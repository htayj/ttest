import ast
import errno
import hashlib
import os
from pathlib import Path
import re
import shutil
import stat
import subprocess
import tarfile
import tempfile


Q4 = 'd5dba4610bdaebd5cb3fd30f6f3183216fa7e8f8'
HOOKS = ('opengenera-computer-use-ifconfig-bypass.c', 'opengenera-computer-use-x-compat.c')
BASE = {'world': 'Genera-8-5.vlod', 'debugger': 'VLM_debugger', 'vlm': 'genera'}
GIT = '/nix/store/2wlays4ahsvdx02v84s3x91ri2623qbl-git-minimal-2.56.0/bin/git'
GZIP = '/nix/store/pd6kmgkpz1bmpck9sc2yr520hmvrzm1l-gzip-1.15/bin/gzip'
READELF = '/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/readelf'


def object_bytes(museum, name):
    return subprocess.check_output([GIT, '--no-replace-objects', '--git-dir', museum, 'cat-file', 'blob',
                                    Q4 + ':' + name], env={'GIT_CONFIG_NOSYSTEM': '1', 'HOME': '/nonexistent',
                                    'GIT_ALLOW_PROTOCOL': '', 'GIT_NO_LAZY_FETCH': '1'}, stderr=subprocess.DEVNULL)


class ReferenceTableError(ValueError):
    pass


def expectations(source, dossier):
    matches = [ast.literal_eval(node.value) for node in ast.parse(source).body if isinstance(node, ast.Assign)
               and any(isinstance(t, ast.Name) and t.id == 'EXPECTED_BASE_SHA256' for t in node.targets)]
    archive, = re.findall(rb'^\|[^\n|]*opengenera2\.tar\.bz2[^\n|]*\|[^\n|]*\|[^\n|]*\| `([a-f0-9]{64})` \|',
                          dossier, re.M)
    (base,) = matches
    if set(base) != BASE.keys() or not all(re.fullmatch('[a-f0-9]{64}', h) for h in base.values()):
        raise ValueError('Q4 base table')
    return dict(base, archive=archive.decode('ascii'))


def measured(path, digest):
    with path.open('rb') as file:
        info = os.fstat(file.fileno())
        if not stat.S_ISREG(info.st_mode):
            raise ValueError('not a regular input')
        return [hashlib.file_digest(file, 'sha256').hexdigest() == digest, info.st_size]


def member_name(entry):
    return entry.name.removeprefix('./')


VAULT_MIB = 512


class VaultSizeError(ValueError):
    pass


class VaultBudget:
    def __init__(self, work):
        self.work = work
        self.used = 0

    def reserve(self, size):
        fs = os.statvfs(self.work)
        blocks = (size + fs.f_frsize - 1) // fs.f_frsize
        allocation = blocks * fs.f_frsize
        if size < 0 or blocks > fs.f_bavail or self.used + allocation > VAULT_MIB << 20:
            raise VaultSizeError('vault allowance')
        self.used += allocation
        return allocation


def extract(media, work, budget):
    with tempfile.TemporaryFile(dir=work) as compressed, tarfile.open(media, 'r:bz2') as outer:
        package, = (m for m in outer if member_name(m) == 'og2/AXP/OSF/VLMBASE200')
        if not package.isreg() or package.size > 256 << 20:
            raise ValueError('release package')
        compressed_size = budget.reserve(package.size)
        with outer.extractfile(package) as src:
            shutil.copyfileobj(src, compressed)
        compressed.seek(0)
        with subprocess.Popen([GZIP, '-cd'], stdin=compressed, stdout=subprocess.PIPE, stderr=subprocess.DEVNULL) as proc:
            try:
                with tarfile.open(fileobj=proc.stdout, mode='r|') as inner:
                    wanted = {'usr/opt/VLM200/lib/symbolics/' + BASE[k]: work / BASE[k] for k in ('world', 'debugger')}
                    for item in inner:
                        dest = wanted.get(member_name(item))
                        if dest is not None:
                            if not item.isreg() or item.size > 128 << 20:
                                raise ValueError('release member')
                            budget.reserve(item.size)
                            with inner.extractfile(item) as src, dest.open('xb') as out:
                                shutil.copyfileobj(src, out)
                while proc.stdout.read(65536):
                    pass
                if proc.wait() or not all(p.is_file() for p in wanted.values()):
                    raise ValueError('incomplete release')
            finally:
                proc.kill()
                proc.stdout.close()
    budget.used -= compressed_size


def rung_zero(inputs, work, report, blob=object_bytes):
    museum = inputs / 'museum.git'
    try:
        expected = expectations(blob(museum, 'scripts/genera-computer-use.py'),
                                blob(museum, 'docs/genera/genera-computer-use-harness.md'))
    except (SyntaxError, ValueError, TypeError, AttributeError, subprocess.CalledProcessError) as error:
        raise ReferenceTableError('Q4 table unavailable') from error
    media = inputs / 'opengenera2.tar.bz2'
    report['archive'] = measured(media, expected['archive'])
    if not report['archive'][0]:
        return False
    budget = VaultBudget(work)
    def copy(name):
        budget.reserve((inputs / name).stat().st_size)
        shutil.copyfile(inputs / name, work / name)
    try:
        extract(media, work, budget)
        copy(BASE['vlm'])
        for name in HOOKS:
            copy(name)
    except OSError as error:
        if error.errno == errno.ENOSPC:
            raise VaultSizeError('vault full') from error
        raise
    for key, name in BASE.items():
        report[key] = measured(work / name, expected[key])
    for name, key in zip(HOOKS, ('ifconfig', 'xcompat'), strict=True):
        reference = blob(museum, 'scripts/' + name)
        report[key] = measured(work / name, hashlib.sha256(reference).hexdigest())
    return all(result[0] for result in report.values())


def inventory(vlm):
    text = subprocess.check_output([READELF, '-W', '--dyn-syms', vlm], env={'LC_ALL': 'C'}, stderr=subprocess.DEVNULL)
    imports = {match.split(b'@')[0] for match in re.findall(rb'^\s*\d+:\s+\S+\s+\d+\s+(?:FUNC|NOTYPE)\s+'
               rb'(?:GLOBAL|WEAK)\s+\S+\s+UND\s+(\S+)', text, re.M)}
    return {'ioctl': b'ioctl' in imports, 'system': b'system' in imports,
            'lookup': bool(imports.intersection({b'getaddrinfo', b'getnameinfo', b'gethostbyname', b'gethostbyname2',
                                                 b'gethostbyaddr', b'gethostbyname_r', b'gethostbyname2_r', b'gethostbyaddr_r'}))}
