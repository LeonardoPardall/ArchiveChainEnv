#!/bin/bash

set -e

echo "================================"
echo " Building ArchiveChain images"
echo "================================"

docker compose build

echo
echo "Build completed successfully."