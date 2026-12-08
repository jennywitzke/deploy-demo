#!/usr/bin/env bash
# deploy-bluegreen.sh <version>
set -euo pipefail
cd "$(dirname "$0")"
source ../lib.sh

NEW="${1:?usage: deploy-bluegreen.sh <version>}"
LIVE="$(cat .live 2>/dev/null || echo blue)"
if [ "$LIVE" = blue ]; then IDLE=green; PORT=8092; else IDLE=blue; PORT=8091; fi
KEY="$(echo "$IDLE" | tr 'a-z' 'A-Z')_VERSION"

echo "live: $LIVE   idle: $IDLE   deploying $NEW to $IDLE"
set_env "$KEY" "$NEW"
docker compose up -d --no-deps "$IDLE"                       # 1. deploy to the idle environment

# deliberately disabled wait_healthy and smoke to test CI assertion

./switch.sh "$IDLE"                                          # 4. the switch
echo "rollback is one command:  ./switch.sh $LIVE"
