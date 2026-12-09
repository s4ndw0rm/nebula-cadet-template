#!/usr/bin/env bash
# Builds the Lab 05 database server.
set -euo pipefail
H=/home/cadet

cat >> $H/.bashrc <<'RC'
PS1='\[\e[1;35m\]\u@\h\[\e[0m\]:\[\e[1;36m\]\w\[\e[0m\]\$ '
alias ll='ls -la'
RC

cat > $H/README.txt <<'TXT'
Welcome to aurora-db01, the customer database server.

You have READ-ONLY access to the database. No password is needed:
the server recognises you by your Linux user. Connect with:

    mariadb

Type  exit  (or press Ctrl+D) to leave the database.
The approved access list is in /srv/db/ACCESS_POLICY.txt
TXT
chown -R cadet:cadet $H

# load the database
mkdir -p /run/mysqld && chown mysql:mysql /run/mysqld
/usr/sbin/mariadbd --user=mysql --skip-networking &
for i in $(seq 1 30); do mariadb -e "SELECT 1" >/dev/null 2>&1 && break; sleep 1; done
mariadb < /opt/nebula/aurora.sql
mariadb-admin shutdown
