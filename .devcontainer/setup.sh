#!/usr/bin/env bash
set -e

if ! pgrep -f "http.server 8007" >/dev/null 2>&1; then
  nohup python3 -m http.server 8007 --directory /tmp >/tmp/pcfree-http.log 2>&1 &
fi

df -h > /tmp/pcfree-df.txt
sudo mkdir -p /tmp/docker-data
printf '{\n  "data-root": "/tmp/docker-data"\n}\n' | sudo tee /etc/docker/daemon.json >/dev/null

if [ ! -f .env ]; then
  printf 'WINDOWS_USERNAME=Docker\nWINDOWS_PASSWORD=admin\nGITHUB_USER=ddddghhhh26-lgtm\n' > .env
fi

grep -qxF '.env' .gitignore || echo '.env' >> .gitignore
sudo service docker restart >/tmp/pcfree-docker-restart.log 2>&1 || true
docker info > /tmp/pcfree-docker-info.txt 2>&1 || true

if [ -e /dev/kvm ]; then
  echo KVM_OK > /tmp/pcfree-kvm.txt
else
  echo KVM_MISSING > /tmp/pcfree-kvm.txt
fi
