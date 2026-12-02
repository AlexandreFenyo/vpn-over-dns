#!/bin/bash
# Runs the v3 Perl client on an old Perl (Debian squeeze: Perl 5.10.1, core modules only):
#   docker run --rm -v $PWD/client-perl/vpnoverdns3.pl:/v3.pl:ro -v $PWD/tools:/tools:ro debian/eol:squeeze \
#     /tools/test-v3-oldperl.sh TOKEN RESOLVER
TOKEN=$1
RESOLVER=$2
apt-get -qq -o Acquire::Check-Valid-Until=false update > /dev/null 2>&1
apt-get -qq -y --force-yes install perl > /dev/null 2>&1
perl -v | grep "This is"
perl -c /v3.pl
perl /v3.pl -u "$TOKEN"
perl /v3.pl -N "$RESOLVER" -r 20
perl /v3.pl -v -N "$RESOLVER" -L 2080:89.167.66.209:80 -L 2222:89.167.66.209:22 > /tmp/l 2>&1 &
sleep 6
exec 3<>/dev/tcp/127.0.0.1/2222
head -c 30 <&3
echo
exec 4<>/dev/tcp/127.0.0.1/2080
printf 'GET /.well-known/acme-challenge/test-1m.bin HTTP/1.0\r\n\r\n' >&4
s=$(date +%s.%N)
cat <&4 | tail -c 1048576 | sha256sum | cut -c1-16
e=$(date +%s.%N)
echo "$s $e" | awk '{ printf "1 MB downloaded in %.1f s\n", $2 - $1 }'
grep -v stream /tmp/l
