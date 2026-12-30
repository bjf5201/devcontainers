#!/bin/bash

# smoke-test/test - signals individual template smoke tests to run

### Shell Settings
set -e

### Constants

TEMPLATE_ID="$1"
SRC_DIR="/tmp/${TEMPLATE_ID}"
ID_LABEL="test-container=${TEMPLATE_ID}"

### Main

echo "Running Smoke Test"

# Create cleanup command that cleans tmp files
cleanup() {
    docker container ls -aq --filter "label=${ID_LABEL}" |
        xargs -r docker container rm -f
    rm -rf -- "${SRC_DIR}"
}

# Ensure cleanup runs even when test command fails
trap cleanup EXIT

devcontainer exec --workspace-folder "${SRC_DIR}" --id-label "${ID_LABEL}" \
    /bin/sh -c '
        set -e &&
        if [ -f "test-project/test.sh" ]; then
            cd test-project &&
            bash ./test.sh
        else
            ls -a;
        fi
    '
