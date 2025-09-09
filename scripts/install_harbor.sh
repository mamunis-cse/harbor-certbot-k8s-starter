
#!/usr/bin/env bash
set -euo pipefail

# Load .env if present
if [ -f "$(dirname "$0")/../.env" ]; then
  set -a; source "$(dirname "$0")/../.env"; set +a
fi

DOMAIN="${DOMAIN:-yourdomain.com}"
HARBOR_DIR="${HARBOR_DIR:-$HOME/harbor}"
HARBOR_ADMIN_PASSWORD="${HARBOR_ADMIN_PASSWORD:-ChangeThisStrongPassword}"

# Basic checks
command -v docker >/dev/null || { echo "Docker is required."; exit 1; }
if ! docker compose version >/dev/null 2>&1; then
  echo "Docker Compose v2 plugin is required (docker compose)."; exit 1
fi

cd "$HARBOR_DIR/harbor"

# Ensure harbor.yml exists
if [ ! -f harbor.yml ]; then
  cp harbor.yml.tmpl harbor.yml
fi

# Update harbor.yml minimally
CERT="/etc/letsencrypt/live/$DOMAIN/fullchain.pem"
KEY="/etc/letsencrypt/live/$DOMAIN/privkey.pem"

# Use sed to set hostname, https certs, and admin password
sed -i "s/^hostname:.*/hostname: $DOMAIN/" harbor.yml
sed -i "s|^  certificate:.*|  certificate: $CERT|" harbor.yml
sed -i "s|^  private_key:.*|  private_key: $KEY|" harbor.yml
sed -i "s/^harbor_admin_password:.*/harbor_admin_password: $HARBOR_ADMIN_PASSWORD/" harbor.yml

chmod +x install.sh
./install.sh

echo "Harbor installed. Check services: docker compose ps"
