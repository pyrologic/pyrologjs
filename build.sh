#!/bin/bash
set -euo pipefail

# run from the directory containing this script
cd "$(dirname "$0")"

FULL=0
for arg in "$@"; do
    case "$arg" in
        --full)
            FULL=1
            ;;
        *)
            echo "Unknown option: $arg" >&2
            echo "Usage: $0 [--full]" >&2
            exit 1
            ;;
    esac
done

if [ "$FULL" -eq 0 ] && [ ! -d node_modules ]; then
    echo "No node_modules found, assuming --full"
    FULL=1
fi

if [ "$FULL" -eq 1 ]; then
    echo "Full build: removing dist and node_modules..."
    rm -rf dist node_modules
    npm install
fi

npm run build
