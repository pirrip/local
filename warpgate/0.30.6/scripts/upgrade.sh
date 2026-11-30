#!/bin/bash
# Keep data ownership correct for the non-root (UID 1000) container user.
set -e

cd "$(dirname "$0")/.."

if [ -d ./data ]; then
  chown -R 1000:1000 ./data
fi
