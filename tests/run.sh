#!/usr/bin/env bash
set -u
check() { [ "$2" = "$3" ] || { echo "FAIL $1: got $2, want $3"; exit 1; }; }
check slug "$(bash scripts/slug.sh "Release Notes 2026")" release-notes-2026
check title "$(bash scripts/title.sh "Hello, World")" Hello-World
# printf, not echo: a trailing newline would become a trailing dash
check title-no-trailing-dash "$(bash scripts/title.sh "Release Notes 2026")" Release-Notes-2026
echo "all tests passed"
