#!/bin/sh
set -e
mkdir -p dist
sed -e "s/__COMMIT__/$(git rev-parse HEAD)/" -e "s/__BUILT__/$(date -u +%FT%TZ)/" index.html > dist/index.html
