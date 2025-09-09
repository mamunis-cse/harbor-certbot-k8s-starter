
#!/usr/bin/env bash
set -euo pipefail

# Load .env if present
if [ -f "$(dirname "$0")/../.env" ]; then
  set -a; source "$(dirname "$0")/../.env"; set +a
fi

DOMAIN="${DOMAIN:-yourdomain.com}"
PROJECT_NAME="${PROJECT_NAME:-library}"
ROBOT_USERNAME=${ROBOT_USERNAME:-}
ROBOT_TOKEN=${ROBOT_TOKEN:-}

if [ -z "${ROBOT_USERNAME}" ] || [ -z "${ROBOT_TOKEN}" ]; then
  echo "Please set ROBOT_USERNAME and ROBOT_TOKEN in .env" >&2
  exit 1
end

IMAGE_SRC="nginx:latest"
IMAGE_DST="$DOMAIN/$PROJECT_NAME/nginx:latest"

echo "Logging into $DOMAIN as $ROBOT_USERNAME"
echo "$ROBOT_TOKEN" | docker login "$DOMAIN" -u "$ROBOT_USERNAME" --password-stdin

docker pull "$IMAGE_SRC"
docker tag "$IMAGE_SRC" "$IMAGE_DST"
docker push "$IMAGE_DST"

echo "Pushed: $IMAGE_DST"
