#!/usr/bin/env bash
COMPANION_DIR="$(cd "$(dirname "$0")" && pwd)"
(cd "$COMPANION_DIR" && exec .venv/bin/python spotipunk_fm.py > companion.log 2>&1) &
COMP_PID=$!
trap 'kill "$COMP_PID" 2>/dev/null' EXIT
"$@"
