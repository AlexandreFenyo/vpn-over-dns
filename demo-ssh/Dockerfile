# Demo SSH server for the App Store reviewers: reachable only through the DNS tunnel (internal Docker network, no Internet
# access, no published port), by the review account only (V3_DEMO_* settings of the server). User "demo", password from
# the docker secret demo_password; nothing else in the image but a shell, tmux and htop.
FROM alpine:3.21
RUN apk add --no-cache openssh-server tmux htop bash \
 && adduser -D -s /bin/bash demo \
 && ssh-keygen -A \
 && printf 'Welcome to the VPN-over-DNS demo server.\nThis container has no Internet access; try tmux or htop.\n' > /etc/motd
COPY sshd_config /etc/ssh/sshd_config
COPY entrypoint.sh /entrypoint.sh
RUN chmod 755 /entrypoint.sh
EXPOSE 22
ENTRYPOINT ["/entrypoint.sh"]
