#!/user/bin/env bash
set -euo pipefail
cd $(dirname "$0")
source test-utils.sh

if [ "$(pnpm --version)" == "12.31.0" ]; then
    echo "The correct version of pnpm is installed. \n\t pnpm version: $(pnpm --version)"
else
    echo "pnpm v12.31.0 is not installed correctly. \n\t pnpm version: $(pnpm --version)"
fi