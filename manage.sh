#!/bin/sh
# Account administration for the VPN-over-DNS server. Run from the directory holding docker-compose.yml.
set -eu
cd "$(dirname "$0")"

# SQL is read from stdin so that psql variables (:'name', quoted safely) are interpolated.
sql() { docker compose exec -T db psql -U vpnoverdns -d vpnoverdns -v ON_ERROR_STOP=1 -q "$@"; }

usage() {
  echo "usage: $0 {adduser USERNAME [NORMAL|TRIAL] [UUID] | passwd USERNAME | users | block USERNAME | unblock USERNAME | deluser USERNAME | psql"
  echo "        | legacy [DAYS] | v3account EMAIL [PORTS] | v3token EMAIL NAME | v3tokens | v3revoke TOKEN_ID"
  echo "        | v3quota EMAIL SIZE | v3usage | v3resetusage [EMAIL] | gdpr EMAIL}"
  echo "  adduser with an UUID recreates an old account (uuid seen in '$0 legacy') so that its old client works again"
  echo "  v3quota: monthly traffic quota (up + down through the DNS tunnel), SIZE in bytes or with a unit: 500M, 2G (powers of 10)"
  echo "  v3resetusage: sets the traffic used this month back to 0 (all accounts, or one); run by cron on the 1st of each month"
  echo "  gdpr: everything recorded about the v3 accounts (deleted ones included) of an email address (GDPR request)"
  exit 1
}

