#!/usr/bin/env bash
# Decoy content of Lab 03 Part A (flags are personal and planted at start time).
set -euo pipefail
H=/home/cadet

# ---------- prompt
cat >> $H/.bashrc <<'RC'
PS1='\[\e[1;35m\]\u@\h\[\e[0m\]:\[\e[1;36m\]\w\[\e[0m\]\$ '
alias ll='ls -la'
RC

# ---------- a friendly note from Network Engineering
cat > $H/README_NETOPS.txt <<'TXT'
Hi cadet, welcome to aurora-netops01!

This is the Network Engineering workstation. Useful places:

  /var/log/gw-03/       logs of the comms gateway gw-03
  /srv/netops/          inventory of every device on the station network
  /etc/nebula/dns/      configuration of the station DNS resolver

The inventory app (the one Logistics uses) runs in containers.
You can look at it from your Codespace terminal with `docker ps`.

Ping me if you get stuck. Happy hunting!
- Sven (Network Engineering)
TXT

# ---------- gateway log: thousands of boring lines (the flag is appended at the end)
mkdir -p /var/log/gw-03 /srv/netops /etc/nebula/dns /var/log/dns
awk 'BEGIN{
  srand(303);
  split("link-check route-refresh heartbeat cert-check queue-flush ntp-sync", ev, " ");
  split("ok ok ok ok ok ok ok ok ok slow", st, " ");
  t = 0;
  for (i = 1; i <= 6480; i++) {
    t += 1 + int(rand()*180);
    d = 10 + int(t/86400); s = t % 86400;
    printf "2387-04-%02d %02d:%02d:%02d gw-03 %-13s status=%s latency=%dms\n",
      d, int(s/3600), int((s%3600)/60), s%60, ev[1+int(rand()*6)], st[1+int(rand()*10)], 3+int(rand()*40);
  }
}' > /var/log/gw-03/gateway.log

# ---------- auth log: failed and accepted logins (10.3.12.77 fails the most, closely followed)
awk 'BEGIN{
  srand(77);
  n = 0;
  split("10.3.12.77:412 10.3.4.19:398 10.3.9.200:377 10.3.1.15:61 10.3.2.88:44", top, " ");
  for (k in top) { split(top[k], p, ":"); used[p[1]] = 1; for (j = 0; j < p[2]; j++) ip[++n] = p[1]; }
  m = 0;
  while (m < 70) {
    x = "10.3." int(1+rand()*14) "." int(2+rand()*250);
    if (x in used) continue;
    used[x] = 1; m++;
    c = 1+int(rand()*38); for (j = 0; j < c; j++) ip[++n] = x;
  }
  split("admin root backup operator netops guest", us, " ");
  for (i = 1; i <= n; i++) {
    t = int(rand()*7*86400); d = 10 + int(t/86400); s = t % 86400;
    printf "2387-04-%02d %02d:%02d:%02d gw-03 sshd[%d]: FAILED login user=%s from=%s\n",
      d, int(s/3600), int((s%3600)/60), s%60, 1000+int(rand()*8000), us[1+int(rand()*6)], ip[i];
  }
  for (i = 0; i < 900; i++) {
    t = int(rand()*7*86400); d = 10 + int(t/86400); s = t % 86400;
    printf "2387-04-%02d %02d:%02d:%02d gw-03 sshd[%d]: Accepted login user=netops from=10.3.0.%d\n",
      d, int(s/3600), int((s%3600)/60), s%60, 1000+int(rand()*8000), 2+int(rand()*6);
  }
}' | sort > /var/log/gw-03/auth.log

# ---------- device inventory: every row has a quarantine code; only the real one is planted later
awk 'BEGIN{
  srand(9);
  print "ip,hostname,team,status,quarantine_code";
  split("cargo crew medbay nav comms hangar docking reactor logistics soc", tm, " ");
  split("scanner printer console camera badge-reader terminal sensor panel", dv, " ");
  fixed["10.3.12.77"] = "aurora-cargo-scanner07,cargo,misconfigured: saved an old password";
  fixed["10.3.4.19"]  = "aurora-hangar-console02,hangar,ok";
  fixed["10.3.9.200"] = "aurora-medbay-panel11,medbay,ok";
  fixed["10.3.1.15"]  = "aurora-nav-terminal03,nav,ok";
  fixed["10.3.2.88"]  = "aurora-crew-printer01,crew,ok";
  for (k in fixed) rows[k] = fixed[k];
  while (length(rows) < 220) {
    x = "10.3." int(1+rand()*14) "." int(2+rand()*250);
    if (x in rows) continue;
    t = tm[1+int(rand()*10)];
    rows[x] = sprintf("aurora-%s-%s%02d,%s,ok", t, dv[1+int(rand()*8)], 1+int(rand()*30), t);
  }
  for (x in rows) {
    h = ""; for (j = 0; j < 12; j++) h = h sprintf("%x", int(rand()*16));
    printf "%s,%s,NEBULA{top_offender_found_%s}\n", x, rows[x], h;
  }
}' > /tmp/devices.body
{ head -1 /tmp/devices.body; tail -n +2 /tmp/devices.body | sort -t. -k3,3n -k4,4n; } > /srv/netops/devices.csv
rm -f /tmp/devices.body
cat > /srv/netops/README.txt <<'TXT'
devices.csv - every device on the station network.
quarantine_code: code to give the SOC when a device must be isolated.
Only the code of the device that is really causing trouble is valid.
TXT

