#!/bin/bash
mkdir -p ./data/initdb ./data/postgres ./data/drive ./data/record
echo "Upgrade: existing database is kept. If the new version needs a schema upgrade,"
echo "apply the SQL in guacamole-auth-jdbc/postgresql/schema/upgrade manually."
