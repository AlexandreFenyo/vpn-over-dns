FROM httpd:2.4
# Enable TLS and pull in the site configuration; everything else is the stock httpd.conf.
RUN sed -i \
      -e 's/^#\(LoadModule ssl_module\)/\1/' \
      -e 's/^#\(LoadModule socache_shmcb_module\)/\1/' \
      -e 's/^#\(LoadModule headers_module\)/\1/' \
      -e 's/^#\(LoadModule rewrite_module\)/\1/' \
      -e 's/^#\(LoadModule proxy_module\)/\1/' \
      -e 's/^#\(LoadModule proxy_http_module\)/\1/' \
      conf/httpd.conf \
 && echo 'Include conf/vpnoverdns.conf' >> conf/httpd.conf
COPY vpnoverdns.conf conf/vpnoverdns.conf