# ---------- DNS resolver config: current version and backup (the change is in the diff)
gen_conf() {  # $1 = header line, $2 = query_log line, $3 = log_file line
  awk -v hdr="$1" -v ql="$2" -v lf="$3" 'BEGIN{
    srand(53);
    print "# Aurora Station DNS resolver - main configuration";
    print hdr;
    print "# Every setting carries a change-ref so audits can track who changed it.";
    print "";
    n = split("listen_address=10.3.0.53 listen_port=53 cache_size=4096 cache_min_ttl=60 cache_max_ttl=86400 forward_zone=aurora.nebula forward_server=10.3.0.54 upstream_gateway=gw-03.aurora.nebula dnssec=on rate_limit=200 max_udp_size=1232 prefetch=on hide_version=on edns_padding=on minimal_responses=on serve_expired=off", s, " ");
    srand(53);
    for (i = 1; i <= n; i++) {
      split(s[i], kv, "=");
      h = ""; for (j = 0; j < 12; j++) h = h sprintf("%x", int(rand()*16));
      printf "%-18s = %-22s # change-ref NEBULA{dns_log_disabled_%s}\n", kv[1], kv[2], h;
      if (kv[1] == "dnssec") { print ""; print "# --- logging ---"; print ql; print lf; print ""; print "# --- tuning ---"; }
    }
  }'
}
gen_conf "# last_modified: 2386-11-30 10:02 by dns-admin@aurora.nebula (ticket CHG-2211)" \
         "query_log          = on                     # change-ref NEBULA{dns_log_disabled_5e1c0a9b7d24}" \
         "log_file           = /var/log/dns/query.log # change-ref NEBULA{dns_log_disabled_0f3b8e2a61c9}" \
         > /etc/nebula/dns/resolver.conf.bak
# The current file is the backup with three lines changed (same change-refs everywhere else).
sed -e 's|^# last_modified: .*|# last_modified: 2387-02-09 01:47 by netops@aurora.nebula (ticket: none)|' \
    -e 's|^query_log .*|query_log          = off                    # change-ref NEBULA{dns_log_disabled_PLANTED_AT_START}|' \
    -e 's|^log_file .*|# log_file         = /var/log/dns/query.log # disabled|' \
    /etc/nebula/dns/resolver.conf.bak > /etc/nebula/dns/resolver.conf
chmod 644 /etc/nebula/dns/resolver.conf /etc/nebula/dns/resolver.conf.bak

# the query log stops abruptly on the day of the change
awk 'BEGIN{
  srand(11);
  split("intranet.aurora.nebula cargo.aurora.nebula crew.aurora.nebula mail.aurora.nebula time.aurora.nebula", dn, " ");
  t = 0;
  for (i = 0; i < 1500; i++) {
    t += 1 + int(rand()*400); if (t > 8*86400 + 6420) break;
    d = 1 + int(t/86400); s = t % 86400;
    printf "2387-02-%02d %02d:%02d:%02d query: %s A from 10.3.%d.%d\n", d, int(s/3600), int((s%3600)/60), s%60, dn[1+int(rand()*5)], 1+int(rand()*14), 2+int(rand()*250);
  }
  print "2387-02-09 01:47:03 resolver: configuration reloaded - query logging is OFF";
}' > /var/log/dns/query.log
chmod 644 /var/log/dns/query.log

# ---------- Ruiz's handover folder (private: only readable as ruiz)
mkdir -p /home/ruiz/handover
cat > /home/ruiz/handover/checklist.txt <<'TXT'
NIGHT SHIFT CHECKLIST - Level 3
[ ] Check the gw-03 dashboard every hour
[ ] Badge readers of the cargo bay: restart if offline
[ ] Coffee machine: do NOT touch the Captain's Martian blend
TXT
chown -R ruiz:ruiz /home/ruiz
chmod 700 /home/ruiz /home/ruiz/handover
chmod 600 /home/ruiz/handover/checklist.txt

chown -R cadet:cadet $H
