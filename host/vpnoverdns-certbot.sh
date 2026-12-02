#!/bin/sh
# Let's Encrypt certificate for vpnoverdns.com + www.vpnoverdns.com, run from /etc/cron.d/vpnoverdns-certbot.
# Installed as /usr/local/sbin/vpnoverdns-certbot.sh on the vpnoverdns server.
#
# First run: the certificate is requested only once both names publicly resolve to this server
# (i.e. after the delegation has been switched at the registrar); until then the script does nothing.
# Afterwards: plain "certbot renew", which only acts within 30 days of expiry.
set -eu

. /opt/vpnoverdns/.env            # PUBLIC_IP
WEBROOT=/root/www/vpnoverdns
NAMES="vpnoverdns.com www.vpnoverdns.com"
HOOK=/usr/local/sbin/vpnoverdns-certdeploy.sh

if [ -d /etc/letsencrypt/live/vpnoverdns.com ]; then
  exec certbot renew -q --deploy-hook "$HOOK"
fi

for n in $NAMES; do
  ip=$(dig +short "$n" A @1.1.1.1 | tail -n 1)
  if [ "$ip" != "$PUBLIC_IP" ]; then
    echo "$(date -Is) $n resolves to '${ip}', not $PUBLIC_IP yet: no certificate request"
    exit 0
  fi
done

set --
for n in $NAMES; do set -- "$@" -d "$n"; done
certbot certonly -n --agree-tos --register-unsafely-without-email \
  --webroot -w "$WEBROOT" --cert-name vpnoverdns.com "$@" --deploy-hook "$HOOK"
