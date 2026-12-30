#!/bin/sh
# Run every check Jenkins runs, in the same order, from the repo root.
#
#   ./check.sh            # everything
#   ./check.sh proto      # buf lint + format + version + the last release
#   ./check.sh js         # vitest
#   ./check.sh python     # pytest
#   ./check.sh dart       # dart analyze
#
# Unlike `set -e`, a failing suite does not stop the run: every suite executes and
# the failures are listed at the end. A red JS suite should not hide a red Python one.
#
# The script REGENERATES before testing, because the suites read the generated trees
# and not the protos — editing a .proto and running tests without regenerating tests
# the old schema and passes. If generation changes files, that is reported: it means
# the committed gen/ tree was stale.

set -u

TARGET="${1:-all}"
FAILED=""

# The same buf as Jenkins, whatever is on PATH.
BUF="./buf.sh"

step() { printf '\n\033[1m==> %s\033[0m\n' "$1"; }
fail() { FAILED="${FAILED} $1"; printf '\033[31mFAIL: %s\033[0m\n' "$1"; }
# Subshell: a step that cd's must not move the shell the later steps run in.
run()  { step "$2"; if ! ( eval "$3" ); then fail "$1"; fi; }

wants() { [ "$TARGET" = "all" ] || [ "$TARGET" = "$1" ]; }

# Jenkins builds the venv from scratch every run; locally it is reused.
venv() {
  [ -x gen/python/.venv/bin/python ] && return 0
  echo "creating gen/python/.venv"
  (cd gen/python && python3 -m venv .venv && .venv/bin/pip install --quiet -e ".[dev]")
}

# --- schema ---------------------------------------------------------------------

if wants proto; then
  run "buf lint" "buf lint" "$BUF lint"

  # Fatal, not advisory: the whole tree is buf-formatted, and the way that decays is one
  # saved file at a time. Fix with `buf format -w`.
  step "buf format"
  UNFORMATTED=$($BUF format --diff | grep -c '^+++' || true)
  if [ "$UNFORMATTED" -eq 0 ]; then
    echo "all files formatted"
  else
    echo "$UNFORMATTED file(s) not buf-formatted — run: $BUF format -w"
    fail "buf format"
  fi

  # Without the newest tags, what was released since is not seen.
  git fetch --quiet --tags origin || echo "NOTE: could not fetch tags; comparing with the ones here"
  run "version" "version" "./release-checks.sh version"
  run "last release" "compare with the last release" "venv && ./release-checks.sh compare"
fi

# --- generate -------------------------------------------------------------------

if [ "$TARGET" = "all" ]; then
  step "generate"
  tree() { { git status --porcelain -- gen; git diff -- gen; } | cksum; }
  BEFORE=$(tree)
  if ./release-checks.sh clear \
     && $BUF generate \
     && $BUF generate --template buf.gen.dart.yaml --include-imports --include-wkt \
     && python3 gen-dart-barrels.py; then
    if [ "$(tree)" != "$BEFORE" ]; then
      echo "generation changed files: the committed gen/ tree was stale"
      fail "stale gen/"
    fi
  else
    # Generation failed with its own files removed: put the committed ones back. Only the
    # directories it writes, so that nothing written by hand is lost.
    git checkout -q -- gen/js/src/kusinta gen/python/kusinta gen/dart/lib
    fail "generate"
  fi
fi

# --- suites ---------------------------------------------------------------------

if wants js; then
  run "js" "vitest" "cd gen/js && npm test"
fi

if wants python; then
  step "pytest"
  venv || fail "python venv"
  (cd gen/python && .venv/bin/python -m pytest tests -q) || fail "python"
fi

if wants dart; then
  step "dart analyze"
  if command -v dart >/dev/null 2>&1; then
    # --no-fatal-warnings: warnings here are about generated code that cannot be edited
    # in this repo. Errors, which mean the tree does not compile, still fail.
    (cd gen/dart && dart pub get >/dev/null && dart analyze --no-fatal-warnings) || fail "dart"
  else
    echo "dart not installed — skipped (CI still runs it)"
  fi
fi

# --- summary --------------------------------------------------------------------

if [ -n "$FAILED" ]; then
  printf '\n\033[31mFAILED:%s\033[0m\n' "$FAILED"
  exit 1
fi
printf '\n\033[32mAll checks passed.\033[0m\n'
