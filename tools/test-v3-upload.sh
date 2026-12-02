#!/bin/sh
# Upstream throughput test of the v3 Perl client, run inside the client container:
#   docker compose run --rm -T -v $PWD/tools:/tools:ro --entrypoint sh client /tools/test-v3-upload.sh TOKEN RESOLVER PORT
# Sends 512 KB through the tunnel to a TCP sink listening on 89.167.66.209:PORT; the sink closes when it has
# read everything, so the elapsed time covers the whole upload.
TOKEN=$1
RESOLVER=$2
PORT=$3
perl /usr/local/bin/vpnoverdns3.pl -u "$TOKEN" > /dev/null
perl /usr/local/bin/vpnoverdns3.pl -v -N "$RESOLVER" -L 2099:89.167.66.209:$PORT > /tmp/u.log 2>&1 &
PID=$!
sleep 7
head -c 524288 /dev/urandom > /tmp/up.bin
s=$(date +%s.%N)
timeout 300 nc -N 127.0.0.1 2099 < /tmp/up.bin > /dev/null
e=$(date +%s.%N)
kill $PID 2>/dev/null
echo "$s $e" | awk '{ printf "sent 524288 bytes in %.1f s: %.1f KB/s\n", $2 - $1, 512 / ($2 - $1) }'
