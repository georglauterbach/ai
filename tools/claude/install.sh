#! /usr/bin/env bash

# Installs the latest version of Claude Desktop from its Debian package

set -eE -u -o pipefail
shopt -s inherit_errexit

if [[ ${EUID} -ne 0 ]]; then
  echo "Run this script as root" >&2
  exit 1
fi

ARCH=$(dpkg --print-architecture)
# Path and SHA-256 checksum of the newest package
PACKAGE=$(curl \
  --proto '=https' \
  --tlsv1.2 \
  --silent \
  --show-error \
  --fail \
  --location \
  "https://downloads.claude.ai/claude-desktop/apt/stable/dists/stable/main/binary-${ARCH}/Packages" \
  | awk '
    /^$/          { file = checksum = "" }
    /^Filename: / { file = $2 }
    /^SHA256: /   { checksum = $2 }
    file ~ /^pool\/main\/c\/claude-desktop\/claude-desktop_/ && checksum { print file, checksum; file = "" }
  ' \
  | sort -V \
  | tail -n 1)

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
  "https://downloads.claude.ai/claude-desktop/apt/stable/${PACKAGE% *}"
sha256sum --check --quiet <<<"${PACKAGE#* }  ${DEB_FILE}"

echo 'CLAUDE_DESKTOP_ADD_REPO="false"' >/etc/default/claude-desktop
DEBIAN_FRONTEND=noninteractive dpkg --install "${DEB_FILE}"
