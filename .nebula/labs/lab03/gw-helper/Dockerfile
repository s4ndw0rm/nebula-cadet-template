# gw-helper
FROM ubuntu:24.04
LABEL maintainer="netops@aurora.nebula" \
      com.nebula.description="gateway sync helper" \
      com.nebula.config="/etc/gw-helper/helper.conf"
# Copy without the build folder's permissions (Codespaces folders are world-writable)
COPY rootfs/ /tmp/rootfs/
RUN cp -r --no-preserve=mode,ownership /tmp/rootfs/. / && rm -rf /tmp/rootfs
RUN chmod 755 /usr/local/bin/gw-helper && mkdir -p /etc/gw-helper \
 && head -c 96 /dev/urandom | base64 > /etc/gw-helper/zone.enc
CMD ["/usr/local/bin/gw-helper", "--upstream", "gw-03.aurora.nebula", "--window", "02:00-03:00", "--zone-file", "/etc/gw-helper/zone.enc"]
