#!/bin/bash

set -e

echo "Cleaning ArchiveChain state..."

docker compose -f docker-compose.generated.yml down

rm -rf configs/*

echo "Clean completed."