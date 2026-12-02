# Send-only mail relay for the services of the stack (account portal: email verification, password reset).
# Postfix signs with DKIM (OpenDKIM) and delivers directly to the recipients' MX. Never receives mail for
# the domain (the MX of vpnoverdns.com is elsewhere) and only relays for the Docker networks of the stack.
FROM debian:trixie-slim
RUN echo "postfix postfix/main_mailer_type select No configuration" | debconf-set-selections \
 && apt-get update \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
      postfix opendkim opendkim-tools ca-certificates swaks \
 && rm -rf /var/lib/apt/lists/*
COPY opendkim.conf /etc/opendkim.conf
COPY entrypoint.sh /entrypoint.sh
RUN chmod 755 /entrypoint.sh
EXPOSE 25
ENTRYPOINT ["/entrypoint.sh"]
