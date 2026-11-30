#!/bin/bash
# Generate /etc/teleport/teleport.yaml from the install form (only on first install).
set -e

if [[ -f ./.env ]]; then
  source ./.env
else
  echo ".env not found"; exit 1
fi

mkdir -p ./data/config ./data/data
CONFIG=./data/config/teleport.yaml

if [[ -f "$CONFIG" ]]; then
  echo "teleport.yaml already exists, skip generating."
  exit 0
fi

DOMAIN="${TELEPORT_PUBLIC_ADDR}"
PUB_PORT="${TELEPORT_PUBLIC_PORT:-443}"
LOG_LEVEL="${TELEPORT_LOG_LEVEL:-INFO}"

if [[ -z "$DOMAIN" ]]; then
  echo "TELEPORT_PUBLIC_ADDR is empty"; exit 1
fi

ACME_BLOCK="  acme: {}"
if [[ "${TELEPORT_TLS_MODE}" == "acme" ]]; then
  if [[ -z "${TELEPORT_ACME_EMAIL}" ]]; then
    echo "ACME mode requires TELEPORT_ACME_EMAIL"; exit 1
  fi
  ACME_BLOCK="  acme:
    enabled: true
    email: ${TELEPORT_ACME_EMAIL}"
fi

cat > "$CONFIG" <<YAML
version: v3
teleport:
  nodename: ${CONTAINER_NAME}
  data_dir: /var/lib/teleport
  log:
    output: stderr
    severity: ${LOG_LEVEL}
    format:
      output: text
  ca_pin: ""
  diag_addr: ""
auth_service:
  enabled: true
  listen_addr: 0.0.0.0:3025
  cluster_name: ${DOMAIN}
  proxy_listener_mode: multiplex
  authentication:
    type: local
    second_factors: ["otp", "webauthn"]
    webauthn:
      rp_id: ${DOMAIN}
ssh_service:
  enabled: false
proxy_service:
  enabled: true
  web_listen_addr: 0.0.0.0:3080
  public_addr: ${DOMAIN}:${PUB_PORT}
  https_keypairs: []
  https_keypairs_reload_interval: 0s
${ACME_BLOCK}
YAML

chmod 600 "$CONFIG"
echo "teleport.yaml generated."
