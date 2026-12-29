#!/usr/bin/env bash
# Fail when the page lost its form.
set -euo pipefail
grep -q '<form' "$(dirname "$0")/index.html"
echo "ok"
