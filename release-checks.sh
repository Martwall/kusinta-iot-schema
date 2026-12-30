#!/bin/sh
# What a change is held to against the releases, here and in Jenkins.
#
#   ./release-checks.sh version    the manifests agree; a changed package has a new version
#   ./release-checks.sh compare    nothing of the newest release is broken or lost
#
# `compare` needs gen/python/.venv for its Python, or PYTHON set.
set -eu
cd "$(dirname "$0")"

die() { echo "$*" >&2; exit 1; }

# Newest release: a pre-release of a version sorts before that version.
LAST=$(git -c versionsort.suffix=-alpha -c versionsort.suffix=-beta -c versionsort.suffix=-rc \
  tag --list 'v*' --sort=-v:refname | head -n 1)
[ -n "$LAST" ] || die "no release tag here: git fetch --tags"

case "${1:-}" in
  version)
    VERSION=$(python3 -c "import json; print(json.load(open('gen/js/package.json'))['version'])")
    grep -qxF "version = \"$VERSION\"" gen/python/pyproject.toml \
      || die "gen/python/pyproject.toml is not at $VERSION, as gen/js/package.json is"
    grep -qxF "version: $VERSION" gen/dart/pubspec.yaml \
      || die "gen/dart/pubspec.yaml is not at $VERSION, as gen/js/package.json is"
    # A version already released is not published again, so what a consumer gets must be
    # what that release holds. Tests and documents are not what it gets.
    if git rev-parse -q --verify "refs/tags/v$VERSION" >/dev/null \
      && ! git diff --quiet "v$VERSION" -- proto \
        gen/js/package.json gen/js/src ':(exclude)gen/js/src/__tests__' \
        gen/python/pyproject.toml gen/python/kusinta \
        gen/dart/pubspec.yaml gen/dart/lib; then
      die "the package differs from release $VERSION: raise the version with ./set-version.sh"
    fi
    echo "version $VERSION"
    ;;
  compare)
    echo "against $LAST"
    ./buf.sh breaking --against ".git#tag=$LAST"
    TMP=$(mktemp -d)
    trap 'rm -rf "$TMP"' EXIT
    ./buf.sh build ".git#tag=$LAST" -o "$TMP/last.binpb"
    ./buf.sh build -o "$TMP/here.binpb"
    git show "$LAST:gen/js/package.json" > "$TMP/last-package.json"
    "${PYTHON:-gen/python/.venv/bin/python}" tools/release_compare.py \
      "$TMP/last.binpb" "$TMP/here.binpb" "$TMP/last-package.json" gen/js/package.json
    ;;
  *)
    die "usage: $0 version|compare"
    ;;
esac
