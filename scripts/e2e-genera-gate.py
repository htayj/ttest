import json
import os
from pathlib import Path
import runpy
import socket
import subprocess


acceptance = runpy.run_path(str(Path(__file__).with_name('genera-host-acceptance.py')))
require = acceptance['require']
IP = acceptance['IP']


def verify():
    for family in ('tcp', 'tcp6', 'udp', 'udp6', 'raw', 'raw6', 'packet'):
        require(len(Path('/proc/net', family).read_text().splitlines()) == 1, 'unexpected socket')
    helper = os.getppid()
    require(acceptance['process_name'](helper) == 'ttest-e2e-netns' and
            acceptance['under'](helper) == {os.getpid()}, 'unexpected lease process')
    acceptance['capabilities'](Path('/proc/self/status').read_text())
    require(not os.environ.get('LD_PRELOAD'), 'ambient preload')
    names = {'lo', 'tun0'}
    require(set(dict(socket.if_nameindex()).values()) == names == set(os.listdir('/sys/class/net')),
            'interfaces')
    require(socket.gethostname() == 'genera-museum' and socket.gethostbyname('genera-museum') == '10.0.0.1', 'hostname')
    require(Path('/sys/class/net/tun0/address').read_text().strip() == '02:00:00:00:00:25', 'tap MAC')
    get = lambda *args: json.loads(acceptance['command'](IP, '-j', *args))
    require({link['ifname'] for link in get('link')} == names, 'netlink')
    routes = get('-4', 'route')
    require(len(routes) == 1 and routes[0]['dst'] == '10.0.0.0/24' and routes[0]['dev'] == 'tun0'
            and routes[0]['prefsrc'] == '10.0.0.1', 'connected route')
    require(not Path('/proc/net/if_inet6').read_text().strip() and not get('-6', 'route'), 'IPv6')
    for target in ('192.0.2.1', '1.1.1.1'):
        result = subprocess.run([IP, 'route', 'get', target], capture_output=True, env=dict(os.environ, LC_ALL='C'))
        require(result.returncode and b'Network is unreachable' in result.stderr, 'route lookup')
    neighbours = get('neigh', 'show', 'dev', 'tun0')
    require(len(neighbours) == 1 and neighbours[0]['dst'] == '10.0.0.2' and
            neighbours[0]['lladdr'] == '40:00:00:00:00:00' and 'PERMANENT' in neighbours[0]['state'], 'ARP')
    acceptance['visible_tree']()
    acceptance['check_device_view']()
    for path in ('/var/run/nscd/socket', '/nix/var/nix/daemon-socket/socket', '/run/dbus/system_bus_socket',
                 f'/run/user/{os.getuid()}/bus', f'/run/user/{os.getuid()}/systemd/private', '/tmp/.X11-unix/X0'):
        acceptance['socket_absent'](path)
