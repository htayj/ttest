#!/usr/bin/env python3
"""Export Git commit/tree witnesses (no blobs) for revision-pinned rule sources."""
import subprocess
import sys


def git(*args):
    return subprocess.check_output(["git", *args])


objects = set()
for revision in sys.argv[1:]:
    commit = git("rev-parse", "--verify", revision + "^{commit}").decode().strip()
    objects.add(("commit", commit))
    objects.add(("tree", git("rev-parse", commit + "^{tree}").decode().strip()))
    for row in git("ls-tree", "-rt", commit, "standards", "subjects").decode().splitlines():
        meta, path = row.split("\t", 1)
        _, kind, oid = meta.split()
        if kind == "tree" and (path.count("/") <= 1 or path.endswith("/behaviours")):
            objects.add((kind, oid))
for kind, oid in sorted(objects):
    print(f'(:{kind} "{git("cat-file", kind, oid).hex()}")')
