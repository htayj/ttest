#!/usr/bin/env python3
import argparse
import concurrent.futures
import ctypes
import fcntl
import hashlib
import io
import itertools
import multiprocessing
import os
import pathlib
import re
import shutil
import stat
import subprocess
import sys
import tarfile
import tempfile
import time

from compression import zstd


SCHEMA = 1
LEVEL = 19
MANIFEST = "BUNDLE.lisp"
SUFFIX = ".tar.zst"
MEDIA_SUFFIXES = (".png", ".gif", ".svg", ".mp4", ".webm", ".jpg", ".jpeg", ".txt")
CARD_SUFFIXES = (".card.md", ".card.txt")
LAYOUT_DIRECTORIES = ("media", "bundles")
PLAIN_DIRECTORIES = ("matrix", "keyboard-rosters")
COLLECTIONS = ("pairs", "references")
EVIDENCE_DIRECTORIES = ("aborts", "width")
STAMP = ".materialized"
INDEX = "acquisitions.lisp"
STAMP_BINDINGS = {"schema": SCHEMA, "digest": "layout", "units": ("units", "units-sha256"), "identity": 2}
IDENTITY_FIELDS = ("schema", "layout", "units", "units-sha256", "members", "members-sha256",
                   "media", "media-sha256", "sha256", "index", "sealed-ns")
OWNED = ".materialize-owned"
LOCK = ".materialize.lock"
WORK = ".materialize-tmp"
IGNORE = ".gitignore"
LAYOUT_FILES = (STAMP, OWNED, LOCK, WORK, IGNORE)
DICTIONARY = re.compile(r"dict-([1-9][0-9]*)\Z")
NAME = re.compile(r"[A-Za-z0-9_-][A-Za-z0-9._-]{0,127}\Z")
SHA256 = re.compile(r"[0-9a-f]{64}\Z")
SAMPLE_BYTES = 128 * 1024
IGNORE_TEXT = """/.materialized
/.materialize-owned
/.materialize.lock
/.materialize-tmp/
/*/pairs/*/
/*/references/*/
/*/aborts/
/*/width/
/*/*.lisp.evidence/
/*/*.lisp
!/*/known.lisp
!/*/known-*.lisp
"""


class EvidenceError(Exception):
    pass


class Keyword(str):
    pass


def default_results():
    return pathlib.Path(__file__).resolve().parent.parent / "results"


def sha256_bytes(data):
    return hashlib.sha256(data).hexdigest()


