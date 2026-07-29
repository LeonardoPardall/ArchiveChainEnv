#!/bin/bash

set -e

TYPE=$1

if [ "$TYPE" = "fccn" ]; then

    URL="http://localhost:8085"

    echo "Waiting for FCCN..."

    while true
    do
        STATUS=$(curl \
            --connect-timeout 2 \
            --max-time 2 \
            -s \
            -o /dev/null \
            -w "%{http_code}" \
            "$URL" 2>/dev/null || echo "000")

        if [ "$STATUS" = "404" ]; then
            break
        fi

        sleep 2
    done

    echo "FCCN ready"

elif [ "$TYPE" = "genesis" ]; then

    URL="http://localhost:8080/explorer/getLastBlockIndex"

    echo "Waiting for genesis block..."

    while true
    do
        RESPONSE=$(curl \
            --connect-timeout 2 \
            --max-time 2 \
            -s \
            "$URL" 2>/dev/null || true)


        if [[ "$RESPONSE" =~ ^[0-9]+$ ]]; then
            HEIGHT=$RESPONSE

            if [ "$RESPONSE" -ge 0 ]; then
                break
            fi
        fi

        sleep 10
    done

    echo "Genesis ready: height $HEIGHT"

else

    echo "Unknown healthcheck type: $TYPE"
    exit 1

fi  