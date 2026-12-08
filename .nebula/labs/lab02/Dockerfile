# Lab 02 - Linux II: "The Abandoned Server"
# Started with:  ctf start lab02
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      less file nano vim-tiny tree procps psmisc ncurses-bin bash-completion \
 && rm -rf /var/lib/apt/lists/*

RUN (userdel -r ubuntu 2>/dev/null || true) \
 && useradd -m -s /bin/bash -u 1000 cadet \
 && useradd -m -s /bin/bash -u 1001 -c "Dante Moreau" moreau \
 && useradd -r -M -s /usr/sbin/nologin -u 1501 -c "Backup service" -d /nonexistent svc_backup

# Copy without the build folder's permissions (Codespaces folders are world-writable)
COPY rootfs/ /tmp/rootfs/
RUN cp -r --no-preserve=mode,ownership /tmp/rootfs/. / && rm -rf /tmp/rootfs
RUN chmod 755 /etc/profile.d/99-nebula.sh \
 && bash /opt/nebula/build-scenario.sh \
 && rm -rf /opt/nebula

WORKDIR /home/cadet
CMD ["sleep", "infinity"]