def sha256_file(path):
    with open(path, "rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


class Drift(Exception):
    pass


def file_identity(info):
    if not stat.S_ISREG(info.st_mode):
        raise Drift("not a regular file")
    return info.st_dev, info.st_ino, info.st_size, info.st_mtime_ns, info.st_ctime_ns


def hash_with_identity(path, buffer=None):
    before = file_identity(os.lstat(path))
    with os.fdopen(os.open(path, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK), "rb") as stream:
        opened = file_identity(os.fstat(stream.fileno()))
        if buffer is None:
            digest = hashlib.file_digest(stream, "sha256").hexdigest()
        else:
            buffer.write(stream.read())
            digest = sha256_bytes(buffer.getvalue())
        read = file_identity(os.fstat(stream.fileno()))
    if not before == opened == read == file_identity(os.lstat(path)):
        raise Drift(f"{path} changed while being read")
    return digest, before


class Capture:
    def __init__(self):
        self.files = {}
        self.layout = {}
        self.hashes = {}

    def record(self, relative, identity):
        if self.files.setdefault(relative, identity) != identity:
            raise Drift(f"{relative} changed between reads")

    def merge(self, other):
        for relative, identity in other.files.items():
            self.record(relative, identity)
        self.layout.update(other.layout)
        self.hashes.update(other.hashes)


def verified_bytes(results, relative, capture, *, layout=False):
    path = results / relative
    if capture is None:
        return path.read_bytes()
    buffer = io.BytesIO()
    digest, identity = hash_with_identity(path, buffer)
    capture.hashes[relative] = digest
    if layout:
        capture.layout[relative] = identity
    else:
        capture.record(relative, identity)
    return buffer.getvalue()


def matches_item(results, item, relative, capture):
    path = results / relative
    if capture is None:
        return path.stat().st_size == item["size"] and sha256_file(path) == item["sha256"]
    digest, identity = hash_with_identity(path)
    capture.record(relative, identity)
    return identity[2] == item["size"] and digest == item["sha256"]


def lisp_string(text):
    return '"' + text.replace("\\", "\\\\").replace('"', '\\"') + '"'


TOKEN = re.compile(r'\s+|;[^\n]*|(\()|(\))|"((?:[^"\\]|\\.)*)"|([^\s()";]+)', re.S)


def read_forms(text, where):
    stack = [[]]
    position = 0
    while position < len(text):
        match = TOKEN.match(text, position)
        if not match:
            raise EvidenceError(f"{where}: unreadable data at character {position}")
        position = match.end()
        if match.group(1):
            stack.append([])
        elif match.group(2):
            if len(stack) == 1:
                raise EvidenceError(f"{where}: unbalanced parenthesis")
            item = stack.pop()
            stack[-1].append(item)
        elif match.group(3) is not None:
            stack[-1].append(re.sub(r"\\(.)", r"\1", match.group(3), flags=re.S))
        elif match.group(4):
            atom = match.group(4)
            if re.fullmatch(r"-?[0-9]+", atom):
                stack[-1].append(int(atom))
            elif atom.lower() == "nil":
                stack[-1].append(None)
            elif atom.startswith(":") and len(atom) > 1:
                stack[-1].append(Keyword(atom[1:].lower()))
            else:
                raise EvidenceError(f"{where}: unexpected symbol {atom}")
    if len(stack) != 1:
        raise EvidenceError(f"{where}: unbalanced parenthesis")
    return stack[0]


def plist(items, keys, where):
    if not isinstance(items, list) or len(items) % 2:
        raise EvidenceError(f"{where}: expected a property list")
    result = {}
    for key, value in zip(items[::2], items[1::2]):
        if not isinstance(key, Keyword) or key not in keys or key in result:
            raise EvidenceError(f"{where}: unexpected or repeated key {key}")
        result[key] = value
    if set(result) != set(keys):
        raise EvidenceError(f"{where}: expected keys {', '.join(keys)}")
    return result


def check_name(name, where):
    if not NAME.match(name):
        raise EvidenceError(f"{where}: unsupported file name {name!r}")


def check_relative(relative, where):
    parts = relative.split("/")
    for part in parts:
        check_name(part, where)
    return parts


def media_member_p(relative):
    lowered = relative.lower()
    return lowered.endswith(MEDIA_SUFFIXES) and not lowered.endswith(".card.txt")


def media_path(relative, sha256):
    suffix = pathlib.PurePosixPath(relative).suffix.lower()
    return f"media/{sha256[:2]}/{sha256}{suffix}"


def known_name_p(name):
    return name == "known.lisp" or name.startswith("known-")


def legacy_head_p(name):
    return (name.endswith(".lisp") and len(name) > 5 and not known_name_p(name)
            and not name.endswith(".complete.lisp"))


class Unit:
    def __init__(self, key):
        self.key = key
        self.directory = key.endswith("/")
        self.bundle = (key[:-1] if self.directory else key) + SUFFIX

    def __repr__(self):
        return f"Unit({self.key!r})"

    def owns(self, relative):
        if self.directory:
            return relative.startswith(self.key) and len(relative) > len(self.key)
        return relative == self.key or relative.startswith(self.key + ".evidence/")

    def possible_entries(self):
        return (self.key,) if self.directory else (self.key + ".evidence/", self.key)

    def entries(self, relatives):
        if self.directory:
            return [self.key]
        evidence = self.key + ".evidence/"
        return ([evidence] if any(item.startswith(evidence) for item in relatives) else []) + [self.key]


def unit_key_p(key):
    parts = key.rstrip("/").split("/")
    try:
        check_relative(key.rstrip("/"), "unit")
    except EvidenceError:
        return False
    if key.endswith("/"):
        return ((len(parts) == 3 and parts[1] in COLLECTIONS) or
                (len(parts) == 2 and parts[1] in EVIDENCE_DIRECTORIES)) and parts[0] not in LAYOUT_DIRECTORIES + PLAIN_DIRECTORIES
    return len(parts) == 2 and legacy_head_p(parts[1]) and parts[0] not in LAYOUT_DIRECTORIES + PLAIN_DIRECTORIES


def unit_for_bundle(relative):
    if not relative.endswith(SUFFIX):
        return None
    stem = relative[:-len(SUFFIX)]
    for key in (stem + "/", stem):
        if unit_key_p(key):
            return Unit(key)
    return None


def entries_of(directory):
    try:
        return sorted(os.scandir(directory), key=lambda entry: entry.name)
    except FileNotFoundError:
        return []


class Scan:
    def __init__(self):
        self.units = {}
        self.bundles = {}
        self.plain = []
        self.unknown = []
        self.layout = set()

    def unit(self, key, entry):
        self.units.setdefault(key, []).append(entry)


def walk_files(root, relative, found):
    entries = entries_of(root / relative)
    if not entries:
        found.unknown.append(relative + "/ (empty directory)")
    for entry in entries:
        child = f"{relative}/{entry.name}"
        if entry.is_symlink():
            found.unknown.append(child)
        elif entry.is_dir():
            walk_files(root, child, found)
        elif entry.is_file():
            found.plain.append(child)
        else:
            found.unknown.append(child)


def scan_subject(results, subject, found):
    heads = set()
    evidence = set()
    for entry in entries_of(results / subject):
        name = entry.name
        relative = f"{subject}/{name}"
        if entry.is_symlink() or not NAME.match(name):
            found.unknown.append(relative)
        elif entry.is_dir():
            if name in COLLECTIONS:
                for item in entries_of(entry.path):
                    child = f"{relative}/{item.name}"
                    if item.is_symlink() or not NAME.match(item.name):
                        found.unknown.append(child)
                    elif item.is_dir():
                        found.unit(child + "/", child + "/")
                    elif item.is_file() and item.name.endswith(SUFFIX):
                        found.bundles[child] = pathlib.Path(item.path)
                    else:
                        found.unknown.append(child)
            elif name in EVIDENCE_DIRECTORIES:
                found.unit(relative + "/", relative + "/")
            elif name.endswith(".lisp.evidence") and legacy_head_p(name[:-len(".evidence")]):
                evidence.add(relative[:-len(".evidence")])
            else:
                found.unknown.append(relative + "/")
        elif entry.is_file():
            if name.endswith(SUFFIX):
                found.bundles[relative] = pathlib.Path(entry.path)
            elif (name.endswith(CARD_SUFFIXES)
                  or (name.endswith(".error.txt") and legacy_head_p(name[:-len(".error.txt")]))):
                found.plain.append(relative)
            elif legacy_head_p(name):
                heads.add(relative)
            elif name.endswith(".lisp") and known_name_p(name):
                found.plain.append(relative)
            elif ".lisp." in name or name.endswith(".lisp"):
                found.unknown.append(relative)
            else:
                found.plain.append(relative)
        else:
            found.unknown.append(relative)
    for key in sorted(heads | evidence):
        if key in evidence:
            found.unit(key, key + ".evidence/")
        if key in heads:
            found.unit(key, key)


def scan(results):
    found = Scan()
    if not results.is_dir():
        return found
    for entry in entries_of(results):
        name = entry.name
        if name in LAYOUT_FILES:
            if entry.is_symlink() or not (entry.is_dir() if name == WORK else entry.is_file()):
                found.unknown.append(name)
            else:
                found.layout.add(name)
        elif entry.is_symlink() or name.startswith("."):
            found.unknown.append(name)
        elif entry.is_dir():
            if name in LAYOUT_DIRECTORIES:
                found.layout.add(name)
            elif name in PLAIN_DIRECTORIES:
                walk_files(results, name, found)
            elif NAME.match(name):
                scan_subject(results, name, found)
            else:
                found.unknown.append(name + "/")
        elif entry.is_file():
            found.plain.append(name)
        else:
            found.unknown.append(name)
    found.plain.sort()
    return found


def layout_files(results):
    files = []
    for entry in entries_of(results):
        if entry.name.startswith(".") or entry.is_symlink() or not entry.is_dir():
            continue
        if entry.name == "bundles":
            files += [f"bundles/{item.name}" for item in entries_of(entry.path)
                      if not item.name.startswith(".") and item.is_file(follow_symlinks=False)]
        elif entry.name not in LAYOUT_DIRECTORIES + PLAIN_DIRECTORIES:
            for prefix in ("",) + tuple(f"{collection}/" for collection in COLLECTIONS):
                files += [f"{entry.name}/{prefix}{item.name}" for item in entries_of(pathlib.Path(entry.path) / prefix)
                          if not item.name.startswith(".") and item.name.endswith(SUFFIX)
                          and item.is_file(follow_symlinks=False)]
    return sorted(files)


def layout_digest(results, files=None):
    files = layout_files(results) if files is None else files
    return digest_layout(files, (sha256_file(results / relative) for relative in files))


def digest_layout(files, hashes):
    text = "".join(f"{relative}\t{digest}\n" for relative, digest in zip(files, hashes, strict=True))
    return sha256_bytes(text.encode("utf-8"))


def bundled_p(results):
    return (any(os.path.lexists(results / name) for name in (STAMP, OWNED, LOCK, "media", "bundles"))
            or bool(layout_files(results)))


class Dictionary:
    def __init__(self, name, content):
        self.name = name
        self.content = content
        self.sha256 = sha256_bytes(content)
        try:
            self.zstd = zstd.ZstdDict(content)
        except ValueError as error:
            raise EvidenceError(f"bundles/{name} is not a zstd dictionary: {error}") from None
        if not self.zstd.dict_id:
            raise EvidenceError(f"bundles/{name} has no dictionary id")
        match = DICTIONARY.match(name)
        self.number = int(match.group(1)) if match else 0


def dictionary_names(results):
    for entry in entries_of(results / "bundles"):
        if entry.is_symlink() or not entry.is_file() or not DICTIONARY.match(entry.name):
            raise EvidenceError(f"bundles/{entry.name} is not a dictionary (expected regular files named dict-N)")
        yield entry.name


def load_dictionaries(results, capture=None):
    dictionaries = {}
    for name in dictionary_names(results):
        dictionary = Dictionary(name, verified_bytes(results, f"bundles/{name}", capture, layout=True))
        if dictionary.zstd.dict_id in dictionaries:
            raise EvidenceError(f"bundles/{name} repeats dictionary id {dictionary.zstd.dict_id}")
        dictionaries[dictionary.zstd.dict_id] = dictionary
    return dictionaries


def tree_sha256(unit, files):
    text = f"{SCHEMA}\0{unit}\n" + "".join(
        f"{item['path']}\0{item['size']}\0{item['sha256']}\0{item['media'] or ''}\n" for item in files)
    return sha256_bytes(text.encode("utf-8"))


def render_manifest(unit, dictionary, files):
    rendered = [f"({lisp_string(item['path'])} :size {item['size']} :sha256 {lisp_string(item['sha256'])}"
                f" :media {lisp_string(item['media']) if item['media'] else 'nil'})" for item in files]
    return (f"(:bundle :schema {SCHEMA}\n :unit {lisp_string(unit)}\n"
            f" :dictionary {lisp_string(dictionary) if dictionary else 'nil'}\n"
            f" :tree-sha256 {lisp_string(tree_sha256(unit, files))}\n"
            " :files (" + "\n         ".join(rendered) + "))\n")


def parse_manifest(text, where):
    forms = read_forms(text, where)
    if len(forms) != 1 or not isinstance(forms[0], list) or not forms[0] or forms[0][0] != Keyword("bundle"):
        raise EvidenceError(f"{where}: {MANIFEST} is not one (:bundle ...) form")
    fields = plist(forms[0][1:], ("schema", "unit", "dictionary", "tree-sha256", "files"), where)
    if fields["schema"] != SCHEMA:
        raise EvidenceError(f"{where}: unsupported bundle schema {fields['schema']}")
    unit = fields["unit"]
    if not isinstance(unit, str) or isinstance(unit, Keyword) or not unit_key_p(unit):
        raise EvidenceError(f"{where}: invalid unit {unit!r}")
    unit = Unit(unit)
    dictionary = fields["dictionary"]
    if dictionary is not None and not (isinstance(dictionary, str) and SHA256.match(dictionary)):
        raise EvidenceError(f"{where}: invalid dictionary hash")
    files = []
    if not isinstance(fields["files"], list) or not fields["files"]:
        raise EvidenceError(f"{where}: a bundle lists at least one file")
    for item in fields["files"]:
        if not isinstance(item, list) or not item or not isinstance(item[0], str) or isinstance(item[0], Keyword):
            raise EvidenceError(f"{where}: invalid file record")
        record = plist(item[1:], ("size", "sha256", "media"), where)
        relative = item[0]
        check_relative(relative, where)
        if not unit.owns(relative):
            raise EvidenceError(f"{where}: {relative} is outside unit {unit.key}")
        if not (isinstance(record["size"], int) and record["size"] >= 0 and isinstance(record["sha256"], str)
                and SHA256.match(record["sha256"])):
            raise EvidenceError(f"{where}: invalid size or hash for {relative}")
        expected = media_path(relative, record["sha256"]) if media_member_p(relative) else None
        if record["media"] != expected:
            raise EvidenceError(f"{where}: {relative} has the wrong media store entry")
        if files and files[-1]["path"] >= relative:
            raise EvidenceError(f"{where}: file records are not sorted and unique")
        files.append({"path": relative, "size": record["size"], "sha256": record["sha256"], "media": expected})
    if not unit.directory and unit.key not in (item["path"] for item in files):
        raise EvidenceError(f"{where}: legacy unit {unit.key} does not hold its run file")
    if fields["tree-sha256"] != tree_sha256(unit.key, files):
        raise EvidenceError(f"{where}: tree hash does not match the file records")
    if render_manifest(unit.key, dictionary, files) != text:
        raise EvidenceError(f"{where}: {MANIFEST} is not in canonical form")
    return unit, dictionary, files


def tar_bytes(members):
    buffer = io.BytesIO()
    with tarfile.open(fileobj=buffer, mode="w", format=tarfile.PAX_FORMAT) as archive:
        for name, data in members:
            info = tarfile.TarInfo(name)
            info.size = len(data)
            info.mtime = 0
            info.mode = 0o444
            info.uid = info.gid = 0
            info.uname = info.gname = ""
            info.type = tarfile.REGTYPE
            archive.addfile(info, io.BytesIO(data))
    return buffer.getvalue()


def compress(data, dictionary):
    options = {zstd.CompressionParameter.compression_level: LEVEL, zstd.CompressionParameter.checksum_flag: 1,
               zstd.CompressionParameter.content_size_flag: 1}
    return zstd.compress(data, options=options, zstd_dict=dictionary.zstd if dictionary else None)


class Bundle:
    def __init__(self, relative, unit, dictionary, files, members, text):
        self.relative = relative
        self.unit = unit
        self.dictionary = dictionary
        self.files = files
        self.members = members
        self.text = text

    def entries(self):
        return self.unit.entries([item["path"] for item in self.files])


def decode_bundle(data, where, dictionaries, expected_unit=None):
    try:
        if zstd.get_frame_size(data) != len(data):
            raise EvidenceError(f"{where}: bundle holds more than one zstd frame")
        dictionary_id = zstd.get_frame_info(data).dictionary_id
    except zstd.ZstdError as error:
        raise EvidenceError(f"{where}: not a zstd frame: {error}") from None
    dictionary = None
    if dictionary_id:
        dictionary = dictionaries.get(dictionary_id)
        if dictionary is None:
            raise EvidenceError(f"{where}: needs dictionary id {dictionary_id}, which is not in bundles/")
    try:
        raw = zstd.decompress(data, zstd_dict=dictionary.zstd if dictionary else None)
    except zstd.ZstdError as error:
        raise EvidenceError(f"{where}: cannot decompress: {error}") from None
    try:
        with tarfile.open(fileobj=io.BytesIO(raw), mode="r:") as archive:
            members = []
            for info in archive:
                if not info.isreg():
                    raise EvidenceError(f"{where}: tar member {info.name} is not a regular file")
                members.append((info.name, archive.extractfile(info).read()))
    except tarfile.TarError as error:
        raise EvidenceError(f"{where}: unreadable tar: {error}") from None
    if not members or members[0][0] != MANIFEST:
        raise EvidenceError(f"{where}: first member is not {MANIFEST}")
    try:
        text = members[0][1].decode("utf-8")
    except UnicodeDecodeError:
        raise EvidenceError(f"{where}: {MANIFEST} is not UTF-8") from None
    unit, recorded, files = parse_manifest(text, where)
    if expected_unit is not None and unit.key != expected_unit.key:
        raise EvidenceError(f"{where}: bundle names unit {unit.key}, but its path belongs to {expected_unit.key}")
    if recorded != (dictionary.sha256 if dictionary else None):
        raise EvidenceError(f"{where}: bundle was written with a different dictionary than the one present")
    inline = [item for item in files if not item["media"]]
    if [name for name, _ in members[1:]] != [item["path"] for item in inline]:
        raise EvidenceError(f"{where}: tar members do not match the manifest")
    contents = {}
    for item, (_, data) in zip(inline, members[1:]):
        if len(data) != item["size"] or sha256_bytes(data) != item["sha256"]:
            raise EvidenceError(f"{where}: member {item['path']} does not match its recorded size and hash")
        contents[item["path"]] = data
    if tar_bytes(members) != raw:
        raise EvidenceError(f"{where}: tar stream is not in canonical form")
    return Bundle(None, unit, dictionary, files, contents, text)


def read_bundle(results, relative, dictionaries, capture=None):
    unit = unit_for_bundle(relative)
    if unit is None:
        raise EvidenceError(f"{relative}: not a bundle path")
    path = results / relative
    if not stat.S_ISREG(os.lstat(path).st_mode):
        raise EvidenceError(f"{relative}: not a regular file")
    data = verified_bytes(results, relative, capture, layout=True)
    bundle = decode_bundle(data, relative, dictionaries, unit)
    bundle.relative = relative
    return bundle


def owned_media_path(root, relative):
    path = root / relative
    if (root / "media").is_symlink() or path.parent.is_symlink():
        raise EvidenceError(f"{relative}: symlinked media store directory")
    return path


def media_problem(results, item, capture=None):
    relative = item["media"]
    path = owned_media_path(results, relative)
    try:
        mode = os.lstat(path).st_mode
    except FileNotFoundError:
        return f"media store file {relative} is missing"
    if not stat.S_ISREG(mode):
        return f"media store entry {relative} is not a regular file"
    if not matches_item(results, item, relative, capture):
        return f"media store file {relative} does not match its name"
    return None


class MediaCheck:
    def __init__(self, results, capture=None):
        self.capture = capture
        self.results = results
        self.seen = {}

    def __call__(self, item, probes=None):
        relative = item["media"]
        if relative not in self.seen:
            problem = (media_problem(self.results, item, self.capture) if probes is None
                       else probes[(relative, item["size"])])
            if isinstance(problem, Exception):
                raise problem
            self.seen[relative] = problem
        if self.seen[relative]:
            raise EvidenceError(self.seen[relative])


class Lock:
    def __init__(self, results):
        self.path = results / LOCK
        self.stream = None

    def __enter__(self):
        self.stream = os.fdopen(os.open(self.path, os.O_APPEND | os.O_CREAT | os.O_WRONLY | os.O_NOFOLLOW | os.O_NONBLOCK, 0o644), "a")
        try:
            fcntl.flock(self.stream, fcntl.LOCK_EX | fcntl.LOCK_NB)
        except BlockingIOError:
            self.stream.close()
            raise EvidenceError(f"{self.path} is held by another evidence.py process") from None
        return self

    def __exit__(self, *exception):
        self.stream.close()


def sync_directory(path):
    descriptor = os.open(path, os.O_RDONLY | os.O_DIRECTORY)
    try:
        os.fsync(descriptor)
    finally:
        os.close(descriptor)


def stage_bytes(path, data, work, mode):
    work.mkdir(parents=True, exist_ok=True)
    temporary = work / f"{path.name}.{os.getpid()}.part"
    with open(temporary, "wb") as stream:
        stream.write(data)
        stream.flush()
        os.fsync(stream.fileno())
    os.chmod(temporary, mode)
    return temporary


def write_atomic(path, data, work, mode=0o444):
    temporary = stage_bytes(path, data, work, mode)
    path.parent.mkdir(parents=True, exist_ok=True)
    os.replace(temporary, path)
    sync_directory(path.parent)


def unit_files(results, unit, entries):
    listing = Scan()
    for entry in entries:
        path = results / entry.rstrip("/")
        if entry.endswith("/"):
            walk_files(results, entry.rstrip("/"), listing)
        elif path.is_symlink() or not path.is_file():
            listing.unknown.append(entry)
        else:
            listing.plain.append(entry)
    if listing.unknown:
        raise EvidenceError(f"{unit.key}: cannot bundle {', '.join(listing.unknown)} "
                            "(symlink, special file or empty directory)")
    for relative in listing.plain:
        check_relative(relative, unit.key)
    return sorted(listing.plain)


def encode_unit(results, key, entries, dictionary_source):
    unit = Unit(key)
    dictionary = Dictionary(*dictionary_source) if dictionary_source else None
    files = []
    members = []
    media = []
    for relative in unit_files(results, unit, entries):
        data = (results / relative).read_bytes()
        digest = sha256_bytes(data)
        record = {"path": relative, "size": len(data), "sha256": digest,
                  "media": media_path(relative, digest) if media_member_p(relative) else None}
        files.append(record)
        if record["media"]:
            media.append((record["media"], relative, digest))
        else:
            members.append((relative, data))
    if not unit.directory and unit.key not in (item["path"] for item in files):
        raise EvidenceError(f"{unit.key}: legacy unit has no run file")
    text = render_manifest(unit.key, dictionary.sha256 if dictionary else None, files)
    raw = tar_bytes([(MANIFEST, text.encode("utf-8"))] + members)
    return unit.key, compress(raw, dictionary), text, media


def store_media(destination, source, entries, work):
    for media, relative, digest in entries:
        target = owned_media_path(destination, media)
        if os.path.lexists(target):
            if not stat.S_ISREG(os.lstat(target).st_mode) or sha256_file(target) != digest:
                raise EvidenceError(f"media store file {media} exists with different content")
            continue
        data = (source / relative).read_bytes()
        if sha256_bytes(data) != digest:
            raise EvidenceError(f"{relative} changed while it was being packed")
        write_atomic(target, data, work)


def choose_dictionary(destination, option_dict, no_dict, work):
    if no_dict:
        return None
    dictionaries = load_dictionaries(destination)
    if option_dict:
        path = pathlib.Path(option_dict)
        if not DICTIONARY.match(path.name):
            raise EvidenceError(f"{path}: a dictionary file is named dict-N")
        dictionary = Dictionary(path.name, path.read_bytes())
        target = destination / "bundles" / path.name
        if target.exists():
            if target.read_bytes() != dictionary.content:
                raise EvidenceError(f"bundles/{path.name} already exists with different content")
        else:
            if dictionary.zstd.dict_id in dictionaries:
                raise EvidenceError(f"bundles/ already holds dictionary id {dictionary.zstd.dict_id}")
            write_atomic(target, dictionary.content, work)
        return dictionary
    return max(dictionaries.values(), key=lambda item: item.number, default=None)


def pack_units(source_results, destination, keys_entries, dictionary, jobs, work):
    dictionaries = {dictionary.zstd.dict_id: dictionary} if dictionary else {}
    dictionaries.update(load_dictionaries(destination))
    source = (dictionary.name, dictionary.content) if dictionary else None
    written = kept = 0
    with executor_for(jobs) as executor:
        futures = [executor.submit(encode_unit, source_results, key, entries, source) for key, entries in keys_entries]
        for future in futures:
            key, data, text, media = future.result()
            unit = Unit(key)
            target = destination / unit.bundle
            store_media(destination, source_results, media, work)
            if os.path.lexists(target):
                existing = read_bundle(destination, unit.bundle, dictionaries)
                if existing.text != text:
                    raise EvidenceError(f"{unit.bundle} already exists with different content; bundles are immutable")
                kept += 1
            else:
                write_atomic(target, data, work)
                written += 1
    return written, kept


def executor_for(jobs, **options):
    if jobs == 1:
        return _Serial()
    return concurrent.futures.ProcessPoolExecutor(max_workers=jobs, mp_context=multiprocessing.get_context("fork"),
                                                   **options)


class _Serial:
    def __enter__(self):
        return self

    def __exit__(self, *exception):
        return False

    def submit(self, function, *arguments):
        future = concurrent.futures.Future()
        try:
            future.set_result(function(*arguments))
        except BaseException as error:
            future.set_exception(error)
        return future


def resolve_units(results, found, names):
    keys = []
    for name in names:
        path = pathlib.Path(name)
        path = path if path.is_absolute() else pathlib.Path.cwd() / path
        try:
            relative = path.resolve().relative_to(results.resolve()).as_posix()
        except ValueError:
            raise EvidenceError(f"{name} is not inside {results}") from None
        for key in (relative.rstrip("/") + "/", relative.rstrip("/")):
            if key in found.units:
                keys.append(key)
                break
        else:
            raise EvidenceError(f"{name} is not an acquisition unit (pairs/ID, references/ID, aborts, width or a legacy run file)")
    return sorted(set(keys))


def refuse_unknown(found):
    if found.unknown:
        raise EvidenceError("unrecognised paths under results/: " + ", ".join(found.unknown[:20]) +
                            (f" and {len(found.unknown) - 20} more" if len(found.unknown) > 20 else ""))


def command_pack(arguments):
    results = arguments.results
    found = scan(results)
    refuse_unknown(found)
    if arguments.out:
        if not arguments.all or arguments.units:
            raise EvidenceError("pack --out packs a whole plain tree; give --all and no units")
        return pack_copy(results, found, arguments)
    if arguments.all == bool(arguments.units):
        raise EvidenceError("give --all or one or more units")
    keys = sorted(found.units) if arguments.all else resolve_units(results, found, arguments.units)
    work = results / WORK
    with Lock(results):
        dictionary = choose_dictionary(results, arguments.dict, arguments.no_dict, work)
        written, kept = pack_units(results, results, [(key, found.units[key]) for key in keys],
                                   dictionary, arguments.jobs, work)
        ignore = results / IGNORE
        if not ignore.exists():
            write_atomic(ignore, IGNORE_TEXT.encode(), work, 0o644)
        shutil.rmtree(work, ignore_errors=True)
    print(f"pack: {written} bundle(s) written, {kept} already present"
          f"{', dictionary ' + dictionary.name if dictionary else ', no dictionary'}; run materialize before reading results")
    return 0


def copy_plain(source, destination, relatives):
    for relative in relatives:
        target = destination / relative
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes((source / relative).read_bytes())
        os.chmod(target, 0o644)


def staging_for(target):
    if os.path.lexists(target):
        raise EvidenceError(f"{target} already exists")
    target.parent.mkdir(parents=True, exist_ok=True)
    return pathlib.Path(tempfile.mkdtemp(prefix=f".{target.name}.partial-", dir=target.parent))


def pack_copy(results, found, arguments):
    if bundled_p(results):
        raise EvidenceError("pack --out reads a plain results tree; this one already holds bundles")
    out = pathlib.Path(arguments.out).absolute()
    staging = staging_for(out)
    work = staging / WORK
    copy_plain(results, staging, found.plain)
    dictionary = choose_dictionary(staging, arguments.dict, arguments.no_dict, work)
    written, _ = pack_units(results, staging, sorted(found.units.items()), dictionary, arguments.jobs, work)
    write_atomic(staging / IGNORE, IGNORE_TEXT.encode(), work, 0o644)
    shutil.rmtree(work)
    os.rename(staging, out)
    print(f"pack: {written} bundle(s), {len(found.plain)} plain file(s) written to {out}")
    return 0


def command_train(arguments):
    results = arguments.results
    out = pathlib.Path(arguments.out)
    if not DICTIONARY.match(out.name):
        raise EvidenceError("a dictionary file is named dict-N")
    if os.path.lexists(out):
        raise EvidenceError(f"{out} already exists; dictionaries are never replaced")
    found = scan(results)
    refuse_unknown(found)
    if arguments.all == bool(arguments.units):
        raise EvidenceError("give --all or one or more units")
    keys = sorted(found.units) if arguments.all else resolve_units(results, found, arguments.units)
    chunks = []
    for key in keys:
        for relative in unit_files(results, Unit(key), found.units[key]):
            if not media_member_p(relative):
                size = (results / relative).stat().st_size
                chunks += [(relative, start, min(SAMPLE_BYTES, size - start)) for start in range(0, size, SAMPLE_BYTES)]
    total = sum(length for _, _, length in chunks)
    stride = max(1, -(-total // arguments.sample_bytes))
    chosen = []
    for relative, start, length in chunks[::stride]:
        with open(results / relative, "rb") as stream:
            stream.seek(start)
            chosen.append(stream.read(length))
    samples = chunks
    try:
        dictionary = zstd.train_dict(chosen, arguments.size)
    except zstd.ZstdError as error:
        raise EvidenceError(f"cannot train a dictionary from {len(chosen)} samples: {error}") from None
    out.parent.mkdir(parents=True, exist_ok=True)
    write_atomic(out, dictionary.dict_content, out.parent / f".{out.name}.work")
    shutil.rmtree(out.parent / f".{out.name}.work")
    print(f"train: {out} ({len(dictionary.dict_content)} bytes, id {dictionary.dict_id}) from "
          f"{len(chosen)} of {len(samples)} samples in {len(keys)} unit(s)")
    return 0


def reread(results, bundle, dictionaries):
    fresh = read_bundle(results, bundle.relative, dictionaries)
    if fresh.text != bundle.text:
        raise EvidenceError(f"{bundle.relative} changed while it was being materialized")
    return fresh


def init_bundle_reader(results, dictionaries):
    global _bundle_results, _bundle_dictionaries
    _bundle_results, _bundle_dictionaries = results, dictionaries


def probe_bundle(relative, capturing):
    capture = Capture() if capturing else None
    bundle = read_bundle(_bundle_results, relative, _bundle_dictionaries, capture)
    dictionary_id = bundle.dictionary.zstd.dict_id if bundle.dictionary else None
    bundle.dictionary = bundle.members = None
    probes = {}
    for item in bundle.files:
        key = (item["media"], item["size"])
        if key[0] and key not in probes:
            try:
                probes[key] = media_problem(_bundle_results, item, capture)
            except (EvidenceError, OSError) as error:
                probes[key] = error
    return bundle, dictionary_id, probes, capture


def read_all_bundles(results, found, jobs=1, capture=None):
    dictionaries = load_dictionaries(results, capture)
    media = MediaCheck(results, capture)
    bundles = []
    errors = []
    paths = sorted(found.bundles)
    jobs = min(jobs, len(paths)) if paths else 1
    with executor_for(jobs, initializer=init_bundle_reader, initargs=(results, dictionaries)) as executor:
        futures = [executor.submit(probe_bundle, relative, capture is not None) for relative in paths] if jobs > 1 else ()
        for i, relative in enumerate(paths):
            try:
                if jobs > 1:
                    bundle, dictionary_id, probes, captured = futures[i].result()
                    if captured is not None:
                        capture.merge(captured)
                    bundle.dictionary = dictionaries.get(dictionary_id)
                else:
                    bundle = read_bundle(results, relative, dictionaries, capture)
                    probes = None
                for item in bundle.files:
                    if item["media"]:
                        media(item, probes)
                bundle.members = None
                bundles.append(bundle)
            except EvidenceError as error:
                errors.append(str(error))
    return dictionaries, bundles, errors


def existing_files(results, entries):
    files = set()
    problems = []
    for entry in entries:
        path = results / entry.rstrip("/")
        if not os.path.lexists(path):
            continue
        if entry.endswith("/"):
            listing = Scan()
            walk_files(results, entry.rstrip("/"), listing)
            problems += listing.unknown
            files.update(listing.plain)
        elif path.is_symlink() or not path.is_file():
            problems.append(entry)
        else:
            files.add(entry)
    return files, problems


def unit_state(results, unit, members, capture=None):
    entries = unit.possible_entries()
    if not any(os.path.lexists(results / entry.rstrip("/")) for entry in entries):
        return "absent", []
    files, problems = existing_files(results, entries)
    expected = {item["path"]: item for item in members}
    problems += sorted(files - expected.keys())
    problems += [f"{relative} (missing)" for relative in sorted(expected.keys() - files)]
    for relative in sorted(files & expected.keys()):
        if not matches_item(results, expected[relative], relative, capture):
            problems.append(f"{relative} (changed)")
    return ("match" if not problems else "differs"), problems


def probe_unit(results, unit, members, capturing):
    capture = Capture() if capturing else None
    return unit_state(results, unit, members, capture), capture


def unit_states(results, bundles, jobs, capture=None):
    if jobs == 1 or len(bundles) <= 1:
        for bundle in bundles:
            yield unit_state(results, bundle.unit, bundle.files, capture)
    else:
        with executor_for(min(jobs, len(bundles))) as executor:
            states = executor.map(probe_unit, itertools.repeat(results), (bundle.unit for bundle in bundles),
                                  (bundle.files for bundle in bundles), itertools.repeat(capture is not None))
            for state, captured in states:
                if captured is not None:
                    capture.merge(captured)
                yield state


def remove_entries(results, entries):
    for entry in entries:
        path = results / entry.rstrip("/")
        if path.is_dir() and not path.is_symlink():
            shutil.rmtree(path)
        elif os.path.lexists(path):
            path.unlink()


def write_unit(results, bundle, work, media_root, link):
    staging = work / f"unit.{os.getpid()}"
    if os.path.lexists(staging):
        shutil.rmtree(staging)
    for item in bundle.files:
        target = staging / item["path"]
        target.parent.mkdir(parents=True, exist_ok=True)
        if item["media"]:
            source = owned_media_path(media_root, item["media"])
            try:
                if not link:
                    raise OSError
                os.link(source, target)
            except OSError:
                target.write_bytes(source.read_bytes())
        else:
            target.write_bytes(bundle.members[item["path"]])
        os.chmod(target, 0o444 if link else 0o644)
    for entry in bundle.entries():
        final = results / entry.rstrip("/")
        final.parent.mkdir(parents=True, exist_ok=True)
        os.rename(staging / entry.rstrip("/"), final)
    shutil.rmtree(staging)


def read_owned(results):
    path = results / OWNED
    return set(path.read_text(encoding="utf-8").split()) if path.exists() else set()


def write_owned(results, keys, work):
    write_atomic(results / OWNED, "".join(f"{key}\n" for key in sorted(keys)).encode(), work, 0o644)


def append_owned(results, key):
    with open(results / OWNED, "a", encoding="utf-8") as stream:
        stream.write(key + "\n")
        stream.flush()
        os.fsync(stream.fileno())


def read_stamp(results, *, identity=True):
    path = results / STAMP
    if not path.exists():
        return None
    try:
        text = path.read_text(encoding="utf-8")
        forms = read_forms(text, STAMP)
        if len(forms) != 1 or not isinstance(forms[0], list) or forms[0][:1] != [Keyword("materialized")]:
            return None
        fields = plist(forms[0][1:], ("schema", "digest", "units"), STAMP)
        if (fields["schema"] != SCHEMA or not isinstance(fields["digest"], str) or not isinstance(fields["units"], list)
                or not all(isinstance(entry, str) and not isinstance(entry, Keyword) for entry in fields["units"])):
            return None
    except (EvidenceError, ValueError):
        return None
    if identity:
        _, marker, extra = text.rpartition("\n; :identity ")
        if marker:
            try:
                values = read_forms(extra, STAMP)
                if len(values) == 1:
                    fields["identity"] = plist(values[0], IDENTITY_FIELDS, STAMP)
            except (EvidenceError, ValueError):
                pass
    return fields


def render_stamp(digest, entries, identity=None):
    text = (f"(:materialized :schema {SCHEMA}\n :digest {lisp_string(digest)}\n :units ("
            + "\n         ".join(lisp_string(entry) for entry in entries) + "))\n")
    if identity is not None:
        # Old checkouts require exactly three plist keys and skip Lisp comments.
        fields = (f":{key} {lisp_string(value) if isinstance(value, str) else value}"
                  for key, value in identity.items())
        text += "; :identity (" + " ".join(fields) + ")\n"
    return text


def stamped_keys(stamp):
    keys = set()
    for entry in stamp["units"] if stamp else []:
        key = entry[:-len(".evidence/")] if entry.endswith(".lisp.evidence/") else entry
        if unit_key_p(key):
            keys.add(key)
    return keys


def unpacked_acquisition_message(key):
    message = (f"{key} is on disk but has no bundle; move it out of results/ (scratch runs belong outside), "
               "or store it on purpose with python3 -IB scripts/evidence.py pack UNIT")
    if key.split("/")[1] in COLLECTIONS:
        message += " and add its acquisition index entry to results/acquisitions.lisp before materializing"
    return message


def lines_digest(lines):
    return sha256_bytes("".join(f"{line}\n" for line in lines).encode())


def identities_digest(files):
    return lines_digest(f"{name}\t{dev}\t{ino}\t{size}\t{mtime}\t{ctime}"
                        for name, (dev, ino, size, mtime, ctime) in sorted(files.items()))


def too_recent(files, sealed):
    return next((name for name, info in files.items() if max(info[-2:]) >= sealed - 1_000_000_000), None)


def media_listing(results):
    listing = Scan()
    root = results / "media"
    if root.is_dir() and not root.is_symlink():
        walk_files(results, "media", listing)
    return listing


def stray_messages(found, expected, reader):
    errors, warnings = [], []
    for key in sorted(found.units.keys() - expected):
        message = unpacked_acquisition_message(key)
        if reader and key.split("/")[1] in COLLECTIONS:
            warnings.append(f"warning: {message}")
        else:
            errors.append(message)
    return errors, warnings


def fast_verdict(results, stamp, jobs=1, *, found=None, warnings=None, confirm=None):
    step = "F1"
    try:
        if not stamp or stamp.keys() != STAMP_BINDINGS.keys() or stamp["schema"] != STAMP_BINDINGS["schema"]:
            return step
        identity = stamp["identity"]
        if identity["schema"] != STAMP_BINDINGS["identity"]:
            return step
        step = "F2"
        if found is None:
            found = scan(results)
        if found.unknown:
            return step
        step = "F3"
        entries = stamp["units"]
        count, digest = STAMP_BINDINGS["units"]
        if (stamp["digest"] != identity[STAMP_BINDINGS["digest"]] or len(entries) != identity[count]
                or lines_digest(entries) != identity[digest] or entries != sorted(set(entries))):
            return step
        units = {}
        for relative in found.bundles:
            unit = unit_for_bundle(relative)
            if unit is None or unit.key in units:
                return step
            units[unit.key] = unit
        stamped = set(entries)
        if (units.keys() != stamped_keys(stamp)
                or not stamped.issubset(entry for unit in units.values() for entry in unit.possible_entries())):
            return step
        step = "F4"
        for key, unit in units.items():
            possible = unit.possible_entries()
            if any(os.path.lexists(results / entry.rstrip("/")) != (entry in stamped) for entry in possible):
                return step
            if sorted(found.units.get(key, ())) != sorted(entry for entry in possible if entry in stamped):
                return step
        step = "F5"
        errors, notices = stray_messages(found, units.keys(), True)
        if errors:
            return step
        step = "F6"
        members = []
        for unit in units.values():
            files, problems = existing_files(results, unit.possible_entries())
            if problems:
                return step
            members.extend(files)
        if len(members) != identity["members"] or lines_digest(sorted(members)) != identity["members-sha256"]:
            return step
        step = "F7"
        media = media_listing(results)
        if (media.unknown or len(media.plain) != identity["media"]
                or lines_digest(sorted(media.plain)) != identity["media-sha256"]):
            return step
        step = "F8"
        layout = sorted([*found.bundles, *(f"bundles/{name}" for name in dictionary_names(results))])
        if layout != layout_files(results):
            return step
        step = "F9"
        prefix = os.fspath(results) + os.sep
        files = {name: file_identity(os.lstat(prefix + name)) for name in (*members, *media.plain, INDEX, IGNORE)}
        if too_recent(files, identity["sealed-ns"]) or identities_digest(files) != identity["sha256"]:
            return step
        step = "F10"
        if sha256_file(results / INDEX) != identity["index"] or (results / IGNORE).read_bytes() != IGNORE_TEXT.encode():
            return step
        step = "F11"
        if jobs == 1 or len(layout) < 2:
            actual = layout_digest(results, layout)
        else:
            with executor_for(min(jobs, len(layout))) as executor:
                hashes = executor.map(sha256_file, (results / name for name in layout), chunksize=32)
                actual = digest_layout(layout, hashes)
        if actual != identity["layout"]:
            return step
        if confirm is not None and confirm != {name: file_identity(os.lstat(results / name)) for name in layout}:
            return step
        if warnings is not None:
            warnings.extend(notices)
        return None
    except (OSError, EvidenceError, Drift, KeyError, TypeError, ValueError):
        return step


def bundle_entries(bundles):
    return sorted(entry for bundle in bundles for entry in bundle.entries())


def make_identity(capture, bundles, referenced, sealed):
    entries = bundle_entries(bundles)
    members = sorted(item["path"] for bundle in bundles for item in bundle.files)
    media = sorted(referenced)
    if capture.files.keys() != set(members) | referenced | {INDEX, IGNORE}:
        raise Drift("covered file set changed")
    return {"schema": STAMP_BINDINGS["identity"], "layout": capture.digest,
            "units": len(entries), "units-sha256": lines_digest(entries),
            "members": len(members), "members-sha256": lines_digest(members),
            "media": len(media), "media-sha256": lines_digest(media),
            "sha256": identities_digest(capture.files), "index": capture.hashes[INDEX], "sealed-ns": sealed}


def seal(results, work, jobs, *, existing=None, owned=None, entries=None):
    path = results / STAMP
    if existing is None:
        time.sleep(1.5)
    elif not (results / OWNED).is_file():
        return None
    verified = False
    for _ in range(2):
        sealed = time.time_ns()
        found = scan(results)
        try:
            errors, _, bundles, referenced, capture = verify_tree(results, found, existing, jobs, capture=True)
            if existing is not None and not verified:
                if (not capture.reusable or owned != {bundle.unit.key for bundle in bundles}
                        or found.units.keys() - owned):
                    return None
                entries = existing["units"]
            verified = True
            if errors:
                reason = errors[0]
                break
            if entries != bundle_entries(bundles):
                raise Drift("bundle entries changed")
            recent = too_recent(capture.files, sealed) or too_recent(capture.layout, sealed)
            if recent:
                reason = f"{recent} has a recent or future timestamp"
                break
            identity = make_identity(capture, bundles, referenced, sealed)
            previous = existing and existing.get("identity")
            unchanged = previous and previous == {**identity, "sealed-ns": previous["sealed-ns"]}
            candidate = dict(schema=SCHEMA, digest=capture.digest, units=entries,
                             identity=previous if unchanged else identity)
            temporary = None
            if not unchanged:
                data = render_stamp(capture.digest, entries, identity).encode()
                temporary = stage_bytes(path, data, work, 0o644)
            try:
                failure = fast_verdict(results, candidate, jobs, confirm=capture.layout)
                if failure:
                    raise Drift(f"confirmation failed at {failure}")
                if temporary:
                    os.replace(temporary, path)
                    sync_directory(results)
                return len(bundles)
            finally:
                if temporary:
                    temporary.unlink(missing_ok=True)
        except (Drift, EvidenceError, OSError, UnicodeDecodeError) as error:
            reason = str(error)
    if existing is not None and not verified:
        return None
    digest = existing["digest"] if existing else layout_digest(results)
    if not existing or "identity" in existing:
        write_atomic(path, render_stamp(digest, entries).encode(), work, 0o644)
    print(f"materialize: identity not recorded: {reason}", file=sys.stderr)
    return len(owned) if existing else None


def materialize(results, jobs=1):
    if not bundled_p(results):
        print("materialize: plain layout; nothing to materialize")
        return 0
    work = results / WORK
    with Lock(results):
        found = scan(results)
        refuse_unknown(found)
        shutil.rmtree(work, ignore_errors=True)
        stamp = read_stamp(results)
        owned = read_owned(results)
        # Reusing a seal requires exactly one bundle for each owned unit.
        # After an import, avoid decoding the entire archive just to find
        # that the sets differ. The rebuild below verifies every bundle.
        if stamp and len(owned) == len(found.bundles):
            unchanged = seal(results, work, jobs, existing=stamp, owned=owned)
            if unchanged is not None:
                shutil.rmtree(work, ignore_errors=True)
                print(f"materialize: {unchanged} bundle(s), 0 written, {unchanged} already in place")
                return 0
        ours = stamped_keys(stamp) | owned
        if (results / STAMP).exists():
            write_owned(results, ours, work)
            (results / STAMP).unlink()
            sync_directory(results)
        dictionaries, bundles, errors = read_all_bundles(results, found, jobs)
        if errors:
            raise EvidenceError("refusing to materialize:\n  " + "\n  ".join(errors))
        expected = {bundle.unit.key: bundle for bundle in bundles}
        errors += index_errors(results, expected)
        strays = sorted(key for key in found.units if key not in expected and key not in ours)
        if strays:
            raise EvidenceError("refusing to materialize: acquisitions on disk without a bundle:\n  "
                                + "\n  ".join(unpacked_acquisition_message(key) for key in strays))
        plan = []
        ordered = [expected[key] for key in sorted(expected)]
        for bundle, (state, problems) in zip(ordered, unit_states(results, ordered, jobs)):
            key = bundle.unit.key
            if state == "differs" and key not in ours:
                errors.append(f"{key} differs from its bundle and was not written by materialize: "
                              + ", ".join(problems[:5]))
            plan.append((state, bundle))
        if errors:
            raise EvidenceError("refusing to materialize:\n  " + "\n  ".join(errors))
        for key in sorted(ours - set(expected)):
            if unit_key_p(key):
                remove_entries(results, Unit(key).possible_entries())
        written = 0
        for state, bundle in plan:
            if state == "match":
                continue
            append_owned(results, bundle.unit.key)
            remove_entries(results, bundle.unit.possible_entries())
            write_unit(results, reread(results, bundle, dictionaries), work, results, True)
            written += 1
        shutil.rmtree(work, ignore_errors=True)
        entries = bundle_entries(bundles)
        os.sync()
        write_owned(results, expected, work)
        seal(results, work, jobs, entries=entries)
        shutil.rmtree(work, ignore_errors=True)
    print(f"materialize: {len(bundles)} bundle(s), {written} written, {len(bundles) - written} already in place")
    return 0


def command_materialize(arguments):
    return materialize(arguments.results, arguments.jobs)


def parse_index(results, capture=None):
    path = results / INDEX
    if not path.is_file() or path.is_symlink():
        raise EvidenceError("bundled results require a regular acquisitions.lisp index")
    entries = {}
    text = (path.read_text(encoding="utf-8") if capture is None else
            io.TextIOWrapper(io.BytesIO(verified_bytes(results, INDEX, capture)), encoding="utf-8").read())
    for form in read_forms(text, INDEX):
        if not isinstance(form, list) or not form or not isinstance(form[0], str) or isinstance(form[0], Keyword):
            raise EvidenceError("acquisitions.lisp: unexpected entry")
        parts = form[0].split("/")
        if len(parts) != 4 or parts[1] not in COLLECTIONS:
            raise EvidenceError(f"acquisitions.lisp: unexpected path {form[0]}")
        key = "/".join(parts[:3]) + "/"
        if key in entries:
            raise EvidenceError(f"acquisitions.lisp: repeated acquisition {key}")
        entries[key] = form[0]
    return entries


def index_errors(results, expected, capture=None):
    index = parse_index(results, capture)
    collections = {key for key in expected if key.split("/")[1] in COLLECTIONS}
    errors = [f"indexed acquisition {key} has no bundle" for key in sorted(index.keys() - collections)]
    errors += [f"bundle {expected[key].relative} has no acquisition index entry" for key in sorted(collections - index.keys())]
    for key in sorted(collections & index.keys()):
        if not any(item["path"] == index[key] for item in expected[key].files):
            errors.append(f"indexed file {index[key]} is missing from its bundle")
    return errors


def tracked_files(results):
    try:
        top = subprocess.run(["git", "-C", str(results), "rev-parse", "--show-toplevel"], check=True,
                             stdout=subprocess.PIPE, stderr=subprocess.DEVNULL).stdout.decode().strip()
        listing = subprocess.run(["git", "-C", str(results), "ls-files", "-z", "--full-name", "--", "."], check=True,
                                 stdout=subprocess.PIPE).stdout
    except (OSError, subprocess.CalledProcessError):
        raise EvidenceError("--git needs results/ inside a git work tree") from None
    prefix = pathlib.Path(results).resolve().relative_to(pathlib.Path(top).resolve()).as_posix()
    prefix = "" if prefix == "." else prefix + "/"
    return {item.decode()[len(prefix):] for item in listing.split(b"\0") if item}


def scan_errors(results, found, snapshot):
    errors = [f"unrecognised path {item}" for item in found.unknown]
    if snapshot:
        errors += [f"{name} does not belong in a source snapshot" for name in sorted(found.layout & {STAMP, OWNED, LOCK, WORK})]
        if found.units and not (results / INDEX).is_file():
            errors.append("results snapshot lacks acquisitions.lisp")
    return errors


def verify_tree(results, found, stamp, jobs, capture=False, *, reader=True, materialized=True,
                snapshot=False, dictionaries=None):
    identities = Capture() if capture else None
    errors = scan_errors(results, found, snapshot)
    bundles = []
    try:
        loaded, bundles, bundle_errors = read_all_bundles(results, found, jobs, identities)
        if dictionaries is not None:
            dictionaries.update(loaded)
        errors += bundle_errors
    except EvidenceError as error:
        errors.append(str(error))
    expected = {bundle.unit.key: bundle for bundle in bundles}
    referenced = {item["media"] for bundle in bundles for item in bundle.files if item["media"]}
    reusable = not errors
    listing = media_listing(results)
    errors += [f"unrecognised media store entry {item}" for item in listing.unknown]
    errors += [f"media store file {item} is not used by any bundle" for item in listing.plain if item not in referenced]
    if not (results / IGNORE).is_file() or verified_bytes(results, IGNORE, identities) != IGNORE_TEXT.encode():
        errors.append(f"results/{IGNORE} is missing or differs from the bundled layout's ignore rules")
    before_index = len(errors)
    errors += index_errors(results, expected, identities)
    if (results / STAMP).exists() and stamp is None:
        errors.append(f"results/{STAMP} is unreadable")
    strays, warnings = stray_messages(found, expected.keys(), reader)
    errors += strays
    if (stamp is None and not capture) or snapshot:
        partial = sorted(set(found.units) & set(expected))
        errors += [f"{key} is on disk, but results/ is not materialized (interrupted materialize?)" for key in partial]
        if materialized:
            errors.append("results/ is not materialized")
    else:
        if capture:
            files = layout_files(results)
            if identities.layout.keys() != set(files):
                errors.append("layout does not match the decoded bundles and dictionaries")
                identities.digest = None
            else:
                identities.digest = digest_layout(files, map(identities.hashes.__getitem__, files))
        if stamp is not None:
            if stamp["digest"] != (identities.digest if capture else layout_digest(results)):
                errors.append(f"results/{STAMP} does not match the bundles and dictionaries present")
            if stamp["units"] != bundle_entries(bundles):
                errors.append(f"results/{STAMP} does not list the units of the bundles present")
        ordered = [expected[key] for key in sorted(expected)]
        for bundle, (state, problems) in zip(ordered, unit_states(results, ordered, jobs, identities)):
            key = bundle.unit.key
            if state != "match":
                errors.append(f"{key} is {'not materialized' if state == 'absent' else 'not as bundled'}"
                              + (": " + ", ".join(problems[:5]) if problems else ""))
    if capture:
        identities.reusable = reusable and len(errors) == before_index
    return errors, warnings, bundles, referenced, identities


def command_check(arguments):
    results = arguments.results
    found = scan(results)
    if not bundled_p(results):
        errors = scan_errors(results, found, arguments.snapshot)
        if arguments.materialized:
            errors.append("--materialized given, but results/ is in the plain layout")
        return report(errors, f"check: plain layout, {len(found.units)} acquisition unit(s), nothing bundled")
    fast = (arguments.materialized and arguments.reader and not arguments.git and not arguments.snapshot
            and os.getenv("TTEST_EVIDENCE_FULL") != "1")
    stamp = read_stamp(results, identity=fast)
    warnings = []
    if fast and fast_verdict(results, stamp, arguments.jobs, found=found, warnings=warnings) is None:
        for warning in warnings:
            print(warning, file=sys.stderr)
        return report([], f"check: bundled layout, {len(found.bundles)} bundle(s), "
                      f"{stamp['identity']['media']} media file(s), materialized")
    dictionaries = {}
    errors, warnings, bundles, referenced, _ = verify_tree(
        results, found, stamp, arguments.jobs, reader=arguments.reader, materialized=arguments.materialized,
        snapshot=arguments.snapshot, dictionaries=dictionaries)
    for warning in warnings:
        print(warning, file=sys.stderr)
    if arguments.git:
        tracked = tracked_files(results)
        errors += [f"{relative} is a plain acquisition file tracked by git"
                   for relative in sorted(tracked) if unit_keys_for(relative)]
        required = set(found.bundles) | {f"bundles/{item.name}" for item in dictionaries.values()} | referenced | {IGNORE}
        errors += [f"{relative} is not tracked by git" for relative in sorted(required - tracked)]
    return report(errors, f"check: bundled layout, {len(bundles)} bundle(s), {len(referenced)} media file(s)"
                  f"{', materialized' if stamp else ', not materialized'}")


def unit_keys_for(relative):
    parts = relative.split("/")
    keys = []
    if len(parts) >= 4 and parts[1] in COLLECTIONS:
        keys.append("/".join(parts[:3]) + "/")
    if len(parts) >= 3 and parts[1] in EVIDENCE_DIRECTORIES:
        keys.append("/".join(parts[:2]) + "/")
    if len(parts) == 2 and legacy_head_p(parts[1]):
        keys.append(relative)
    if len(parts) >= 3 and parts[1].endswith(".lisp.evidence"):
        keys.append(f"{parts[0]}/{parts[1][:-len('.evidence')]}")
    return [key for key in keys if unit_key_p(key)]


def report(errors, summary):
    for error in errors:
        print(f"check: {error}", file=sys.stderr)
    print(summary + (f"; {len(errors)} problem(s)" if errors else "; ok"))
    return 1 if errors else 0


def command_show(arguments):
    results = arguments.results
    path = pathlib.Path(arguments.bundle)
    dictionaries = load_dictionaries(results)
    try:
        relative = path.resolve().relative_to(results.resolve()).as_posix()
    except ValueError:
        relative = None
    unit = unit_for_bundle(relative) if relative else None
    bundle = decode_bundle(path.read_bytes(), str(path), dictionaries, unit)
    output = sys.stdout.buffer
    if arguments.media_paths:
        media = MediaCheck(results)
        for item in bundle.files:
            if item["media"]:
                media(item)
        for relative in sorted(media.seen):
            print(relative)
        return 0
    if arguments.member is None:
        output.write(bundle.text.encode("utf-8"))
        return 0
    item = next((item for item in bundle.files if item["path"] == arguments.member), None)
    if item is None:
        raise EvidenceError(f"{arguments.member} is not in {path}")
    if item["media"]:
        MediaCheck(results)(item)
        output.write((results / item["media"]).read_bytes())
    else:
        output.write(bundle.members[item["path"]])
    return 0


def command_layout(arguments):
    print("bundled" if bundled_p(arguments.results) else "plain")
    return 0


def command_unpack(arguments):
    results = arguments.results
    if bool(arguments.to) == arguments.in_place:
        raise EvidenceError("give --to DIRECTORY or --in-place")
    if arguments.track and not arguments.in_place:
        raise EvidenceError("--track needs --in-place")
    if arguments.to:
        return unpack_copy(results, pathlib.Path(arguments.to).absolute())
    return unpack_in_place(results, arguments.track)


def unpack_copy(results, out):
    found = scan(results)
    refuse_unknown(found)
    staging = staging_for(out)
    if not bundled_p(results):
        copy_plain(results, staging, found.plain + [relative for key, entries in sorted(found.units.items())
                                                    for relative in unit_files(results, Unit(key), entries)])
        os.rename(staging, out)
        print(f"unpack: plain layout copied to {out}")
        return 0
    dictionaries, bundles, errors = read_all_bundles(results, found)
    errors += index_errors(results, {bundle.unit.key: bundle for bundle in bundles})
    errors += [f"{key} is on disk but has no bundle" for key in sorted(set(found.units) - {b.unit.key for b in bundles})]
    if errors:
        shutil.rmtree(staging)
        raise EvidenceError("refusing to unpack:\n  " + "\n  ".join(errors))
    copy_plain(results, staging, found.plain)
    work = staging / WORK
    for bundle in bundles:
        write_unit(staging, reread(results, bundle, dictionaries), work, results, False)
    shutil.rmtree(work, ignore_errors=True)
    os.rename(staging, out)
    print(f"unpack: {len(bundles)} bundle(s) and {len(found.plain)} plain file(s) written to {out}")
    return 0


def exchange_directories(left, right):
    libc = ctypes.CDLL(None, use_errno=True)
    if sys.platform.startswith("linux") and hasattr(libc, "renameat2"):
        status = libc.renameat2(-100, os.fsencode(left), -100, os.fsencode(right), 2)
    elif sys.platform == "darwin" and hasattr(libc, "renamex_np"):
        status = libc.renamex_np(os.fsencode(left), os.fsencode(right), 2)
    else:
        raise EvidenceError("unpack --in-place needs atomic directory exchange; use unpack --to instead")
    if status != 0:
        raise OSError(ctypes.get_errno(), os.strerror(ctypes.get_errno()))


def unpack_in_place(results, track):
    if not bundled_p(results):
        print("unpack: already in the plain layout")
        return 0
    with Lock(results), tempfile.TemporaryDirectory(dir=results.parent, prefix=".unpack-") as work:
        if command_check(argparse.Namespace(results=results, reader=False, materialized=False, git=False,
                                            snapshot=False, jobs=1)):
            raise EvidenceError("refusing to replace an inconsistent results tree")
        found = scan(results)
        plain = pathlib.Path(work) / "plain"
        unpack_copy(results, plain)
        removed = sorted(found.bundles) + [name for name in ("media", "bundles", IGNORE) if (results / name).exists()]
        if track:
            units = scan(plain).units
            paths = [path for key, entries in sorted(units.items()) for path in unit_files(plain, Unit(key), entries)]
        os.sync()
        exchange_directories(plain, results)
        sync_directory(results.parent)
        if track:
            pathspecs = "\0".join(paths + removed).encode() + b"\0"
            subprocess.run(["git", "add", "--all", "--force", "--pathspec-from-file=-", "--pathspec-file-nul"],
                           cwd=results, input=pathspecs, check=True)
    print(f"unpack: {len(found.bundles)} bundle(s) written back as plain files"
          + ("; staged in git" if track else "; stage them with git, or pass --track"))
    return 0


def main(argv=None):
    parser = argparse.ArgumentParser(prog="evidence.py", description=(
        "Store acquisitions as lossless bundles plus a picture store, and write the plain files back."))
    parser.add_argument("--results", type=pathlib.Path, default=default_results(),
                        help="results directory (default: the repository's results/)")
    commands = parser.add_subparsers(dest="command", required=True)
    pack = commands.add_parser("pack", help="write bundles and media for acquisition units")
    pack.add_argument("units", nargs="*")
    pack.add_argument("--all", action="store_true")
    pack.add_argument("--out", help="write a complete bundled copy of a plain tree to this new directory")
    pack.add_argument("--dict", help="dictionary file named dict-N (default: newest in bundles/)")
    pack.add_argument("--no-dict", action="store_true")
    pack.add_argument("--jobs", type=int, default=1)
    train = commands.add_parser("train", help="train a zstd dictionary from plain units")
    train.add_argument("units", nargs="*")
    train.add_argument("--all", action="store_true")
    train.add_argument("--out", required=True)
    train.add_argument("--size", type=int, default=256 * 1024)
    train.add_argument("--sample-bytes", type=int, default=64 * 1024 * 1024)
    materializer = commands.add_parser("materialize", help="write every bundle's files at their original paths")
    check = commands.add_parser("check", help="verify bundles, media, dictionaries, index and materialization")
    for command in (materializer, check):
        command.add_argument("--jobs", type=int, default=os.getenv("TTEST_EVIDENCE_JOBS"),
                             help="verification workers (default: TTEST_EVIDENCE_JOBS or up to 8 usable CPUs)")
    check.add_argument("--snapshot", action="store_true", help="verify the source before extraction; reject materializer output")
    check.add_argument("--materialized", action="store_true", help="also require a complete materialization")
    check.add_argument("--reader", action="store_true", help="allow new unindexed pairs with a warning")
    check.add_argument("--git", action="store_true", help="also require bundles tracked and plain units untracked")
    show = commands.add_parser("show", help="print a bundle's manifest or one member")
    show.add_argument("bundle")
    content = show.add_mutually_exclusive_group()
    content.add_argument("member", nargs="?")
    content.add_argument("--media-paths", action="store_true", help="list this bundle's verified media store paths")
    commands.add_parser("layout", help="print plain or bundled")
    unpack = commands.add_parser("unpack", help="write a plain tree from bundles")
    unpack.add_argument("--to")
    unpack.add_argument("--in-place", action="store_true")
    unpack.add_argument("--track", action="store_true")
    arguments = parser.parse_args(argv)
    if arguments.command == "pack" and (arguments.jobs < 1 or (arguments.dict and arguments.no_dict)):
        parser.error("--jobs must be positive, and --dict and --no-dict exclude each other")
    if arguments.command in ("check", "materialize"):
        if arguments.jobs is None:
            arguments.jobs = min(8, os.process_cpu_count() or 1)
        if arguments.jobs < 1:
            parser.error("--jobs must be positive")
    arguments.results = arguments.results.absolute()
    handlers = {"pack": command_pack, "train": command_train, "materialize": command_materialize,
                "check": command_check, "show": command_show, "layout": command_layout, "unpack": command_unpack}
    try:
        return handlers[arguments.command](arguments)
    except (EvidenceError, OSError) as error:
        print(f"evidence: {error}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    sys.exit(main())
