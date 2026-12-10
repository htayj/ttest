import ipaddress
import json
import os
from pathlib import Path
import re
import stat


CONFIG = Path.home() / '.local/state/ttest-mc/chaos-route.json'
PORTS = ('bridge_port', 'usim_port', 'ttest_port')
ADDRESSES = ('bridge_address', 'usim_address', 'ttest_address')
IPS = ('bridge_ip', 'local_ip')
KEYS = {*PORTS, *ADDRESSES, *IPS, 'subnet', 'reserved_addresses', 'names', 'local_if'}


def require(condition):
    if not condition:
        raise ValueError('invalid private guard input')


def unique(pairs):
    result = dict(pairs)
    require(len(result) == len(pairs))
    return result


def private_bytes(path, limit):
    fd = os.open(path, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK)
    with os.fdopen(fd, 'rb') as stream:
        info = os.fstat(fd)
        require(stat.S_ISREG(info.st_mode) and stat.S_IMODE(info.st_mode) == 0o600 and
                info.st_uid == os.getuid() and info.st_nlink == 1 and info.st_size <= limit)
        data = stream.read(limit + 1)
        require(len(data) == info.st_size)
    return data


def private_json(path, limit):
    return json.loads(private_bytes(path, limit), object_pairs_hook=unique)


def octal(text, maximum):
    require(type(text) is str and re.fullmatch(r'(?:#|0)[Oo][0-7]+', text))
    value = int(text[2:], 8)
    require(0 < value <= maximum)
    return value


def validate(config, route_class=None):
    require(type(config) is dict and set(config) == KEYS)
    ips = []
    for key in IPS:
        require(type(config[key]) is str)
        ip = ipaddress.IPv4Address(config[key])
        require(not (ip.is_multicast or ip.is_reserved or ip.is_link_local or ip.packed[0] == 0))
        ips.append(ip)
    require(ips[0] != ips[1] and ips[0].is_loopback == ips[1].is_loopback)
    device = config['local_if']
    require(type(device) is str and re.fullmatch(r'[a-z0-9_-]{1,15}', device))
    if route_class is not None:
        require(route_class in ('synthetic', 'live'))
        require((route_class == 'synthetic') == ips[0].is_loopback == (device == 'lo'))
    ports = [config[k] for k in PORTS]
    require(all(type(p) is int and 1024 <= p <= 65535 and p not in range(21100, 21106)
                for p in ports) and len(set(ports)) == 3)
    subnet = octal(config['subnet'], 255)
    addresses = [octal(config[k], 65535) for k in ADDRESSES]
    require(type(config['reserved_addresses']) is list)
    reserved = [octal(v, 65535) for v in config['reserved_addresses']]
    require(len(reserved) == len(set(reserved)) and len(set(addresses)) == 3)
    require(not set(addresses[1:]).intersection(reserved))
    require(all(v >> 8 == subnet and v & 255 for v in addresses + reserved))
    names = config['names']
    require(type(names) is list and names and all(type(v) is str and re.fullmatch(r'[A-Za-z0-9_-][A-Za-z0-9_.-]*', v) for v in names))
    return config


def parse_config(data, route_class=None):
    return validate(json.loads(data, object_pairs_hook=unique), route_class)


def read_config(path=CONFIG, route_class=None):
    return parse_config(private_bytes(path, 4096), route_class)
