#!/bin/sh
# What a change is held to against the releases, here and in Jenkins.
#
#   ./release-checks.sh version    the manifests agree; a changed package has a new version
#   ./release-checks.sh compare    nothing of the newest release is broken or lost
#   ./release-checks.sh clear      remove what generation writes, before it writes it again
#
# `version` and `compare` need the release tags; `compare` needs gen/python/.venv for its
# Python, or PYTHON set.
set -eu
cd "$(dirname "$0")"

die() { echo "$*" >&2; exit 1; }

# Sets LAST to the newest release: a pre-release of a version sorts before that version.
newest_release() {
  LAST=$(git -c versionsort.suffix=-alpha -c versionsort.suffix=-beta -c versionsort.suffix=-rc \
    tag --list 'v*' --sort=-v:refname | head -n 1)
  [ -n "$LAST" ] || die "no release tag here: git fetch --tags"
}

# A manifest, from stdin, without what only its own development uses.
published_json() {
  python3 -c 'import json, sys
manifest = json.load(sys.stdin)
manifest.pop("devDependencies", None)
print(json.dumps(manifest, sort_keys=True))'
}
published_toml() { sed -e '/^dev = \[.*]$/d' -e '/^dev = \[/,/^]/d'; }

# Whether what a consumer gets here is what release $1 holds. Tests, documents and
# development dependencies are not part of it.
same_as_release() {
  tag=$1
  set -- proto gen/js/src ':(exclude)gen/js/src/__tests__' gen/python/kusinta \
    gen/dart/pubspec.yaml gen/dart/lib
  git diff --quiet "$tag" -- "$@" \
    && [ -z "$(git ls-files --others --exclude-standard -- "$@")" ] \
    && [ "$(git show "$tag:gen/js/package.json" | published_json)" \
      = "$(published_json < gen/js/package.json)" ] \
    && [ "$(git show "$tag:gen/python/pyproject.toml" | published_toml)" \
      = "$(published_toml < gen/python/pyproject.toml)" ]
}

case "${1:-}" in
  version)
    newest_release
    VERSION=$(python3 -c "import json; print(json.load(open('gen/js/package.json'))['version'])")
    grep -qxF "version = \"$VERSION\"" gen/python/pyproject.toml \
      || die "gen/python/pyproject.toml is not at $VERSION, as gen/js/package.json is"
    grep -qxF "version: $VERSION" gen/dart/pubspec.yaml \
      || die "gen/dart/pubspec.yaml is not at $VERSION, as gen/js/package.json is"
    if git rev-parse -q --verify "refs/tags/v$VERSION" >/dev/null; then
      # A version already released is not published again.
      same_as_release "v$VERSION" \
        || die "the package differs from release $VERSION: raise the version with ./set-version.sh"
    else
      # An unreleased one is published as the latest, so it has to be. `~` sorts a
      # pre-release before its version.
      HIGHEST=$(printf '%s\n' "${LAST#v}" "$VERSION" | sed 's/-/~/' | sort -V | tail -n 1 | sed 's/~/-/')
      [ "$HIGHEST" = "$VERSION" ] \
        || die "$VERSION is older than release ${LAST#v}: raise the version with ./set-version.sh"
    fi
    echo "version $VERSION"
    ;;
  compare)
    newest_release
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
  clear)
    # Generation writes files and removes none: without this the code of a proto that is
    # gone stays, and is published. By name, so that nothing written by hand is taken.
    [ ! -d gen/js/src ] || find gen/js/src \( -name '*_pb.js' -o -name '*_pb.d.ts' \) -delete
    [ ! -d gen/python/kusinta ] || find gen/python/kusinta \( -name '*_pb2.py' \
      -o -name '*_pb2.pyi' -o -name '*_pb2_grpc.py' -o -name '*_connect.py' \) -delete
    [ ! -d gen/dart/lib ] || find gen/dart/lib -name '*.dart' -delete
    ;;
  *)
    die "usage: $0 version|compare|clear"
    ;;
esac
