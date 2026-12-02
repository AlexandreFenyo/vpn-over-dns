#!/bin/sh
# Configures and starts OpenDKIM then Postfix (foreground, logs on stdout).
set -eu

DOMAIN=${MAIL_DOMAIN:-vpnoverdns.com}
SELECTOR=${DKIM_SELECTOR:-s2026}
KEYS=/etc/opendkim/keys

# DKIM key: generated once, kept in the host directory mounted on $KEYS. The public part to publish in the
# zone is $KEYS/$SELECTOR.txt (see mail/README in the repository).
mkdir -p "$KEYS"
if [ ! -f "$KEYS/$SELECTOR.private" ]; then
  opendkim-genkey -b 2048 -h sha256 -d "$DOMAIN" -s "$SELECTOR" -D "$KEYS"
  echo "generated DKIM key $SELECTOR for $DOMAIN: publish $KEYS/$SELECTOR.txt"
fi
chown -R opendkim:opendkim "$KEYS"
chmod 700 "$KEYS"
chmod 600 "$KEYS/$SELECTOR.private"
grep -q '^Domain' /etc/opendkim.conf || cat >> /etc/opendkim.conf <<EOF
Domain                  $DOMAIN
Selector                $SELECTOR
KeyFile                 $KEYS/$SELECTOR.private
EOF
mkdir -p /run/opendkim
chown opendkim:opendkim /run/opendkim
opendkim -x /etc/opendkim.conf

echo "$DOMAIN" > /etc/mailname
# "No configuration" Debian install: no main.cf yet (postconf fills it, defaults apply otherwise)
[ -f /etc/postfix/main.cf ] || touch /etc/postfix/main.cf
postconf -e \
  "compatibility_level = 3.6" \
  "myhostname = $DOMAIN" \
  "mydomain = $DOMAIN" \
  "myorigin = $DOMAIN" \
  "mydestination =" \
  "local_transport = error:local delivery is disabled" \
  "inet_interfaces = all" \
  "inet_protocols = ${MAIL_INET_PROTOCOLS:-ipv4}" \
  "mynetworks_style = subnet" \
  "smtpd_relay_restrictions = permit_mynetworks, reject" \
  "smtpd_recipient_restrictions = permit_mynetworks, reject" \
  "disable_vrfy_command = yes" \
  "smtpd_banner = \$myhostname ESMTP" \
  "smtp_tls_security_level = may" \
  "smtp_tls_CAfile = /etc/ssl/certs/ca-certificates.crt" \
  "smtp_tls_loglevel = 1" \
  "smtpd_milters = inet:127.0.0.1:8891" \
  "non_smtpd_milters = inet:127.0.0.1:8891" \
  "milter_default_action = accept" \
  "message_size_limit = 10240000" \
  "maillog_file = /dev/stdout" \
  "alias_maps =" \
  "alias_database ="
# No chroot: in a container, the chrooted daemons would miss /etc/resolv.conf and the CA bundle.
postconf -F '*/*/chroot = n'
exec postfix start-fg
