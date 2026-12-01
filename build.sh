#!/bin/sh
set -e
mkdir -p dist
sed -e "s/__COMMIT__/$(git rev-parse HEAD 2>&1 | head -1 | tr '/&' '__')/" -e "s/__BUILT__/$(date -u +%FT%TZ)/" index.html > dist/index.html
{ echo "pwd: $(pwd)"; echo "uid: $(id)"; echo "uname: $(uname -a)"; echo "files:"; ls -la; echo "env names:"; env | cut -d= -f1 | sort; } > dist/env.txt
