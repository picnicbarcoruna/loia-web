#!/bin/bash
# Publica la web nueva en source/public (la antigua queda en source/public-antigua)
set -e
cd ~
ls ~/copias/web-antigua-*.tgz >/dev/null
rm -rf web-nueva.tmp && mkdir web-nueva.tmp
tar xzf loia-deploy.tgz -C web-nueva.tmp
[ -d source/public/documents ] && cp -r source/public/documents web-nueva.tmp/
[ -e source/public-antigua ] && { echo "YA EXISTE public-antigua"; exit 1; }
mv source/public source/public-antigua
mv web-nueva.tmp source/public
ls -la www/
echo PUBLICADO-OK
