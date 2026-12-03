#!/bin/bash

# The passbolt CE image generates its server OpenPGP key and JWT keypair on first
# start as www-data (uid/gid 33). Bind-mounted folders created by Docker are owned
# by root, so key generation would fail. Create them with the right owner first.
# Source: https://github.com/passbolt/passbolt_docker/blob/master/scripts/entrypoint/docker-entrypoint.sh

set -euo pipefail

mkdir -p data/gpg data/jwt
chown 33:33 data/gpg data/jwt
chmod 770 data/gpg data/jwt
