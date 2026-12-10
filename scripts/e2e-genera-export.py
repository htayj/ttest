import os
import stat
import struct


TIME = struct.Struct('!IBHHBI')
HEADER = struct.Struct('!II')
LIMIT = 4096
MAX_BUNDLE = HEADER.size + LIMIT * (16 + TIME.size)


def records(stream, width):
    info = os.fstat(stream.fileno())
    if not stat.S_ISREG(info.st_mode) or info.st_nlink or info.st_size > width * LIMIT:
        raise ValueError('invalid record descriptor')
    data = os.pread(stream.fileno(), width * LIMIT + 1, 0)
    if len(data) != info.st_size or len(data) % width:
        raise ValueError('invalid record length')
    return data


def collect(folder, stderr, arp, clock):
    if os.fstat(stderr.fileno()).st_size or os.listdir(folder):
        raise ValueError('unexpected synthetic output')
    arp_data = records(arp, 16)
    time_data = records(clock, TIME.size)
    return HEADER.pack(len(arp_data) // 16, len(time_data) // TIME.size) + arp_data + time_data


def decode(bundle):
    if len(bundle) < HEADER.size:
        raise ValueError('missing record counts')
    shapes_count, times_count = HEADER.unpack_from(bundle)
    split = HEADER.size + shapes_count * 16
    if max(shapes_count, times_count) > LIMIT or split + times_count * TIME.size != len(bundle):
        raise ValueError('invalid record counts')
    shapes, errors, times = [], [0] * 4, []
    for (row,) in struct.iter_unpack('16s', bundle[HEADER.size:split]):
        if 1 <= row[0] <= 4 and not any(row[1:]):
            errors[row[0] - 1] += 1
        elif row[0] or any(row[14:]) or row[1] > 2 or row[2] > 3 or row[8] > 2 or max(row[3:8] + row[9:14]) > 1:
            raise ValueError('invalid shape record')
        else:
            if not row[9] and any(row[10:13]):
                raise ValueError('read-back without entry')
            if row[13] and (any(row[1:3] + row[5:7]) or row[8] == 2 or not all(row[9:13])):
                raise ValueError('unsupported ARP success')
            shapes.append(list(row[1:14]))
    previous = 0
    for count, dest, port, length, replies, elapsed in TIME.iter_unpack(bundle[split:]):
        if count != len(times) + 1 or dest > 3 or length > 65507 or not previous <= replies <= min(8, previous + 1) or (
                times and elapsed < times[-1][-1]):
            raise ValueError('invalid responder record')
        times.append([count, dest, port, length, replies, elapsed])
        previous = replies
    return {'shapes': shapes, 'permission_denials': errors, 'time': times}
