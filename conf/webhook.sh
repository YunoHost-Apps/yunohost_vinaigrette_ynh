#!/usr/bin/env bash
set -Eeuo pipefail

INSTALL_DIR="__INSTALL_DIR__"
WEBHOOK_FILE="$GITHUB_WEBHOOK_CONTENT_FILE"
GITHUB_TOKEN="$(cat "$INSTALL_DIR/github_token")"

"$INSTALL_DIR/venv/vinaigrette-webhook" \
    -vv \
    --github-token "$GITHUB_TOKEN" \
    --webhook-file "$WEBHOOK_FILE" \
    --workdir "$INSTALL_DIR/work" \
    --repository "$INSTALL_DIR/www/debian"
