#!/bin/bash

set -e

CONFIG_FILE="archiveConfig.yaml"

FrontEnd_ENABLED=$(yq '.frontend.enabled' "$CONFIG_FILE")

echo "================================"
echo " Building ArchiveChain images"
echo "================================"

if [ "$FrontEnd_ENABLED" = "true" ]; then
    docker compose build
else
    docker compose build archiveNode0 fccn
fi

echo
echo "Build completed successfully."