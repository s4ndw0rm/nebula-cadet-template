#!/usr/bin/env bash
# Builds the Lab 04 workstation.
set -euo pipefail
H=/home/cadet

cat >> $H/.bashrc <<'RC'
PS1='\[\e[1;35m\]\u@\h\[\e[0m\]:\[\e[1;36m\]\w\[\e[0m\]\$ '
alias ll='ls -la'
RC

cat > $H/captures/README.txt <<'TXT'
Hi Commander, hi cadets!

Here's the capture you asked for: everything on the station segment
between 02:00 and 02:05 (2387-04-17). Read it with:

    tcpdump -r gw03-0200.pcapng -n

The station hosts you will see most:
    10.3.0.1    router
    10.3.0.3    gw-03 (comms gateway)
    10.3.0.53   DNS resolver
    10.3.0.80   intranet web server

Happy hunting!
- Sven (Network Engineering)
TXT

chown -R cadet:cadet $H
chmod 444 $H/captures/gw03-0200.pcapng
