FROM ubuntu:24.04
LABEL maintainer="d.moreau@aurora.nebula" \
      com.nebula.tool="export-tool" \
      com.nebula.version="0.3" \
      com.nebula.built="2387-03-20 03:20"
COPY export.sh /opt/export/export.sh
RUN chmod 755 /opt/export/export.sh
CMD ["/opt/export/export.sh", "--source", "customers_replica", "--batch", "24", "--window", "02:00", "--via", "gw-03.aurora.nebula"]
