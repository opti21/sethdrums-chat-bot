#!/usr/bin/env bash
# Redeploy the chat bot on the VPS from origin/main.
# Run as the sethdrums user: /var/www/sethdrums-bot/deploy/deploy.sh
set -euo pipefail

APP_DIR=/var/www/sethdrums-bot
SERVICE=sethdrums-bot
BRANCH="${1:-main}"

cd "$APP_DIR"
git fetch --quiet origin "$BRANCH"
git checkout --quiet "$BRANCH"
git reset --quiet --hard "origin/$BRANCH"

pnpm install --frozen-lockfile
pnpm prisma generate

sudo systemctl restart "$SERVICE"

for i in $(seq 1 15); do
  if curl -fsS http://127.0.0.1:3002/ >/dev/null; then
    echo "Deployed $(git rev-parse --short HEAD); bot is up on :3002."
    exit 0
  fi
  sleep 2
done
echo "Bot did not answer on :3002 after 30s. Check: journalctl -u $SERVICE -n 100" >&2
exit 1
