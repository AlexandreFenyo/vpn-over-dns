#!/bin/sh
# certbot deploy hook: copy the new certificate where the web container reads it, then reload Apache.
# Installed as /usr/local/sbin/vpnoverdns-certdeploy.sh on the vpnoverdns server.
set -eu
src=/etc/letsencrypt/live/vpnoverdns.com
dst=/opt/vpnoverdns/web/tls
install -m 644 "$src/fullchain.pem" "$dst/fullchain.pem.new"
install -m 600 "$src/privkey.pem"   "$dst/privkey.pem.new"
mv "$dst/fullchain.pem.new" "$dst/fullchain.pem"
mv "$dst/privkey.pem.new"   "$dst/privkey.pem"
cd /opt/vpnoverdns && docker compose exec -T web httpd -k graceful
echo "$(date -Is) certificate deployed and apache reloaded"