case "${1:-}" in
  adduser)
    [ $# -ge 2 ] || usage
    type=${3:-NORMAL}
    uuid=${4:-$(od -An -N8 -tx1 /dev/urandom | tr -d ' \n')}
    echo "INSERT INTO users (username, uuid, type) VALUES (:'u', :'id', :'t');" | sql -v u="$2" -v id="$uuid" -v t="$type"
    echo "user $2 created, uuid: $uuid"
    echo "client setup: vpnoverdns.pl -u $uuid"
    echo "set a password with '$0 passwd $2' to allow 'vpnoverdns.pl -i' and https://www.vpnoverdns.com/mail4hotspot/app/getuuid"
    ;;
  passwd)
    [ $# -eq 2 ] || usage
    if [ -t 0 ]; then
      stty -echo; printf "new password for %s: " "$2"; read -r pw; printf "\nagain: "; read -r pw2; stty echo; echo
      [ "$pw" = "$pw2" ] || { echo "passwords differ"; exit 1; }
    else
      read -r pw
    fi
    [ -n "$pw" ] || { echo "empty password"; exit 1; }
    # the password goes through stdin (a psql \set), never on a command line visible in ps
    esc=$(printf '%s' "$pw" | sed -e 's/\\/\\\\/g' -e "s/'/''/g")
    n=$(printf "\\\\set p '%s'\nUPDATE users SET password_hash = crypt(:'p', gen_salt('bf', 10)) WHERE username = :'u' RETURNING id;\n" "$esc" \
        | sql -t -A -v u="$2" | grep -c . || true)
    [ "$n" = 1 ] && echo "password set for $2" || { echo "no such user: $2"; exit 1; }
    ;;
  users)
    echo "SELECT username, uuid, type, password_hash IS NOT NULL AS has_password, bytes_in, bytes_out, last_seen FROM users ORDER BY id;" | sql
    ;;
  block|unblock)
    [ $# -eq 2 ] || usage
    t=BLOCKED; [ "$1" = unblock ] && t=NORMAL
    echo "UPDATE users SET type = :'t' WHERE username = :'u';" | sql -v u="$2" -v t="$t"
    ;;
  deluser)
    [ $# -eq 2 ] || usage
    echo "DELETE FROM users WHERE username = :'u';" | sql -v u="$2"
    ;;
  psql)
    shift; docker compose exec db psql -U vpnoverdns -d vpnoverdns "$@"
    ;;
  legacy)
    days=${2:-7}
    case "$days" in *[!0-9]*|"") usage ;; esac
    echo "== legacy clients (v0-v2) that sent complete messages in the last $days days; account empty = uuid unknown (lost 2015 database)"
    echo "SELECT uuid, coalesce(username, '') AS account, messages, last_command, last_resolver, first_seen::timestamp(0) AS first_seen, last_seen::timestamp(0) AS last_seen FROM legacy_clients WHERE last_seen > now() - make_interval(days => :d) ORDER BY last_seen DESC;" | sql -v d="$days"
    echo "== legacy queries per resolver and version in the last $days days (only ping/other: probes or scanners; book/write/read: real exchanges)"
    echo "SELECT resolver, version, sum(count) FILTER (WHERE kind = 'ping') AS ping, sum(count) FILTER (WHERE kind = 'book') AS book, sum(count) FILTER (WHERE kind = 'write') AS write, sum(count) FILTER (WHERE kind = 'check') AS "check", sum(count) FILTER (WHERE kind = 'read') AS read, sum(count) FILTER (WHERE kind = 'ack') AS ack, sum(count) FILTER (WHERE kind = 'other') AS other, max(last_seen)::timestamp(0) AS last_seen FROM legacy_queries WHERE day > current_date - :d GROUP BY resolver, version ORDER BY max(last_seen) DESC LIMIT 50;" | sql -v d="$days"
    ;;
  # ---- protocol v3 (accounts normally created by the portal; these are for administration and tests)
  v3account)
    [ $# -ge 2 ] || usage
    echo "INSERT INTO v3_accounts (email, allowed_ports) VALUES (:'e', :'p') RETURNING id, email, allowed_ports, quota_bytes;" \
      | sql -v e="$2" -v p="${3:-22}"
    ;;
  v3token)
    [ $# -eq 3 ] || usage
    # token = vod3_<id: 5 random bytes, base32>_<secret: 32 random bytes, base32>; only kt is stored
    gen=$(perl -MDigest::SHA=hmac_sha256_hex -e '
      sub b32 { my $b = unpack "B*", shift; $b .= "0" x ((5 - length($b) % 5) % 5);
                join "", map { ("a".."z", 2..7)[oct "0b$_"] } $b =~ /(.{5})/g }
      open my $r, "<:raw", "/dev/urandom" or die; read $r, my $id, 5; read $r, my $secret, 32;
      print b32($id), " ", b32($secret), " ", hmac_sha256_hex("vpnoverdns-v3-token", $secret), "\n";')
    set -- "$@" $gen
    n=$(echo "INSERT INTO v3_tokens (id, account_id, name, kt) SELECT :'id', id, :'n', decode(:'kt', 'hex') FROM v3_accounts WHERE email = :'e' ORDER BY id LIMIT 1 RETURNING id;" \
        | sql -t -A -v e="$2" -v n="$3" -v id="$4" -v kt="$6" | grep -c . || true)
    [ "$n" = 1 ] || { echo "no v3 account with email $2"; exit 1; }
    echo "token (shown only once): vod3_$4_$5"
    ;;
  v3tokens)
    echo "SELECT t.id, a.email, t.name, t.created_at, t.last_used, t.revoked_at FROM v3_tokens t JOIN v3_accounts a ON a.id = t.account_id ORDER BY t.created_at;" | sql
    ;;
  v3quota)
    [ $# -eq 3 ] || usage
    bytes=$(printf '%s\n' "$3" | awk '
      /^[0-9]+$/     { printf "%.0f\n", $0; exit }
      /^[0-9]+[kK]$/ { printf "%.0f\n", substr($0, 1, length($0) - 1) * 1e3; exit }
      /^[0-9]+[mM]$/ { printf "%.0f\n", substr($0, 1, length($0) - 1) * 1e6; exit }
      /^[0-9]+[gG]$/ { printf "%.0f\n", substr($0, 1, length($0) - 1) * 1e9; exit }
      /^[0-9]+[tT]$/ { printf "%.0f\n", substr($0, 1, length($0) - 1) * 1e12; exit }')
    [ -n "$bytes" ] || { echo "invalid size: $3 (examples: 100000000, 500M, 2G)"; exit 1; }
    n=$(echo "UPDATE v3_accounts SET quota_bytes = :'b' WHERE email = :'e' RETURNING id;" | sql -t -A -v e="$2" -v b="$bytes" | grep -c . || true)
    [ "$n" -ge 1 ] || { echo "no v3 account with email $2"; exit 1; }
    echo "monthly quota of $2: $bytes bytes (applied by the server within 10 seconds)"
    ;;
  v3usage)
    echo "SELECT id, email, status, round(used_bytes / 1e6, 1) AS used_mb, round(quota_bytes / 1e6, 1) AS quota_mb, CASE WHEN quota_bytes > 0 THEN round(100.0 * used_bytes / quota_bytes) END AS pct, round((bytes_up + bytes_down) / 1e6, 1) AS total_mb, usage_reset_at::timestamp(0) AS reset_at, last_seen::timestamp(0) AS last_seen FROM v3_accounts ORDER BY used_bytes DESC, id;" | sql
    ;;
  v3resetusage)
    [ $# -le 2 ] || usage
    if [ $# -eq 2 ]; then
      n=$(echo "UPDATE v3_accounts SET used_bytes = 0, usage_reset_at = now() WHERE email = :'e' RETURNING id;" | sql -t -A -v e="$2" | grep -c . || true)
      [ "$n" -ge 1 ] || { echo "no v3 account with email $2"; exit 1; }
      echo "monthly usage of $2 reset"
    else
      n=$(echo "UPDATE v3_accounts SET used_bytes = 0, usage_reset_at = now() RETURNING id;" | sql -t -A | grep -c . || true)
      echo "$(date -u '+%F %T') monthly usage reset for $n v3 accounts"
    fi
    ;;
  gdpr)
    [ $# -eq 2 ] || usage
    sql -v e="$2" <<'SQL'
\echo '== accounts'
SELECT * FROM v3_accounts WHERE email = :'e' \gx
\echo '== portal journal (sign-ins, tokens, deletion)'
SELECT l.at, l.event, l.ip, l.user_agent, l.email FROM v3_logins l WHERE l.account_id IN (SELECT id FROM v3_accounts WHERE email = :'e') OR l.email = :'e' ORDER BY l.at;
\echo '== tokens'
SELECT id, account_id, name, created_at, created_ip, last_used, revoked_at, revoked_by FROM v3_tokens WHERE account_id IN (SELECT id FROM v3_accounts WHERE email = :'e') ORDER BY created_at;
\echo '== sessions'
SELECT s.started_at, s.ended_at, s.token_id, s.resolver, s.software, s.bytes_up, s.bytes_down, s.end_reason FROM v3_sessions s WHERE s.account_id IN (SELECT id FROM v3_accounts WHERE email = :'e') ORDER BY s.started_at;
\echo '== connections'
SELECT c.opened_at, c.closed_at, c.token_id, c.host, c.port, c.address, c.result, c.bytes_up, c.bytes_down FROM v3_connections c WHERE c.account_id IN (SELECT id FROM v3_accounts WHERE email = :'e') ORDER BY c.opened_at;
SQL
    ;;
  v3revoke)
    [ $# -eq 2 ] || usage
    echo "UPDATE v3_tokens SET revoked_at = now() WHERE id = :'id' AND revoked_at IS NULL;" | sql -v id="$2"
    ;;
  *)
    usage
    ;;
esac
