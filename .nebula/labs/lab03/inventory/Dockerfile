# Logistics inventory app
FROM ubuntu:24.04
LABEL maintainer="logistics-it@aurora.nebula" \
      com.nebula.app="inventory" \
      com.nebula.version="2.4"
# Copy without the build folder's permissions (Codespaces folders are world-writable)
COPY rootfs/ /tmp/rootfs/
RUN cp -r --no-preserve=mode,ownership /tmp/rootfs/. / && rm -rf /tmp/rootfs
RUN chmod 755 /opt/inventory/*.sh && mkdir -p /run/inventory /etc/inventory /var/lib/inventory
CMD ["/opt/inventory/web.sh"]
