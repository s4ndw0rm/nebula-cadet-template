# Lab 04 - Protocols: "Listening to the Gateway"
# Started with:  ctf start lab04
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update \
 && echo "wireshark-common wireshark-common/install-setuid boolean false" | debconf-set-selections \
 && apt-get install -y --no-install-recommends \
      sudo less file nano vim-tiny procps tcpdump tshark netcat-openbsd iproute2 ncurses-bin bash-completion \
 && rm -rf /var/lib/apt/lists/*

RUN (userdel -r ubuntu 2>/dev/null || true) \
 && useradd -m -s /bin/bash -u 1000 cadet

COPY rootfs/ /
RUN chmod 755 /etc/profile.d/99-nebula.sh \
 && chmod 440 /etc/sudoers.d/capture \
 && bash /opt/nebula/build-scenario.sh \
 && rm -rf /opt/nebula

WORKDIR /home/cadet
CMD ["sleep", "infinity"]
