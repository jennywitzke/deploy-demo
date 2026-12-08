#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

docker build -t demo-app:1.0.0        --build-arg APP_VERSION=1.0.0 app
docker build -t demo-app:2.0.0        --build-arg APP_VERSION=2.0.0 app
docker build -t demo-app:2.1.0-broken --build-arg APP_VERSION=2.1.0 --build-arg BROKEN_HEALTH=true app
docker build -t demo-app:2.2.0-flaky  --build-arg APP_VERSION=2.2.0 --build-arg FAIL_RATE=0.5 app
docker build -t demo-app:2.3.0-flaky5 --build-arg APP_VERSION=2.3.0 --build-arg FAIL_RATE=0.05 app
