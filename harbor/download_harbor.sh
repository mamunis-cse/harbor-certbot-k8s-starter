
#!/usr/bin/env bash
set -euo pipefail

# Load .env if present
if [ -f "$(dirname "$0")/../.env" ]; then
  set -a; source "$(dirname "$0")/../.env"; set +a
fi

HARBOR_VERSION="${HARBOR_VERSION:-v2.14.0-rc1}"
HARBOR_DIR="${HARBOR_DIR:-$HOME/harbor}"
URL="https://github.com/goharbor/harbor/releases/download/${HARBOR_VERSION}/harbor-offline-installer-${HARBOR_VERSION}.tgz"

mkdir -p "$HARBOR_DIR"
cd "$HARBOR_DIR"

if [ ! -f "harbor-offline-installer-${HARBOR_VERSION}.tgz" ]; then
  echo "Downloading Harbor ${HARBOR_VERSION}..."
  wget -q "$URL" -O "harbor-offline-installer-${HARBOR_VERSION}.tgz"
else
  echo "Installer already present: harbor-offline-installer-${HARBOR_VERSION}.tgz"
fi

echo "Extracting..."
tar -xzf "harbor-offline-installer-${HARBOR_VERSION}.tgz" --strip-components=0

cd harbor
if [ ! -f harbor.yml ]; then
  cp harbor.yml.tmpl harbor.yml
  echo "Created harbor.yml from template. Edit it with your DOMAIN/cert paths."
fi

echo "Done. Harbor files located at: $HARBOR_DIR/harbor"
