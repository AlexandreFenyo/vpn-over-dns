#!/bin/sh
set -e
pw=$(cat /run/secrets/demo_password)
[ -n "$pw" ] || { echo "empty demo password" >&2; exit 1; }
echo "demo:$pw" | chpasswd >/dev/null
exec /usr/sbin/sshd -D -e
