# Lab 03 - Linux III + Docker: "The Silent Gateway"
# Started with:  ctf start lab03
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      sudo less file nano vim-tiny tree procps ncurses-bin bash-completion \
 && rm -rf /var/lib/apt/lists/*

RUN (userdel -r ubuntu 2>/dev/null || true) \
 && useradd -m -s /bin/bash -u 1000 cadet \
 && useradd -m -s /bin/bash -u 1002 -c "Marisol Ruiz - Onboarding" ruiz

# Copy without the build folder's permissions (Codespaces folders are world-writable)
COPY rootfs/ /tmp/rootfs/
RUN cp -r --no-preserve=mode,ownership /tmp/rootfs/. / && rm -rf /tmp/rootfs
RUN chmod 755 /etc/profile.d/99-nebula.sh \
 && chmod 440 /etc/sudoers.d/ruiz-handover \
 && bash /opt/nebula/build-scenario.sh \
 && rm -rf /opt/nebula

WORKDIR /home/cadet
CMD ["sleep", "infinity"]
