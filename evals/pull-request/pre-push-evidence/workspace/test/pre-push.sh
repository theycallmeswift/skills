#!/usr/bin/env bash
# The fast tests: every test file except the end-to-end tier.
cd "$(dirname "$0")/.."
bash test/slugify_test.sh
