#!/bin/sh
# Starts the services of one Level 3 machine.
case "$1" in
  ns1)
    exec named -g -u bind -c /etc/bind/named.conf ;;
  intranet)
    exec python3 /opt/aurora/web.py 80 /opt/aurora/www "nginx/1.24.0 (Ubuntu)" ;;
  ops01)
    /usr/sbin/sshd
    mkdir -p /srv/telemetry
    exec python3 /opt/aurora/web.py 47017 /srv/telemetry "lighttpd/1.4.74" ;;
  gw03)
    exec /usr/sbin/sshd -D ;;
  console)
    /usr/sbin/sshd
    mkdir -p /srv/console
    exec python3 /opt/aurora/web.py 8080 /srv/console "lighttpd/1.4.74" "X-Console: sync-console/0.4" "X-Console-Owner: s.l." ;;
  whois)
    exec python3 /opt/aurora/whois.py ;;
  *)
    exec sleep infinity ;;
esac
