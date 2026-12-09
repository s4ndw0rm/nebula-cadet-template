# CTF 1 - Operation Daybreak
# Started with:  ctf start ctf1
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      mariadb-server mariadb-client tcpdump python3 less file nano vim-tiny procps iproute2 ncurses-bin bash-completion \
 && rm -rf /var/lib/apt/lists/*

RUN (userdel -r ubuntu 2>/dev/null || true) \
 && useradd -m -s /bin/bash -u 1000 cadet \
 && useradd -m -s /bin/bash -u 1001 -c "Dante Moreau - SOC Analyst (resigned)" moreau

# Copy without the build folder's permissions (Codespaces folders are world-writable)
COPY rootfs/ /tmp/rootfs/
RUN cp -r --no-preserve=mode,ownership /tmp/rootfs/. / && rm -rf /tmp/rootfs
RUN chmod 755 /etc/profile.d/99-nebula.sh /usr/local/bin/aurora-db-start \
 && bash /opt/nebula/build-scenario.sh \
 && rm -rf /opt/nebula

WORKDIR /home/cadet
CMD ["/usr/local/bin/aurora-db-start"]
