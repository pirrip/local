#!/bin/bash
# Warpgate first-run setup for 1Panel.
# The official image is distroless (no shell), so setup runs here on the host
# in a one-off container before docker compose starts the service.
set -e

cd "$(dirname "$0")/.."

if [ -f ./.env ]; then
  set -a
  # shellcheck disable=SC1091
  source ./.env
  set +a
else
  echo "Error: .env file not found."
  exit 1
fi

IMAGE=$(grep -m1 -E '^\s*image:' docker-compose.yml | awk '{print $2}')
DATA_DIR="$(pwd)/data"

mkdir -p "$DATA_DIR"
# The container runs as user "warpgate" (UID/GID 1000)
chown -R 1000:1000 "$DATA_DIR"

if [ -f "$DATA_DIR/warpgate.yaml" ]; then
  echo "warpgate.yaml already exists, skipping setup."
  exit 0
fi

ARGS=(
  unattended-setup
  --data-path /data
  --listen-address 0.0.0.0
  --http-port 8888
  --ssh-port 2222
  --mysql-port 33306
  --postgres-port 55432
  --if-config-exists skip
)

if [ "${WARPGATE_RECORD_SESSIONS}" = "true" ]; then
  ARGS+=(--record-sessions)
fi

if [ -n "${WARPGATE_EXTERNAL_HOST}" ]; then
  ARGS+=(--external-host "${WARPGATE_EXTERNAL_HOST}")
fi

docker run --rm \
  -v "$DATA_DIR:/data" \
  -e WARPGATE_ADMIN_PASSWORD \
  "$IMAGE" "${ARGS[@]}"

echo "Warpgate setup finished. Log in as 'admin' at https://<host>:${PANEL_APP_PORT_HTTP}/@warpgate"
