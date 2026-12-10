FROM ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update \
 && apt-get install -y --no-install-recommends bind9 openssh-server python3 \
 && rm -rf /var/lib/apt/lists/* \
 && mkdir -p /run/sshd && ssh-keygen -A
COPY rootfs/ /tmp/rootfs/
RUN cp -r --no-preserve=mode,ownership /tmp/rootfs/. / && rm -rf /tmp/rootfs \
 && chmod 755 /opt/aurora/role.sh /opt/aurora/*.py \
 && chown -R bind:bind /etc/bind
ENTRYPOINT ["/opt/aurora/role.sh"]
