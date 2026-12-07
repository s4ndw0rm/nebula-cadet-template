#!/bin/sh
# inventory-db: a (very) simulated database. Its configuration lives in $INVENTORY_DB_CONFIG.
echo "[2387-04-17 05:59:58] inventory-db starting"
echo "[2387-04-17 05:59:59] reading configuration from ${INVENTORY_DB_CONFIG:-unknown}"
echo "[2387-04-17 06:00:00] ready for connections"
while true; do sleep 3600 & wait $!; done
