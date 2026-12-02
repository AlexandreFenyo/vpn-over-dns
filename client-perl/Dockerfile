FROM debian:trixie-slim
RUN apt-get update \
 && apt-get install -y --no-install-recommends perl libnet-dns-perl openssh-client netcat-openbsd \
      libwww-perl liblwp-protocol-https-perl libxml-simple-perl libxml-parser-perl ca-certificates \
 && rm -rf /var/lib/apt/lists/*
COPY vpnoverdns.pl vpnoverdns3.pl /usr/local/bin/
RUN useradd -m tester
USER tester
WORKDIR /home/tester
ENTRYPOINT ["perl", "/usr/local/bin/vpnoverdns.pl"]
