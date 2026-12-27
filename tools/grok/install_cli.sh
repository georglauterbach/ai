#! /usr/bin/env bash

# Installs the Grok Build TUI with the official installer

set -eE -u -o pipefail
shopt -s inherit_errexit

INSTALLER=$(mktemp)
trap 'rm -f "${INSTALLER}"' EXIT

# The download is only protected by HTTPS: there is no known checksum or signature to verify it with
curl \
  --proto '=https' \
  --tlsv1.2 \
  --silent \
  --show-error \
  --fail \
  --location \
  --output "${INSTALLER}" \
  'https://grok.com/product/build/install.sh'

bash "${INSTALLER}"
