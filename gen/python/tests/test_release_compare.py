"""What a change is held to against the last release that `buf breaking` does not look at.

  * an annotation of a published name may be neither changed nor removed
  * an export of the npm package may be neither removed nor pointed elsewhere
"""

import pathlib
import sys

import pytest
from google.protobuf import descriptor_pb2

sys.path.insert(0, str(pathlib.Path(__file__).parents[3] / "tools"))

import release_compare  # noqa: E402

# Field 50001 of an options message, a string: an annotation this test does not declare.
SWITCH = b"\x8a\xb5\x18\x06switch"
LEVEL = b"\x8a\xb5\x18\x05level"


def _files(*, message=b"", field=b"", enum=b"", value=b"", nested=b"", number=50001):
    files = descriptor_pb2.FileDescriptorSet()
    file = files.file.add(name="a.proto", package="p")
    outer = file.message_type.add(name="M")
    outer.options.ParseFromString(message)
    outer.field.add(name="f", number=1).options.ParseFromString(field)
    outer.nested_type.add(name="N").options.ParseFromString(nested)
    kind = file.enum_type.add(name="E")
    kind.options.ParseFromString(enum)
    kind.value.add(name="E_UNSPECIFIED", number=0).options.ParseFromString(value)
    file.extension.add(name="annotation", number=number)
    return files.SerializeToString()


@pytest.mark.parametrize("where", ["message", "field", "enum", "value", "nested"])
def test_a_changed_annotation_is_reported(where):
    assert release_compare.lost_annotations(_files(**{where: SWITCH}), _files(**{where: LEVEL}))


def test_a_removed_annotation_is_reported():
    assert release_compare.lost_annotations(_files(field=SWITCH), _files())


def test_a_changed_annotation_number_is_reported():
    assert release_compare.lost_annotations(_files(), _files(number=50002))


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
