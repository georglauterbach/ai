#! /usr/bin/env bash

set -eE -u -o pipefail
shopt -s inherit_errexit

curl -sSfL https://grok.com/product/build/install.sh | bash
