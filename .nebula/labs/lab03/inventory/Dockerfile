# Lab 03 Part B - the Logistics inventory app (two containers: web + db).
FROM ubuntu:24.04
LABEL maintainer="logistics-it@aurora.nebula" \
      com.nebula.app="inventory" \
      com.nebula.version="2.4"
COPY rootfs/ /
RUN chmod 755 /opt/inventory/*.sh && mkdir -p /run/inventory /etc/inventory /var/lib/inventory
CMD ["/opt/inventory/web.sh"]
