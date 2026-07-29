#!/bin/bash

echo "Stopping ArchiveChain..."

docker compose -f docker-compose.generated.yml down

echo "Stopped."