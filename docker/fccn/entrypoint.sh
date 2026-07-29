#!/bin/bash

set -e

exec mvn spring-boot:run \
    -Dspring-boot.run.arguments="\
--app.id=${APP_ID} \
--spring.config.location=file:${CONFIG_FILE} \
--server.port=${PORT}"