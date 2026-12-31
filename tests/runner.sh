#!/bin/bash
set -o errexit
set -o pipefail
set -o nounset

INPUT_FILE="$1"
if [[ ! -f "$INPUT_FILE" ]]; then
    echo "'$INPUT_FILE' does not exist" >&2
    exit 1
fi
EXPECTED_RESULTS_FILE="${INPUT_FILE%.*}.expected"
if [[ ! -f "$EXPECTED_RESULTS_FILE" ]]; then
    echo "'$EXPECTED_RESULTS_FILE' does not exists" >&2
    exit 1
fi
EXPECTED_STATUS=0
EXPECTED_STATUS_FILE="${INPUT_FILE%.*}.status"
if [[ -f "$EXPECTED_STATUS_FILE" ]]; then
    EXPECTED_STATUS="$(<"$EXPECTED_STATUS_FILE")"
fi
RELATIVE_INPUT_FILE="${INPUT_FILE#"${srcdir:-.}"/}"
ACTUAL_RESULTS_FILE="${RELATIVE_INPUT_FILE%.*}.actual"
CLI_ARGS_FILE="${INPUT_FILE%.*}.args"

if [[ -f "$CLI_ARGS_FILE" ]]; then
    mapfile -t <"$CLI_ARGS_FILE"
fi

ACTUAL_STATUS=0
./ssolve --color always "${MAPFILE[@]}" "$INPUT_FILE" &>"$ACTUAL_RESULTS_FILE" || ACTUAL_STATUS=$?

ssolve_cdiff() {
    # Use delta, if it's installed, because it give better diffs
    if command -v delta &>/dev/null; then
        delta "$@"
    else
        command diff --unified --color='always' "$@"
    fi
}

ssolve_cdiff "$EXPECTED_RESULTS_FILE" "$ACTUAL_RESULTS_FILE"
if [[ "$ACTUAL_STATUS" -ne "$EXPECTED_STATUS" ]]; then
    echo "'ssolve' exited with status $ACTUAL_STATUS but test expected status $EXPECTED_STATUS" >&2
    exit 1
fi
