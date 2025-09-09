
#!/usr/bin/env bash
set -euo pipefail

if [ "$EUID" -ne 0 ]; then
  echo "Please run as root (sudo)." >&2
  exit 1
fi

# Load .env if present
if [ -f "$(dirname "$0")/../.env" ]; then
  set -a; source "$(dirname "$0")/../.env"; set +a
fi

HARBOR_DIR="${HARBOR_DIR:-$HOME/harbor}"
COMPOSE_FILE="$HARBOR_DIR/harbor/docker-compose.yml"

cd "$HARBOR_DIR/harbor"

echo "Stopping Harbor nginx..."
docker compose -f "$COMPOSE_FILE" stop nginx

echo "Renewing certificates..."
certbot renew --quiet

echo "Starting Harbor nginx..."
docker compose -f "$COMPOSE_FILE" start nginx

echo "Done."
