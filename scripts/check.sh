#!/usr/bin/env bash
# Scan tracked-to-be files for things that must not be committed:
# credentials, long hex IDs (typical of space/entry IDs), email addresses, .env files.
# Exit 1 if anything is found.
# Not covered: the git-ignored migration-workspace/ folder (it is meant to hold
# real answers), and any other repo you copied the skill into. In an app repo,
# review your own diff before committing.
set -u
cd "$(dirname "$0")/.."

fail=0
files=$(find . -type f -not -path './.git/*' -not -path './migration-workspace/*' -not -name 'check.sh')

report() { echo "FOUND $1:"; echo "$2" | sed 's/^/  /'; fail=1; }

hits=$(echo "$files" | grep -E '(^|/)\.env($|\.)' || true)
[ -n "$hits" ] && report ".env files" "$hits"

hits=$(echo "$files" | xargs grep -nE '[0-9a-f]{32}' 2>/dev/null || true)
[ -n "$hits" ] && report "32-character hex strings (possible space or entry IDs)" "$hits"

hits=$(echo "$files" | xargs grep -nEi '[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}' 2>/dev/null || true)
[ -n "$hits" ] && report "email addresses" "$hits"

hits=$(echo "$files" | xargs grep -nEi '(api[_-]?key|secret|token|private[_-]?key)[[:space:]]*[:=][[:space:]]*[A-Za-z0-9_\-]{16,}' 2>/dev/null || true)
[ -n "$hits" ] && report "possible credentials" "$hits"

[ "$fail" -eq 0 ] && echo "check passed: nothing suspicious found"
exit "$fail"
