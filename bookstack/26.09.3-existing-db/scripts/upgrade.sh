#!/bin/bash

# BookStack (Laravel) requires a persistent APP_KEY.
# Generate it once and keep it in ./data so it survives upgrades and rebuilds.
mkdir -p ./data

if [ ! -s ./data/app_key.env ]; then
  KEY=$(head -c 32 /dev/urandom | base64 | tr -d '\n')
  echo "APP_KEY=base64:${KEY}" > ./data/app_key.env
  chmod 600 ./data/app_key.env
fi

chown -R 1000:1000 ./data
