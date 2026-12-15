#!/usr/bin/env bash
set -e

docker info > /tmp/pcfree-docker-info.txt 2>&1 || true

if command -v docker-compose >/dev/null 2>&1; then
  docker-compose -f windows10.yml up -d >> /tmp/pcfree-compose.log 2>&1
else
  docker compose -f windows10.yml up -d >> /tmp/pcfree-compose.log 2>&1
fi

docker ps --format '{{.Names}} {{.Status}}' > /tmp/pcfree-ps.txt 2>&1 || true
nohup python3 -m http.server 8007 --directory /tmp >/tmp/pcfree-http.log 2>&1 &
