#! /usr/bin/env bash

set -eE -u -o pipefail
shopt -s inherit_errexit

if [[ ${EUID} -ne 0 ]]; then
  echo "Run this script as root" >&2
  exit 1
fi

DEB_FILE=$(mktemp --suffix=.deb)
trap 'rm -f "${DEB_FILE}"' EXIT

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
