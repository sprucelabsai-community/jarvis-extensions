#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
TOOL_NAME="${1:?Tool name required. Usage: ./main.sh <tool_name> [json_input]}"
INPUT="${2:-'{}'}"

case "$TOOL_NAME" in
    echo)    exec "$SCRIPT_DIR/scripts/echo.sh" "$INPUT" ;;
    fail)    exec "$SCRIPT_DIR/scripts/fail.sh" "$INPUT" ;;
    setup)   echo "No setup required for test-echo." && exit 0 ;;
    --help)
        echo "test-echo -- Dummy extension for testing the extension pipeline"
        echo ""
        echo "Tools:"
        echo "  echo    Echo a message back with a timestamp"
        echo "  fail    Always fails (for testing error handling)"
        echo ""
        echo "Commands:"
        echo "  setup   No-op for this extension"
        echo "  --help  Show this help message"
        exit 0
        ;;
    *)
        echo "{\"error\": \"Unknown tool: $TOOL_NAME\", \"hint\": \"Run ./main.sh --help for available tools\"}" >&2
        exit 1
        ;;
esac
