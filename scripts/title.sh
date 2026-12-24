#!/usr/bin/env bash
# title.sh <text>: keep case, collapse each run of non-alphanumerics to one dash
printf '%s' "$1" | tr -cs '[:alnum:]' '-'
