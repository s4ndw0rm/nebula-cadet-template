#!/usr/bin/env bash
# Decoy content of Lab 02 (no flags here: flags are personal and planted at start time).
set -euo pipefail
H=/home/cadet
M=/home/moreau
chmod 755 /opt/moreau/bin/moreau-sync /usr/local/bin/sync-status

# ---------- prompt
cat >> $H/.bashrc <<'RC'
PS1='\[\e[1;35m\]\u@\h\[\e[0m\]:\[\e[1;36m\]\w\[\e[0m\]\$ '
alias ll='ls -la'
RC

# ---------- Moreau's home (some parts private on purpose)
chmod 755 $M
cat > $M/resignation_letter.txt <<'TXT'
To:      Cmdr. Amara Okafor, SOC Lead
From:    Dante Moreau, SOC Analyst
Date:    2387-03-14

Commander,

This letter is my formal resignation from the Nebula SOC, effective today.

I have asked for more people on the night shift for a year. I am tired of
being the only one who answers the 2 AM alarms. My accounts can be locked
today; I have copied my handover notes to whoever replaces me.

I wish the team the best.

Dante Moreau
TXT
mkdir -p $M/bin $M/.ssh $M/private
echo '#!/bin/sh
echo "weekly report: TODO"' > $M/bin/weekly-report.sh
echo "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIExampleKeyNotReal moreau@aurora" > $M/.ssh/authorized_keys
echo "personal notes - nothing for the station" > $M/private/notes.txt
chown -R moreau:moreau $M
chmod 644 $M/resignation_letter.txt
chmod 700 $M/.ssh $M/private
mkdir -p /var/lib/svc && echo "state=idle" > /var/lib/svc/state && chown -R svc_backup /var/lib/svc && chmod 700 /var/lib/svc

# ---------- handover folder for the cadet (notes.txt is planted, locked)
mkdir -p $H/handover_from_moreau
cat > $H/handover_from_moreau/README.txt <<'TXT'
Handover from Dante Moreau to the new analyst.

  notes.txt  - everything you need to know about this server

If you can't open it, check its permissions with:  ls -l
TXT

# ---------- decoy backups (root-owned, harmless)
echo "# old hosts file - nothing to see here" > /etc/hosts.bak
mkdir -p /var/backups && echo "dpkg status snapshot (empty)" > /var/backups/dpkg.status.bak
echo "# previous logrotate config" > /etc/logrotate.conf.bak

# ---------- lots of config files that mention "password"
mkdir -p /srv/moreau/configs
svcs=(billing cargo comms crew docking dns gateway hangar inventory medbay nav reactor shields telemetry vpn)
i=0
for s in "${svcs[@]}"; do
  for n in $(seq -w 1 16); do
    i=$((i+1))
    f=/srv/moreau/configs/${s}-${n}.conf
    {
      echo "# ${s} service configuration (node ${n})"
      echo "# password policy: rotate every 90 days, see the SOC wiki"
      echo "service_name = ${s}-${n}"
      echo "listen_port = $((8000 + i))"
      echo "log_level = info"
      if [ $((i % 3)) -eq 0 ]; then echo "password_min_length = 12"; fi
      if [ $((i % 7)) -eq 0 ]; then echo "# Password reset portal: https://intranet.aurora.nebula/reset"; fi
      if [ $((i % 40)) -eq 0 ]; then echo "ssl_password_file = /etc/ssl/private/none"; fi
      echo "owner = soc"
    } > "$f"
  done
done
chmod -R a+rX /srv/moreau

# ---------- account history log (the date that matters)
mkdir -p /var/log/nebula
cat > /var/log/nebula/accounts.log <<'TXT'
2386-11-02 09:14:07 useradd[1180]: new user: name=moreau, UID=1001, home=/home/moreau, shell=/bin/bash
2386-11-02 09:15:30 passwd[1184]: password changed for moreau
2387-01-08 10:02:51 usermod[1402]: add 'moreau' to group 'soc'
2387-03-14 18:05:10 usermod[2007]: lock password for user 'moreau' (reason: resigned)
2387-03-14 18:05:11 usermod[2008]: set login shell for 'moreau' to /usr/sbin/nologin (pending)
2387-03-20 03:12:44 useradd[2211]: new user: name=svc_backup, UID=1501, home=/nonexistent, shell=/usr/sbin/nologin, from=pts/3
2387-03-20 03:13:02 crontab[2215]: installed /etc/cron.d/svc-backup
2387-04-16 08:00:00 useradd[2601]: new user: name=cadet, UID=1000, home=/home/cadet, shell=/bin/bash
TXT
chmod 644 /var/log/nebula/accounts.log

mkdir -p /var/lib/nebula
chown -R cadet:cadet $H
