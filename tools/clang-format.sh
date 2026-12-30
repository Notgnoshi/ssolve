#!/bin/bash
set -o errexit

REPO_ROOT="$(git rev-parse --show-toplevel)"
git ls-files "$REPO_ROOT" |
    grep --extended-regexp '\.(h|c)$' |
    xargs --no-run-if-empty clang-format -i "$@"
