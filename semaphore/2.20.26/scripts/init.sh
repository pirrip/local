#!/bin/bash
# 1Panel이 설치 직후, 컨테이너 시작 전에 앱 폴더에서 실행합니다.
mkdir -p data/config data/db data/secrets

KEY_FILE=data/secrets/access_key_encryption
if [ ! -s "$KEY_FILE" ]; then
  if command -v openssl >/dev/null 2>&1; then
    openssl rand -base64 32 | tr -d '\n' > "$KEY_FILE"
  else
    head -c 32 /dev/urandom | base64 | tr -d '\n' > "$KEY_FILE"
  fi
fi

# 컨테이너 사용자 semaphore = UID 1001, GID 0
chown -R 1001:0 data
chmod 750 data/secrets
chmod 640 "$KEY_FILE"
