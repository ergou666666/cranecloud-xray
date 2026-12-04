#!/bin/sh
set -e
if [ -z "$UUID" ]; then
  echo "ERROR: UUID env var is not set" >&2
  exit 1
fi
mkdir -p /usr/local/etc/xray
# Substitute UUID into the config (UUID is passed via env var, not baked in)
sed "s|\${UUID}|$UUID|g" /etc/xray/config.template.json > /usr/local/etc/xray/config.json
echo "Starting xray on :8080, ws path /tk-rail"
exec /usr/local/bin/xray -config /usr/local/etc/xray/config.json
