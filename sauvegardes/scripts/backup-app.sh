#!/usr/bin/env bash
set -Eeuo pipefail
umask 077
exec 9>/run/lock/edutech-backup-app.lock
flock -n 9 || exit 0
source /etc/edutech-backup.env
cd /home/edadmin/edutech-kit/app
stage=/var/lib/edutech-backup
install -d -m 700 "$stage"
trap 'rc=$?; docker compose start api >/dev/null || true; echo "$(date -Is) fin code=$rc"; exit "$rc"' EXIT
echo "$(date -Is) debut sauvegarde application"
docker compose stop api
docker compose exec -T db pg_dump -U edutech -Fc edutech > "$stage/db.dump"
docker run --rm -v edutech_uploads:/data:ro alpine:3 \
 tar -czf - -C /data . > "$stage/uploads.tar.gz"
test -s "$stage/db.dump"
docker compose start api
restic backup "$stage" /home/edadmin/edutech-kit/app /etc/nginx
restic forget --keep-daily 7 --keep-weekly 4
restic check
echo "$(date -Is) sauvegarde application reussie"
