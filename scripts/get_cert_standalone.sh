
#!/usr/bin/env bash
set -euo pipefail

if [ "$EUID" -ne 0 ]; then
  echo "Please run as root (sudo)." >&2
  exit 1
fi

# Load .env if present
ENV_FILE="$(dirname "$0")/../.env"
if [ -f "$ENV_FILE" ]; then
  set -a; source "$ENV_FILE"; set +a
fi

DOMAIN="${DOMAIN:-yourdomain.com}"
EMAIL="${EMAIL:-admin@example.com}"

apt-get update -y
apt-get install -y certbot

# Free ports 80/443 if occupied
systemctl stop nginx 2>/dev/null || true
systemctl stop apache2 2>/dev/null || true

# Obtain cert (non-interactive)
certbot certonly --standalone \
  --agree-tos -m "$EMAIL" --no-eff-email \
  -d "$DOMAIN" --non-interactive

ls -l "/etc/letsencrypt/live/$DOMAIN" || true

echo "\nCertificates issued. Point Harbor to:"
echo "  certificate: /etc/letsencrypt/live/$DOMAIN/fullchain.pem"
echo "  private_key: /etc/letsencrypt/live/$DOMAIN/privkey.pem"
