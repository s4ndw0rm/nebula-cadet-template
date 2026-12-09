#!/usr/bin/env bash
# Builds the CTF 1 server.
set -euo pipefail
H=/home/cadet

cat >> $H/.bashrc <<'RC'
PS1='\[\e[1;35m\]\u@\h\[\e[0m\]:\[\e[1;36m\]\w\[\e[0m\]\$ '
alias ll='ls -la'
RC

cat > $H/README.txt <<'TXT'
OPERATION DAYBREAK - SOC incident workstation on aurora-srv-moreau

  ~/evidence/      tonight's capture of the station network
  /var/log/        logs of this server
  mariadb          read-only replica found on this server (no password)

From your Codespace terminal you can also look at Docker (docker images)
and at the gw-03 relay (127.0.0.1, port 7177).

Sunrise in 60 minutes.  - A. Okafor
TXT
mkdir -p $H/evidence
cp /opt/nebula/evidence/gw03-tonight.pcapng $H/evidence/
chmod 444 $H/evidence/gw03-tonight.pcapng
chown -R cadet:cadet $H

# server logs
cp /opt/nebula/auth.log /var/log/auth.log
chmod 644 /var/log/auth.log

# moreau's places
chmod 700 /home/moreau
mkdir -p /srv/moreau/old-reports /var/tmp/.cache-sync
for i in 1 2 3; do echo "SOC weekly report 2387-02-0$i" > /srv/moreau/old-reports/week0$i.txt; done
cp /opt/nebula/staging/* /var/tmp/.cache-sync/
chown -R moreau:moreau /srv/moreau /var/tmp/.cache-sync
chmod 755 /var/tmp/.cache-sync && chmod 644 /var/tmp/.cache-sync/*

# the replica database
mkdir -p /run/mysqld && chown mysql:mysql /run/mysqld
/usr/sbin/mariadbd --user=mysql --skip-networking &
for i in $(seq 1 30); do mariadb -e "SELECT 1" >/dev/null 2>&1 && break; sleep 1; done
mariadb < /opt/nebula/replica.sql
mariadb-admin shutdown
