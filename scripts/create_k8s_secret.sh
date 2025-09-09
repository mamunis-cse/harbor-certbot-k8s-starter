
#!/usr/bin/env bash
set -euo pipefail

# Load .env if present
if [ -f "$(dirname "$0")/../.env" ]; then
  set -a; source "$(dirname "$0")/../.env"; set +a
fi

NAMESPACE="${NAMESPACE:-nginx-demo}"
DOMAIN="${DOMAIN:-yourdomain.com}"
ROBOT_USERNAME=${ROBOT_USERNAME:-}
ROBOT_TOKEN=${ROBOT_TOKEN:-}

if [ -z "${ROBOT_USERNAME}" ] || [ -z "${ROBOT_TOKEN}" ]; then
  echo "Please set ROBOT_USERNAME and ROBOT_TOKEN in .env" >&2
  exit 1
fi

kubectl get ns "$NAMESPACE" >/dev/null 2>&1 || kubectl create namespace "$NAMESPACE"

kubectl delete secret harbor-secret -n "$NAMESPACE" >/dev/null 2>&1 || true

kubectl create secret docker-registry harbor-secret \
  --docker-server="$DOMAIN" \
  --docker-username="$ROBOT_USERNAME" \
  --docker-password="$ROBOT_TOKEN" \
  --docker-email="admin@example.com" \
  -n "$NAMESPACE"

echo "Created secret 'harbor-secret' in namespace $NAMESPACE"
