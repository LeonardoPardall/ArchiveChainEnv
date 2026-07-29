#!/bin/bash

set -e


CONFIG="archiveConfig.yaml"

echo "[1/6] Cleaning previous network"

docker compose \
    -f docker-compose.generated.yml \
    down \
    --remove-orphans 2>/dev/null || true

echo "[2/6] Generating configs"

./scripts/generate_configs.sh $CONFIG


echo "[3/6] Generating compose"

./scripts/generate_compose.sh $CONFIG



echo "[4/6] Starting FCCN"


docker compose \
    -f docker-compose.generated.yml \
    up -d fccn



./scripts/healthcheck.sh fccn



echo "[5/6] Starting Timelord"


docker compose \
    -f docker-compose.generated.yml \
    up -d archiveNode0



./scripts/healthcheck.sh genesis

sleep 15



echo "[6/6] Starting remaining nodes"


docker compose \
    -f docker-compose.generated.yml \
    up -d frontend archiveNode1  

sleep 15

docker compose \
    -f docker-compose.generated.yml \
    up -d archiveNode2  



echo
echo "ArchiveChain network running"