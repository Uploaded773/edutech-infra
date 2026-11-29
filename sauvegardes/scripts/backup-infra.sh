#!/usr/bin/env bash
set -Eeuo pipefail
umask 077
exec 9>/run/lock/edutech-backup-infra.lock
flock -n 9 || exit 0
source /etc/edutech-backup.env
stage=/var/lib/edutech-backup
install -d -m 700 "$stage"
trap 'rc=$?; systemctl start slapd smbd || true; echo "$(date -Is) fin code=$rc"; exit "$rc"' EXIT
echo "$(date -Is) debut sauvegarde infrastructure"
systemctl stop smbd slapd
slapcat -n 0 -l "$stage/config.ldif"
slapcat -b dc=edutech,dc=local -l "$stage/data.ldif"
getfacl -R -p /srv/samba > "$stage/samba.acl"
restic backup "$stage" /srv/samba /etc/bind /etc/ldap \
 /etc/samba /etc/cups /var/lib/samba /etc/fstab
systemctl start slapd smbd
restic forget --keep-daily 7 --keep-weekly 4
restic check
echo "$(date -Is) sauvegarde infrastructure reussie"
