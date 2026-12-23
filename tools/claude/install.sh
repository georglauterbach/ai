#! /usr/bin/env bash

set -eE -u -o pipefail
shopt -s inherit_errexit

if [[ ${EUID} -ne 0 ]]; then
  echo "Run this script as root" >&2
  exit 1
fi

ARCH=$(dpkg --print-architecture)
URI_FILE_NAME=$(curl \
  --proto '=https' \
  --tlsv1.2 \
  --silent \
  --fail \
  --location \
  "https://downloads.claude.ai/claude-desktop/apt/stable/dists/stable/main/binary-${ARCH}/Packages" \
  | grep '^Filename: pool/main/c/claude-desktop/claude-desktop_' \
  | sort -V \
  | tail -n 1 \
  | cut -d ' ' -f 2)

DEB_FILE=$(mktemp --suffix=.deb)
trap 'rm -f "${DEB_FILE}"' EXIT

curl \
  --proto '=https' \
  --tlsv1.2 \
  --silent \
  --show-error \
  --fail \
  --location \
  --remote-name \
  --output "${DEB_FILE}" \
  "https://downloads.claude.ai/claude-desktop/apt/stable/${URI_FILE_NAME}"

echo 'CLAUDE_DESKTOP_ADD_REPO="false"' >/etc/default/claude-desktop
DEBIAN_FRONTEND=noninteractive dpkg --install "${DEB_FILE}"
