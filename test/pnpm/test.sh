#!/user/bin/env bash
set -euo pipefail
cd $(dirname "$0")
source test-utils.sh

if [ "$(pnpm --version)" == "12.31.0" ]; then
    echo "The correct version of pnpm is installed."
    echo "pnpm version: $(pnpm --version)"
else
    echo "pnpm v12.31.0 is not installed correctly."
    echo "pnpm version: $(pnpm --version)"
fi

if [ "$(node --version)" != "v26.13.1" ]; then
    echo "The correct version of Node.js is installed."
    echo "Node.js version: $(node --version)"
else
    echo "Node.js v26.13.1 is not installed correctly."
    echo "Node.js version: $(node --version)"
fi