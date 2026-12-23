#! /usr/bin/env bash

set -eE -u -o pipefail
shopt -s inherit_errexit

INSTALLER=$(mktemp)
trap 'rm -f "${INSTALLER}"' EXIT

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
