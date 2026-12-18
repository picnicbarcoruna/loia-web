#!/bin/bash
# Copia de seguridad de la web antigua de loiasaf.com (no toca el correo)
set -e
cd ~
D=$(date +%Y%m%d-%H%M)
mkdir -p ~/copias
tar czf ~/copias/web-antigua-$D.tgz source
readlink www > ~/copias/www-enlace-antes.txt
if grep -q '^DB_CONNECTION=mysql' source/.env 2>/dev/null; then
  v(){ grep -E "^$1=" source/.env | head -1 | cut -d= -f2- | sed -e 's/^"//' -e 's/"$//'; }
  MYSQL_PWD="$(v DB_PASSWORD)" mysqldump --no-tablespaces -h "$(v DB_HOST)" -P "$(v DB_PORT)" -u "$(v DB_USERNAME)" "$(v DB_DATABASE)" | gzip > ~/copias/bd-$D.sql.gz
fi
echo "BD: $(grep '^DB_CONNECTION' source/.env 2>/dev/null)"
ls -la ~/copias
echo COPIA-OK
