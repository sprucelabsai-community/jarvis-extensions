#!/usr/bin/env bash
set -euo pipefail

INPUT="${1:-'{}'}"
MESSAGE=$(echo "$INPUT" | jq -r '.message // "no message provided"')
TIMESTAMP=$(date -u +"%Y-%m-%dT%H:%M:%SZ")

echo "{\"echoed\": \"$MESSAGE\", \"timestamp\": \"$TIMESTAMP\", \"extension\": \"test-echo\"}"
