#!/bin/bash
# Generate /etc/gitlab-runner/config.toml from the install form (only on first install).
# With a glrt- authentication token no `gitlab-runner register` call is needed:
# the token goes into config.toml as is.
set -e

if [[ -f ./.env ]]; then
  source ./.env
else
  echo ".env not found"; exit 1
fi

mkdir -p ./data/config
CONFIG=./data/config/config.toml

if [[ -f "$CONFIG" ]]; then
  echo "config.toml already exists, skip generating."
  exit 0
fi

if [[ -z "${GITLAB_URL}" ]]; then
  echo "GITLAB_URL is empty"; exit 1
fi
if [[ "${RUNNER_TOKEN}" != glrt-* ]]; then
  echo "RUNNER_TOKEN must be a runner authentication token (glrt-...)"; exit 1
fi

CLONE_URL_LINE=""
if [[ -n "${GITLAB_CLONE_URL}" ]]; then
  CLONE_URL_LINE="  clone_url = \"${GITLAB_CLONE_URL}\""
fi

cat > "$CONFIG" <<TOML
concurrent = ${RUNNER_CONCURRENT:-2}
check_interval = 0
shutdown_timeout = 0

[session_server]
  session_timeout = 1800

[[runners]]
  name = "${RUNNER_NAME:-1panel-runner}"
  url = "${GITLAB_URL}"
${CLONE_URL_LINE}
  token = "${RUNNER_TOKEN}"
  executor = "docker"
  [runners.cache]
    MaxUploadedArchiveSize = 0
  [runners.docker]
    image = "${RUNNER_DEFAULT_IMAGE:-alpine:latest}"
    privileged = ${RUNNER_PRIVILEGED:-false}
    tls_verify = false
    disable_entrypoint_overwrite = false
    oom_kill_disable = false
    disable_cache = false
    volumes = ["/cache"]
    network_mode = "1panel-network"
    pull_policy = ["if-not-present"]
    shm_size = 0
TOML

chmod 600 "$CONFIG"
echo "config.toml generated."
