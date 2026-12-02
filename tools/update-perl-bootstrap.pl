#!/usr/bin/perl
# Publishes a new version of a Perl client in the zone file, for bootstrapping without Internet access:
#   - replaces the N.<prefix>.<zone> TXT records (base64 of the client, each source line encoded separately,
#     one TXT record per base64 line, as decoded by the command published in <record>.<zone>),
#   - updates (or creates) the record count in the <record>.<zone> TXT command,
#   - updates (or creates) the "sha256 <file>" line of sha256.<zone>,
#   - bumps the SOA serial (YYYYMMDDnn),
#   - checks that decoding the new records gives back the client byte for byte.
#
# Flavors:   v1  legacy client vpnoverdns.pl  (N.v1.src, perl.<zone>)   - default
#            v3  protocol v3 client vpnoverdns3.pl (N.v3.src, perl3.<zone>)
#
# usage: update-perl-bootstrap.pl ZONE_FILE CLIENT_FILE [v1|v3] [ZONE_APEX]
# then restart the server container (the zone is read at startup; secondaries are notified).
use strict;
use warnings;
use MIME::Base64;
use Digest::SHA qw(sha256_hex);
use POSIX qw(strftime);

my ($zonefile, $client, $flavor, $apex) = @ARGV;
die "usage: $0 ZONE_FILE CLIENT_FILE [v1|v3] [ZONE_APEX]\n" unless defined $client;
$flavor //= 'v1';
$apex //= 'vpnoverdns.com';
my %flavors = (
    v1 => { prefix => 'v1.src', record => 'perl',  file => 'vpnoverdns.pl' },
    v3 => { prefix => 'v3.src', record => 'perl3', file => 'vpnoverdns3.pl' },
);
my $f = $flavors{$flavor} or die "unknown flavor $flavor (v1 or v3)\n";
my ($prefix, $record, $file) = @$f{qw(prefix record file)};
my ($qapex, $qprefix, $qfile) = (quotemeta $apex, quotemeta $prefix, quotemeta $file);

open my $cf, '<:raw', $client or die "$client: $!\n";
my @src = <$cf>;
close $cf;
my $content = join '', @src;
die "$client contains CR characters: convert it to Unix line endings first\n" if $content =~ /\r/;

# Same encoding as the original: perl -MMIME::Base64 -ne 'print encode_base64($_);'
my @b64 = map { split /\n/, encode_base64($_) } @src;

open my $zf, '<', $zonefile or die "$zonefile: $!\n";
my @zone = <$zf>;
close $zf;

my ($ttl, $insert_at, @out) = (60, undef);
for my $line (@zone) {
    if ($line =~ /^\d+\.$qprefix\.$qapex\.\s+(\d+)\s+IN\s+TXT\s/i) {
        $ttl = $1;
        $insert_at //= scalar @out;
        next;
    }
    push @out, $line;
}
$insert_at //= scalar @out;           # first publication: appended at the end
my $i = 0;
splice @out, $insert_at, 0, map { sprintf "%d.%s.%s.\t%d\tIN\tTXT\t\"%s\"\n", $i++, $prefix, $apex, $ttl, $_ } @b64;

my $count = scalar @b64;
my $sha = sha256_hex($content);
my ($count_ok, $sha_ok, $serial_ok, $old_serial, $new_serial) = (0, 0, 0);
my $today = strftime('%Y%m%d', gmtime) * 100;
my $last_sha = -1;
for my $n (0 .. $#out) {
    local $_ = $out[$n];
    die "$record.$apex is still a csh command: convert it to sh first\n" if /^$record\.$qapex\.\s.*csh -f/i;
    $count_ok++ if /^$record\.$qapex\.\s/i && s/\[ \$i -lt \d+ \]/[ \$i -lt $count ]/;
    $last_sha = $n if /^sha256\.$qapex\.\s/i;
    $sha_ok++ if /^sha256\.$qapex\.\s/i && s/(sha256 $qfile: )[0-9a-f]{64}/$1$sha/;
    if (!$serial_ok && /^$qapex\.\s+\d+\s+IN\s+SOA\s+\S+\s+\S+\s+(\d+)\s/i) {
        $old_serial = $1;
        $new_serial = $old_serial >= $today + 1 ? $old_serial + 1 : $today + 1;
        s/(\sSOA\s+\S+\s+\S+\s+)$old_serial(\s)/$1$new_serial$2/;
        $serial_ok = 1;
    }
    $out[$n] = $_;
}
die "SOA record not found\n" unless $serial_ok;
die "several $record.$apex records\n" if $count_ok > 1;
if (!$count_ok) {
    # same one-liner as perl.<zone>: fetch the records with dig in POSIX sh (bash, dash, zsh), decode, run
    push @out, sprintf "%s.%s.\t60\tIN\tTXT\t\"i=0; while [ \$i -lt %d ]; do dig \$i.%s.%s. TXT +short; i=\$((i+1)); done | sed -e s/.// -e 's/.\$//' | perl -MMIME::Base64 -ne 'print decode_base64(\$_);' > %s; perl %s\"\n",
        $record, $apex, $count, $prefix, $apex, $file, $file;
}
if (!$sha_ok) {
    my $line = sprintf "sha256.%s.\t60\tIN\tTXT\t\"sha256 %s: %s\"\n", $apex, $file, $sha;
    if ($last_sha >= 0) { splice @out, $last_sha + 1, 0, $line; } else { push @out, $line; }
}

# Check: decode the records exactly like the published bootstrap command does.
my $decoded = '';
for (@out) {
    next unless /^(\d+)\.$qprefix\.$qapex\.\s.*TXT\s+"([^"]*)"/i;
    $decoded .= decode_base64($2);
}
die "internal error: decoded records differ from $client\n" unless $decoded eq $content;

rename $zonefile, "$zonefile.bak-$old_serial" or die "can not back up $zonefile: $!\n";
open my $wf, '>', $zonefile or die "$zonefile: $!\n";
print $wf @out;
close $wf or die "$zonefile: $!\n";

printf "%s: %d N.%s records for %s, sha256 %s, serial %s -> %s%s%s (backup: %s.bak-%s)\n",
    $zonefile, $count, $prefix, $file, $sha, $old_serial, $new_serial,
    ($count_ok ? "" : ", $record.$apex created"), ($sha_ok ? "" : ", sha256 line added"), $zonefile, $old_serial;
