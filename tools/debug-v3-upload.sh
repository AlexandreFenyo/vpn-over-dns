#!/bin/sh
# Debug variant of test-v3-upload.sh (same arguments): traces the client.
TOKEN=$1
RESOLVER=$2
PORT=$3
perl /usr/local/bin/vpnoverdns3.pl -u "$TOKEN" > /dev/null
perl /usr/local/bin/vpnoverdns3.pl -d -N "$RESOLVER" -L 2099:89.167.66.209:$PORT > /tmp/u.log 2>&1 &
sleep 5
head -c 524288 /dev/urandom > /tmp/up.bin
s=$(date +%s.%N)
nc -N 127.0.0.1 2099 < /tmp/up.bin
echo "nc exit status $?"
e=$(date +%s.%N)
echo "$s $e" | awk '{ printf "elapsed %.2f s\n", $2 - $1 }'
sleep 3
grep -v "query \|answer qid" /tmp/u.log | tail -8
echo "answers: $(grep -c 'answer qid' /tmp/u.log), queries: $(grep -c 'query ' /tmp/u.log)"
