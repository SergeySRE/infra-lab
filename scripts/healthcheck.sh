#!/usr/bin/env bash

API_URL="http://localhost:18000/health"
STATUS=0

echo "=== Infra Lab Healthcheck ==="

if curl -fsS --max-time 10 "$API_URL" > /dev/null; then
    echo "[OK] API is available"
else
    echo "[FAIL] API is unavailable"
    STATUS=1
fi

if docker compose exec -T db pg_isready -U labuser -d infra_lab > /dev/null; then
    echo "[OK] PostgreSQL is available"
else
    echo "[FAIL] PostgreSQL is unavailable"
    STATUS=1
fi

exit "$STATUS"
