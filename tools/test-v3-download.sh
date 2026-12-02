#!/bin/sh
# Throughput test of the v3 Perl client, run inside the client container:
#   docker compose run --rm -T -v $PWD/tools:/tools:ro --entrypoint sh client /tools/test-v3-download.sh TOKEN RESOLVER [PATH]
# Downloads PATH (default: a 1 MB file in /.well-known/acme-challenge/) from the web server through the tunnel.
# The account of TOKEN must be allowed to reach port 80.
TOKEN=$1
RESOLVER=$2
P=${3:-/.well-known/acme-challenge/test-1m.bin}
perl /usr/local/bin/vpnoverdns3.pl -u "$TOKEN" > /dev/null
perl /usr/local/bin/vpnoverdns3.pl -v -N "$RESOLVER" -L 2080:89.167.66.209:80 > /tmp/t.log 2>&1 &
PID=$!
sleep 7
s=$(date +%s.%N)
# -N: half-close after the request, nc then exits as soon as the server has sent everything
printf 'GET %s HTTP/1.0\r\nHost: www.vpnoverdns.com\r\n\r\n' "$P" | timeout 300 nc -N 127.0.0.1 2080 > /tmp/out
e=$(date +%s.%N)
kill $PID 2>/dev/null
size=$(wc -c < /tmp/out)
body=$(perl -0777 -ne 's/^.*?\r\n\r\n//s; print' /tmp/out | sha256sum | cut -c1-16)
echo "$s $e $size $body" | awk '{ printf "received %d bytes (body sha256 %s) in %.1f s: %.1f KB/s\n", $3, $4, $2 - $1, $3 / 1024 / ($2 - $1) }'
sleep 2
grep -v "new local\|stream" /tmp/t.log | head -5
