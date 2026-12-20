#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
read -r serial sha sum < manifest.txt
[[ $sha =~ ^[a-f0-9]{40}$ && $sum =~ ^[a-f0-9]{64}$ ]]
echo "$sum  gemport.tar.gz" | sha256sum -c -
docker compose version
docker load -i gemport.tar.gz
docker image inspect "gemport:sha-$sha" >/dev/null
docker tag "gemport:sha-$sha" gemport:local
docker compose -p gemport -f compose.yaml up --no-build --pull never -d --wait --wait-timeout 100
curl -fsS http://127.0.0.1:8081/health
echo " 宝石商人 build-$serial 已启动，端口 8081"
