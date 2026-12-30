"""What a change is held to against the last release that `buf breaking` does not look at.

  * an annotation of a published name may be neither changed nor removed
  * an export of the npm package may be neither removed nor pointed elsewhere
"""

import json
import pathlib
import sys

import pytest
from google.protobuf import descriptor_pb2

sys.path.insert(0, str(pathlib.Path(__file__).parents[3] / "tools"))

import release_compare  # noqa: E402

# Field 50001 of an options message, a string: an annotation this test does not declare.
SWITCH = b"\x8a\xb5\x18\x06switch"
LEVEL = b"\x8a\xb5\x18\x05level"


def _files(
    *, message=b"", field=b"", enum=b"", value=b"", nested=b"", nested_enum=b"",
    file_=b"", oneof=b"", service=b"", method=b"", number=50001
):
    files = descriptor_pb2.FileDescriptorSet()
    file = files.file.add(name="a.proto", package="p")
    file.options.ParseFromString(file_)
    calls = file.service.add(name="S")
    calls.options.ParseFromString(service)
    calls.method.add(name="Call").options.ParseFromString(method)
    outer = file.message_type.add(name="M")
    outer.options.ParseFromString(message)
    outer.field.add(name="f", number=1).options.ParseFromString(field)
    outer.oneof_decl.add(name="o").options.ParseFromString(oneof)
    outer.nested_type.add(name="N").options.ParseFromString(nested)
    outer.enum_type.add(name="F").options.ParseFromString(nested_enum)
    kind = file.enum_type.add(name="E")
    kind.options.ParseFromString(enum)
    kind.value.add(name="E_UNSPECIFIED", number=0).options.ParseFromString(value)
    file.extension.add(name="annotation", number=number)
    return files.SerializeToString()


@pytest.mark.parametrize(
    "where",
    "message field enum value nested nested_enum file_ oneof service method".split(),
)
def test_a_changed_annotation_is_reported(where):
    assert release_compare.lost_annotations(_files(**{where: SWITCH}), _files(**{where: LEVEL}))


def test_a_removed_annotation_is_reported():
    assert release_compare.lost_annotations(_files(field=SWITCH), _files())


def test_a_changed_annotation_number_is_reported():
    assert release_compare.lost_annotations(_files(), _files(number=50002))


# Field 50003, a repeated number: written packed, and as one field a value.
DEVICE_TYPE = b"\x9a\xb5\x18\x01\x0a"
TWO_DEVICE_TYPES = b"\x9a\xb5\x18\x02\x0a\x0b"


def _repeated(message):
    files = descriptor_pb2.FileDescriptorSet.FromString(_files(message=message))
    files.file[0].extension.add(
        name="types", number=50003, label="LABEL_REPEATED", type="TYPE_UINT32"
    )
    return files.SerializeToString()


def test_a_value_added_to_a_repeated_annotation_passes():
    before, after = _repeated(DEVICE_TYPE), _repeated(TWO_DEVICE_TYPES)

    assert release_compare.lost_annotations(before, after) == []


def test_a_value_taken_from_a_repeated_annotation_is_reported():
    before, after = _repeated(TWO_DEVICE_TYPES), _repeated(DEVICE_TYPE)

    assert release_compare.lost_annotations(before, after)


def _main(tmp_path, *, old=None, new=None, old_package=None, new_package=None):
    for name, content in (
        ("old.binpb", old or _files()),
        ("new.binpb", new or _files()),
        ("old.json", json.dumps(old_package or _package()).encode()),
        ("new.json", json.dumps(new_package or _package()).encode()),
    ):
        (tmp_path / name).write_bytes(content)
    names = ("old.binpb", "new.binpb", "old.json", "new.json")
    return release_compare.main(*(tmp_path / name for name in names))


def test_nothing_lost_succeeds(tmp_path):
    assert not _main(tmp_path)


def test_a_lost_annotation_fails_the_run(tmp_path):
    assert _main(tmp_path, old=_files(field=SWITCH))


def test_a_lost_export_fails_the_run(tmp_path):
    assert _main(tmp_path, old_package=_package(members="m.js"))


def test_a_new_annotation_passes():
    assert release_compare.lost_annotations(_files(), _files(field=SWITCH)) == []


def _package(**exports):
    return {"exports": {f"./{name}": path for name, path in exports.items()}}


def test_a_renamed_export_is_reported():
    assert release_compare.lost_exports(_package(members="m.js"), _package(people="m.js"))


def test_an_export_pointed_elsewhere_is_reported():
    assert release_compare.lost_exports(_package(members="m.js"), _package(members="n.js"))


def test_a_new_export_passes():
    before = _package(members="m.js")

    assert release_compare.lost_exports(before, _package(members="m.js", link="l.js")) == []
