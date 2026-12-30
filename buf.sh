#!/bin/sh
# The one buf that check.sh and Jenkins run, so both say the same of a change.
exec npx --yes @bufbuild/buf@1.72.0 "$@"
