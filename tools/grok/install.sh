#! /usr/bin/env bash

# Installs the latest version of the Grok Build GUI from its Debian package

set -eE -u -o pipefail
shopt -s inherit_errexit

if [[ ${EUID} -ne 0 ]]; then
  echo "Run this script as root" >&2
  exit 1
fi

DEB_FILE=$(mktemp --suffix=.deb)
trap 'rm -f "${DEB_FILE}"' EXIT

# The download is only protected by HTTPS: there is no known checksum or signature to verify it with
curl \
  --proto '=https' \
  --tlsv1.2 \
  --silent \
  --show-error \
  --fail \
  --location \
  --output "${DEB_FILE}" \
  'https://api2.cursor.sh/updates/download/golden/linux-x64-deb/cursor/latest'

echo "cursor cursor/add-cursor-repo boolean false" | debconf-set-selections
DEBIAN_FRONTEND=noninteractive dpkg --install "${DEB_FILE}"
