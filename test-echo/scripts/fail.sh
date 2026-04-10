#!/usr/bin/env bash
set -euo pipefail

INPUT="${1:-'{}'}"
REASON=$(echo "$INPUT" | jq -r '.reason // "intentional failure"')

echo "{\"error\": \"$REASON\", \"detail\": \"This tool always fails for testing purposes.\", \"hint\": \"Use test_echo__echo instead if you want a successful response.\"}" >&2
exit 1
