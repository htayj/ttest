import gzip
import hashlib
import json
from pathlib import Path
import sys
import tarfile


def inspect(path, expected):
    with tarfile.open(path, 'r:') as archive:
        def blob(descriptor):
            algo, digest = descriptor['digest'].split(':', 1)
            if algo != 'sha256' or len(digest) != 64:
                raise ValueError('expected a SHA-256 descriptor')
            member = archive.getmember(f'blobs/sha256/{digest}')
            if not member.isfile() or member.size != descriptor['size']:
                raise ValueError(f'invalid OCI blob size or type: {digest}')
            with archive.extractfile(member) as stream:
                if hashlib.file_digest(stream, 'sha256').hexdigest() != digest:
                    raise ValueError(f'invalid OCI blob hash: {digest}')
            return archive.extractfile(member)

        index_raw = archive.extractfile('index.json').read()
        index = json.loads(index_raw)
        descriptor, = index['manifests']
        if descriptor['digest'] != expected:
            raise ValueError('OCI manifest digest mismatch')
        with blob(descriptor) as stream:
            manifest = json.load(stream)
        with blob(manifest['config']) as stream:
            config = json.load(stream)
        if (config['os'], config['architecture'], config['config']['User']) != ('linux', 'amd64', '10001:10001'):
            raise ValueError('unexpected platform or runtime identity')
        unpacked = compressed = 0
        store = set()
        for layer, diff_id in zip(manifest['layers'], config['rootfs']['diff_ids'], strict=True):
            if layer['mediaType'] != 'application/vnd.oci.image.layer.v1.tar+gzip':
                raise ValueError('expected gzip-compressed OCI layers')
            compressed += layer['size']
            with blob(layer) as stream, gzip.GzipFile(fileobj=stream) as raw:
                if f'sha256:{hashlib.file_digest(raw, "sha256").hexdigest()}' != diff_id:
                    raise ValueError('OCI layer diff ID mismatch')
            with archive.extractfile(f'blobs/{layer["digest"].replace(":", "/")}') as stream:
                with tarfile.open(fileobj=stream, mode='r|gz') as layer_tar:
                    for member in layer_tar:
                        name = member.name.removeprefix('./').lstrip('/')
                        if member.isfile():
                            unpacked += member.size
                        if name.startswith('nix/store/') and name != 'nix/store/':
                            store.add(name.split('/')[2])
        if any('terminal-simulator' in name or '-mame' in name for name in store):
            raise ValueError('unexpected excluded terminal in OCI closure')
    size = path.stat().st_size
    with path.open('rb') as stream:
        digest = hashlib.file_digest(stream, 'sha256').hexdigest()
    return {
        'archive': str(path), 'archive_sha256': digest, 'archive_bytes': size,
        'manifest_digest': expected, 'index_digest': 'sha256:' + hashlib.sha256(index_raw).hexdigest(),
        'compressed_layer_bytes': compressed, 'unpacked_file_bytes': unpacked,
        'archive_plus_blobs_plus_unpacked_file_bytes': size + compressed + unpacked,
        'store_path_count': len(store), 'runtime': config['config'],
    }


if __name__ == '__main__':
    print(json.dumps(inspect(Path(sys.argv[1]), sys.argv[2]), indent=2, sort_keys=True))
