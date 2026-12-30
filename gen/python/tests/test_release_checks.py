"""`release-checks.sh version`: the three manifests agree, and a package that differs from
the release its version names carries a new version."""

import pathlib
import shutil
import subprocess

import pytest

SCRIPT = pathlib.Path(__file__).parents[3] / "release-checks.sh"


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


def _version_check(repo):
    return subprocess.run(["sh", "release-checks.sh", "version"], cwd=repo, capture_output=True).returncode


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
