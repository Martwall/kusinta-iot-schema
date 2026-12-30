"""`release-checks.sh`:

  * `version`: the three manifests agree, a package that differs from the release its
    version names carries a new version, and an unreleased version is the newest
  * `compare`: against the newest release, with `buf` stood in for
  * `clear`: what generation writes is removed, and nothing else
"""

import os
import pathlib
import shutil
import subprocess
import sys

import pytest

ROOT = pathlib.Path(__file__).parents[3]
SCRIPT = ROOT / "release-checks.sh"

# `breaking` says what it was held against and ends as BREAKING says; `build` writes an
# empty image.
BUF = """#!/bin/sh
case "$1" in
  breaking) echo "$@" > breaking-args; exit "${BREAKING:-0}" ;;
  build) while [ "$1" != "-o" ]; do shift; done; : > "$2" ;;
esac
"""


def _write(repo, path, text):
    target = repo / path
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_text(text)


def _git(repo, *args):
    subprocess.run(["git", "-c", "user.name=t", "-c", "user.email=t@t.invalid", *args], cwd=repo, check=True, capture_output=True)


def _set_version(repo, version, dart=None):
    _write(repo, "gen/js/package.json", f'{{"version": "{version}"}}\n')
    _write(repo, "gen/python/pyproject.toml", f'version = "{version}"\n')
    _write(repo, "gen/dart/pubspec.yaml", f"version: {dart or version}\n")


@pytest.fixture
def repo(tmp_path):
    """A repository released as 1.0.0-beta.9."""
    shutil.copy(SCRIPT, tmp_path / "release-checks.sh")
    _set_version(tmp_path, "1.0.0-beta.9")
    _write(tmp_path, "proto/a.proto", "message A {}\n")
    _git(tmp_path, "init", "-q")
    _git(tmp_path, "add", "-A")
    _git(tmp_path, "commit", "-qm", "release")
    _git(tmp_path, "tag", "v1.0.0-beta.9")
    return tmp_path


def _run(repo, command, **env):
    return subprocess.run(
        ["sh", "release-checks.sh", command],
        cwd=repo,
        capture_output=True,
        env={**os.environ, "PYTHON": sys.executable, **env},
    ).returncode


def _version_check(repo):
    return _run(repo, "version")


def test_the_released_tree_passes(repo):
    assert _version_check(repo) == 0


def test_a_changed_schema_without_a_new_version_fails(repo):
    _write(repo, "proto/a.proto", "message B {}\n")

    assert _version_check(repo) != 0


def test_a_changed_schema_with_a_new_version_passes(repo):
    _write(repo, "proto/a.proto", "message B {}\n")
    _set_version(repo, "1.0.0-beta.10")

    assert _version_check(repo) == 0


def test_a_changed_test_alone_needs_no_new_version(repo):
    _write(repo, "gen/js/src/__tests__/a.test.js", "// a test\n")
    _git(repo, "add", "-A")

    assert _version_check(repo) == 0


def test_a_manifest_whose_version_only_begins_alike_fails(repo):
    _set_version(repo, "1.0.0-beta.1", dart="1.0.0-beta.10")

    assert _version_check(repo) != 0


def test_a_repository_without_a_release_tag_fails(repo):
    _git(repo, "tag", "-d", "v1.0.0-beta.9")

    assert _version_check(repo) != 0


@pytest.mark.parametrize(
    "path",
    [
        "gen/js/src/kusinta/a_pb.js",
        "gen/python/kusinta/a_pb2.py",
        "gen/dart/lib/a.pb.dart",
    ],
)
def test_changed_generated_code_without_a_new_version_fails(repo, path):
    _write(repo, path, "changed\n")

    assert _version_check(repo) != 0


@pytest.mark.parametrize(
    "path, content",
    [
        ("gen/js/package.json", '{"version": "1.0.0-beta.9", "exports": {}}\n'),
        ("gen/python/pyproject.toml", 'version = "1.0.0-beta.9"\ndependencies = []\n'),
    ],
)
def test_a_changed_manifest_without_a_new_version_fails(repo, path, content):
    _write(repo, path, content)

    assert _version_check(repo) != 0


