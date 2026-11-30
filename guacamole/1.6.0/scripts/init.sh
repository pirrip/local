#!/bin/bash
# Prepare data directories before first start.
mkdir -p ./data/initdb ./data/postgres ./data/drive ./data/record
# guacd runs as uid 1000 (guacd user); allow it to write drive/recordings
chown -R 1000:1001 ./data/drive ./data/record 2>/dev/null || chmod -R 777 ./data/drive ./data/record
echo "Guacamole data directories prepared."
