#!/bin/bash

set -e


CONFIG="archiveConfig.yaml"

NODE_COUNT=$(yq '.archive.nodes | length' "$CONFIG")

FRONTEND_ENABLED=$(yq '.frontend.enabled' "$CONFIG")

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

sleep 5

echo "[6/6] Starting remaining nodes"

if [ "$FRONTEND_ENABLED" = "true" ]; then
    docker compose \
        -f docker-compose.generated.yml \
        up -d frontend
fi

for ((i=1; i<NODE_COUNT; i++))
do
    docker compose \
        -f docker-compose.generated.yml \
        up -d archiveNode$i

    sleep 15
done

echo
echo "ArchiveChain network running"