#!/usr/bin/env bash
# Builds the Lab 09 workstation.
set -euo pipefail
H=/home/cadet

cat >> $H/.bashrc <<'RC'
PS1='\[\e[1;35m\]\u@\h\[\e[0m\]:\[\e[1;36m\]\w\[\e[0m\]\$ '
alias ll='ls -la'
RC

cat > $H/README.txt <<'TXT'
SOC evidence lab - aurora-soc-crypto

  notes/       two "secret" notes found on desks
  configs/     station configuration files and their SHA256SUMS
  hashes/      a password hash from a crew terminal, and a word list
  archive/     the supply archive (encrypted)
  evidence/    the file found on Moreau's server (encrypted)

  /srv/backups/   copies of the workstations of the SOC and Network Engineering
TXT
mkdir -p $H/archive $H/evidence

# ---------- GPG keys: one per person, generated for this lab only
export GNUPGHOME=$(mktemp -d)
gen() {  # $1 = name and email, $2 = output file prefix
  gpg --batch --quiet --pinentry-mode loopback --passphrase '' \
      --quick-gen-key "$1" ed25519 default never 2>/dev/null
  fpr=$(gpg --batch --with-colons --list-keys "$1" | awk -F: '/^fpr/ {print $10; exit}')
  gpg --batch --pinentry-mode loopback --passphrase '' --quick-add-key "$fpr" cv25519 encr never 2>/dev/null
  gpg --batch --armor --export "$fpr" > "$2_public.asc"
  gpg --batch --armor --pinentry-mode loopback --passphrase '' --export-secret-keys "$fpr" > "$2_private.asc"
}
cd "$GNUPGHOME"
gen "Dante Moreau <d.moreau@aurora.nebula>" moreau
gen "Marisol Ruiz <m.ruiz@aurora.nebula>" ruiz
gen "Kenji Tanaka <k.tanaka@aurora.nebula>" tanaka
gen "netops sync <netops@aurora.nebula>" netops

# workstation backups
B=/srv/backups
mkdir -p $B/ws-moreau/home/.gnupg-export $B/ws-ruiz/home/keys $B/ws-tanaka/home/keys \
         $B/ws-lindqvist/home/.config/sync $B/ws-lindqvist/home/projects
cp moreau_private.asc $B/ws-moreau/home/.gnupg-export/
cp ruiz_public.asc $B/ws-ruiz/home/keys/
cp tanaka_public.asc $B/ws-tanaka/home/keys/
cp netops_private.asc $B/ws-lindqvist/home/.config/sync/
echo "Moreau's workstation, copied by IT on 2387-03-14 (day of resignation)." > $B/ws-moreau/README
echo "Ruiz's workstation (Onboarding)." > $B/ws-ruiz/README
echo "Tanaka's workstation (Forensics)." > $B/ws-tanaka/README
echo "Lindqvist's workstation (Network Engineering), copied for the gateway audit." > $B/ws-lindqvist/README
cat > $B/ws-lindqvist/home/projects/TODO.txt <<'TXT'
- renew certificates on gw-01 and gw-02
- help the SOC cadets with the inventory containers
- buy coffee for Ruiz (lost the bet on the race)
TXT
chmod -R a+rX $B

# the key used to lock evidence files at start (public part only)
mkdir -p /root/.lab09 && chmod 700 /root/.lab09
gpg --homedir /root/.lab09 --batch --import netops_public.asc 2>/dev/null
rm -rf "$GNUPGHOME"

chown -R cadet:cadet $H
