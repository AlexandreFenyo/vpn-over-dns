#!/bin/sh
# Command line matrix of both Perl clients: every invalid combination must be rejected before any network access
# (exit 2 and a clear message), every valid one must pass the checks.
# Run on the server, from /opt/vpnoverdns:  ./tools/test-perl-options.sh
# (valid combinations really run for a few seconds against the server, through PUBLIC_IP).
cd "$(dirname "$0")/.." || exit 1
. ./.env
TOKEN=$(grep -o 'vod3_[a-z2-7_]*' /root/test-v3-token.txt | head -1)
docker compose --profile test build -q client >/dev/null || exit 1
docker compose run --rm -T -e PUBLIC_IP="$PUBLIC_IP" -e TOKEN="$TOKEN" --entrypoint sh client -s <<'EOF'
cd /tmp
V2="perl /usr/local/bin/vpnoverdns.pl"
V3="perl /usr/local/bin/vpnoverdns3.pl"
export RES_NAMESERVERS=$PUBLIC_IP VPNOVERDNS_RESOLVER=$PUBLIC_IP
pass=0; fail=0

# bad CLIENT "ARGS" "expected message part": must exit 2 at once, with the message
bad() {
  out=$(HOME=/tmp/h-bad timeout 5 $1 $2 2>&1 </dev/null); rc=$?
  if [ $rc = 2 ] && printf '%s' "$out" | grep -qF -- "$3"; then pass=$((pass+1))
  else fail=$((fail+1)); echo "FAIL (rc=$rc) ${1##*/} $2 -> expected '$3', got: $(printf '%s' "$out" | head -3)"; fi
}
# good CLIENT "ARGS" "expected output part" [HOME_CONTENT]: must pass the checks (may be stopped by the timeout)
good() {
  rm -rf /tmp/h-good; mkdir -p /tmp/h-good
  [ -n "$4" ] && { printf '%s' "$4" > /tmp/h-good/.vpnoverdns; printf '%s\n' "$4" > /tmp/h-good/.vpnoverdns3; }
  out=$(HOME=/tmp/h-good timeout 12 $1 $2 2>&1 </dev/null); rc=$?
  if [ $rc != 2 ] && ! printf '%s' "$out" | grep -qF "(see '" && { [ -z "$3" ] || printf '%s' "$out" | grep -qF -- "$3"; }; then pass=$((pass+1))
  else fail=$((fail+1)); echo "FAIL (rc=$rc) ${1##*/} $2 -> expected '$3', got: $(printf '%s' "$out" | tail -3)"; fi
}

echo "== v3"
bad  "$V3" "-v"                            "need one parameter"
bad  "$V3" "-u $TOKEN -A"                  "need only one parameter"
bad  "$V3" "-L 2222:h:22 -S h"             "need only one parameter"
bad  "$V3" "-A -r 3"                       "need only one parameter"
bad  "$V3" "-r 0"                          "-r needs a number"
bad  "$V3" "-r 3 x"                        "no argument besides"
bad  "$V3" "-u"                            "exactly one argument"
bad  "$V3" "-u a b"                        "exactly one argument"
bad  "$V3" "-u badtoken"                   "invalid token"
bad  "$V3" "-A x"                          "takes no argument"
bad  "$V3" "-A -N 1.1.1.1"                 "do not apply to -u or -A alone"
bad  "$V3" "-u $TOKEN -s"                  "do not apply to -u or -A alone"
bad  "$V3" "-S"                            "exactly one argument"
bad  "$V3" "-S a b"                        "exactly one argument"
bad  "$V3" "-S 'a;b'"                      "invalid host name"
bad  "$V3" "-L"                            "at least one"
bad  "$V3" "-L 2222"                       "invalid forwarding"
bad  "$V3" "-L 2222:h"                     "invalid forwarding"
bad  "$V3" "-L 99999:h:22"                 "invalid port"
bad  "$V3" "-L 2222:h:0"                   "invalid port"
bad  "$V3" "-L 2222:h:22 2222:k:22"        "given twice"
bad  "$V3" "-L 1.2.3.400:2222:h:22"            "invalid bind address"
bad  "$V3" "-A -L 2222:h:80"               "only allows port 22"
bad  "$V3" "-g -S h"                       "-g only applies to -L"
bad  "$V3" "-o -v -L 2222:h:22"            "-o and -C only apply to -S"
bad  "$V3" "-C date -L 2222:h:22"          "-o and -C only apply to -S"
bad  "$V3" "-p 2000 -L 2222:h:22"          "-p only applies to -S"
bad  "$V3" "-p 0 -S h"                     "-p needs a port"
bad  "$V3" "-e foo -S h"                   "unknown encoding"
bad  "$V3" "-z 100 -S h"                   "-z needs a size"
bad  "$V3" "-P 0 -S h"                     "-P needs a value"
bad  "$V3" "-a 0 -S h"                     "-a needs a value"
bad  "$V3" "-q 0 -S h"                     "-q needs a value"
bad  "$V3" "-N resolver.example -S h"      "-N needs the IP address"
bad  "$V3" "-e a -r 3"                     "do not apply to -r"
good "$V3" "-u $TOKEN"                     "token saved"
good "$V3" "-A"                            "anonymous mode saved"
good "$V3" "-r 3"                          "average rtt"
good "$V3" "-A -L 2222:127.0.0.1:22"       "tunnel ready"
good "$V3" "-A -g -L 0.0.0.0:2222:[::1]:22" "tunnel ready"
good "$V3" "-L 2222:127.0.0.1:22 2223:127.0.0.1:22" "tunnel ready" "$TOKEN"
good "$V3" "-s -e txt-b64 -z 512 -P 8 -m 64 -a 5 -q 100 -L 2222:127.0.0.1:22" "tunnel ready" "$TOKEN"
good "$V3" "-L 2222:127.0.0.1:22"          "tunnel ready" "anonymous"
good "$V3" "-A -p 2000 -S 127.0.0.1 -o -oBatchMode=yes -C true" "anonymous session"
mkdir -p /tmp/h-bad; echo anonymous > /tmp/h-bad/.vpnoverdns3      # saved anonymous mode
bad  "$V3" "-L 2222:h:80"                  "only port 22 is allowed"

