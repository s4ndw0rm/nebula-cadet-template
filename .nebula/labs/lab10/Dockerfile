FROM ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update \
 && apt-get install -y --no-install-recommends nmap dnsutils whois libimage-exiftool-perl libarchive-zip-perl dirb curl netbase \
      netcat-openbsd iputils-ping sudo less nano ca-certificates \
 && rm -rf /var/lib/apt/lists/* \
 && useradd -m -s /bin/bash cadet
COPY rootfs/ /tmp/rootfs/
RUN cp -r --no-preserve=mode,ownership /tmp/rootfs/. / && rm -rf /tmp/rootfs \
 && chmod 440 /etc/sudoers.d/cadet && chmod 755 /etc/profile.d/99-nebula.sh \
 && mkdir -p /home/cadet/loot && chown -R cadet:cadet /home/cadet
CMD ["sleep", "infinity"]
