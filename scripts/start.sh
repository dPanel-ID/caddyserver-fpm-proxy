#!/bin/bash

export CURRENT_DIR=$(pwd)
export LINUX_USER=$(whoami)
export APP_NAME=$(basename "$CURRENT_DIR")

# Load environment variables dari .env jika ada
if [ -f "${CURRENT_DIR}/.env" ]; then
  set -a
  # shellcheck source=../.env
  source "${CURRENT_DIR}/.env"
  set +a
  echo "[start] .env loaded"
fi

caddy run --config Caddyfile