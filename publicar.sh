#!/bin/bash
# Publica la web nueva cambiando el enlace www (reversible con volver.sh)
set -e
cd ~
ls ~/copias/web-antigua-*.tgz >/dev/null
rm -rf web-nueva.tmp && mkdir web-nueva.tmp
tar xzf loia-deploy.tgz -C web-nueva.tmp
[ -d source/public/documents ] && cp -r source/public/documents web-nueva.tmp/
rm -rf web-nueva.old; [ -d web-nueva ] && mv web-nueva web-nueva.old
mv web-nueva.tmp web-nueva
ln -sfn /home/loiasaf/web-nueva www
ls -la www; ls -la www/
echo PUBLICADO-OK
