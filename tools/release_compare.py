#!/usr/bin/env python3
"""Fail when a change loses something of the last release that `buf breaking` does not look at.

    release_compare.py <old.binpb> <new.binpb> <old package.json> <new package.json>

An annotation (a custom option) of a published name may be neither changed nor removed:
`buf breaking` compares names, numbers and types, never options. The option bytes are
compared as they stand, so no option is named here, and new ones pass. An export of the
npm package may be neither removed nor pointed elsewhere: consumers import by its name.
"""

import json
import sys
from collections import Counter

from google.protobuf import descriptor_pb2

# The first field number of an options message that is not protobuf's own.
_FIRST_CUSTOM = 50000


def lost_annotations(old, new):
    """What of [old]'s annotations [new] changes or drops; both serialised FileDescriptorSets.

    Each value the old one had must still be there, so a repeated annotation may grow.
    """
    before, after = _annotations(old), _annotations(new)
    return [
        f"{kind} {name}: annotation {number} was {values}, is now {after.get((kind, name, number))}"
        for (kind, name, number), values in before.items()
        if Counter(values) - Counter(after.get((kind, name, number), []))
    ]


def lost_exports(old, new):
    """What of [old]'s exports [new] drops or points elsewhere; both a parsed package.json."""
    return [
        f"export {name}: was {path}, is now {new['exports'].get(name)}"
        for name, path in old["exports"].items()
        if new["exports"].get(name) != path
    ]


def _annotations(image):
    # Options this script does not know stay unknown fields, and are kept in the bytes.
    files = descriptor_pb2.FileDescriptorSet.FromString(image)
    out = {}
    packable = _repeated_numbers(files)

    def note(kind, name, options):
        for number, value in _raw_fields(options.SerializeToString(deterministic=True)):
            if number < _FIRST_CUSTOM:
                continue
            # A repeated number is written packed: one field holding every value.
            values = _varints(value) if number in packable and isinstance(value, bytes) else [value]
            out.setdefault((kind, name, number), []).extend(values)

    def message(m, prefix):
        name = f"{prefix}.{m.name}"
        note("message", name, m.options)
        for f in m.field:
            note("field", f"{name}.{f.name}", f.options)
        for o in m.oneof_decl:
            note("oneof", f"{name}.{o.name}", o.options)
        for e in m.enum_type:
            enum(e, name)
        for n in m.nested_type:
            message(n, name)

    def enum(e, prefix):
        note("enum", f"{prefix}.{e.name}", e.options)
        for v in e.value:
            note("value", f"{prefix}.{v.name}", v.options)

    for f in files.file:
        note("file", f.name, f.options)
        for m in f.message_type:
            message(m, f.package)
        for e in f.enum_type:
            enum(e, f.package)
        for service in f.service:
            name = f"{f.package}.{service.name}"
            note("service", name, service.options)
            for method in service.method:
                note("method", f"{name}.{method.name}", method.options)
        # The number an annotation is written under is part of every one already written.
        for x in f.extension:
            out[("annotation", f"{f.package}.{x.name}", 0)] = [x.number]
    return out


def _repeated_numbers(files):
    """The numbers of the repeated annotations whose packed values are varints."""
    field = descriptor_pb2.FieldDescriptorProto
    varint = {
        getattr(field, f"TYPE_{kind}")
        for kind in "INT32 INT64 UINT32 UINT64 SINT32 SINT64 BOOL ENUM".split()
    }
    return {
        x.number
        for f in files.file
        for x in f.extension
        if x.label == field.LABEL_REPEATED and x.type in varint
    }


def _varints(data):
    values, value, shift = [], 0, 0
    for byte in data:
        value |= (byte & 0x7F) << shift
        shift += 7
        if not byte & 0x80:
            values.append(value)
            value, shift = 0, 0
    return values


def _raw_fields(data):
    i = 0

    def varint():
        nonlocal i
        shift = value = 0
        while True:
            byte = data[i]
            i += 1
            value |= (byte & 0x7F) << shift
            shift += 7
            if not byte & 0x80:
                return value

    while i < len(data):
        key = varint()
        wire = key & 7
        if wire == 0:
            yield key >> 3, varint()
        else:
            size = varint() if wire == 2 else {1: 8, 5: 4}[wire]
            yield key >> 3, data[i : i + size]
            i += size


def main(old_image, new_image, old_package, new_package):
    def read(path):
        with open(path, "rb") as file:
            return file.read()

    lost = lost_annotations(read(old_image), read(new_image))
    lost += lost_exports(json.loads(read(old_package)), json.loads(read(new_package)))
    for line in lost:
        print(line)
    print(f"{len(lost)} annotations or exports of the last release lost")
    return bool(lost)


if __name__ == "__main__":
    sys.exit(main(*sys.argv[1:]))
