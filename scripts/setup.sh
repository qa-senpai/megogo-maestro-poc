#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
version=2.14.0
checksum=8ec4d45b57d8fe1cabac5063fba93fe8badd1b0768a01918be2c192b28b96500
mkdir -p .tools
if [[ ! -x .tools/maestro-$version/bin/maestro ]]; then
  tmp=$(mktemp -d .tools/install.XXXXXX)
  trap 'rm -rf "$tmp"' EXIT
  curl -fLsS --retry 2 -o "$tmp/maestro.zip" \
    "https://github.com/mobile-dev-inc/Maestro/releases/download/cli-$version/maestro.zip"
  echo "$checksum  $tmp/maestro.zip" | shasum -a 256 -c -
  unzip -q "$tmp/maestro.zip" -d "$tmp"
  chmod +x "$tmp/maestro/bin/maestro"
  mv "$tmp/maestro" ".tools/maestro-$version"
fi
ln -sfn "maestro-$version" .tools/maestro