@pytest.mark.parametrize(
    "path, content",
    [
        ("gen/js/package.json", '{"version": "1.0.0-beta.9", "devDependencies": {"vitest": "6"}}\n'),
        ("gen/python/pyproject.toml", 'version = "1.0.0-beta.9"\ndev = [\n  "pytest>=9",\n]\n'),
    ],
)
def test_a_development_dependency_needs_no_new_version(repo, path, content):
    _write(repo, path, content)

    assert _version_check(repo) == 0


def test_a_change_after_development_dependencies_on_one_line_is_seen(repo):
    released = 'version = "1.0.0-beta.10"\ndev = ["pytest>=8"]\nrequires-python = ">=3.12"\n'
    _write(repo, "gen/python/pyproject.toml", released)
    _write(repo, "gen/js/package.json", '{"version": "1.0.0-beta.10"}\n')
    _write(repo, "gen/dart/pubspec.yaml", "version: 1.0.0-beta.10\n")
    _git(repo, "commit", "-qam", "release")
    _git(repo, "tag", "v1.0.0-beta.10")
    _write(repo, "gen/python/pyproject.toml", released.replace("3.12", "3.13"))

    assert _version_check(repo) != 0


@pytest.mark.parametrize("version", ["1.0.0-beta.7", "0.9.0"])
def test_an_unreleased_version_older_than_the_newest_release_fails(repo, version):
    _set_version(repo, version)

    assert _version_check(repo) != 0


@pytest.mark.parametrize("version", ["1.0.0-beta.10", "1.0.0-rc.1", "1.0.0", "1.0.1-alpha.1"])
def test_an_unreleased_version_newer_than_the_newest_release_passes(repo, version):
    _set_version(repo, version)

    assert _version_check(repo) == 0


@pytest.fixture
def compared(repo):
    """[repo] released twice, with `compare`'s tools: the script and a stand-in for `buf`."""
    _write(repo, "buf.sh", BUF)
    (repo / "buf.sh").chmod(0o755)
    (repo / "tools").mkdir()
    shutil.copy(ROOT / "tools" / "release_compare.py", repo / "tools")
    _write(repo, "gen/js/package.json", '{"version": "1.0.0-beta.10", "exports": {"./a": "a.js"}}\n')
    _write(repo, "gen/python/pyproject.toml", 'version = "1.0.0-beta.10"\n')
    _git(repo, "commit", "-qam", "second release")
    _git(repo, "tag", "v1.0.0-beta.10")
    return repo


def test_an_unchanged_tree_loses_nothing(compared):
    assert _run(compared, "compare") == 0


def test_the_schema_is_held_against_the_newest_release(compared):
    _run(compared, "compare")

    assert (compared / "breaking-args").read_text() == "breaking --against .git#tag=v1.0.0-beta.10\n"


def test_a_breaking_schema_fails(compared):
    assert _run(compared, "compare", BREAKING="100") != 0


def test_an_export_the_newest_release_had_fails(compared):
    _write(compared, "gen/js/package.json", '{"version": "1.0.0-beta.10", "exports": {}}\n')

    assert _run(compared, "compare") != 0


GENERATED = [
    "gen/js/src/kusinta/a_pb.js",
    "gen/js/src/kusinta/a_pb.d.ts",
    "gen/python/kusinta/a_pb2.py",
    "gen/python/kusinta/a_pb2.pyi",
    "gen/python/kusinta/a_pb2_grpc.py",
    "gen/python/kusinta/a_service_connect.py",
    "gen/dart/lib/a.pb.dart",
    "gen/dart/lib/app.dart",
]

KEPT = [
    "gen/js/src/__tests__/a.test.js",
    "gen/python/kusinta/py.typed",
    "gen/python/tests/test_a.py",
    "gen/dart/pubspec.yaml",
]


@pytest.fixture
def cleared(repo):
    for path in GENERATED + KEPT[:-1]:
        _write(repo, path, "\n")
    assert _run(repo, "clear") == 0
    return repo


@pytest.mark.parametrize("path", GENERATED)
def test_what_generation_writes_is_removed(cleared, path):
    assert not (cleared / path).exists()


@pytest.mark.parametrize("path", KEPT)
def test_what_is_written_by_hand_is_kept(cleared, path):
    assert (cleared / path).exists()
