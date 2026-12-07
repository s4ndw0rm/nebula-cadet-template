#!/bin/sh
# inventory-web: waits until the station hands it its startup token, then serves.
while [ ! -s /run/inventory/token ]; do sleep 1; done
echo "[2387-04-17 06:00:01] inventory-web 2.4 starting"
echo "[2387-04-17 06:00:01] manifest: /opt/inventory/manifest.yml"
echo "[2387-04-17 06:00:02] database: inventory-db ... connected"
echo "[2387-04-17 06:00:02] startup token: $(cat /run/inventory/token)"
echo "[2387-04-17 06:00:02] listening on :8080"
echo "[2387-04-17 06:01:14] GET /api/items 200"
echo "[2387-04-17 06:03:52] GET /api/items/7731 200"
echo "[2387-04-17 06:05:09] GET /api/crates 200"
echo "[2387-04-17 06:05:10] GET /health 200"
echo "[2387-04-17 06:08:33] GET /api/manifests 200"
while true; do sleep 3600 & wait $!; done
