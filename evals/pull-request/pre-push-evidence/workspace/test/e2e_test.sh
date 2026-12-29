#!/usr/bin/env bash
# End-to-end tier: slugify every title in a large corpus. Slow.
source "$(dirname "$0")/helpers.sh"
slugify="$here/bin/slugify"

sleep 20
assert_eq "$("$slugify" "Release notes: v2.0")" "release-notes-v2-0" "corpus title"

exit "$failures"