echo "== v2"
rm -f /tmp/h-bad/.vpnoverdns3
bad  "$V2" "-v"                            "need one parameter"
bad  "$V2" "-u 490765367b050269 -A"        "need only one parameter"
bad  "$V2" "-i a b -L 2222:h:22"           "need only one parameter"
bad  "$V2" "-c"                            "no longer provided"
bad  "$V2" "-w"                            "no longer provided"
bad  "$V2" "-X"                            "no longer provided"
bad  "$V2" "-r 0"                          "-r needs a number"
bad  "$V2" "-r 500"                        "-r needs a number"
bad  "$V2" "-r 3 x"                        "no argument besides"
bad  "$V2" "-i"                            "exactly two arguments"
bad  "$V2" "-i a"                          "exactly two arguments"
bad  "$V2" "-u"                            "exactly one argument"
bad  "$V2" "-u 'a b'"                      "exactly one argument"
bad  "$V2" "-u a§b"                        "invalid uuid"
bad  "$V2" "-A x"                          "takes no argument"
bad  "$V2" "-A -F"                         "do not apply to -u or -A alone"
bad  "$V2" "-u 490765367b050269 -P 5"      "do not apply to -u or -A alone"
bad  "$V2" "-S"                            "exactly one argument"
bad  "$V2" "-S 'a;b'"                      "invalid host name"
bad  "$V2" "-L"                            "exactly one"
bad  "$V2" "-L 2222:h:22 2223:h:22"        "exactly one"
bad  "$V2" "-L 2222:h"                     "invalid forwarding"
bad  "$V2" "-L 2222:[::1]:22"              "invalid forwarding"
bad  "$V2" "-L 70000:h:22"                 "invalid port"
bad  "$V2" "-L 1.2.3.400:2222:h:22"            "invalid bind address"
bad  "$V2" "-g -S h"                       "-g only applies to -L"
bad  "$V2" "-o -lroot -L 2222:h:22"        "-o and -C only apply to -S"
bad  "$V2" "-p 2000 -L 2222:h:22"          "-p only applies"
bad  "$V2" "-n -S h"                       "-n only applies to -i"
bad  "$V2" "-m 31 -S h"                    "-m needs a value"
bad  "$V2" "-Y 0 -S h"                     "-Y needs a value"
bad  "$V2" "-P 0 -S h"                     "-P needs a value"
bad  "$V2" "-a 0 -S h"                     "-a needs a value"
bad  "$V2" "-R 0 -S h"                     "need positive values"
good "$V2" "-u 490765367b050269"           ""
good "$V2" "-A"                            ""
good "$V2" "-r 3"                          "rtt"
good "$V2" "-L 2222:127.0.0.1:22"          "" "490765367b050269
"
good "$V2" "-F -s -L 127.0.0.1:2222:127.0.0.1:22" "" "490765367b050269"
good "$V2" "-A -L 2222:127.0.0.1:22"       ""

echo "== $pass passed, $fail failed"
[ $fail = 0 ]
EOF
