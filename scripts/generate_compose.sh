#!/bin/bash

set -e

CONFIG_FILE=$1
OUTPUT="docker-compose.generated.yml"

FRONTEND_ENABLED=$(yq '.frontend.enabled' "$CONFIG_FILE")

echo "Generating docker compose..."

cat > "$OUTPUT" <<EOF
services:

EOF

NODE_COUNT=$(yq '.archive.nodes | length' "$CONFIG_FILE")

for ((i=0; i<NODE_COUNT; i++))
do
    ID=$(yq ".archive.nodes[$i].id" "$CONFIG_FILE")
    HOST=$(yq ".archive.nodes[$i].host" "$CONFIG_FILE")
    PORT=$(yq ".archive.nodes[$i].port" "$CONFIG_FILE")

cat >> "$OUTPUT" <<EOF
  $HOST:

    image: archivechain

    container_name: $HOST

    environment:
      APP_ID: "$ID"
      PORT: "$PORT"
      CONFIG_FILE: "/configs/application${PORT}.yaml"

    volumes:
      - ./configs:/configs

    ports:
      - "$PORT:$PORT"

    networks:
      - archive-network

EOF

done

FCCN_HOST=$(yq '.fccn.host' "$CONFIG_FILE")
FCCN_PORT=$(yq '.fccn.port' "$CONFIG_FILE")

cat >> "$OUTPUT" <<EOF
  $FCCN_HOST:

    image: archivechain-fccn

    container_name: $FCCN_HOST

    environment:
      APP_ID: "$FCCN_PORT"
      PORT: "$FCCN_PORT"
      CONFIG_FILE: "/configs/application${FCCN_PORT}.yaml"

    volumes:
      - ./configs:/configs
      - ./data/archive.db:/app/ArchiveChainFCCN/fccn/files/archive.db

    ports:
      - "$FCCN_PORT:$FCCN_PORT"

    networks:
      - archive-network

EOF

if [ "$FRONTEND_ENABLED" = "true" ]; then

cat >> "$OUTPUT" <<EOF
  frontend:

    image: archivechain-frontend

    container_name: frontend

    ports:
      - "4200:4200"

    networks:
      - archive-network

    environment:
      STORAGE: "http://$FCCN_HOST:$FCCN_PORT"
      EXPLORER: "http://archiveNode0:8080"

EOF

fi

cat >> "$OUTPUT" <<EOF
networks:

  archive-network:

EOF

echo "Generated $OUTPUT"